Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49706.1797142135560533291
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vz4bJewo;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4868328c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142135; x=1797746935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygViuro4WzaXiNlaLOVr2uVegfWrb6T2jiGJ8xVqr9I=;
        b=vz4bJewoGQ4Pp7Mz367oXUQnNWpeH5k0eLolP2N54o/S9gBkflESxpmIn3bIBVcGUh
         njfzIZPx6c1/HKAvyKBcm6iEsn6KISQXM0GwvWFcHXgr4FwKY2OsGUHNNcwqMusVtVPp
         YH+DfvjKKKS9yurZeBfPyKpC8Fk8hQ95UbLeFAqEgmfOPpeHozcRqafh+DORSTghGTXb
         pUV6Lo8B5r4zwujw8+beTnqWQMbGsUi9yQqLlONTWpYst8qhKT74z0VTY8mE84FH/zcq
         zD6yPAOYV5kI+SJJPmYYVrSB2R6FeP+9qnTMndUMCDf5ENB5cB7uO6WI/M62Q/ItcxpE
         kwCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142135; x=1797746935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygViuro4WzaXiNlaLOVr2uVegfWrb6T2jiGJ8xVqr9I=;
        b=ivSvQWJcj2vbJYiCtjhFfFLhs+15/ek1E4MoEuoz/aARqEFZn4hMpO1xZMujYeKzex
         Ast3QBMD5LNk0TPLGF19F9SWOpHWiWY/WNda4tyTKK9R7ZFOT7ft4bTOmNPZoTDSB6L4
         I6ooSw/ctGzpby7gOKKnU3B5d8e99ykMYbtT2J2c7zli/1OVQyUf+WBwYF7BuYMjlaC9
         Ab8eoUbdpj8k4ptNk1Qdga+oGyqFK2riSV8uN5HH3VzxQ+rTy08sYw+t6TXP1h5H3KeP
         gRwe3EonHxFmGo55FJFQD4B19ToXOYiIJFuZhHak8QP+zbkdfzOgxQwGYrrCRYA+PyPf
         vPxQ==
X-Gm-Message-State: APuU4Z835j1bP+HhWjCATYoEdlJQXBG+3xxqVK9H0Bff3ez4MaSg7LR3
	hdjqKtRttAe0Ioc1lOFarPQQ+25G8p/iSTWZerRJys7N7l3j1xvY0Qc0p35WHQei5Hs=
X-Gm-Gg: AZFdTZczpYOtjZjmEbm9u4TsukPnjVVFUKPbSjrD8mzTumJwj7md9peCnmRUjrmA1x0
	Xoj4BijgtOvhnf5KCzU0aF2zs5nUe4S21uCTlBFArsDvmb7r5eOPiBrZHiI0crH0sD7d+8qWJy4
	0cqLfgiGX4pT+gsYA1WZK8k1KNp3+7hwGmVtBwjVziGaU+k5soviWAhECfNwrpVZTF8hER5u2wE
	ezQoIBTDW4bBj9cg7WOz9qCQ/3rw4MjQZKM5CSGAR4Y7kEq6LhiV6hsXU8apQe1qqq4oebPOLrL
	lNp6nAMFY/7T5AMoZVFRLNVmu9VubtUXn6OMvLJtRAQa6eNyYVTytoD3VrOzcW99fqypHFX45fF
	ve8CuMRC1ViQ0Fm+XP8c8PWueA9EGvQk50VehRnMIWMmfR/8cynPsgQ0Y7sHtD89tdmkV7UTGA8
	MqZUDb+VjeYYCIuQgLOK0+wyvn5qbfVTUQy6JvQTdvjaOnSJAjbNzjvi8wHeMtCLzmDZ/6o5VOe
	WjvaHQoLNCMR8xwYA3U8awrEQYauMrKbI6goh0l2iUHqIGZ6gukMgsuWmttFq3NSv80742RLaqu
	UE5fOUoBDKBTcoPHp4BOM0GM56x6036sfVJoUcpVNbeTll+A+s/1al+MdAmlPtZFdYf1QZAonXa
	zH+Z7E6Cy4BkJaV1eKnKWX10RTj0Ft9goTkad2YFamz2SV61t2Tsu9a2c0LB/3VRCWXbGpS8Dpe
	BmQIwHr52FbwJU6gSLz39zumSsw1935PZmtBMvrcwikaFwUGk//iKM7nckPrRJmRA1fLLbdXtvr
	fW85NQlY4HTi7Hm4j9H76RXGClt+nAfAXHnlkai86UCIqfvmB5JjheSX90/nytDX6gxDWdUFeEw
	zwtHhEde48JIG7gYImG1ezPYSw==
X-Received: by 2002:a05:701a:cc88:20b0:1b6:15cc:b7d5 with SMTP id a92af1059eb24-1b621b87599mr2743424c88.10.1797142134787;
        Sat, 12 Dec 2026 22:08:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62215cbbbsm11771084c88.12.2026.12.12.22.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH] tailscale: Upgrade 1.106.4 -> 1.106.5
Date: Sat, 12 Dec 2026 22:08:52 -0800
Message-ID: <20261213060852.1402993-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134395
Content-Type: text/plain; charset="utf-8"

Prefer post-quantum/P-384 HTTPS for control connections, report the
protocol of the last WireGuard session, allow a symlink at the Taildrop
receive root and keep Service VIPs in the stale address sweep. go.mod
and go.sum are unchanged, so the module and license lists stay as is.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../tailscale/{tailscale_1.106.4.bb => tailscale_1.106.5.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/tailscale/{tailscale_1.106.4.bb => tailscale_1.106.5.bb} (98%)

diff --git a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.4.bb b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb
similarity index 98%
rename from meta-networking/recipes-connectivity/tailscale/tailscale_1.106.4.bb
rename to meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb
index 9038c04796..693289592a 100644
--- a/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.4.bb
+++ b/meta-networking/recipes-connectivity/tailscale/tailscale_1.106.5.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/tailscale/tailscale.git;protocol=https;branch=releas
            file://default \
            file://tailscaled.init \
            "
-SRCREV = "495fc46e0376ace00c2c941cafd9d43a7be01e73"
+SRCREV = "9427c4b5d01e9f0374794cfa58dd3afd987f617a"
 # Stable releases have an even minor version, odd minors are unstable (-pre)
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+\.\d*[02468]\.\d+)$"
 SRCREV_SHORT = "${@d.getVar('SRCREV')[:8]}"
