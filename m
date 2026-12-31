Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26846.1798678724626230319
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 16:58:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PYpgO5hV;
 spf=pass (domain: gmail.com, ip: 209.85.210.172, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3436431b3a.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 16:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678724; x=1799283524; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dgj+g3seE6CaTlKEdOlB6ilm07w0/iYkYmtE/jMLF20=;
        b=PYpgO5hVk5ZuaEOjTMDY0K/qmsH4nCpwpLogJtQNDA7WoJMM0J6VbRB2B7CNdbzdo8
         52LAP787Ao+zIavKrZFTo0mwBhY+78DJI+TAa31eMQ0FPEboau1MMxd+8MuT1vECexie
         HumWS6SR4cqVkcOFiZCDxk03GZb250wdgpXraV8NDXFChVi+JYpQeNpUc3PsPxgv+ar9
         g1jpK+0eP+dLxBPbfs89v9OvfjxO/Weo4blO1x5PRdBne1mN3LYgt3yMmnkaAm9OhxPn
         +prxlIYx4Weh7K3+MK/GGbQ2oSaGLWaOSxnGylphdLRztaW7eT/KTtdpoj58WDyJDfYb
         vcBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678724; x=1799283524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dgj+g3seE6CaTlKEdOlB6ilm07w0/iYkYmtE/jMLF20=;
        b=yg4LTGXaMIi+4HnDYty6GwtN+h56dU1cjGOR8pzXoZL2x7dYl7VAvtB+IkZEgMW6QK
         jyfYPdwTTPyDCbjxSW7ma8F8ofvuDW5PBrRNJ0F9YYCOB0ts8OmUe3u+cqmDBwAs6SAy
         HZiW1Ilrp8CoperZUu6N5zgAuzAwH2zXhCtTSWr/8ruvF2Ss7Whakqu5GlvgbpF3got8
         SywuYLHAQHE0Vd9JhpAIJUz70TOjZk0AC9npBpQOk98obTWjts/IPrq0ZnEqMdLD+26H
         pe2vxZGyJRR/6nmGnvjyJO4B8CPj3yTn6bF4dBGRoz3ipaJ1AiXUkTGWs3tWinl/njzg
         etVw==
X-Gm-Message-State: AB4q+uHr0iHqy9vCTjglSd+VeQiK+2UKGFSk0DiXPt9I/h1aDS3ztlUL
	AdQ/+jsfFjH+cSjSPBX0+lAaAmAZ+Acg6YjBF1ZTj3wtZm0mPJEx9UqVUHlXXoxW
X-Gm-Gg: AZFdTZdjLCbsrrZ12Qp4xrA+1EdKIskdsqWhXdKrguKFSko3lwzJGts66XkAlJjpZ27
	Jx53YCMSE8dv3XAaYa9ZHwtNmyzHytCjfuTFgEIpeXmP/nGzeLCOmWapHsUPOptuH8xmuEHe8XB
	flkB2YxO9T8drwm5KSCHai6ZqD2aG4bMrmJV10C+Bk1PIydoJ4U4lvZCayIj0zrSEYgSpWDTy4j
	2ABtX0rZY2nO4aAuWq/Q/3IiTbOvIMX0kSrPhgGDkrWkbCOlEnUmlUCV82Aivo+/qN7pJyWtsCL
	ENgijHf0x3egzDUkApDi2ZLxKJhpzi1rsPpsqMs/fAreY3SpDoqOjE1xVBKAAwY3csHda+qF7qf
	i3CzRg82u/IW+ukXUq/b/EeqIK7MYbU7q8luZbS4qp/uf1MqKcl39ucMwmb2maKA4rb5FJTVYAf
	69i29zTbccSqRsrk0X1u0lR9wmV76MqiKH44jQoYUyUgQtG3X5lT95Wc9HgKqlV9y2T/4Z5+vn0
	DQ/t0VqeiOKLzObXMxokUJ9p0x/fSGx2A05jR1aGMxMyi9VlbuIr5j25T9HAuHtwmTNmTCJwxWt
	+x0XJ3YvD+OQqSvY5lSZaQdhe+IYPpLpa9cUfcP+LjPl8CrQ0qPGHdFbpN/zLMDSoUqvNQ7wkO7
	AUhF7ovEERD2ozgtuRDzEb9eqxx2xaNmS0MQIPWvtyt9U
X-Received: by 2002:a17:90b:560e:b0:3bc:368:cdd3 with SMTP id 98e67ed59e1d1-3bc0368cfc3mr17003019a91.45.1798678723959;
        Wed, 30 Dec 2026 16:58:43 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm11954337a91.4.2026.12.30.16.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:58:43 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][PATCH 8/11] llama-cpp: upgrade 1.1.1 -> 1.2.0
Date: Thu, 31 Dec 2026 13:58:09 +1300
Message-ID: <20261231005812.2017834-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
References: <20261231005812.2017834-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 00:58:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135181
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/ggml-org/llama.cpp/releases/tag/v1.2.0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../llama-cpp/{llama-cpp_1.1.1.bb => llama-cpp_1.2.0.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/llama-cpp/{llama-cpp_1.1.1.bb => llama-cpp_1.2.0.bb} (96%)

diff --git a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.2.0.bb
similarity index 96%
rename from meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
rename to meta-oe/recipes-support/llama-cpp/llama-cpp_1.2.0.bb
index 5a9cfc6f29..481cc4481d 100644
--- a/meta-oe/recipes-support/llama-cpp/llama-cpp_1.1.1.bb
+++ b/meta-oe/recipes-support/llama-cpp/llama-cpp_1.2.0.bb
@@ -13,7 +13,7 @@ LIC_FILES_CHKSUM = " \
 
 DEPENDS = "ggml"
 
-SRCREV = "1579b02545274244eb159d204218d8dfab37baf0"
+SRCREV = "7b923e60af99239b876f33c192b736623ab573cf"
 SRC_URI = "git://github.com/ggml-org/llama.cpp.git;protocol=https;branch=master;tag=v${PV}"
 
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
