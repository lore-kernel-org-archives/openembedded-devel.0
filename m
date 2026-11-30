Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42641.1796073564759934344
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=WmGtY5lo;
 spf=pass (domain: gmail.com, ip: 209.85.210.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5058158b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073564; x=1796678364; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPuOAmLADM3ieGGy72v9hipR2alqT488JxuFeCYaYwU=;
        b=WmGtY5loKjI9ttNIhipNZyjGa1PKx7Tzxxzkr5vXxnMiUqr0d5g1ABGseuI4hJMc5y
         eO/m+bk0KO2FMLxwil10JQNONLDdLFiS0SgJy0Z9zGFf9UzscMjAPJ5ufc4LyFP4Mmc9
         mOgEGSwzIYuscUxetbNxKMIJAcPpYGnX6LtC011If8xDhW2MEeBBKfUJbWQVqvJbrwLm
         KoeaI8civx+nXG4c5yc4o0KxCdmvnFH8e26GIMnPMPF2MjGWCO+190/2ai2zUZ0sGoZj
         Fu50jDFiI3s0ZOADEgAxgqo/APDRf+AgqBrgCXoV/xBdurDhYFDHF50nJ2NICwBIPv7N
         V8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073564; x=1796678364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TPuOAmLADM3ieGGy72v9hipR2alqT488JxuFeCYaYwU=;
        b=Tst7lm4+xUl3w/UMjdFwpIN9OSqsxuhuHgCLdkgHdT9zz39bxAlgkgiACkjE928+Ln
         EMI0nML+Ts8kQEJyL6friDz45Ek2juKgOrGp2tufKLAMU0GFooQYv2DDEm/UsPHJvcMK
         /MS+/9FgQqbSeOI4yQ7sULJoVKUOGgyjEeq6E/c9d3Ev7vFCTRB5FgmreSt1L+BO19G6
         Wc7x7cJMghkIsLtk9DMw2+muakd3uqod1mUmnOrP3pj5rn26qAI30DHbZHe0R/BZF4yd
         Tf6Lz28XhWAhgTyfhGhrBBbR32E1kyEr2f9yNyGvX5xN/YOv9DL2Nlqr2lZwzSC58U8I
         OKYQ==
X-Gm-Message-State: APuU4Z+GRR7H6jSWxMlxMFj6n4qE5d68iJVND+Sa2/H6FRlXoSjpcoOk
	afGLL340Aa5jec/PriPBByqj+F/Mt0HFMEaoT8wBtQsrhS+EpSyTRRpVBHNxxkSW
X-Gm-Gg: AZFdTZeexVUq6USrSy12S32VokAppwpULeKmcONG5aDWmSG54f+SYWJjplBZjSzPN2d
	q2Sk1/rOB6F6qJQ0Zd8WzS6mBxBMQ+OikixImsvinmo7LQ5HlMQ7kwrzT0QmtT2+gdbsssZmWGp
	zQIXIhDQBeqhUqynbtOQLF3jtpXNaD72tokmzdQl6V3Mph1Cr0YmkB+1E3PxPcesiE5ip+v1gRn
	s3c0CQJlMrwIoWuAZKQaUYH0p2Lw/lo4rr3P1m+QeezjgjjjayNSy0FmUX6sWBMcmXuE+MeDGuT
	ScxndmViURBmNJALoQeOMny+oODvxVk7jvdD8huOozOLyqdg7cq/Z10v2wElr9vE9M2ZtekT7IZ
	6MvMjk+2QxGVwm3s5aTtLFMwI+Cpr7S5rw9VVGpPQ+bYnA4AbJluhqWkOPErx2DjEZ3TH1xYDg1
	Ypsj0gzAWgwtr0h7EP1qFPw8mRHii9Eo3O2ZMLkDzSJ4Xbvgpvwd0jJ8NlQAXbPdhaLjEmhX/Rh
	wP1Ct0IvBoqhvXGCXNwAa3BgTL6thlQNa2BBJTzuvYwzn6LizMYmhCo2VaIhHcMAeK++g43LdSN
	NNs61Y9vOnrrGRo7ezxnoLfSBAZfqJTX7/d7+54iYMKnO91Yirz/ewXNhnRzOVOwYogAMeGVr7L
	/UVedwl5tkM2kWIBDQ08mJcQte40XenMdcIU87ZjZwecocmgjktMpWXApAw2tGl/be4ggASEy6N
	A7hIAkHdeHQyY7kJFjlppr0GWE002VqlHxKiNifY/V9WmX06ExB57YgLqqEEz+hSm5/uPgUc3o9
	LmfOrxIGHyPnTiQoImscMm9H+QgN5lVn5tZEyr3rJEyOlwWgbYeYTDCq3pBn33iESEt47ORkK4z
	oyCb
X-Received: by 2002:a05:6a00:3d04:b0:8a0:adf:cc11 with SMTP id d2e1a72fcca58-8c7de586f85mr25621294b3a.41.1796073564007;
        Mon, 30 Nov 2026 13:19:24 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18304563b3a.3.2026.11.30.13.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 3/9] ctags: upgrade 6.2.20261122.0 -> 6.2.20261129.0
Date: Mon, 30 Nov 2026 13:19:10 -0800
Message-ID: <20261130211916.1887290-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
References: <20261130211916.1887290-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133600
Content-Type: text/plain; charset="utf-8"

The C preprocessor parser handles the C23 #embed directive: embedded
files get reference tags of a new datafile kind for C, C++ and CUDA.
The Vera parser extracts header files.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ctags/{ctags_6.2.20261122.0.bb => ctags_6.2.20261129.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261122.0.bb => ctags_6.2.20261129.0.bb} (96%)

diff --git a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261122.0.bb b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb
similarity index 96%
rename from meta-oe/recipes-devtools/ctags/ctags_6.2.20261122.0.bb
rename to meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb
index 53faec448c..6ad6cf9dfc 100644
--- a/meta-oe/recipes-devtools/ctags/ctags_6.2.20261122.0.bb
+++ b/meta-oe/recipes-devtools/ctags/ctags_6.2.20261129.0.bb
@@ -14,7 +14,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=0636e73ff0215e8d672dc4c32c317bb3"
 
 inherit autotools-brokensep pkgconfig manpages
 
-SRCREV = "c456899837b24e777777b37064e463bfe185ce1b"
+SRCREV = "cebc2f6adda1d51f085d03e53a4e837e872e68c4"
 SRC_URI = "git://github.com/universal-ctags/ctags;branch=master;protocol=https;tag=p${PV}"
 
 
