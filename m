Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4805.1798097495483523656
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0QEox0US;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3498099c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097495; x=1798702295; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eLnFoQt/5MCsCm1FE1t5AD0G22eQCmfENCJVXJyJVH4=;
        b=0QEox0US0jYWU5mxtw39+7KLAtGJ+u9YfJGDiBToMvIPCcj9NCt/qjQB4lBSexHqkm
         RCYHw98u8Qd4rVwwYGgw+mnD5cID3D4UFeiwdMiLbSgcErIyljWKFzc3kO4NPYGHzyb8
         iIMzLDiGAA9DI8ZVMzj5NohhJsFr7qw9RDvGLqc06OJFPxmmBLxQ95XszhdXivMvWhcL
         /G9wkzdYCJyzXtVS6h5qPNDz4826X1tzcNOxHI0LReVxoZXd8dmQMarwO2k3RZXmVtrC
         Jy/V2bhFVpDERFZhoMyt9AblWG53mDHh/2vG9Rez/xO/wBwRsZ+qCdIoCeHDXnRmCU4b
         AuEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097495; x=1798702295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eLnFoQt/5MCsCm1FE1t5AD0G22eQCmfENCJVXJyJVH4=;
        b=ER20zy7HHVbHLt3YOO7fCOsl7DtEkrFH1KjgkgHgd0MVFxCSnSklUBH/LG9QFY+ajj
         ABBrdLdBWNcXK65JW3c8LzMISdYhHYQC7RIDVJfg9l8eb98v8jsb2+ZGE2Ca2Rv3alYS
         nmhoXp95pguJbOe9gCp1Y0vQnB+kkU6dkLpUypd+VDwdszqHvBO9Mqt21+X8cNrC2Rq8
         0ZFfsveWxB/fUZZyt4djBC3X15zUYI7RVzWNcSCg/SZPlVgL2IQbbQktYWm0WErIiEwH
         p/eOXGKepeyovFmHTq2GlmNNHladF7vkg0CkE6lXNbTkeVqrSCr3/CH8AL+jBGcuYK5J
         RcoQ==
X-Gm-Message-State: AB4q+uHZdSs9FpEPb/E7XtwZ6nfhuhyl7gVXU6GNOyk4ijIc3JCUbJxI
	3s8wQxnjnmv1iJNiG7UR23F/D5Eo/yAN3fyO2SFTiOHqqAg7RNrxN5lRPyPEiaTSX/KePkup
X-Gm-Gg: AZFdTZeUfwRgWWKPSZ/aC6cBCFHWwvT8QATzuzQt4RRZqTmZLITyxBF0hH4GT7jAoT7
	LpX2KCSTawTv42eMtIMdLlS+iqBBH1DhaXBkIsVie61M2Vg8uDcd+0QJNyWBPzVWht7EWomtfEK
	Ez6yoJOZXGxFfyLWs2pWzoON7LbobGcdUPyJ6b5AsOsXyBE3ZEyi2/TBD8T6v6tMBm0qdqja19H
	uEpERlmS0nYHJ4BGnsrhhWjeSspactq2aw+w3v4inUCWPj27q4T19rds/+BmsJhsi/uNrllHGr4
	GIjHMaDoQoZq5lFQMt30dRZ/avq6EyJGbCMfpjhToVxekChrKcgxNgP0oxoHG/ymFFu4GY6jKtK
	TPJju+DiQ11z7y0yVM9JJZKOaKb0T36uO+Z7YamS708GBpffrswbNhfDn+C3Q33eky9eSm81siv
	1WikInJfAgpAgd49mOkJJ8/WIdglv/+wjizpyjXKvla92LBq+PmHWeFSRqgV/k523mMH7KhFKzD
	dHO1aDC47m+QgCRVN0KdCpWPzubM//82mnt4pq9AbGyCHqKzCtDz6IiroaPExoTVr6YU91xjJ/q
	6Sd2DoCdPL7xiOdv5KrXgQCNHRsIr1f8TkUJvw7JaqPV2Vh0dUF8yCegcqKYQUxjxA4ffeUGc3m
	pR4EwcgwOCk26GF5clVs0XexSJtRAsRYxr+a6dwe1ZRnNmGaVUZe0pv+sLUS8ija5wJn3gfqM0o
	iYXgLmJN4CpibNZR6qFIU0XmyRju3KclafRuyGI7bYVc9xS8RtHrhBIhdNj8iiJQOcDUp3+yiqF
	bNfVBS97vpLgBHT/lWsYPgKUmhY0JwDtV1vZIAPiHI6YBhuXkRoNDdMjcOPj6MlflCvMs6bv2Rj
	7TS9a1tbmMuxUU/X58nZePotAA==
X-Received: by 2002:a05:701a:cbde:20b0:15b:7f7a:730d with SMTP id a92af1059eb24-1c9ba3536f1mr6771576c88.28.1798097494769;
        Wed, 23 Dec 2026 23:31:34 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm47076871c88.14.2026.12.23.23.31.32
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:34 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 4/4] tayga: Upgrade 0.9.6 -> 0.9.7
Date: Wed, 23 Dec 2026 23:31:22 -0800
Message-ID: <20261224073122.706847-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706847-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135000
Content-Type: text/plain; charset="utf-8"

- new options tun-up, tun-ip and tun-route to configure the tun device,
  workers for multi-queue support, and map-file for map entries that are
  reloaded on SIGHUP
- behaviour changes: SIGHUP no longer makes tayga exit, the systemd
  service uses /var/lib/tayga-<instance> as state directory, and a
  persistent tun device created by an older version must be recreated
- fix a buffer overflow in the tun-ip setup and several checksum,
  fragment and ICMP error translation bugs

Anchor UPSTREAM_CHECK_GITTAGREGEX to skip the beta tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tayga/{tayga_0.9.6.bb => tayga_0.9.7.bb}                  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-networking/recipes-connectivity/tayga/{tayga_0.9.6.bb => tayga_0.9.7.bb} (89%)

diff --git a/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb b/meta-networking/recipes-connectivity/tayga/tayga_0.9.7.bb
similarity index 89%
rename from meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb
rename to meta-networking/recipes-connectivity/tayga/tayga_0.9.7.bb
index e878a95905..5a1f47380d 100644
--- a/meta-networking/recipes-connectivity/tayga/tayga_0.9.6.bb
+++ b/meta-networking/recipes-connectivity/tayga/tayga_0.9.7.bb
@@ -2,9 +2,9 @@ LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
 SRC_URI = "git://github.com/apalrd/tayga.git;branch=main;protocol=https;tag=${PV}"
-SRCREV = "7f00122b75d808f696df0efe481a8c8919ba9bd7"
+SRCREV = "64d331fab3830d80fd4e55d73d85b69ebd1c2c38"
 
-UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 SYSTEMD_PACKAGES = "${PN}"
 SYSTEMD_SERVICE:${PN} = "tayga@.service"
