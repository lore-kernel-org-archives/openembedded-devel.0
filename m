Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98924.1797338457439018036
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:40:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=OCwm2+HQ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so6171795e9.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338456; x=1797943256; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2qBssprfsciFpu/dpFZ3P0+x+WvlekuH2bx+3k14sss=;
        b=OCwm2+HQxga/mpTF4cFqAR+3hCb0cIzeCOz7pE4Gg5pleTZ69I4P4xyiyqNVwVdVxf
         N8TpZ4WDXWiSMnNbpkcfmrdh3xg6Mr1FscDoFForLOIH9IbkLWZ50kqCqE8myT/jAe7L
         YCvRY3n8iPwN909CyGnHXOVmX4THO26KtosKQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338456; x=1797943256;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2qBssprfsciFpu/dpFZ3P0+x+WvlekuH2bx+3k14sss=;
        b=zpw02zq8VDoosC0H31/EOPex6E+4C3PINFBaFg0FajcghF41psXgV0eJsOja3T6met
         zvFOGEUuOCqONyRhbs4GppbWic7+troqDuo3uAKNYbCwJq++RvM3MHIu+ojQbHg+aors
         o8gzcuQzmu3XjAmHFgIWddU25e0hHYX0xDyPopCyF9rpvQ7qgm+ZQ7WzAqXMArTg4Rrw
         0KI6iTzd7gEzPZEVmtX4EM8zqraap1ihI60/0xm22QDqc6I+yGOtbuFsIs1TSX71KXYW
         MSuHmEwPVTODpgXhVqPoNeDxBEmff+TbksBzXR9rS6S0g00qkQWjWE2lYnx9oaJgfjn3
         ckDg==
X-Gm-Message-State: AB4q+uFFjwSFuVcC1Ej+fmtAjyaDvmqz62P2Ud8kwLR2+jToVRX6Vvdr
	HHBZQS53xIcyui8mAh+zhV+sudYy9FMAXkDu6UvRmDn3brgwqOV8bNlZfbYRSGt+hH2e/xblJp/
	+bh+iwYc=
X-Gm-Gg: AZFdTZdAIjLM6U+OgEOXVkXEwtWZG5vZ+SoFPaR497x3s012v/AY1MOr5rCJr833VkT
	cQRBuL8qF8CjHtKVGjc13VGJs5dEUhNO4a27fSjztjg75mWAdntsovb7dyhjgBn/+CLnmMUKhAX
	lgP4XU1g6hUGYp9Lj5I90MU/A1Mhhv2KnuKjJhJrFSNrLC1zCfia3na+wfmAfgOOxx97cWNWbLo
	6pTu79Rxv01g0LOLDfJ3GvvhOTVF1uLc6x1tS78qLcTWjlctOdjZXtOK0jwwGptEFrVEH7sOhaR
	zhkWoMGfFTuNryUYbaVmDl+nHo+zM+lpbKZw1oEG7DnZQqM/lkdlQhTRyb1q5In5qAMp5KID+u7
	K9lrzGaGpvjtoy+bhHOgyG1nUy0W9f9zkE/Hfk7KJX4wTpt1wjYb/MHNoZZKCQj5b74HcQwxavb
	Nn/5GIPAuir5BHTQu51372aTIR05e5mViAww/m24RAzxdmjfVDOLUrobiG2Ac7JAPGDQyc33+89
	/JRtQuIg7f61Zqu42b3MCATbyjOGxWwjAt0H0JPQ3s2Ngk1UYsXLLd0begwbzuu1a+uYh3f2D+1
	TLbboV2L1B8gcdKVLZeLrMmxIE9w98NuMIWQaR/E0EKf4aw+BXicaQrH
X-Received: by 2002:a05:600c:3555:b0:4bc:2e67:cad4 with SMTP id 5b1f17b1804b1-4bc368f5775mr179054345e9.33.1797338455976;
        Tue, 15 Dec 2026 04:40:55 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.54
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:55 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 3/9] meta-initramfs: Use booleans for more variables
Date: Tue, 15 Dec 2026 12:40:44 +0000
Message-ID: <20261215124050.260560-3-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:40:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134460
Content-Type: text/plain; charset="utf-8"

Convert INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT and UPSTREAM_CHECK_COMMITS
to boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-initramfs/recipes-bsp/kexecboot/kexecboot-cfg_0.2.bb | 2 +-
 meta-initramfs/recipes-devtools/grubby/grubby_git.bb      | 2 +-
 meta-initramfs/recipes-devtools/klibc/klibc.inc           | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-initramfs/recipes-bsp/kexecboot/kexecboot-cfg_0.2.bb b/meta-initramfs/recipes-bsp/kexecboot/kexecboot-cfg_0.2.bb
index 18b831fb72..652ad956b1 100644
--- a/meta-initramfs/recipes-bsp/kexecboot/kexecboot-cfg_0.2.bb
+++ b/meta-initramfs/recipes-bsp/kexecboot/kexecboot-cfg_0.2.bb
@@ -60,7 +60,7 @@ FILES:${PN} += "/boot/*"
 CMDLINE ?= ""
 CMDLINE_DEBUG ?= "quiet"
 
-INHIBIT_DEFAULT_DEPS = "1"
+INHIBIT_DEFAULT_DEPS = True
 
 # Note: for qvga the label is currently limited to about 24 chars
 KEXECBOOT_LABEL ?= "${@d.getVar('DISTRO') or d.getVar('DISTRO_VERSION')}-${MACHINE}"
diff --git a/meta-initramfs/recipes-devtools/grubby/grubby_git.bb b/meta-initramfs/recipes-devtools/grubby/grubby_git.bb
index 38976707be..73aec914b1 100644
--- a/meta-initramfs/recipes-devtools/grubby/grubby_git.bb
+++ b/meta-initramfs/recipes-devtools/grubby/grubby_git.bb
@@ -21,7 +21,7 @@ SRC_URI = "git://github.com/rhboot/grubby.git;protocol=https;;branch=main \
            file://run-ptest \
            "
 
-UPSTREAM_CHECK_COMMITS = "1"
+UPSTREAM_CHECK_COMMITS = True
 
 RDEPENDS:${PN} += "dracut"
 
diff --git a/meta-initramfs/recipes-devtools/klibc/klibc.inc b/meta-initramfs/recipes-devtools/klibc/klibc.inc
index c46a8685aa..cf6209224e 100644
--- a/meta-initramfs/recipes-devtools/klibc/klibc.inc
+++ b/meta-initramfs/recipes-devtools/klibc/klibc.inc
@@ -64,7 +64,7 @@ do_compile:prepend:toolchain-clang() {
 }
 
 INHIBIT_PACKAGE_STRIP = "1"
-INHIBIT_PACKAGE_DEBUG_SPLIT = "1"
+INHIBIT_PACKAGE_DEBUG_SPLIT = True
 INSANE_SKIP:${PN} = "already-stripped"
 INSANE_SKIP:libklibc-dev = "dev-elf"
 KLIBC_ARCH = "${TARGET_ARCH}"
