Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33511.1798716377081583351
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 03:26:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Wji4zihK;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b2f59de176so5664920b3a.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 03:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716376; x=1799321176; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkLPEsyOvV7jVYlGwcm3oN6t00tYZLT2nwOPw9lBFNU=;
        b=Wji4zihKpI/OhzRwm5aIDdqdt0LTIorTiSzTe70ytFivrHD+PntIli9QdkcqyFeyht
         8og6IeIxlUXGBask5qwDsKPiduFzjTffqTADoQ0YzjRVpmB+9uQkuaf82POh6VoeQQyo
         1VOYOM7ysFhwcjFVc+n2y6xzI18b1okjpjqh27IBnsXNwzSUv8A02IajrHHDko70EBJG
         fcgDBihzgouriLv08OhB0yO3LyNmT8uJbeIUmrLmmhkLFkGm3Yc+rS6nkZmxyjS7+51Y
         niPpoIwyyrcMf2Xp7ZuCEn+yI+aoqTiYkwTa9hDf5qe39BGVgQOmBSGqbQJPzlr3m3zQ
         FaGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716376; x=1799321176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkLPEsyOvV7jVYlGwcm3oN6t00tYZLT2nwOPw9lBFNU=;
        b=zBUD+mhs30Inqp3RAw7ZkJxC7bxmV/cKApJ5iCLmu+O40T6LcXTLpwEHGqVIYmSz8r
         pdWrYp4SrlDgQqQklxPD13gqEVm7q+tspgP4eNWgGD+tsAaN7fOwqrmDHc5C2zPAr8TR
         jNGX6ZCC/vuZM/T3UCtQttzrKa5usol1dw2vaud8yI7MdPsCGQ9fj6gAVcgRdLb0oicL
         dNDTIUs6JULUUqdbAtTgIGuHojPC9BU9URczLmKAIsXMPdVDcancZhWcIGuHrYdp+Zy3
         dXYiqrrKIiddQixXH2rk/LFSiTi3HmE0QkukvXLED5+0XgPg1MLgxfGPehzCWCBOyasj
         BizA==
X-Gm-Message-State: AB4q+uGEETcPCz9ChZLfSXo4KaIDq4sdn6Oj2mb8wM8VPCoSx+uhRgj3
	4/D5wm7HRkvHIPooI4C8uoOCejNfOQYZ+u8CRnQjqme7kcwZjl7JWLkFZliLJA==
X-Gm-Gg: AZFdTZee04CUfrWl+R6z+67068/S1a3UPvc0i+GmC8b8yCd8uc11Eg3CRTaxKwjmwDc
	WytmAgSl7ILm9XXEtKuRV/W9dvHqrU01yW5xYhdfc7fxLO7J9U2am9W/FGGrJQ7A7Le4FKPEJNN
	ttwXLoPvkHJtwV8xEOuz17NJzctZFYB51IhWHjamUJc7ISdL5V+mXxZNY79kX51P9rYOQKs1twv
	W+gH/8jz8TVxHAeSdzvV5sqOdEZC7zqRcyPzC3FoPop8ClOpELr+OVROp7OtSLsnBjElgyAozxz
	55n94KbYCF8kZfVe2SPiP5Ngvx2gmcA3CeCchWT727dttACGhznb1Zn3/UA/GXB48uy+Y/74tAN
	8ee0zhm7IckCVTahs9mObg57Dy25eLQE12/xkkiTe9+VPXueei9WgfX0WXnJZnN6nrGfxAfQVrH
	hJW0pEKTUyCYDetVGVJEvpfOfNVu+ERGlUV9G11uJXnKwm7TE7Yybp2+pVBCl6pHtATJp53ykxn
	FoK39yDMAzmQCkziDjbH05UEcHdtZ7gctxJLbWuoSd1fJRQrygTvMNjUYjAB4YLvfWmXd6FT2Fj
	CtHNlWmPvZ1yxaDbpE0D3BQWToVEm9ykuZTCZfOcHmrLf/q+8Gwa2Vu67unWEkCbjBD2rkJg5Mt
	RLtmoapg+iR8NdUulfpfHC0oR8i2ihRMn3LCyCHBh+TIP
X-Received: by 2002:a05:6a00:800b:b0:89e:9084:b02c with SMTP id d2e1a72fcca58-8f274e38ea8mr22096364b3a.48.1798716376320;
        Thu, 31 Dec 2026 03:26:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm26690454b3a.46.2026.12.31.03.26.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:26:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-multimedia][PATCH v2] gerbera: upgrade 3.3.0 -> 3.4.0
Date: Fri,  1 Jan 2027 00:26:03 +1300
Message-ID: <20261231112604.2420346-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 11:26:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135202
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

- This version includes changes to the configuration defaults, generate the
  default configuration with gerbera --create-config and merge the
  additions into your config.xml file.
- Add openssl to DEPENDS
- Add PACKAGECONFIG[icons] knob disabled by default

Changelog:
https://github.com/gerbera/gerbera/releases/tag/v3.4.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../gerbera/{gerbera_3.3.0.bb => gerbera_3.4.0.bb}           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/gerbera/{gerbera_3.3.0.bb => gerbera_3.4.0.bb} (91%)

diff --git a/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb b/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
similarity index 91%
rename from meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb
rename to meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
index ca54cf2315..591659b56a 100644
--- a/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.3.0.bb
+++ b/meta-multimedia/recipes-multimedia/gerbera/gerbera_3.4.0.bb
@@ -5,10 +5,10 @@ LIC_FILES_CHKSUM = "file://LICENSE.md;md5=25cdec9afe3f1f26212ead6bd2f7fac8"
 
 SRC_URI = "git://github.com/gerbera/gerbera.git;protocol=https;branch=master;tag=v${PV} \
            "
-SRCREV = "28361d9e22812c9d7042a85b355a17c8f8495217"
+SRCREV = "e2a70aac1bccce076f800c34191404f2411a634a"
 
 
-DEPENDS = "pugixml sqlite3 zlib fmt spdlog util-linux-libuuid libupnp libnsl2 icu jsoncpp cxxopts"
+DEPENDS = "pugixml sqlite3 zlib fmt spdlog util-linux-libuuid libupnp libnsl2 icu jsoncpp cxxopts openssl"
 
 SYSTEMD_SERVICE:${PN} = "gerbera.service"
 
@@ -27,6 +27,7 @@ PACKAGECONFIG[matroska] = "-DWITH_MATROSKA=TRUE,-DWITH_MATROSKA=FALSE,libebml li
 PACKAGECONFIG[magic] = "-DWITH_MAGIC=TRUE,-DWITH_MAGIC=FALSE,file"
 PACKAGECONFIG[js] = "-DWITH_JS=TRUE,-DWITH_JS=FALSE,duktape"
 PACKAGECONFIG[zip] = "-DWITH_ZIP=TRUE,-DWITH_ZIP=FALSE,libzippp libzip"
+PACKAGECONFIG[icons] = "-DINSTALL_ICONS=TRUE,-DINSTALL_ICONS=FALSE,"
 
 SECURITY_CFLAGS:riscv64 = "${SECURITY_NOPIE_CFLAGS}"
 
