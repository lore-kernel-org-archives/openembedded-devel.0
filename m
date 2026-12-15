Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6952.1797372301894659704
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=gw1jc2mE;
 spf=pass (domain: konsulko.com, ip: 209.85.221.47, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so810090f8f.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372300; x=1797977100; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=puOfwfBL4LfLi+xAVheVugnivTyPINFA3EufptSVpRE=;
        b=gw1jc2mEKqNwV0EXjKaspMWqXwL+yF/7+A3ZcpFo7GQYn4bSDD1I0jpYZ8NP3iP9Mf
         VhAsYJ5+4ChA/SpAM0sLTHWZic0JU0M+dxDUitLy5apuJohBZW1kTc1Pro92m7P7JDVr
         L75BXdSF8zeQTMyLG0Y/Y1EzeZukDWvUEfX5g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372300; x=1797977100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=puOfwfBL4LfLi+xAVheVugnivTyPINFA3EufptSVpRE=;
        b=i/HQpTfjBwVdEU9KfmTREp1jRPnPHnbW7S8Hnm17j1sxfJvN9sYA6Lse6tJdX+XYto
         +vVR4l7pmpxwhl9atFYFE77DSdQyWgibCYDhCDlBUki2jRgNNm3I/ifIskk5ms21keRX
         td6IEwH3P2wwG3iDfDBudoRPwW6yyb4hHJ9sZXu7Se0JfVHyClRKIk6oww3DxAaUYoSC
         tKSa5MEUlkEBZ9Mjpad2D87InzJNuc2uaQQ7PR/1xCe/+dJxUUHKkIyQWXgi4cf+qOgn
         S+Ol6GloqV/kkoPd6W//LTOElUWdfu7aRNAV4khPsqOgqGj+K4z2bqzeoNEcXAep8oSX
         L6HQ==
X-Gm-Message-State: AB4q+uEL8WsdYKJ1iEhTvlREV924dKgGj6tKID8SB+ZHuOIdR0/NAdGd
	PUiG/7DVq/z/Hjp09iwlPe5RNO4UhjlHWRJww4CtrfnU9Wa0bRfUIjE+c1JrZBmwgMoHMzCsGBw
	rqO3C
X-Gm-Gg: AZFdTZcny2Gde6a81v5AgHjVWCzVi3PhkMDz66Ym/IVDXDeCryUmyIePJsi8s7/gYe3
	uvQLlAFFh8mZZ7AY7JHnJPhWb7/i881YYbusH4rql0pyilJb6AtlGcYyGJxdf2PYbfza32r4lzG
	4MmXGSrDjs1DWyoxEprH/Xb8C1g2yBYtKnP8u+3IIwcCglTPel/KWKrXx2Ropi358Tw5C+y9fG1
	vwH0bVekVETUkGsrPT4j1GUCxyIKFClZNMFzrDZN8Xjz0/Ks6Albig6C6OAIRfgKga41rXmMMdE
	WMsub+suVRsuu6KPrWPSeWVcmS1kC3r2ZtjdgSgjTCjI7QSUUQx+VX84PEXycLo0iMDGR7HalAq
	iDhqt8bSymTYm1q800kWwsZ6XV1y25h0gqafRlDe7IxnMeIudy8JsrZGptErXFWVq4f/FcvhZqm
	H5DQUsHiu4ZKftKsOsM50HSYBkmzpisK5PWNYKG6hChNST75/X3WbBI/L0h2GLjP9POzODniFiK
	lkVQ0szlpjP5q6RMS3uZJ1Yjy9oHqtX/vwQdNd3qKlseo4GwoxNc6xaF9kVomPO0FIzozYCZK6w
	pnF+OOBdilQ+poWvyLATkRznZW/OpJ54lGWgdDx1qgHPQJVenIiK/BdDVp93yAudGfXY/e+yK+k
	Wr0ywsFSooAPi2bfnNbZreflvLuSEMKlSunGWmrJMaGdqnk0Bdu91j9kU1bnv35OSv9ug/ErBAi
	g=
X-Received: by 2002:a05:6000:1a86:b0:4e4:bdca:65a9 with SMTP id ffacd0b85a97d-4ea5cfa0af8mr1062891f8f.54.1797372300531;
        Tue, 15 Dec 2026 14:05:00 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:05:00 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 17/21] python3-scikit-build: Upgrade 0.19.1 -> 1.0.1
Date: Wed, 16 Dec 2026 00:04:33 +0200
Message-ID: <20261215220437.827542-17-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134503
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.0.1:

Bug fixes:

- The shipped CMake modules are now only added to CMAKE_MODULE_PATH
  for skbuild.setup() builds. Before, they shadowed the modules
  (such as UseCython.cmake) of any scikit-build-core project built
  in an environment with scikit-build installed. #1245

Extend RDEPENDS with the missing runtime dependencies:
python3-scikit-build-core.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...ld_0.19.1.bb => python3-scikit-build_1.0.1.bb} | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-scikit-build_0.19.1.bb => python3-scikit-build_1.0.1.bb} (57%)

diff --git a/meta-python/recipes-devtools/python/python3-scikit-build_0.19.1.bb b/meta-python/recipes-devtools/python/python3-scikit-build_1.0.1.bb
similarity index 57%
rename from meta-python/recipes-devtools/python/python3-scikit-build_0.19.1.bb
rename to meta-python/recipes-devtools/python/python3-scikit-build_1.0.1.bb
index 0e4a403040..6cda1b607e 100644
--- a/meta-python/recipes-devtools/python/python3-scikit-build_0.19.1.bb
+++ b/meta-python/recipes-devtools/python/python3-scikit-build_1.0.1.bb
@@ -6,15 +6,16 @@ DEPENDS = "python3-hatch-vcs-native python3-hatch-fancy-pypi-readme-native"
 
 inherit pypi python_hatchling
 
-SRC_URI[sha256sum] = "b9a8d07fca2d5d10d93220bc57a685161d72af1fc76285d55c564ddaa862e584"
+SRC_URI[sha256sum] = "5c89d4ee1ee66af27b4a97b1abc302e773923d2e2ff44287074135d3e617e438"
 
 RDEPENDS:${PN} = " \
-	python3-distro \
-	python3-packaging \
-	python3-setuptools \
-	python3-typing-extensions \
-	python3-wheel \
-	cmake \
+    python3-distro \
+    python3-packaging \
+    python3-setuptools \
+    python3-typing-extensions \
+    python3-wheel \
+    cmake \
+    python3-scikit-build-core \
 "
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

