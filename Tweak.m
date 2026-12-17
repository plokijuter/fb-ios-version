// Ne change que ce qui sert à identifier l'iPhone auprès de Meta : UIDevice.systemVersion et le build (kern.osversion).
// kern.osproductversion reste vrai : l'appli s'en sert pour choisir ses API, le falsifier la fait planter sur iOS 16.
#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <mach-o/dyld.h>
#import <sys/sysctl.h>
#import <dlfcn.h>
#import "fishhook.h"

static const char *kBuild = "22H390";
static int (*oByName)(const char *, void *, size_t *, void *, size_t);
static int (*oCtl)(int *, u_int, void *, size_t *, void *, size_t);

static int rendre(const char *v, void *out, size_t *len) {
	size_t n = strlen(v) + 1;
	if (!len) { errno = EFAULT; return -1; }
	if (!out) { *len = n; return 0; }
	if (*len < n) { errno = ENOMEM; return -1; }
	memcpy(out, v, n); *len = n; return 0;
}
static int monByName(const char *nom, void *o, size_t *l, void *n, size_t nl) {
	if (nom && !n && !strcmp(nom, "kern.osversion")) return rendre(kBuild, o, l);
	return oByName(nom, o, l, n, nl);
}
static int monCtl(int *m, u_int c, void *o, size_t *l, void *n, size_t nl) {
	if (m && c == 2 && !n && m[0] == CTL_KERN && m[1] == KERN_OSVERSION) return rendre(kBuild, o, l);
	return oCtl(m, c, o, l, n, nl);
}
static void image(const struct mach_header *h, intptr_t slide) {
	Dl_info i;
	if (!dladdr(h, &i) || !i.dli_fname || !strstr(i.dli_fname, "/Facebook.app/")) return;
	rebind_symbols_image((void *)h, slide, (struct rebinding[]){{"sysctlbyname", monByName, NULL}, {"sysctl", monCtl, NULL}}, 2);
}

__attribute__((constructor)) static void init(void) {
	@autoreleasepool {
		oByName = sysctlbyname; oCtl = sysctl;
		_dyld_register_func_for_add_image(image);
		Method m = class_getInstanceMethod(UIDevice.class, @selector(systemVersion));
		if (m) method_setImplementation(m, imp_implementationWithBlock(^NSString *(UIDevice *d) { return @"18.7.12"; }));
		NSLog(@"[FBiOSVersion] 1.8 annonce 18.7.12 (%s)", kBuild);
	}
}
