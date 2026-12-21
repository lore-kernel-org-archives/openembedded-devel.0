Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47389.1797848268909136295
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:17:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Mo5B0Pgz;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1817380a12.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 02:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848268; x=1798453068; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RiqoCXWcL8/eLJF5emDXtVQSnpa2cFTUSsxgj0anjjE=;
        b=Mo5B0PgzLClgJVKcCfAseVjTlwlWXlVbI9SMzwdqyhPXmhkjeVkV/HMUXhJAl+Sfjo
         eh9h2rbrCYnGJGDdfT1acRwRnm5aVc//xJel/qXoAMls+a7HwzkHjyGmWGsOOszfwZv4
         yPvr3GMBLaYomE1H/UEbZpoztNKyqrS0oHIz2WpjSfZFOt3mHh8vTyD5dTjGv22zdBwr
         QjrOKXtf/aMZKYDtnVgfKb7HCykLNJC4/FoRJ3FWSdRWeaKf9TfLzZuymBTRjsgAWDYB
         jQTp+t1g6hiE3XQKvgJDsQmeQt5Zns0HNfNyfEa4jzs5pQVTtt/oLjivUV3iLG2w6/sl
         bUtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848268; x=1798453068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RiqoCXWcL8/eLJF5emDXtVQSnpa2cFTUSsxgj0anjjE=;
        b=fM7Wf5le4+ODZCbBjI7PxFTWGgAGB+ePlZNMwyIACNFUEEEnTbAr7FRbROuR0XGtpT
         F0f9gbILlHt1DzcbOsisHHQgCkeLUPinb8LxuDd89+dEIDBeBkPmovmIdPVgL7qTbTmq
         wIqMFe77AuU1lWlpkW09dbcmJ50g90JuQrqW5VPPJ9w4yxGdxNp3A1SZiDzelTUMO++p
         B6H1DSPCEHHbKdnP80UwkzQl70zznPhiJdyKvDLJ+s1c5f3visS4vTSs3xHVou+VQ0P7
         5zWWd2SHz/L2BTSrSfqR834LYAwf5DciH+ykwEQ/Z+bpdooBtWvDz112bBOVXVkdAUPO
         WsYg==
X-Gm-Message-State: AB4q+uElfDVg0Xyfn/SEVPa/zk9tl/kYpnt76QP+nFl5MwrqAFAhZ4EX
	3j7lEV2x2iZP5uGS2vQJqdd3n/ioBt7U7CozyySrLtUQKfUcsf7fLp/uDSX5ag==
X-Gm-Gg: AZFdTZfA+ATXLncnvr3CCn+QERis+L7QKxjEQsic/Gu+GZm9HUwc5dAm39qdGJ8c3ZQ
	/1ryavTnn2fVlvoDQITO4CryXE+I4bemtKzIZCf3Bi91+ojOoS7hYdiFocnxEhaDncHK//N/P0l
	f+erzX3T8ehaSlyTDigc92xw+ybzM1YdElWUG9QZJErZpFABa1gXvEIFx0q/PAMB80x2n86Uksp
	MafvZF59a0Omldpsp92dP9OAxc9h+oNafntJdV4euzrfEJxGT3VWWMex6i9T7Bm+QcBzNJiuR2c
	ucs6qaxG8fGg3jmibpvSKE6NYNt/Zvnf7OnubsqdY0kCRY7E5bXJP2Hc7VwEBhNRp6d1eXZyXE6
	/Loog/ylG0ZYeMMZ5RznPyWpFGdB/gk/2KvnEZBGnAITsRu4bXHIvv7984BdWpTXtlbdtYvowzz
	a5pmr0DfVEA4H2qff1NLND3nd1rke1FBR3uwaflxr9t8QJ5yilmj+MxZo3XSI/ZPUWOzNe5nKz+
	+XuovPIZTzMFi1qwXvOuXtjivZstQy9gEKiDh4gGLRyxRfb063r3/GTO7JimK+qaKb0bk51RUTi
	gNgjILAXQstIsWmNyZwJ0VBmXlU6wYmMsf7Qd4sr7E/8jF/DEV10a3jLETGsQxm9Zp/CsnISFef
	wXk5aya6SN8Ln0hG/ktoiAjkjz0zzdMtkhosgID9q0yDfPIg=
X-Received: by 2002:a05:6a20:3ca3:b0:3e2:3392:53f1 with SMTP id adf61e73a8af0-42cb3a938b2mr5861586637.5.1797848268154;
        Mon, 21 Dec 2026 02:17:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm5374566a12.11.2026.12.21.02.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:17:47 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 2/25] valkey: upgrade 9.1.4 -> 9.1.5
Date: Mon, 21 Dec 2026 23:17:12 +1300
Message-ID: <20261221101736.2032361-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
References: <20261221101736.2032361-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 10:17:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134733
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://github.com/valkey-io/valkey/releases/tag/9.1.5

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../valkey/{valkey_9.1.4.bb => valkey_9.1.5.bb}                 | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/valkey/{valkey_9.1.4.bb => valkey_9.1.5.bb} (98%)

diff --git a/meta-oe/recipes-extended/valkey/valkey_9.1.4.bb b/meta-oe/recipes-extended/valkey/valkey_9.1.5.bb
similarity index 98%
rename from meta-oe/recipes-extended/valkey/valkey_9.1.4.bb
rename to meta-oe/recipes-extended/valkey/valkey_9.1.5.bb
index bca742b64a..22cc5a3b45 100644
--- a/meta-oe/recipes-extended/valkey/valkey_9.1.4.bb
+++ b/meta-oe/recipes-extended/valkey/valkey_9.1.5.bb
@@ -15,7 +15,7 @@ SRC_URI = "git://github.com/valkey-io/valkey.git;branch=${@oe.utils.trim_version
            file://0001-src-Do-not-reset-FINAL_LIBS.patch \
            file://GNU_SOURCE-7.patch \
            "
-SRCREV = "8efb5bb3dd3b69f707777352a105bbea911affd3"
+SRCREV = "0c5bff54799b795a4c8c960a93a54febaa907ed2"
 
 RPROVIDES:${PN} = "virtual-redis"
 
