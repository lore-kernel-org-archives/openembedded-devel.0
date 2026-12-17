Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17787.1797503804381571682
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gxsEf3VQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a18d15c4cso874095eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503804; x=1798108604; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YDsbWA/Lzi+sT1Tabg3US7ZPm3mNs76Jp+XEom+sCCk=;
        b=gxsEf3VQK+6X08G1qIrFc/z87fTKkVg11q2zN0mVZgKQISI4SB4wUThp+2lAGaWSb4
         DeT/gXE/NQGDO7rdKWmM4XenKdZqJ/WeT+6SLgXLhBCVNclvxXtzA9bahc/ZvedVxLgf
         URduM5qFBflJuiotK+naZ1lDEmG0fFYp0khVo0meZyJYuKDTFk58jzgxCRkg4C/7hTJ5
         hqBADcVkAB4wZ6IbnB5WcTgLeUWEfEjwvqWArMwc8dCfybk5ZXFMv8fIo2ql/XUqfMvD
         210YflFwZR8NP7dXB9MRv/CwLcYHX8wKSzMhzJEtvQq6vaGFkKyBVXK7ZBZcgTOiOs5i
         qrzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503804; x=1798108604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YDsbWA/Lzi+sT1Tabg3US7ZPm3mNs76Jp+XEom+sCCk=;
        b=ihg3bkueJecMhdZC0olKtkhZ+d/5B9A+v55X5A8Esxl5SbrYYMiSCrgo+YtPzsLL5I
         wwWHewRq7zPmRmAf63Dw3NcymMJL0q8depr7cW8TKwGGN1gVn2zI+S4B1HsCBGymftpm
         FR0CnDGrk4N+n9MkVV13vNbaYWBtYnzP29YInSgpoFbLOBuhE3wP4pZD+qDq+QD+FT+i
         MCPG3GsVmlSns9hvTD3JJEQtyoFmSvpoxxMoxznm3lJ38RTsRGKsFmRAg0D+regfGUlL
         hyDYk8E++IUcpsFlNs9QOm4UeDXzXWsC3WIQ5oXpTZDYlxKaIPO+BU3025byAE0MLt6c
         xjCQ==
X-Gm-Message-State: AB4q+uGx1bk3oRPa0zk9B5uK/CaO69CWEKU7s9wndLzBwfe1gTI/4OQQ
	VfNA5+HB1Z2CtnUrhJXcPq32pdbpSKfoEYdKvO0H+/g9BEW6zQSQxppYHLx5TrPqZ+4=
X-Gm-Gg: AZFdTZcaMDixhsSNAwPC81T+0NhjKz1V8ZG35rYHwg1t0lwPz2OV9Pn6IHQRYq3uH+3
	d+Kl/y94oAEKTXY1b+OsAUE2sf0R/vbGu9SC0HEwshHe8zw5Yk6Htfs4HpRBUV80PBfywusJBPr
	J5Eyb2mOVM9omb/9ub2xnjDKVTCkE3x8Qvg3nQ+dJIYKSNXztoBxhpRxrnBe9C39nyivNPCMZph
	mfWvY3Q+Kk4cuxh3/ec/8tVK2Q8Akiq9nLNLeH7xw86N2Va4fyWtLOjJ3hdVZ33bi8PiaiE41fw
	NQEQbxc/32VqYjKeSNAUFX6n4+7YRUQq82tnpymw2jwnm4odTUQnR1cbNmu73OVlRQ7vnGPDj29
	rSJJHiKLdywimb3hDzLAFQF3BeI+RCXfXrQyF/RdegNN5Mpox7IqxoeDE64L0A5NJPUIveo/WED
	aeHVQ6ynoegSWvEhXEhvrY97dZ/Cfc0q/k9z411i+QcL+TYCUz2nsvltF4mtOAznkkx6rzpDj1B
	59sQ+aNHgwF+YkBX2cxHnaJe+8ZqKIs5p8+JCNvSH54Elj5N5SgolHKm7OCGzkWym1VRsNs9ZDP
	VWGRg9KjN5EeUw1VhAw2O0+9UiLT8a6SDGoc4HhGawSROfyNl2ugO65CyTIrBawx7e406MAfCV7
	g1qvKJvnOuuSREM2T00sAZWextDyHXH3Q5smHNotLKEb9O3ttnu/wRaX7CzL4fD3DcZLbitBSVp
	f7M5F3a6wjLCo6in51sijdC7JtSv/T1nS3AMIgufe6f4PUG536Oytza2dGpJ339TuxUfRLm4qvF
	bk4UCTCdrwHHzmPUUZaeMn7JWZyJOFoBv1f8mA5ILW7jui3tgmwkCzaKr9q8CEjiqzNRo9Fec6W
	Pt9+Ea3iDzhbr1Xs6YDnAYHjf1CYtHw9MLt4mLi8ScQzuVM=
X-Received: by 2002:a05:693c:290b:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a7261e536mr1459704eec.24.1797503803698;
        Thu, 17 Dec 2026 02:36:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 28/30] python3-pytest-env: Upgrade 1.11.0 -> 1.11.1
Date: Thu, 17 Dec 2026 02:36:08 -0800
Message-ID: <20261217103610.603544-29-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134594
Content-Type: text/plain; charset="utf-8"

Packaging-only release: the build backend is now
python_sbom_backend:hatchling and PYTHON_SBOM_DISABLE=1 builds without
python-sbom. No code changes.

Add python3-python-sbom-backend-native to DEPENDS. Fix RDEPENDS: the
plugin imports tomllib (not tomli) and python-dotenv for env_files, which
is a hard Requires-Dist; append instead of overwriting.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n3-pytest-env_1.11.0.bb => python3-pytest-env_1.11.1.bb} | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-pytest-env_1.11.0.bb => python3-pytest-env_1.11.1.bb} (66%)

diff --git a/meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb
similarity index 66%
rename from meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb
rename to meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb
index ae2359c21a..bdeff9dd7c 100644
--- a/meta-python/recipes-devtools/python/python3-pytest-env_1.11.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pytest-env_1.11.1.bb
@@ -4,12 +4,12 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b70ef84b3d8d608b13b0287ed49df651"
 RECIPE_MAINTAINER = "Tom Geelen <t.f.g.geelen@gmail.com>"
 
-DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-native"
-SRC_URI[sha256sum] = "b81ca08112684f94f2220638ed1c3799164c352acb6b4c6e22005390e164fc7f"
+DEPENDS = "python3-hatch-fancy-pypi-readme-native python3-hatch-vcs-native python3-hatchling-native python3-python-sbom-backend-native python3-python-sbom-native"
+SRC_URI[sha256sum] = "265186129e8dca177d4a0a61807431f8f838316058912dad84fa1bdc60e8bebb"
 
 inherit pypi python_hatchling ptest-python-pytest
 
-RDEPENDS:${PN} = "python3-pytest python3-tomli"
+RDEPENDS:${PN} += "python3-pytest python3-python-dotenv python3-tomllib"
 
 RDEPENDS:${PN}-ptest += " \
     python3-covdefaults \
