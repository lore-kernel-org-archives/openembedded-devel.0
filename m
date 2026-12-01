Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20592.1796156361631519536
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:19:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zgt1tSmX;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386c71feeeaso9736051eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156361; x=1796761161; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hn8YdcIax76KHFTxRcAPawPLeXh8aStjDlcHk9ibM1I=;
        b=Zgt1tSmX1k7dBoYI1xCb9fxM0QIX1jqKhSWbWWCGogx4hKJm+ZSH3a6jPI8qEILJL6
         BuxSiEz8XGrK35X+sRA3XVJGS5y4BKUu2Aathg51Y9cCFFv4tvnT0W/pK0qd9Z/toTBv
         PSDcxu6A8mjbQEB8Dk0FdAJZQHxGKJ8WrMN/fAalW7iSTm4O3wjcCd14wlh9KxNxdM8P
         U4TmklalyPCj0QZzg//5VhL4JBt4RmfVcHWSpKTR1ycc6gO7xE5uZN5UDZ4wBVyIh58H
         fd4XjRAQ80G8aKHX6M6g0wtlmsPGa5Wi62fv28ZTAuk5qbHpUCuLCpj/FJRFKi/wCXTX
         u/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156361; x=1796761161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hn8YdcIax76KHFTxRcAPawPLeXh8aStjDlcHk9ibM1I=;
        b=XmryfKbd8r6r0oHOB1oV31iWjZZBfevcecKLGxhlo48k7vD5P5obkoYqXmFJREH64K
         RR7Qe5JJFiXDLUzLZg6fAIfbQe3G+gzLgKJkyGMP7N5RkCqR9vr6phCUWPxXmp+Y9u3+
         XkPMXUnxG4OZtm35ZTRxn/Q9sb8J5SxB3CeR5tS2tF0nrw1gJe4EDA1BmBvo37quLUNi
         UpDbmbKlFxPqmBZo9/z5wMmG+xQ0S/8U5sWreOJFeZJrlb0cDpESsCDokUqeLsRIacrq
         uSiALxvL823nDuubRtWC9TW26S5CjjM5D0fbObGyeo43UoaeUQdOdeHvUblwO3hJpUTc
         3cmQ==
X-Gm-Message-State: APuU4Z+nf+0I+765R+8pV84C+oEJEEWdpDvJgFEgkVEAZY2ka88XGvMf
	O3kXCX7Q+UV3efmY9BkvG9TEU2XBjmojzwgGZJFLwKsyJuDmChxhYq9Wf7qP9fKW
X-Gm-Gg: AZFdTZc3EfXxHfbUL65gICJ8PJnJhX9Is/1R1g8pCGx6LTDPfEVrZtyMK5YoQyMXXFu
	mmPMOgs+vm1cgJr2jaiUb7AhvhoqpqIoHDymKkJYiyGgFQjTo73M6t7OpQ4iLkb7n3Vqqie5/Lt
	WLiRjoy/LPk7DuBWavzQ2ef2YKvae2FZuZbZ7Uj1v8QfgfhxDGnj/RXMkxTb5CajrDc3IrWEroy
	ZJStDcpLQoUCLQvy8hC6O+RvY/Et8pRQR/awSVfGLd3f9IplypLNrYvETw57qfqWXVeSMOXIbyF
	Rpm+CutoDo9x98aTpZpOGLFfVsxInAqbV9rd3QzSvtponHp81s4D8sbL1v1LPDeVXjm+FZEyrZd
	K2gSBI/2mQNE3iCoo9feCkyUSo2gOtrl8FbqsSlRCdRbuT6d3DbAPXb7fTskXM3vgIhkAf7B8Fi
	5dUgrsEJ+3tWXPjBHwO4qXROhM9Vfd8cFJ9VYnFNAbzIKdbTB8GETs8yBXhBUNMXDEIyPoCYIYK
	dwAa0DPHz9lij3f/TxvjogGzLDAdwG1GdKsxUNgp26mw1RTFtLJWH5oVD/ymvWAD32bniWPDjUM
	VtT9iuRPWzG5MkcmPSq3dnThVSwdxQlpWqnR1cFSeTOScf4qOuRTN1KsUkwf3yFVtGwJNCM74XL
	HgW9830TzbdeerWRSwnhfsphtzRvXVHuYFuhplJx692mgaIlntdp9YX+UsBb1cb0GzjOPI8GyHT
	UzzRjsIDmKniiTjlmQnIc0jUehSZXf+OfqFQQX3NGd9/pKBjMWNuiK47/Ea5ml0qlmqiC/pxN6K
	DwIUjoWr71wF2AIRhIOi5xPq9rkpGykRongBfkTZVx5CERokNvLpos0hoiObXcwfvdd0fDJoTd3
	9sVG
X-Received: by 2002:a05:7300:bf11:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-3856fe59b16mr36964331eec.10.1796156360581;
        Tue, 01 Dec 2026 12:19:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm103932895eec.7.2026.12.01.12.19.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:19:20 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH] pcp: Mark the libvalkey parallel build patch as submitted
Date: Tue,  1 Dec 2026 12:19:18 -0800
Message-ID: <20261201201918.148752-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201084556.2108816-1-khem.raj@oss.qualcomm.com>
References: <20261201084556.2108816-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:19:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133763
Content-Type: text/plain; charset="utf-8"

Sent upstream as https://github.com/performancecopilot/pcp/pull/2816.
Use the subject of the upstream commit and sign off with the same
address as the From: line.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
Applies on top of "pcp: Fix parallel build race in vendored libvalkey".

 ...ild-Make-vendored-objects-depend-on-their-symlinke.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch b/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
index e12e4dd1c6..608d2cbc07 100644
--- a/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
+++ b/meta-oe/recipes-support/pcp/pcp/0001-build-Make-vendored-objects-depend-on-their-symlinke.patch
@@ -1,7 +1,7 @@
 From 80c93b77f2abba2fd63f04ee8902754d00cdfe39 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Mon, 30 Nov 2026 23:28:21 -0800
-Subject: [PATCH] build: Make vendored objects depend on their symlinked
+Subject: [PATCH] build: fix parallel make race for vendored libvalkey and inih
  sources
 
 libvalkey and libpcp_web symlink the vendored libvalkey and inih sources
@@ -18,8 +18,8 @@ make an object can be compiled before the headers are linked:
 
 Make $(OBJECTS) depend on the linked files instead.
 
-Upstream-Status: Pending
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
+Upstream-Status: Submitted [https://github.com/performancecopilot/pcp/pull/2816]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
 ---
  src/libpcp_web/src/GNUmakefile | 2 +-
  src/libvalkey/src/GNUmakefile  | 2 +-
