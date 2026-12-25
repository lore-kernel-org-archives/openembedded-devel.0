Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24559.1798190950898169274
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wa/SYOx1;
 spf=pass (domain: gmail.com, ip: 209.85.214.176, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f723cd65f8so16540345ad.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190950; x=1798795750; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cemnO70zYrIBbd7dcc1RgSsLFN8zTWvaM7wZA4AKvYk=;
        b=wa/SYOx13EXthD5VSFwkyP85y8DHnyTh8lV4M5qGTYWBu3Ol0PKQVgGT2xs9RR7Wt5
         qIWCBfV/FDwDY3Fcf1IfjxHpHP8vsxImMfPbVjtlIrVfQYxZLOVadAY2Bs8V0XhnWw6G
         a8n2EPwSAChrnD8Wjop01Bu9/kCBzomEC0nbcGvcjT1zGD9b2y0g5lXRpyR7ytkhk10Z
         sKQxYJ+AgISo+3uefwil0InSVLaLw9g3L2VCFxO8A9JgfFqQMSopv6yVXbHjeptrO3fb
         4M0omwVmAGkR72N88g5DaTgrFkMNuv/Er0Al4HqT2GCeiAi+Kq/4KAcriyX6DdoDnuV8
         dlGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190950; x=1798795750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cemnO70zYrIBbd7dcc1RgSsLFN8zTWvaM7wZA4AKvYk=;
        b=ez349yL8XqOPDDmbGraHZftQuVI+fL9XHzgDRLS4dlJVponjmfN0s8utjWIlu51RMP
         5ZWoyi7e2jfi6nZiwHWzZ8fF3NTLYce6owG//Bm0V3JjYnvNdx9LHupt2Qrp/mgd2b3P
         4Cg48K/EnCOz4cTI17c81yshSJPK5NBNKWJivf1/VBxc8kdFJ/5GvvQEcgaxep8AHF+y
         JhFvTEmrONmoKUeRW9/BE6fnIeD8l+11xem6bqT7+vkMgTLqoIlj71WLbFUkMxKwepQU
         8OjJYYcElPKzYoCrQcbYLXhakPaiCpvryg+QoXoOyVZJ+qhjNap/HPPbK8MV6Hn967CK
         nXvw==
X-Gm-Message-State: AB4q+uF1kzZftsJKauYNXiqZHXgyDw99INdOA2XEC9Ia6HbzbLQb8+zT
	HkdbQeK4E5Q0/mfNW5PQn09kvX5UtSAVr8HZtQmeLTfqQd5E9uG2bZ2AtQvDDg==
X-Gm-Gg: AZFdTZdU0RXq5s7Mx0sgwlcxUMq5Gv3w/eHi8n52b8O5mW19brU6STgj/Hxs/K5Doaa
	wlkOeHumRBUi+4V6RqLymW29OALWF53pWEIln1Lh+xqiDxOa3LU2rIK5AkDeQbDbac6+yneGY8Z
	tc1qDvHNUaJLceYWYOpRQjmC4kvWYOrARAkvEiAYhxCHlbTRZKTeMEbHCzbUJxz9Ky4W3dpg+8V
	piFsrmwNUAvmdnrCuIGQWc2vspj7Xq7t7iOetTU8uSQJRWNa41WM0dFGgBhYFY206Eb5SpQCf4H
	/hQ6esJwbleR1cCLEsBzRzaCRs/I/DWDPMZXB9HdB91f2dABiVXJL8V9LYxdKckut/AJ8tPWb0s
	PPOFYgTZMKrE7xhnugo9XQfVhL30/eizxD1XYrXLWDYfbfwdFJFnUILB2rvoOBzn0b7SdyxlfD6
	LKok/fdxcD2GYepsyGB31l0Hkp3cTD6hKPvTgMT3754buQdEVZ3U0l7kz7fPS25HEM+r7r2bdvc
	BXfId6vWyciA3nY+z6VxTnwNDwpPo4hFQVaIIXPbkiU1S+b/q7hwJ6cnSjjCvs8befXtWVVy2x4
	69KRsGDBTz+RIdLGj/qJA7W6IpWmekBPz23oq63XjeA239rRlF1cn6f4cRQKHbTbDRddvbl+zs2
	32PcVTc2R6K6BbYI0Y1vocPpfSgfJwP9ltzh6AlUPQsXS
X-Received: by 2002:a17:90b:2252:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3bbbb6bdd30mr6239631a91.28.1798190950192;
        Fri, 25 Dec 2026 01:29:10 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:09 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 8/12] rabbitmq-c: Upgrade 0.18.1 -> 0.18.2
Date: Fri, 25 Dec 2026 22:28:38 +1300
Message-ID: <20261225092842.1485070-8-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135030
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- security: fix a use-after-free of the client properties returned by
  amqp_get_client_properties() after login
- fix amqp_read_message() and amqp_consume_message() dropping frames
  queued for other channels

Add UPSTREAM_CHECK_GITTAGREGEX to match release tags only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6e1270ff95944da893bb730eddd20b481b451492)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} (83%)

diff --git a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
similarity index 83%
rename from meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
rename to meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
index c58d4e1145..c8ce6dfbcd 100644
--- a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
+++ b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
@@ -5,7 +5,8 @@ LICENSE = "MIT"
 
 SRC_URI = "git://github.com/alanxz/rabbitmq-c.git;branch=master;protocol=https;tag=v${PV} \
 "
-SRCREV = "dc22a7fa21522788310ec7f3f49bc3f028150b22"
+SRCREV = "5c67867fdcbb7edea9812f0706a1ef7bb2f19fd3"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 DEPENDS = "popt openssl"
