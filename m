Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36132.1796056325716435510
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PAIaI5M9;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5adf7eacdso2258471c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056325; x=1796661125; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Rp7OW3cD3ew/MmIpAE3aVl4FKlcRGUrT5f+2Wkx73E=;
        b=PAIaI5M9krqY09uzkPHp8g8Ye4uWUf9lU+H5b0rlhzgbKkdzK19jg0O8lyV/iTTSPG
         xT+9joYJikCc4MhEkC3UmxTaJPxgtcEgWi6swp+M/sUueydIi//Yx5u8t3qZY9br320v
         uINK4S1gBNDbqsscfkX7NvbU4ZPQZDBNdQ5pZkgwZmxYFI0kv5yIa7LCAOnflV/bp8oP
         fuFsMyzGPECBsBRL6zrLKY02Id1PDBrmYwC9gW207/M2+ta8UI/GAtCzxj/+NvM1m0Ge
         hx6/xzkIHOf/B0WtCAXQ+exHPTC1x5nw2Z1XPDcshtClUMRkLnibKN1o4E9fgUCuBaP/
         TdoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056325; x=1796661125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Rp7OW3cD3ew/MmIpAE3aVl4FKlcRGUrT5f+2Wkx73E=;
        b=ZBILvJzdufrEebJh28jF3PZmQVmp8kLoNspvWK/BfJWqLp1uM/uFIXxkgCf1hRUwoP
         Td8TxMhX7jkA2KC7a9fdbL5lZRE8p9mKtYheJ9eIXM1o6j0Mdb57mBfkZLuxL6v9PQt1
         rN9nYqTnkQ5e73L8lE+5kvhkLLNtnujl6eveuhQ1S4gKWK4MXL4AXCDh/ukE/x/RTeMy
         QUli5HrjiiKmU2NBAGI/OTKel3KamOaApyioW4UC0F1TYcrT9ZtrFnGjiEMsqMOIDfSC
         nQa6NTUi6L8VDXF7yBrqqczDfyN0jFoFqlBP0mFmeKn2zZX9RqmYa3vwVUHiyGwJDW/C
         Z06w==
X-Gm-Message-State: APuU4Z+fkZP+1SiNP2wKvgiiG997p/esajRK7hZ+i9hWktDL/gE+6FQk
	tLL2AbP7OsrPFnvwBI5FpO1wb6t4M7uLXA6w53haPrTWLYNyOKHDcAcEJ8znfk6o
X-Gm-Gg: AZFdTZcmI2IqQbhwYyjmV2V1PSrId4gCxHlWWrRkz0kgeVUVcTxy/2s3mfc0Q+6f8B6
	rO5M38DyjKerc5Fp223JlW+RARVKETJExtO2IWYiirchaZckuiEGvJBMD3JGdbVXx+Ud4Lbqd05
	qHcp8oniwVRXTVGMBrR2tJAHol1vtf59PDY6rXGjQzU4PG4RCFQ+NYa3IH/Fsbx18iXDxOIOV6W
	cnWcwRkR18ybhz8Zc+pvAGZjrfdbHYFLk6oDpHruntw19y9UaU8i5zNZp/y+wf2bUT0kIZz8Nwa
	IbofeKRYZXGH16DkuybkJMz6nIoYzULYCKe3ipsirgha35bJ2SPQo0BfC08zyOnrZoRZqlWVQB0
	M8aHm/JU2ZJnj97C/ExkNHNEdsSTjIiQnVz9bXsS2OapEMk6CBwhVjrQ/finlBI/JVvMQKcXVqe
	wYnMalFw696SJMGF9377J9aQVJP6FFibPLpJSKZyg7aGBav1FdJDDtCKLJsAft8R7MMCOd+TLQn
	8wNaxy863NKCVmVsjVV+rZrFduMkz+vjmib37VNXA9LifHGibui+yxIetNJvDT/Lxt1pJvIrmwZ
	glvQTQd5j/B0Lc12jLzju/UO2uolXNYkU0/WFxkbdlkTsCXX4QnAvrJ/KcRirTDJKhnMHSe4gyL
	L/Sda1pdYyEicxpdY1ZcOWoteSmART/yQ62FVEnfqzCpobVZFpFMkw5BVJ+wqe7LcTCTnlZcfx9
	Keu9e+dAFOCE4XZmegVzizSMP/UzSjvJ+zEXOtV5JWhsNDNRwijtynVfo8QWkGBPP8PDYafr6Cl
	EBacpaD2krBChYhBaCQ/3NK9WfiqwyCoPBXxzIK3yLMOncKC/QDTFeLJq4s4LeQIBppUSOIxzsk
	jZEV
X-Received: by 2002:a05:7022:3f0d:b0:1b5:58d:fd9b with SMTP id a92af1059eb24-1b5568f03b6mr35766331c88.31.1796056324931;
        Mon, 30 Nov 2026 08:32:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 08/15] relayd: Update to latest tip on master
Date: Mon, 30 Nov 2026 08:31:44 -0800
Message-ID: <20261130163151.1629071-9-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133548
Content-Type: text/plain; charset="utf-8"

Move SRCREV from f646ba404893 (2023-01-21) to 708a76faa7a1 (2025-10-04), 1 =
commits.

Requires CMake >=3D 3.10.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-networking/recipes-connectivity/relayd/relayd_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-networking/recipes-connectivity/relayd/relayd_git.bb b/me=
ta-networking/recipes-connectivity/relayd/relayd_git.bb
index fadc12ea4c..4dfb17a726 100644
--- a/meta-networking/recipes-connectivity/relayd/relayd_git.bb
+++ b/meta-networking/recipes-connectivity/relayd/relayd_git.bb
@@ -7,7 +7,7 @@ DEPENDS =3D "libubox"
=20
 SRC_URI =3D "git://git.openwrt.org/project/relayd.git;protocol=3Dhttps;bra=
nch=3Dmaster"
=20
-SRCREV =3D "f646ba40489371e69f624f2dee2fc4e19ceec00e"
+SRCREV =3D "708a76faa7a1f2f62af83303efea0eb760d99c62"
 PV =3D "0.0.1+git"
=20
 UPSTREAM_CHECK_COMMITS =3D "1"
