Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1962.1796453671047376897
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 22:54:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TNmVv/qn;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so3976973eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 22:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453670; x=1797058470; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ygcNcXW+SHWkXTz5tUlD7UE+k90lbBUj0+7zjFSZKkw=;
        b=TNmVv/qnZJlg/KBzj6LKozT6zGR0MKM/722ICoMPunkSWpJYnf8EyLk/5KGZK46VZL
         JHosLVz4hQQ/xCvQZo6XwEu7tsUt4LT2bUb1Zq27duVrksAc0VcbgW34E8HGsm22Dx80
         xZoyZWihMFmed6K6kNb4mFL4Bi2ZQ2q6Msszqb3465PLWeyxwQ5Xz2Ltr3YGrZvcwjSI
         XgukOqrvkDsh3X3lITraGPmDDe6JNQ3Voss54Xg3Uw8gP66O/KHYh7TYDYG3bmP+JYg2
         0objCu62dnNGPdCBcoXlQ7whZFbMJXh509voq9AkOEKf72sdi5DL5nFZcB04tKGGfhyM
         a4gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453670; x=1797058470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygcNcXW+SHWkXTz5tUlD7UE+k90lbBUj0+7zjFSZKkw=;
        b=RfFf0RmwRTptR79udJ1w74RNec4lKxbtbJkqwLuUMEKBHPZ43qINP++/vFbWtxOqHk
         MXsb4YLSU+gyPNwMcv58pfTszUu0m6ibmZBk6lXgHKuui3wXbXqOKa6oKpF80WZJ7/1l
         DRnyoBop2T3FwnOdbvWUaRYCi+8UvismADJF/ERVGJd2/I/by/YqnkXntrB1Vv+3cDgC
         mVE1woHHzj1e5DsXajBQs2AGZnxMw7gh5Pt4VMFK5nR97GuHxNIyqpNJUs8KuR08INZP
         NoTfjQmzYQguyrYpzhawPKy0VHhExn/P6ALfAA481veWcVLxXwPHCB1NRALb25WrVjwq
         20LQ==
X-Gm-Message-State: AB4q+uGBUuAnWBn4hV1JFTpzoJp07Rg8AK3qAThuK9ZkiaMGkvdQqv5D
	XzBH+K41S7/7AhiNn04dopuahqu8q2ltPRPJ8nbvsazGHyQ6o5DTDbv+RV2KyWTYYIs=
X-Gm-Gg: AZFdTZfXMSmx2P1WHldXQlsDUK0z81brvwhffVgIahhXHb237P8RaU6V7HxvDbqV/wQ
	as61/UMe+Aj2obk3KNMxvQsX8P4FqUJMR6mFxemS4bxE21Lwcorwbv1z/UM9IbXyFnz0HUe16Fr
	Ex6kZBM2Hwx2eyehN8cLQ7uP6HLofUweSolAD1/3j8pXRaSFXAOfZkM72E4/jZHLQnYu3FBo/79
	xcnLDoIDLEVG9rlBmpBs4HO/8AVRUhhmGvlaKNEBZx3ggu6CMmzWpmG/FZQ4WC1iI8y/KAWH1LA
	MYVcGD+IneQ0uLmMOizI5dQPVoG+9caiwrsTkG4uR0C3sukYqswfzroH4wZ89anv61QY5Y73NlJ
	qXDEDg93pXT+lxFRfXC8MeoNAPX2BKVpO3Xk9QC/4HQBUOmn2Erd81HuJ2dJarf30EQ57YkEpTf
	WHkGWBfASltdvB/4lgDaZxPEKcVJiEyue50hA2+MtlgF2i9zx9yWs0BQALBVKPTNxI6HQYOMnDQ
	bBZECLxc+yVNpO60OuGKf6upCDQba1rmzgKMH1bx9lH1WCZTCHLAm9UfS5ncqhUCD8012wEkSlR
	mpy2tkV9O9FIARqVs/OE0Y/fLF2cEF9d2/1+oM40801uOJ2dIkXr2cnIIEC1nBvTr0iDdRouqad
	Avx6hx2CmK5//Qh37JX9A078Lt8O4i8O1pnlcgm9SkMQKaBEhNdQ8crbfhFZ9sk53ARgy+tCEnb
	gM41kZ24Q/8+5SfNCrb3YNY+MlDgfmryyF7w1lWcIyt9TtMdkeDQ9BpeBoSZYDvVLajmDAbt2Xq
	OIETYejYGMGJA8YlBYBDQOJCZE9eBjo/0RaFq7M+cllH3s4klb0qIzPYLO9iE8UzLnbapQ2pA5l
	gRcu
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id 5a478bee46e88-3875be70b80mr2238058eec.12.1796453670385;
        Fri, 04 Dec 2026 22:54:30 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm24138278eec.18.2026.12.04.22.54.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:54:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH] libdex: Upgrade 1.2.0 -> 1.2.1
Date: Fri,  4 Dec 2026 22:54:28 -0800
Message-ID: <20261205065428.1022786-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 06:54:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134103
Content-Type: text/plain; charset="utf-8"

Bug-fix release: fixes io_uring read/write error reporting and
resubmission of pending io_uring requests, task group cancellation not
reaching every child, dex_future_all() reporting success after an earlier
rejection, and several lifetime bugs in channels, coroutines and block
callbacks that could free data while still in use.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-gnome/libdex/{libdex_1.2.0.bb => libdex_1.2.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-gnome/recipes-gnome/libdex/{libdex_1.2.0.bb => libdex_1.2.1.bb} (86%)

diff --git a/meta-gnome/recipes-gnome/libdex/libdex_1.2.0.bb b/meta-gnome/recipes-gnome/libdex/libdex_1.2.1.bb
similarity index 86%
rename from meta-gnome/recipes-gnome/libdex/libdex_1.2.0.bb
rename to meta-gnome/recipes-gnome/libdex/libdex_1.2.1.bb
index a7f45448ad..e6660e2e76 100644
--- a/meta-gnome/recipes-gnome/libdex/libdex_1.2.0.bb
+++ b/meta-gnome/recipes-gnome/libdex/libdex_1.2.1.bb
@@ -11,7 +11,7 @@ DEPENDS:append:libc-musl = " libucontext"
 
 LDFLAGS:append:libc-musl = " -lucontext"
 
-SRC_URI[archive.sha256sum] = "69f5b244c21f6402831c3ab8af85a01772f72fb118677388436f12f32bfb06d9"
+SRC_URI[archive.sha256sum] = "04097471d43fa726de39174f550a4a05470c5b063403a84a6fb43238986cba6f"
 
 PACKAGECONFIG ?= ""
 PACKAGECONFIG[pygobject] = "-Dpygobject=true,-Dpygobject=false,,python3-pygobject"
