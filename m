Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11876.1796296705090386852
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:18:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=qqCROTWY;
 spf=pass (domain: gmail.com, ip: 209.85.216.51, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso7066948a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296704; x=1796901504; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SpfBcBCKNkQqQzS6EUxKhnk9+lidk/gTkM2scBpQtuA=;
        b=qqCROTWY9qZTL2T5O+Trxqx93qMD5NT8bJJ0o9tM6yeAW5Z2eBBZIWZcpXkcZEuuB8
         44eBGw6TJKIqQiUoTa749+233Rr4kv6KAOOEaVXm5xBDXLZ15zkwLdqjQ3lb4UVygL7L
         XR4J7zsM+98qRPZcfGUGiiS3Zl8sdiJbWAM7Zu5M0u0KnyvOGbzqacmd7ylVmYZrh5FZ
         ckLtEeFFkzEW1r8fxhaiYxj5o9WZm/G4UV0gzYTdF0WW3EjHAvZDra019Vu1RfNTeBPl
         FJTkisf6oGQTNBdA/JFMqpCFWB0u1CaXO/xzBx2p2F/a8QET0aWqolqCPCsH/qdjZ0gr
         koIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296704; x=1796901504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SpfBcBCKNkQqQzS6EUxKhnk9+lidk/gTkM2scBpQtuA=;
        b=a1j33R+Sy2hrH0C+LqmUl8UqLRM9AhOwqja2d2S7bxL5KmM0DF8AlNCVgEi6EUDw7a
         HhJxV9x9+2vRENyJKZpcQBDZuwU0UiJxX8SvkB7IJGHZAMA+eITbcCNpmOus6hxKYiP2
         ckunp9ipl6WsBR2MZYFQIu3zGuT+p1xLbSeDp1gokSfdn6jnEV8tUsxSoNLyVYEP3gak
         jU9mKUWLxc34S83D4x3naM52LbPMJOpz3mEYOPusJq/gux73AhIhPCgbhPUdlWWhT0dx
         ASF/2tThfPcAWPpFFxK4UDPXRoksdBtV8Kz8QlLEw214o2rd19WK/ZoSJKH7f+WKDQHf
         sIDQ==
X-Gm-Message-State: APuU4Z/q2zKxvSWWC2cRXE4gXmMLChCioj2Y1zT4TbIZdlnsu2LIn4bD
	fhH6H9UpiaDnoApJWVY1x/hzgZkEvqHtfETj9Fon1JS+4qir6I6HYe+tbFoGHKf0
X-Gm-Gg: AZFdTZez+2s2ZQ98B9yss/uG5eXuLw3ocT5ua91te7zZIOqxA7+W/bwQyhHIJ0Yd9QV
	JjWwyHGkwKKhYsqIA0mspjzrMfQsE2BSxuThAsDMffOXhnVEBZWMnBncdu9B8iYLk+uTyfRZv+w
	cI0Wj8/bpSvxrfb21Q+mijqLIsI0Lr5krh8sAJ/438cytp4PZpE5Qb8X5Xxb5Xhz7Uz1vPNp/MH
	/CKqGZ8BMqVqcPQxDs0tV4tjOmRooia5OC+PSNij48vNikKLD4Pefnu8QT4rwSPWGKS2UIfYVLV
	Q30rxdV0g4PaHaW6HSBCKppcf9NHonmlNA6k+kuOqUtXu3kRFMD7V8rgqBahA6SIKb+LBMjMoGm
	CsIkcInZQLeDzCa0w1rOxAV6DS0GPthBuvPQSOWaahPShTRfPg9eOGmYN4aWY0JOWjs+pJ12tiF
	rUQ7ycD2o1ieXskmyjqi/tXJYBClp8YSOx1wDZx2yN0bzrD5u1erSfYdGZ7JysZL2vvF/5LtUhR
	zX5rZB9G/qlVsGnTfGJkmQUuhFs+OkJgDDFTR8H5Cer1upf1dvElPHtDfWQXYm7frQTzQQ2gJe3
	SuU6PApFlfMZSeQW2uDu95RgsDQZBizAsaTEz+dE/T45ETd1cLIUFi5gEFdFCXPeaE7IICfC6Mj
	byTIjztkPM4wDGaVR74uOnA==
X-Received: by 2002:a17:90b:3f0f:b0:3a0:b312:1fbe with SMTP id 98e67ed59e1d1-3b41c9006d4mr60367039a91.23.1796296704405;
        Thu, 03 Dec 2026 03:18:24 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.18.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:18:24 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 77/95] valkey: upgrade 9.1.3 -> 9.1.4
Date: Fri,  4 Dec 2026 00:13:48 +1300
Message-ID: <20261203111406.4182597-77-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:18:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133967
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/valkey-io/valkey/releases/tag/9.1.4

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../valkey/{valkey_9.1.3.bb => valkey_9.1.4.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/valkey/{valkey_9.1.3.bb => valkey_9.1.4.bb} (98%)

diff --git a/meta-oe/recipes-extended/valkey/valkey_9.1.3.bb b/meta-oe/recipes-extended/valkey/valkey_9.1.4.bb
similarity index 98%
rename from meta-oe/recipes-extended/valkey/valkey_9.1.3.bb
rename to meta-oe/recipes-extended/valkey/valkey_9.1.4.bb
index 40e8a9cd75..bca742b64a 100644
--- a/meta-oe/recipes-extended/valkey/valkey_9.1.3.bb
+++ b/meta-oe/recipes-extended/valkey/valkey_9.1.4.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/valkey-io/valkey.git;branch=${@oe.utils.trim_version
            file://0001-src-Do-not-reset-FINAL_LIBS.patch \
            file://GNU_SOURCE-7.patch \
            "
-SRCREV = "29173b67508b2de4c0f0ed551f3b47cf19fc3ca8"
+SRCREV = "8efb5bb3dd3b69f707777352a105bbea911affd3"
 
 RPROVIDES:${PN} = "virtual-redis"
 
