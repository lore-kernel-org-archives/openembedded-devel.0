Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34420.1798721609273965739
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=px8mUAGd;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so9566105eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721609; x=1799326409; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dTSeVhjd//ghJcIfz/kxwoCvVpmoO+3ecWXiBW+oD/Q=;
        b=px8mUAGdB6jstqzeaOTMIuAITg1K5kQEyy5T43TDGa0klMOtdV84DU+cg+G9VWH98a
         C2sGHwiKll2D5ZnJpXZ/6Mlir8uxN+cnWh8OrgfEnfFaqhk4Yim3tysAXPgYkBFZRDlL
         2vO04kZGG4PH7RrNDpib3HoBX5vj2b8he061u4oL8vcY3q+yXBNUmFCT11q7CRCsnr3N
         YcVBSgy5flBrjqLyRNWSA+MYRzDvpJYUogjydQ+F9bOFE7USG3c24vl7KdvXkacRxRKO
         37+cGDkr0Xbu1mUUSCIM+VtR+6n0gZGwC7XjnxMRtKCNKGncb0Kbhdzo8//YraWEFMZF
         JKIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721609; x=1799326409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dTSeVhjd//ghJcIfz/kxwoCvVpmoO+3ecWXiBW+oD/Q=;
        b=bOu4qZHnBfO98Y4Z5soNjxRh85Qb/ihteRThTkSXNa7RoJWAXiazS8f3zjO4zq7VMQ
         KwhexXVpNgPWf//clpba3AEYIwr77vbyjSpAfK9Ei9WZCaFwo/N5tm+3c8fFWEcp/4Bw
         r955XnqqaiWaUorJhWyAKaINtA8MbdydMBJcEdZbDl2h1vKAiwV8enNTfXLl/asn9g5U
         RoS/y7VyZRJskJhMdV5C7uXdm5su9Hm5PTOdTSZB0lhBleKVP4ix/S7ggSSVhdngMOg3
         KL2cJkRUx1MvLmhnZH78hMTVAYZ6hEmuefPBJ43ea4zdHH5c7+lckmlFzZCFE/Qw0XEc
         mYxQ==
X-Gm-Message-State: AB4q+uH+aMifkqzAGMA9cAevbo2xnZZiLCdlmF2G3GauHyAd1Ukytbgs
	bWd+SYTcUcDIfToQ7D9hYz+fQEfBqBJwAB970UvutdGIMFa3f2n7Gf6K3d49iAh7oK8=
X-Gm-Gg: AZFdTZdjDKgv6CQdhIjhoRf4QYfuyUVfccmb/x25fDyF/f1Dyz2AcsQrCyccTlXv1w2
	mWLiF7T6h3yTPFJbh1wUT4e8hpOMjSaEZ9IrI5bbjaWiN0caGGtWM+dN7Lq1QfMlbs0lqsDj/dN
	Ok1kYQku4uIAn+EEMLlFEWIuOE3y0O28uLwz9tsj+y50WgUylyeVom5TxXSwGRzvOVCp0b0PDSW
	MN9O71Rpa6pkhXuHsFdmoX4Zhrbi4W10WHlqhFI3hUy3ZS19wVBMfop8UwiG8+gdZIIppYzG+l4
	5cG1WaY7x7DHztSucCrdALZ2Ba/d+srVOtmX4wfpNDfjbq/wkmoVvmd8BtC6jf13BA/vZERXnli
	LSGjdZjj6EWky0Jo0Qz6LdDzJ1Xzy0WELnmZmqM1zSqtLfxN32jPF1FT1ulmNlTt4+MomAGsJQF
	FzI4dLhMdv50nCc9heHUW0JcL8474ESNT8bdrOYAIteiJvCfW8V0ySgk5OSiDh8HjJ2gIwPl/VP
	cbo/hSEtZX8ZZ+59QhA/ScBGyIDCITOmiFfxavbEbYvq1WM2keYEDk1Go0K1R7qe3ZxMjQ/s3Lw
	5GJg27UViOLJ1yHd3LEHmoOPaUAezDoDuuYuATiE6k8LqfpUKAXTlhlAw8s6bR8XGS/D5GLs8jW
	iGHNSl5nOkV2hmwOfKEehdsToVoi+dTbKlO6+KcTi4oHJftjbeNL/+EPliZiyao5/YGaEDRyc6W
	YLBfADDXPS+PU3lHIApbfvWBTO8EaSJMwvLI+ZnV8CVh4OQ41oEv1jLezqQNmlf3VUgKFXmWOWx
	JD03/WHE4Affx+5LrbCOfGZcYmYxT9FBHP2Tmc9OTX2l1W++ViOAcuEMJo34cVWx8cetvU8fhI9
	n8em0/RiBc1bzQa1blBP1ydhCA==
X-Received: by 2002:a05:7300:7244:b0:389:9758:295f with SMTP id 5a478bee46e88-38b27967f12mr41834475eec.29.1798721608601;
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm52376129eec.10.2026.12.31.04.53.27
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:28 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 03/11] fastfetch: Upgrade 2.73.1 -> 2.74.0
Date: Thu, 31 Dec 2026 04:53:16 -0800
Message-ID: <20261231125324.167838-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
References: <20261231125324.167838-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135212
Content-Type: text/plain; charset="utf-8"

Notable changes:

- The JSON result of the LocalIp module has arrays of objects for ipv4
  and ipv6, instead of strings joined with commas.
- The useVulkan option of the Codec module is replaced by "api".
- The Wallpaper module reports one entry per monitor if they differ.
- Fixes reading past the end of utmp fields, terminal control characters
  from weather and public IP servers being printed, a hang on stalled
  connections, and building with kernel headers older than 6.3.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fastfetch/{fastfetch_2.73.1.bb => fastfetch_2.74.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/fastfetch/{fastfetch_2.73.1.bb => fastfetch_2.74.0.bb} (98%)

diff --git a/meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb b/meta-oe/recipes-support/fastfetch/fastfetch_2.74.0.bb
similarity index 98%
rename from meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb
rename to meta-oe/recipes-support/fastfetch/fastfetch_2.74.0.bb
index 4331d8b5c3..4d2df61499 100644
--- a/meta-oe/recipes-support/fastfetch/fastfetch_2.73.1.bb
+++ b/meta-oe/recipes-support/fastfetch/fastfetch_2.74.0.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2090e7d93df7ad5a3d41f6fb4226ac76"
 DEPENDS = "yyjson"
 
 SRC_URI = "git://github.com/fastfetch-cli/fastfetch.git;protocol=https;branch=master;tag=${PV}"
-SRCREV = "ec3902f5083caeb3caf8484c7759f76d9cf256ad"
+SRCREV = "870cc8e7d337495037994b16e1e39f109ca1bd30"
 
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
