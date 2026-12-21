Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47230.1797848282808981404
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:18:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BgL1Bxi4;
 spf=pass (domain: gmail.com, ip: 209.85.215.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2106539a12.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848282; x=1798453082; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnROdw53PJp8UMbxanjETYjEQOpqmG1WbMgH4epxFaM=;
        b=BgL1Bxi4+mDRPa1j3PQRYUSmxujarnn7cHdtc3f0RllMPNvlig9dPyTajfZnTLPTds
         lixrfOpziWtbACu65S3hVsL02gRE+E78vJ5JG+9EgVlNUyyOMBX1T3sXxpCHH6yA/qEJ
         ibktc2g2AvHpx7pGa5TRRYxkXhwFga1paolwFLa6D45fQ8cmW0D2qVicfvp1/E7iggLp
         EWy3ccz45wXw/BsPb9gBoBoq/C+h5pVWyxpv0+rOWptuOcjrY84MUahUDqbr/RgIbVwB
         a41PGaJ963f1ppOFmDMEvSvu0ymKiJU6hTFTnCRJijxl64oO9cf8nr2K/gYwm3GJYVwj
         DxRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848282; x=1798453082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnROdw53PJp8UMbxanjETYjEQOpqmG1WbMgH4epxFaM=;
        b=iNI+JELwP41TtT3Zl6a0Xtv7/6TDcTmJNwBNol9X1PJSqkS1qboPd0e82k9VyLdEd5
         he79pwTcXHVsCu65eDtMzvMuOdULRUY6Q0SFDX5DbdLThA9HKsMc3j6nwomJvD3BHc5y
         GLuXJGos1D07y8zMZQZBCiESK6saIiqx7u5nf7qK/tozX2HOmEOKIYORarcT3wpgiXYH
         dIeGnAEpn3IUWY44EIe1+spjvAKr0S/qDL4xa+OggxDMIVRjrmI7O72yq0WJaltv1d3d
         g6jW/Kf/GsfycUgy7Ut7F3uzKzo/c+eINlLt6ttvUlYqVj8QySWkxVpXRrcXHbx244Td
         9lGw==
X-Gm-Message-State: AB4q+uFWLm7SGAmWVrLF9u32l9cD0we/kYyTn64cM5pXcyFNStPLSkgL
	02p0baaHqN+rNaoFnok6qn2pURb3O725jdKqMJVqDCjLgA9p+3qARwd1fh/1wg==
X-Gm-Gg: AZFdTZeGTC6YXVU2vN+60iXWCQ2GaGn9MZcq95HktMM8VOeLNuBGcewXrN394i9D8kE
	Xjy+vTmB9nijvTctA81O7vrIMpoS9Yd5Jz2TsK/Me3XwaTF06oAE34GhFSMza4AJZxHPq2sRbw6
	P/T68ZeqnL9JB6WQJ7PH2iDHBvxRDwbCnNUYboo6bzjOfbtQy/CDqqZZy+rbnXgOsh6MrEXPlAz
	afNjZtN1P8GNbgbqDqgjN3qL88kFSGCQiOmm1iWH/kee1eZsvpFgASNTwTBIOqsf/YKT56GnSvX
	4G+1x+hvRi3po6eZE9PwfZsu4EDPi4ROjgRVh/PR8rppgfbCcJdTkdW3G7EyJoUpUdaWLLmAFj1
	fP8lhj39lSeX7zgxGuLMwRKA1Oji0KnBwHK5OESAhqMOzI6Baziuw/6GWlM9iP5+dRFbqK+1aOi
	dhJumUXz+7qTu07s0JKp7FaTuXdyIqPA6dHmAKhMfw5si+Dln4DOglDzIvOKsKhTS/S9Orobs3t
	mS17a/QtwF5foUgfKiVcOvkPmrOffG/gVl8ZJwOgnlT0h7GnNY7dd9hqM/s9OUqpEIz0fi/v2XI
	Dw6nam2TL+cIL6ucdxPU5uQ8eUO7wKltm6sYbkAltlpD5P5dMRolIB4Ee2n3W2/5loPLrmoOGwQ
	rwDJq1CWaU2jGp1v/cgfpTCJ3XpLaE/yF54yQteugEkGX77673aPYWHypMAnjzd1k9w==
X-Received: by 2002:a05:6a21:6104:b0:42c:b888:55f5 with SMTP id adf61e73a8af0-42cb8885639mr6150035637.59.1797848282200;
        Mon, 21 Dec 2026 02:18:02 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:18:01 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 7/25] libspiro: Upgrade 20240903 -> 20261208
Date: Mon, 21 Dec 2026 23:17:17 +1300
Message-ID: <20261221101736.2032361-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:18:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134738
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- fix a bug reported in PR #33
- return NULL consistently from the user-facing functions on failure

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit af600186a6bba4b75b5f7be9ced83ceabf2b0e92)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../fontforge/{libspiro_20240903.bb => libspiro_20261208.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20240903.bb => libspiro_20261208.bb} (87%)

diff --git a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
similarity index 87%
rename from meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
rename to meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
index 7e07906e17..d7fcc6da59 100644
--- a/meta-oe/recipes-graphics/fontforge/libspiro_20240903.bb
+++ b/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
@@ -7,7 +7,7 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 SRC_URI = "https://github.com/fontforge/libspiro/releases/download/${PV}/libspiro-dist-${PV}.tar.gz"
-SRC_URI[sha256sum] = "1412a21b943c6e1db834ee2d74145aad20b3f62b12152d475613b8241d9cde10"
+SRC_URI[sha256sum] = "26173531494e2da8661f59fde227449bbe447c1b5f88f78b416643be185d100b"
 
 UPSTREAM_CHECK_URI = "https://github.com/fontforge/libspiro/releases"
 UPSTREAM_CHECK_REGEX = "(?P<pver>\d+)"
