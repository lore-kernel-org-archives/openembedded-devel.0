Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.999.1797618281024023563
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 10:24:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=SZ4NUHFh;
 spf=pass (domain: snapchat.com, ip: 209.85.128.52, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21328385e9.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 10:24:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797618279; x=1798223079; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTOK3UXfjezZy92olgXVTJ9gdUjXtXxL8gsDYXzo7v4=;
        b=SZ4NUHFhyNzZH/aMpFJAGeiAf6KSVY1Seo0O05VtKZPWM8LaPjlYd43B+u/5KFWMBL
         Cpz3SdJHVfTY4LtbTK8ORsW5AHJ7BId9uJn703TDl9JtU6UOnKYaVWdDwBM1/upr+m7i
         1Ir/pMjGxRuXfh5WoKPMSu5k0RFc+IRaCl0iw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618279; x=1798223079;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTOK3UXfjezZy92olgXVTJ9gdUjXtXxL8gsDYXzo7v4=;
        b=WYidI+JqlQSpue1YuO6omuHjB8Zhayhu/tezP2XTHi7HavJO1cHBDA0ccudccwCP+S
         pXjfbaM3huETInKlzcZaJX2JJvni4q8roIEFU0sIE6hm9pct/JOtO35X87HFrSXKSUjI
         +M+hHdzyLYzRDGcBb8RuklTz+7J6O/iX2+3R37GU358iB9oaicI3hNqdbr2qV/AhZX2l
         nFT8N7DzDsLthZ+WdTq2r4sfw90kmVfkN3zOk4eCOgRpvFZDK0+HhX9gke5LduTzshES
         nHvK4ztTPATfwoOfov1xTHIBJOdKD/ftYIJZUoMVi9PSpxGCYiQIpBRfo8QKX1N7+u5M
         z4fw==
X-Gm-Message-State: AB4q+uEMiEDLFzpYRqlCW1BHWFW8jUmfHa9oUcL8SbWGlJNiQQy5FAa3
	ADO30yBY/1n2swt8bGZOPN22RWwkvSriqRaEIaQkHR1PgMgB/wVHZmMZQ52Hbp8bj9ITGeGlkk2
	ew1yAUwU=
X-Gm-Gg: AZFdTZctzk90ZnTRKPfQsOpO+UAfhfn6SMlnP0tEzIQleD9W+uA8Iu7v2R6964jZ2Le
	O4ijjyX2XFH91NkbDxewyTldB7EJZWEeCl8VZrQqOGlkRRNPVCcGhFMjOUXrm82EyO4nW45gdTy
	8QeCf0ThN369NAOVxXP5YgtWbZ7pG9Pc/PcTcXoevV3957rX3A6E+VfElF/P9u6K1S8VPedoi41
	zwwJGjNCWz1Do+utBxTNQut79yhgmv12fA8awKtr8viRgfxtuMJCfMciCQuzWUkAzkoSqRnnKLW
	QO77fl1QC/xQb1wNpGDDwFvsydoT+MY+yezbP6LngplUURV6TtqvyLYPa7Saj/hX+vd2HLJjicq
	wvklGjyGRXEr8fljy8OKPigWX7kzug1ji0xOgV9IsqtQE0KQ1AxniUpxwatUP1+jJUq0G3CdJmx
	lrwxH1GVt5HpV/qFhejXY7H+uJjPsrk6bg/IXs061z6eOlQlNHag+V+MPZD64EAALa/TYVlnf5+
	Kr26fKmRV2qSdsjzcj8wtHzVWKOtOrRtio0hESdqJpGtJG8tWFNa62Yj9tw7tBx2VsThhQDLk/H
	XAgQYze6/TMWVc6RTExOjGi1gxl6YGcK+O4ViO+Jvv/Jo1UKMMJbMN83zOknG6iw6YnVXBfx9/F
	si6PNFMepeGdl5hlJoAa1ZC6Z4E4OGCG0nS9jJvYk43lWyJGT5+D+ybdlsQa/pyatwnIY7T8v/k
	5LzI4=
X-Received: by 2002:a05:600c:e41a:b0:4bd:867b:6955 with SMTP id 5b1f17b1804b1-4bda5f6690emr45518265e9.24.1797618279473;
        Fri, 18 Dec 2026 10:24:39 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm12846096f8f.55.2026.12.18.10.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:39 -0800 (PST)
From: ecordonnier@snap.com
To: openembedded-devel@lists.openembedded.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Subject: [meta-oe][PATCH 1/2] uutils-coreutils: install libstdbuf.so from the target dir root
Date: Fri, 18 Dec 2026 19:24:10 +0100
Message-ID: <20261218182420.3465628-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134641
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

With ptest-cargo enabled, do_compile_ptest_cargo runs a second cargo
build which creates another build/uu_stdbuf_libstdbuf/<hash>/out dir,
so the old glob matched multiple files and `install` failed with
"target ...: No such file or directory". The cdylib is also hardlinked
to target/${CARGO_TARGET_SUBDIR}/libstdbuf.so, which is a single file.

AI-Generated: Uses Mistral Vibe (mistral-large-4-0)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 .../recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
index e1daa5c9ca..c8b10f9203 100644
--- a/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
+++ b/meta-oe/recipes-core/uutils-coreutils/uutils-coreutils_0.13.0.bb
@@ -88,5 +88,5 @@ do_compile:prepend() {
 
 do_install:append() {
     mkdir -p ${D}${libdir}/coreutils
-    install -m 0755 ${B}/target/${CARGO_TARGET_SUBDIR}/build/uu_stdbuf_libstdbuf/*/out/libstdbuf.so ${D}${libdir}/coreutils/libstdbuf.so
+    install -m 0755 ${B}/target/${CARGO_TARGET_SUBDIR}/libstdbuf.so ${D}${libdir}/coreutils/libstdbuf.so
 }
-- 
2.53.0

