Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88510.1797289552257904864
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:05:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dYhFQbu+;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so72205f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289551; x=1797894351; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nOgI0wDRV1R8/58cqtCUgTTmU1608e67MbvGG7IaUfo=;
        b=dYhFQbu+kueSJJPuQ95ItPQDBJMiCmkA/1tOLhDqofsGzED1c3tcJeTVfk45IFqb53
         y64A0bPOjhRbk7N7e/1KjIEXWeTAhVH/U6i15EHcAW4BwaaHSIR30HIdfzW/HrP6YeFl
         fqnifAKi9AO3Za7hQpwiCa/ZMxobIdmG3bRMU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289551; x=1797894351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nOgI0wDRV1R8/58cqtCUgTTmU1608e67MbvGG7IaUfo=;
        b=m3ybcNr+u40spw8VCAScnDBLD6zYffqV8GtNyAwl43ZfJ3kRyqykvbwTenZEMGh85M
         5SzEpUPvmT5t8VYdYoKfkJi0gpdbtrhqnft7OYIkGNdNUSeTp1rO5TuuaZxrN9QbYjz9
         CmHGKr2bTqOfO6JxBelKo1pkiQnbBYUbdZlbszwiRDHtyHj+sLKxishZWKHb8YFGfke+
         KY4YCubLau8AEicv+ptbC/lLYMZTaCCiSZuA8fLL+Mm+2MezfCYX1bhNe5WCNo+XDXzb
         gchn2nxPXeosZyS7Axhw8H18xFKWr3apUVcvoCiZllj9Y1ujwS34ZBX3hM8Uqw+PPZBm
         QD4Q==
X-Gm-Message-State: AB4q+uFR5Xc3JUIRP09ewhbEGNjIYlmOc97cSAW3Y/hWWznb9shZMCi5
	PEXqMJpynW3vAPMP8Kpqp7SKV3wGzzbDtnHArGqfGlG5nzu1ROXM7/hOgJfjOY/sCSn56UNpnfE
	co5l99jA=
X-Gm-Gg: AZFdTZdKTf0/ioNwtG557UB610iHQbxprgf3HZ9zgqMvpQA030z2cQH18a0TMciIo4b
	cKaFmZc4567V+rY7JWg0wRMkod0RG9AxdptRVh59MzlwDVP+G4r4c0lfb3bb2aTopZ1Ysdxb+G/
	PtKgy6N3pNxJXarjKRgek4KDbSoyE7N9x4JPCuUL1jyELrZEbfbhfJ84H2Vdqw91RiKO2j3l9WO
	8JMRCvPyqOo9WN/TFeFNwJvXdB+nOwzo9dl8qeBdD1D5ChPUmBGzl2AtcySqBF0Z+nUtpKgjfsh
	sAzRxfUtJRNknrB4msXbhTR+cDJJIErS5v9k7DStr6jfP7ocTohx+U9LC/DNxXMeMJaFYKVz1b/
	vk7uzK7crDHkumitFrO1Y8Rw+IH/wMUMFfvfTKL7pVQE3EiD8i0Ys4nEo0897ljhagjxKNYoWFJ
	uzwWFZFi4TnPgUK8NfDi1bbonVQ7jJq14+HGwC93d8ahckR3xGYXoxiFL/Ft8IS2l5xpBNZA9SP
	3eYq0w3YzXGFsty3DPW3sdxPdYdkujEhFbNt/xFpcQ4vQyjgIddO+9iV3w4LuZ8mOLQRRXkJgnQ
	KxVZ8QUd4rJM4+G7HyOG/qF8Ck6f39/m3ZctvdHmwC1X675dLuk7EaiT7w==
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr12465779f8f.44.1797289550806;
        Mon, 14 Dec 2026 15:05:50 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.05.48
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:05:50 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 06/21] meta-initramfs: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:25 +0000
Message-ID: <20261214230540.44986-6-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:05:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134440
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-initramfs/classes/klibc.bbclass                       | 6 +++---
 meta-initramfs/recipes-devtools/klibc/klcc-cross_2.0.14.bb | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta-initramfs/classes/klibc.bbclass b/meta-initramfs/classes/klibc.bbclass
index 7bde5eb74e..c7ac857d0a 100644
--- a/meta-initramfs/classes/klibc.bbclass
+++ b/meta-initramfs/classes/klibc.bbclass
@@ -10,17 +10,17 @@ CC:append:armv7a = " ${@' -mfloat-abi=${TUNE_CCARGS_MFLOAT}' if (d.getVar('TUNE_
 
 # klcc uses own optimizations by default. See klcc(1) man file.
 CFLAGS = "${TUNE_CCARGS} ${DEBUG_PREFIX_MAP}"
-CFLAGS[export] = "1"
+CFLAGS[export] = True
 
 CPPFLAGS = "${TUNE_CCARGS}"
-CPPFLAGS[export] = "1"
+CPPFLAGS[export] = True
 
 LDFLAGS = "${TUNE_CCARGS}"
 # Linking with compiler-rt on arm results in
 # libclang_rt.builtins-armhf.a(divmoddi4.c.o): in function `__divmoddi4':
 #/usr/src/debug/compiler-rt/20.1.8/compiler-rt/lib/builtins/divmoddi4.c:(.text.__divmoddi4+0x7a): undefined reference to `__stack_chk_fail'
 LDFLAGS:append:toolchain-clang:libc-klibc:arm = " --rtlib=libgcc --unwindlib=libgcc"
-LDFLAGS[export] = "1"
+LDFLAGS[export] = True
 
 OVERRIDES =. "libc-klibc:"
 
diff --git a/meta-initramfs/recipes-devtools/klibc/klcc-cross_2.0.14.bb b/meta-initramfs/recipes-devtools/klibc/klcc-cross_2.0.14.bb
index 4011aa231e..d239869626 100644
--- a/meta-initramfs/recipes-devtools/klibc/klcc-cross_2.0.14.bb
+++ b/meta-initramfs/recipes-devtools/klibc/klcc-cross_2.0.14.bb
@@ -10,7 +10,7 @@ inherit nopackages
 SRC_URI += "file://use-env-for-perl.patch"
 
 # disable task already run in klibc recipe
-do_configure[noexec] = "1"
+do_configure[noexec] = True
 
 do_compile() {
     oe_runmake 'INSTALLDIR=${STAGING_DIR_TARGET}${libdir}/klibc' klcc
