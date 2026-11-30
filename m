Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28547.1796028435054488320
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:47:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KyMfWcW2;
 spf=pass (domain: gmail.com, ip: 209.85.210.182, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a05b210703so4714974b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028434; x=1796633234; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cx6th5B0rR9RIpys66oGwQXRC0dIgLtvkDf6d5LeM8w=;
        b=KyMfWcW2uiuPsgZpIM/vJgcmkaLJyNq7EX/k9AYkoXYJ4qowEmS7Yidk/qjneTP8aE
         L3XH5wMnIX9zAmoqgCIBEowRBHT2O3q2nkdACKEFy1P3+BBGJQkirRROAunuLddahuph
         5EP1it4aeZziaQN8QYQV0nrcIKpZOTwpzyIcl/MpRPnL7qKvexRAw9KwLVR/c+7ns+kG
         +2BKOOEt4/WnHt6itO7pFr/9Xb+tzuWGPX44HapsPVhJz1FIUim8FuJ5H8JQAShaAIxM
         /GONMqD6gXHEVxqylnG65gHQ7idC3cO6M0AAAinlMvCN94gfqe70RL/wvPpWs2YuTa/S
         B7vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028434; x=1796633234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cx6th5B0rR9RIpys66oGwQXRC0dIgLtvkDf6d5LeM8w=;
        b=OnwxLCeXU9vqu8C/6VlanSNn5FxlqE8+rPDN4HoKRIIJlR0rt2KcjmdxfXxMnzlir8
         7cnPfz6I8KuVMoegg8aT831S9rZ/Eurt+ajUXfnE+L/p/hqXi9KdQMzqIUW9oleDF8x6
         XTv8mih5yrk9K1MLxRIHRoBVGFJvfX6jMQXI/WU/XjLnNfumjzzwD2wMZfgqUf9xPidP
         v0C+3+RQuiggMOE5Q1T41yhqjsHvoe38in86OtDTKSmyeknPAq/KVu9uQJG9OWa4Szov
         7nvVDomISDM3VwwJgXZo3AAw2W+H3kXonBdvxBc1hlwSd1gzlb2LkiisSeWlxVZZ6LCy
         gzYA==
X-Gm-Message-State: APuU4Z9SNopyjrxWjKb6N3lkKRR8SO1f8UnIKXdc4iSC76aGXpxqVsHa
	XOoLF1I+lVTS9LDROTOer+pcgwReOmOnKK+15bRkZgPyFpSSMdaFk4Jn+SebtCee
X-Gm-Gg: AZFdTZej3m9iCDLumt0i/o1BPnL3U0P7J2Iey4rfhKgzklgHthPDXfISHwoaSpmQSN1
	xqFXzxwiZaKOT2v4VWXuweSsl7EEPhZpyDwz75NIkNuq8dP6mCJAPz+q4g1A0b4QnE5gCY72REi
	N9CXKXg9gmEAV7P4DH+liYxrtKKYAtev1kRMxp6iQ41djU4k9xZunLiXpexHKL4z7b9QRSKxtdt
	yZDoRRv/e9/avcN8UQNpRoeiL4/oA1iLKL33H86i2Ya1U0Vk21d6Fno3GV9qpKW5kh2gIdf63NG
	kJoc3sHCZOrD9ssPuh9FLK92q7cNmj/q2tPVzeIJMHzpNPqV9Jw+/hLbheTZZUhS4/uGg+5apgP
	T2XsHmGDb9nnRX01SCLdRO4dxmboznylL8p+BrxMZkjw5I/NW7gVATY7+Yz3ap+XENJ4zvpVwZL
	GydV/k1+/XOJqXqptSCcJuvycLcTY3gPGqWSI/9zfIEO4erZFwLBbR2OoaPiFPDNufDruzreeik
	nrvWIc2MmaRkWsl6hdte+89dRkONLKwl3RPkaZaykpftyBg1xqgqmZKHH28IwkfgojwjJqnVC2J
	yGme6MHB4FkkxZ8RCXj6SjmCJEuZnpc8zyk7nkdhuN6ShLjxEzFHNeRKbuqVQiXBiriYnHwdMsq
	Y/P/jVLVpsPP3OyekCU2f/ayWA1lFc474s389ZiUjBGWBs22EnlQwq1f8Xs00LnjoOQUpwmST7x
	41shNmwWP4MqqedKfnWtuelRt1JSdpKRz47w++AAHSCBpDwL3AY6brW8vI/ZGvFrMKA3VqXheH2
	i3UgR5oQCVOz7T9wF7a5t+cxepVlAjhcDmPEOq/JpYBhDg8eXtd2RTHINejxIN14TnF81q7L1//
	OmUWD7PjUWPqII0UCjIq4wqnOw==
X-Received: by 2002:a05:6a00:4c8d:b0:89f:6989:cb9d with SMTP id d2e1a72fcca58-8c87ca503b8mr29755643b3a.35.1796028434352;
        Mon, 30 Nov 2026 00:47:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:47:13 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 28/72] idevicerestore: Update to latest tip on master
Date: Mon, 30 Nov 2026 00:45:59 -0800
Message-ID: <20261130084643.1500716-29-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133465
Content-Type: text/plain; charset="utf-8"

Move SRCREV from a0cec3b34fb1 (2025-09-14) to ed14f0693d80 (2026-11-27), 41=
 commits.

Adds support for newer devices' firmware (YonkersIR1/IR2, iPhone Duo
restore), a multi-row progress display, a selectable post-restore
action, retries of the reverse proxy after re-enumeration, and fixes
realloc() failure handling, a use-after-free on the ipsw zip and mutex
release on errors.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb b=
/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
index ee04f7938f..510e8e9ea2 100644
--- a/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
+++ b/meta-oe/recipes-support/idevicerestore/idevicerestore_git.bb
@@ -10,7 +10,7 @@ DEPENDS =3D "libirecovery libimobiledevice libzip curl li=
bimobiledevice-glue opens
=20
 PV =3D "1.0.1+git"
=20
-SRCREV =3D "a0cec3b34fb112168aaae9fbb024e15302563b34"
+SRCREV =3D "ed14f0693d80947f539c2a7597999fb90ee1dcf9"
 SRC_URI =3D "git://github.com/libimobiledevice/idevicerestore;protocol=3Dh=
ttps;branch=3Dmaster"
=20
 # PV tracks master, which is ahead of the only release tag (1.0.0), so a
