Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21203.1796157127072709266
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=AZA17NiX;
 spf=pass (domain: konsulko.com, ip: 209.85.221.53, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so7808301f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157125; x=1796761925; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q9ySMdbuy8rQBfLAhvsg/YytpcA6VnAotAc7vR/EmBs=;
        b=AZA17NiXLAvQNrABSnLgHDyBgPrWJ0l9lOVtEOVb18clr0tmrXHyKzBCF+qLQRmIsR
         V8iW8t3fIQ8ri1OpDDEr5jbhWIKodm0Ta8PLrgsIh705kYk6WIYV0rKZQOfTN049FZO3
         b2LR09+EdXMLU3d3qqIwPjOgeNoae8vrTZqTM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157125; x=1796761925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q9ySMdbuy8rQBfLAhvsg/YytpcA6VnAotAc7vR/EmBs=;
        b=qYj/KXvFoDhS+nA8u3oMXRpt0bz1rlX+VjOEZEJfeowc677+Dpo6FAkXSP7gNdhEgZ
         WZ4eV0j6MvW3w6M8+YGrDYi4In6mkHM3R0csTVY26WRCjpwBc65vF0WzJQYtUo642tIF
         gtdM2xss6YSgaJUaBOS0iIQP9i5hx5gb2Z6lzlUKIxJ+BC8tWaTVYTNZL6J5Xk0+NRo7
         u7sfFn0IHRPNcTZig3LtmGyuwubRORJUIFIP4N2mFgY+N2x6uXKlnJBWQe3PkRPELU0y
         snIxfSZqFJpooLfBpY45a0u3bojyOQCPx4s2YzB4c/izExMYw9HKFaT1Qexq5LnIXyXi
         dMJQ==
X-Gm-Message-State: APuU4Z+eq3YjQPSE4cILxXGoVwtVNNWZWc+BrUoiR1BuQqyz3OIWI4Vk
	cJYcWGKNdVb4V9yT4D06iXbPQke0T+/uDCHyKoj3q3qOOPFIHXhi5NNnlI68JEERWUVGW9mGQ7i
	CUGFu
X-Gm-Gg: AZFdTZeAkXVqwJE3QMQ2kc9yZZu7tKhxdsyOTp6t4ekvH0/8q2w5c2kbSCUvuLyS/Dr
	EJuFW7bR9ndoBUfWg46G7w0P4xBsZLo0drZCNUeQrD814ljg/N6lhSjbQW3eYw73xsMic5Od8cX
	0COG4TeinPIFymcJ75HPjhwyBcLFW9/PV4JmuHx+zG5ZIvHAD2XLEzj34ZVZgL23m5VZw8voPcD
	QSV+CRr+qMsH6hr0u1ncfqLPCrQZBI7Y+l4kyixVNP2zYMGgm/YZjZrQ8ucV4d8JwwrEB9dDFt/
	kVzZ7TBIOSyY9iWT/KSmgW6Ca3fCLLlgk7lzQXDJRhmL2MkcUFONQzf8YQJSkcvqzREhWwudXjT
	4iXvV/t56R+HvFWHsNCn8uNSQacrMHektlf0kWTmy73mqJHqhhFrI1NpRKLrteUS7JgCIUw0Pue
	XyPok2JuyUZGKH7E+Xl0bZiv9UM3W8jsXPDSoWlxnmF5jw+VZJiNP6wkDI24OlgNJaPqglKArGw
	5l8/72RftPrlp4wu1Qur0OoBUAIebkoCRBOFlKDGc6E6kVhwuWvAnnnZ5i0L9Ug2sHBU/yGNEc4
	8it8vIsGS3D6XiiAGijLPCYFVwgBAIoGXaGiXMMSwjel/h8KJojH9j/5ObjJOOcAZ21J6tHpPXp
	jxeU8pzneBi/0nazpm/jXvdt2hkJYaun6tLoIRuDE4+eKZeuG9KZAtg==
X-Received: by 2002:a05:6000:4b1e:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4abb4b84368mr71033455f8f.50.1796157125362;
        Tue, 01 Dec 2026 12:32:05 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:04 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 11/18] python3-opentelemetry-sdk: Upgrade 1.45.2 -> 1.45.3
Date: Tue,  1 Dec 2026 22:31:38 +0200
Message-ID: <20261201203145.3954930-11-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133774
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.45.3.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 ...emetry-sdk_1.45.2.bb => python3-opentelemetry-sdk_1.45.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-opentelemetry-sdk_1.45.2.bb => python3-opentelemetry-sdk_1.45.3.bb} (82%)

diff --git a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.3.bb
similarity index 82%
rename from meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb
rename to meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.3.bb
index 2cb352052d..c7cae76e1d 100644
--- a/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.2.bb
+++ b/meta-python/recipes-devtools/python/python3-opentelemetry-sdk_1.45.3.bb
@@ -4,7 +4,7 @@ observability framework for cloud native software."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=86d3f3a95c324c9479bd8986968f4327"
 
-SRC_URI[sha256sum] = "7eec4de13dd21ff3a1670dcb0e02079e692736f94d733dfdce5af461d884248d"
+SRC_URI[sha256sum] = "59c446f0e5468b6b009abc6b256514a19fab8f1e57c876b21f7576392979c37e"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

