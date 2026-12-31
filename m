Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26843.1798678716810870407
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C0tfNseQ;
 spf=pass (domain: gmail.com, ip: 209.85.216.46, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so4786082a91.3
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678716; x=1799283516; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nBedED3hzc3Zra1NLo6paELc19DfAI7S7rgMwf2Ik4U=;
        b=C0tfNseQtUAVX19Rs0EFYt7K7axinwSkHBTOycXf1WyY2ck1pYatJfCS21/EWUd3+6
         p7mJ1CVoYYjhXNG7K1HoehOZi403D6L88jQ+p7EMz0YyIuz3Zysgnl4TZLraFKUp2SjZ
         MfwYWLXYsJGmnWLLKFCwiH+p1y4DXLclL/pHjIHB2XcVBbsUqYkZ6yQEM6pMlIGxjcue
         gigTQD9v5xdr5c+pg5LScSC0VSJICiIleM4m0bbboN7eTkRVz27HUiEpwi03/mYkyCF6
         g0RvEyg9kJ1z5xu8qP113pg3ReF9YiAsmzOrFvnNHesai+fg00qc6saCT+rH+SfS/qXR
         Xf2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678716; x=1799283516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nBedED3hzc3Zra1NLo6paELc19DfAI7S7rgMwf2Ik4U=;
        b=vIrWzfyX3wzzY/aWBeH6aucjT5opn+OkVZ63k6YkNmF2vV0dk439v8z7QvG7OKRPpt
         WfSaW4Q+KkshTJlHrgw8Tn4jWpN6hBLoxJkg5+I6qPJ2zOb4Tg1PAZbzcEH+jjxJV7MO
         wHQFdZIj9NZ4YYCxd2Va6xP/lwivorE5A/lLfrISD+t/vjb28mKWuUdchUaR80/YKgrs
         sZyLaU5X2YGe4jsUkadu6jw+f2sGa+g0P+i5BL6ZcyM4A8ZOYVmXxq+QdMEORjw43hhL
         GckXranSGNtYnO5xTs3/xvohtXnJxL0I6udXCwnMcu7JL6XxONSlUqo98E9Te6Yj472L
         f39A==
X-Gm-Message-State: AB4q+uGvOMwDGyAnJzMkpW3W96HD/NYvpQGfK8CEMgLZXOPzKbYkJfJi
	Doz64leLtqTDYqRnzDWi2C/k8vv3hnMcZRrdxStSfR79Qxd9l5UUnYKvSiVMucAA
X-Gm-Gg: AZFdTZd0iGYFfLNvxj6yNLdJc7WlWXNqQ2FE8YHziEp0kABja2wLx1ZsxyN9oR4fkEW
	186d3UDNl5nd2K91d6U6qHe5zPaHG9QnZQy03rgdkyGTMu715PjRr/wIpdPcPQAfIHgV212lJVi
	NXJISeXvsWViYTbNLlznNkuU50+u+apWLAP3UwDBWVobiiamCkswZYh9EXqbIjwpzCMnZq8dXj4
	u7yItjFHdhWIBki9Nytg2bYtmLd0det7W7X6JgA760bmR0e2uVIzHe7BRZ4OzteSmz/z1hHeNmm
	DTWGUfixG+FO7BRo1VWJ9Fd60hZDoyfs2DOwrGphGPv9FYCtW+wxPXa/ulZiZok7Z/0buAJu9Ia
	6eXVUvYS3atYg+vUNgoaeHEsVPedAyNNWB4/DFEBnhCiyz3bzh+Xj2F8vD/6ejlP/e/HQ6RLg3G
	n0gv54t7CZMYmxp35hzeN+d7b7HWJauEEgfHAqBE1PBBNxuXUAlakXsh2Ou+/x9SNXuBgLTLYyZ
	Ai7NnMB0K6jhETaAsseC/hhziZfjU7nqFkKmTTgkUz+5oEwcZd+3reQ6UUnEqPdReF4vaCjkf+V
	qnZYkg944HClkQF0KTdrzQrFsZ2+O5CfowkDhbEqn0hDPeNFFxS35nC+QMu/jg2nEAZoJLn4E1o
	1dBzrFFk9EaIXInjfgYXM8M8k8DbEbkgdg/GrrI/3OY218f5whEAAaoZzV77CvNFcNg==
X-Received: by 2002:a17:90b:4d86:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3bbbb4514ffmr19382524a91.20.1798678716153;
        Wed, 30 Dec 2026 16:58:36 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:35 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 5/11] liburing: upgrade 2.15 -> 2.16
Date: Thu, 31 Dec 2026 13:58:06 +1300
Message-ID: <20261231005812.2017834-5-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135178
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/axboe/liburing/releases/tag/liburing-2.16

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../liburing/{liburing_2.15.bb => liburing_2.16.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/liburing/{liburing_2.15.bb => liburing_2.16.bb} (96%)

diff --git a/meta-oe/recipes-support/liburing/liburing_2.15.bb b/meta-oe/recipes-support/liburing/liburing_2.16.bb
similarity index 96%
rename from meta-oe/recipes-support/liburing/liburing_2.15.bb
rename to meta-oe/recipes-support/liburing/liburing_2.16.bb
index 4f5ec26c8c..42b5a0c93a 100644
--- a/meta-oe/recipes-support/liburing/liburing_2.15.bb
+++ b/meta-oe/recipes-support/liburing/liburing_2.16.bb
@@ -10,7 +10,7 @@ LICENSE = "LGPL-2.1-only OR MIT"
 LIC_FILES_CHKSUM = "file://README;beginline=41;endline=44;md5=2b0e9926530c269f5ae95560370195af"
 
 SRC_URI = "git://github.com/axboe/liburing.git;branch=master;protocol=https;tag=${BP}"
-SRCREV = "d41bf9220ec39277ff235379e9089d9e0fd6c2a5"
+SRCREV = "f81af56ac61c5466c7bbc5afed849420dda82ee9"
 
 
 DEPENDS:append:libc-musl = " libucontext"
