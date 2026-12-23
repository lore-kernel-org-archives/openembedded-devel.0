Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3922.1797998946576271944
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:09:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=H2okxWdm;
 spf=pass (domain: gmail.com, ip: 209.85.214.170, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f79ad9e321so515685ad.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998946; x=1798603746; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/3GijsZgZn6lF6tve9WLAxhKnPec0/pqr0mWv9Cdfg=;
        b=H2okxWdm0/GWw3so9ZTKuqp8VZumJnk5qaas/9dbKRHa0qTnHi3XqHlD/s9LYhwArH
         HMneGr930bn3jKg21hGp/UVEubHQtdrmAnBou1agYHVdmf+ZttTv7VhtnesYNG6/9Umn
         2WGtkazjnzONYc2ykTYlqfNKxR1DMcbxgxB4RnHsyxVMp14GrPeUtP3F/12Er7K8FsI2
         YU8P/NC2YwZRua9WkVHuGiVULauYPvfu12JypdUko+cbHR0YGu21OuNdJdj4pGz3rhgs
         eG2Zll1ctbfzT/3gUZA9rRBbkrSk+LmXQg31JtCjeX1XORDdxO5yBSajjo76kX7emHHR
         /Bwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998946; x=1798603746;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/3GijsZgZn6lF6tve9WLAxhKnPec0/pqr0mWv9Cdfg=;
        b=nywUCh02RwcmPA6VUUGW/qtV7Rm22ZFFIYtbOkCfPm+s5FnzpkY1Jnp0UEIGNSJ7wk
         +Le8LxJfgkucHdusTQ5ZQN1J2bDmeZIM2rYD8zjPNK6WmWA2ZTB7xufsKrQBCUvPd5Rw
         cnnb6lnHZ9yYdwsP68ufruO0K6oFZEtSKn+bJn88ftLjSChL0h9oTk8wdhq6t5BqToQl
         IqsLrt2etuUqwqMZHFZoSJVd2ctg3m1yDlCxXGHAWir594aYX0X4b32Uqjmew4ALfYPW
         rL8JpXWX6uvo/ZVFvrYKCH0TahhlXvkfuggPGDmpvz4eJPxdcLXi3p6PicB5+UNA4ppF
         S+wA==
X-Gm-Message-State: AB4q+uEaZzUoX2ATh68lPgqDvh6MbZBLYjVKQ1Ye+VW1oNMo3rVtZWIi
	1BBeW9FSV4pxl+/sd77+mLZUwv/tRFkPdJ/3/MtcnFdpc5ieuPpkIsYFVpHpSQ==
X-Gm-Gg: AZFdTZdEtNkXrClvh6MH23r7Y3d2GQbax/k2ofp6EcN4sanI3hrSPhep25WSncqnW+x
	5CvKcxy/oBs5tyyoLm0FtkgcbnvYhOSqXK0wGQt2COP0HLZvJPskYObc2XzGgx9xHXPETaAOGj5
	TeF8FNu528SCp32wbIgUP5R53OKkMlkLNdG5lc2P8P27py+4AsD9uPsACwbp5xsZbnmgVeITgBV
	MO0kdZ3kNQEBT2fg15Yd2TJtSNIAhaO1+5R6w6QVpEiV/GeMiywIkyMf3vYZOvnnNE4rNu7Jp5K
	dCMsOxrv7+NBOtqDFtgM1OlnxrcaNvgtzQSmzHjp7pSb0Ky2Dx8Tz/JZjXDRjgpkPVUF7kdd7RW
	ciX2RTS1UIweKNwSg5JtJux55qaaRKW7YyTz3YiE1G3VReTxRmSnRGS6c1x1uOmvmE8hgHTHBlC
	8l5//NpPUcT+KGzGk7QpUIV12Rs2SEUayCe8ePFdR8Hem3BwO3f5FLU9O7ejj6TrXfrotURdnIT
	LG1xdGBy9cwJSzotf+pP5V00SQI6mrnhvgJMdz/Fp4iACaghhWADLWRa5HemcJCT0Uru/Xn5rCa
	B5cm67S14wNeLQVoPzv74cWhDxadGekFmRWqbWpN1W7CzgTEs0VX6ljNHc0CN8yiW+7oSUBE3NZ
	ek5JWGdZpg8WixZjNbzx9KzGmsBF6VrN2qG+LcCIvE2hE0A==
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr34825705ad.14.1797998945998;
        Tue, 22 Dec 2026 20:09:05 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:09:05 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 29/39] qpdf: Upgrade 12.4.3 -> 12.4.4
Date: Wed, 23 Dec 2026 17:07:23 +1300
Message-ID: <20261223040733.814184-29-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:09:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134922
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release:
- Use-after-free when reading with recovery disabled
  (GHSA-m6gh-7c39-8qc3, regression in 12.3.0)
- Stack overflow from chained stream /Length references
  (GHSA-3v42-h8mj-8q3h)
- Crash on an empty RC4 key (GHSA-3pf6-p758-8f9x)
- Unbounded CPU/memory in linearization hint table checks
  (GHSA-xp7q-h22f-3xq8, GHSA-47qh-g4mq-h42h) and an infinite loop on
  /T at the end of the file (GHSA-rqp2-c7cw-rpm7)
- Superlinear work on long form field /Parent chains
  (GHSA-5fxp-mr4w-mq79) and exponential name/number tree traversal
  (GHSA-qm2v-vcc2-w352)
- Strings read while setting up decryption are no longer decrypted with
  the wrong key

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 9f9bde69d841b90a48f94f7fc0d052c75d0473a8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-printing/qpdf/{qpdf_12.4.3.bb => qpdf_12.4.4.bb} (95%)

diff --git a/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb b/meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
similarity index 95%
rename from meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
rename to meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
index b1d07d8d5d..770cd35c0e 100644
--- a/meta-oe/recipes-printing/qpdf/qpdf_12.4.3.bb
+++ b/meta-oe/recipes-printing/qpdf/qpdf_12.4.4.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 DEPENDS = "zlib jpeg ${@bb.utils.contains('PACKAGECONFIG', 'gnutls', 'gnutls', 'openssl', d)}"
 
 SRC_URI = "git://github.com/qpdf/qpdf.git;protocol=https;branch=main;tag=v${PV}"
-SRCREV = "ef1d5e746fff340928cbc8ee4dffe82074abbbc7"
+SRCREV = "007cd91a12f33407b403da68f8610afaf9eefca5"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 inherit cmake pkgconfig gettext
