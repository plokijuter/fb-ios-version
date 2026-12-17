# FBiOSVersion

Module pour iPhone **jailbreaké** qui fait croire à l'application Facebook (et à elle seule) que l'iPhone tourne sur un iOS récent, pour passer l'écran « Un logiciel obsolète met en danger votre iPhone ».

*Tweak for jailbroken iPhones: makes the Facebook app see a newer iOS version, to get past the "outdated software" checkpoint on iOS 16.*

## Télécharger

[**FBiOSVersion_1.8.deb**](../../releases/latest) (rootless, `iphoneos-arm64`)

## Testé avec (une seule configuration)

- iOS 16.6, jailbreak rootless, injection par NathanLR
- **Facebook 580** (version plus ancienne que la dernière)

Les versions récentes de Facebook n'ont **pas** été testées avec la 1.8.

## Ce qu'il change

| Valeur vue par Facebook | Annoncée |
|---|---|
| `UIDevice.systemVersion` | `18.7.12` |
| `kern.osversion` (numéro de build) | `22H390` |

`kern.osproductversion` reste la vraie valeur : l'application s'en sert pour choisir ses API, et la falsifier la fait planter sur iOS 16.

Le reste de l'iPhone n'est pas touché (filtre : `com.facebook.Facebook`).

## Installation

1. Installer Facebook 580.
2. Copier le `.deb` sur l'iPhone, puis `sudo dpkg -i FBiOSVersion_1.8.deb` (ou l'ouvrir avec Sileo).
3. Activer l'injection pour Facebook dans NathanLR.
4. Si l'écran reste affiché : depuis un autre appareil, sur facebook.com › Centre de comptes › « Où vous êtes connecté », déconnecter l'iPhone, puis se reconnecter dans l'application.

Une mise à jour de Facebook efface l'injection : désactiver les mises à jour automatiques.

Désinstallation : `sudo dpkg -r ca.maison.fbiosversion`

## Compiler

Avec [Theos](https://theos.dev) : `make package FINALPACKAGE=1`

## Avertissement

Projet personnel, sans lien avec Meta ni Facebook, fourni sans garantie. Modifier l'application peut contrevenir aux conditions d'utilisation de Meta et entraîner des restrictions sur le compte. À utiliser à vos risques.

## Crédit

[fishhook](https://github.com/facebook/fishhook), inclus dans les sources et dans le binaire, sous la licence suivante :

```
Copyright (c) 2013, Facebook, Inc.
All rights reserved.
Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:
  * Redistributions of source code must retain the above copyright notice,
    this list of conditions and the following disclaimer.
  * Redistributions in binary form must reproduce the above copyright notice,
    this list of conditions and the following disclaimer in the documentation
    and/or other materials provided with the distribution.
  * Neither the name Facebook nor the names of its contributors may be used to
    endorse or promote products derived from this software without specific
    prior written permission.
THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```
