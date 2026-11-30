Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36341.1796056324556489742
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QnLRNX38;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b59dfe466bso3486115c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056324; x=1796661124; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B32nlW5hYVe5BIYh42jdHherkCCIDspxW1WD65vwLto=;
        b=QnLRNX38DK8e2pJzgcGNRRgoyRC4U73QOk6QQn5JBnVSeBX88LkPyYW+w8d5HJ8N2V
         scY6/ifx9dUOo4832njWnrqY3bsT3EysX0OzpdLo1y1e70+k3skVBR6uNHsiL3nUVJDS
         HoK24pMWXj1kIzpDb1fbBQQ5H2KrkjNOBaf8+uTACpykzL6jdx82bpujIMUE1voPZSFG
         Ak3bzooS+pOZ5TlsVBO3CIomJiQzvFx9fECgxqhzlq6nxlEC5cIW1ClUv4gbac2TEVxU
         uDxZ1SjTcmwUCOYFBQaSFcYGIt624xaKCDViQ3dcOm6+icps/Q06jWZZYOtK9RlL/ucr
         LSQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056324; x=1796661124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B32nlW5hYVe5BIYh42jdHherkCCIDspxW1WD65vwLto=;
        b=cguuZ2YrcfK+zML9LBZRKr7GoX42m7MPMt+xAboQ8MOa3ITO5fmN7AsyylIVOTZPKN
         9tFWBF/X+RFM+zmHEu2+yWlPG0nO/fyfj4Qv7/WLsxgiGZMVVybT3+/K7z0HwizCDXCR
         Uw3bQ4XY0JIxu3WkpTHlIrlFrzkRswj+jRG1AbJCd7nhu/h+Glmv4aJzOmYdO5f4kTAO
         zdAE2GcB2UtHobXbotwnb5Z400UQ/2DyLTyF70W9DbgdxlG87Sdr4rU+aEhEPRybRixB
         4/dCdxypc1uQZXmlRM8P1CR8BT2tG8MqDLcedqXr35qlE8NtXNKMXTEZhaIJaCebc7gJ
         pZFg==
X-Gm-Message-State: APuU4Z88aYqOiEzzUSAJ6DE5c9OE4POMRoryzJFSdKA09UpxzP0NTX8N
	xr2rhC66yrBWy996CneD1CU0b80vBU9cYMpNugNJmml4kWspWAwx/ue8P5iudxZq
X-Gm-Gg: AZFdTZdns6/G1ZLUQkjJXkm6iAlXjfNqLp+KiaqgZ7zP15Kxa7ymgNw1fWriaZIDerl
	Y6A5UCThu1cIHdrp7rKHet1b84RMOtPQH0kfDQVzkVo6EUJjCpxFqlSREojg3DhTdqP5fEbTICB
	avAoahXgD4BmaDWxjjQ8hj++A3TBokjxp4zKrJQVVbpQGUFIUq7EyW9XzqtRyq4GhkzZuKy1sVM
	beXMwN6hAQiV3lcna0re24ldANYBN5wkJoinSQ2dQHzBys9fgyivHArzBMRdvSzn7DcFkj/C13/
	0qGzW1GfP2a/GGfgXSE5iS3AlpKFmBEWefzWk15wXh5LvIq+ey34SwwvZe+i99dHZ5FGXkBNAJG
	K/8UYzkNtRdR/zgg6q+AsLICuGzIHajCutOogZlJfl9B7cXaaP0agKIlHN5BqivyojfUXAxmo3I
	Gil9NvPRF58FxfvatzvGQ5N2VM2nqLXUgyNkaov8/moQgkwwELFB1mXY2yxJcF91s/0zczFwFWu
	aByP621SN2r4MNzfHy5AtImWgNROKjYnhReqxXNtlQXtWy83BzBf0Njd8fS+A/Xrql6+ZXRXPcR
	XZr8RGklGRBV9Iku4oE3v70sLZK8kLeQM+h/NpXcv0dDiNsJ/z6r6jQ/Bq95vCksmxj8Pm7djFb
	fh3ABjZgwksC2gc9BwiOVMxTp8TdnrxmqPeVC+0cmcCxQxl1VNLd4P7Wj6hWx5tmlx8C4Q+g5hL
	RDM3JkwzR0t3yREzHklEpyUJzzmWhX1rI0UokiGTAJnq+A8sTYw65hVwF+fz0Hl64lWYyQH79O/
	Z3bviLRqI16dgypaqJ0XcqzsCN+xwgzuvI1NWrk+kRx8nmojCd8IISy87VLubrTBgP++AdPoXIH
	V/0q
X-Received: by 2002:a05:701a:844d:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b58f8457f2mr15602940c88.21.1796056323790;
        Mon, 30 Nov 2026 08:32:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm79143312c88.12.2026.11.30.08.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:03 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 07/15] xl2tpd: upgrade 1.3.20 -> 1.3.21
Date: Mon, 30 Nov 2026 08:31:43 -0800
Message-ID: <20261130163151.1629071-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
References: <20261130163151.1629071-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133547
Content-Type: text/plain; charset="utf-8"

Security and robustness fixes:
- Fix a potential heap overflow in control_handle_lac_outgoing_call, an
  unbounded strcpy and an IP range scan in file.c, and validate the header
  length in network_thread().
- Fix a use-after-free in child_handler and several NULL dereferences.
- Accept the SCCRQ of a restarted peer over its stale tunnel.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../xl2tpd/{xl2tpd_1.3.20.bb =3D> xl2tpd_1.3.21.bb}               | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-protocols/xl2tpd/{xl2tpd_1.3.20.bb =3D> xl2=
tpd_1.3.21.bb} (96%)

diff --git a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb b/me=
ta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
similarity index 96%
rename from meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
rename to meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
index 20e658ca1f..d4a337923a 100644
--- a/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.20.bb
+++ b/meta-networking/recipes-protocols/xl2tpd/xl2tpd_1.3.21.bb
@@ -9,7 +9,7 @@ LICENSE =3D "GPL-2.0-only"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Db234ee4d69f5fce4486a80fdaf4a426=
3"
=20
 SRC_URI =3D "git://github.com/xelerance/xl2tpd.git;branch=3Dmaster;protoco=
l=3Dhttps;tag=3Dv${PV}"
-SRCREV =3D "07b3063e2b6870fad16366bc8d7c52a6f2a4292f"
+SRCREV =3D "47ffe1fc02e63e0db356f829539f8391555636f7"
=20
 UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+\.\d+\.\d+)$"
=20
