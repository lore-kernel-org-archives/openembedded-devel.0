Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33077.1798233550251996898
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fnJP/9xt;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3904858eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233550; x=1798838350; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SF6u3Fs9JWUNbsCcX4qyhjITiB+b88hDJdFhBwZ/tco=;
        b=fnJP/9xtcLJ1w1KEN4afE1zRtgz6AMe9WILBIbOEe51mwQYh35UKcyG//43WK2nYv9
         7c+9lRk6NAqmkY/yp/IsmM1THbOn3CndUo2RFN2vRPWXyyHOLK+newfoUPHUbhQztrpt
         +ER0QloxGXDjw8/n7Bup0+CgkBJpgJs29SLl7ppIHK0aRfPUkd0wmUAdU2E/UEPj79cI
         cokKscJSvsCSbyu8rf+brE5cru97HRqKUJIUEhe84EvOBBbDQq5w+71jPKIStCwqydoL
         gl082Iv8vTdu1zourZ6drPSuk8LJ1MLelS5Qm8AzrGo/gjE2YKyAWLPIKi9quEKILFMW
         BCmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233550; x=1798838350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SF6u3Fs9JWUNbsCcX4qyhjITiB+b88hDJdFhBwZ/tco=;
        b=S9gqXBEs5y8ZEQPzbKGo/1QlxTgtzxrJ73p4PXvo7FVNXkUabo3O2ALCW0pM4hTklW
         bxQBzUwkhrxNcxZtwiFI7qoIKBApEuT1/Nm0gb8RDXT0KNp+sYd0GhO5rQ+sHFP6UZwd
         wNZrjawU2nQQ0QtQyFqnc5AeCjWqfuREI40Wzj788BsL/il+RS7KpyknrSieayOF5HtD
         TGyPRuhekrFMs0nv5OcNU6/CDyICVn4ETXFH7UuIKU4LbTAMWaz1wXOPksft+TgDG9vb
         ZkhEOfCWAljXgW5KmVRMaa9MeYJBYAtnLfvCZo7hGOgfgC8bKoOwV8hxcHWE9OfNJ8vF
         ep/A==
X-Gm-Message-State: AB4q+uH9HCqJwMlmwpXg1OTWO58YgQQvZiDpHzoAP17qJxiw9mtxgN++
	frkfgpVxFyWcXI16z/8Q6txQ4KRNGs9rfUqPPAztK2hJpOY8yHVTeESW9EDmK9NTwwU=
X-Gm-Gg: AZFdTZdNPO9a1hqnKL8P10NaKy03sQpc6l20Cez49TqyN8pTgorxGKnqGg6971lPHl4
	sGNACsJFdyCud6d+NLNVhnEpBoZmEWSV8/3vIJOUV4Y4lZiOou4g0m8inAOGXunmXFTI7vW+MQu
	U9KVwaq6TtXgLfnpKXIQQTWRmQ0yig9AuHHQVy0SguQ3X4R3qB9A3BPA4sh78kIUu3BPrh2YUME
	ZLEfElvj3603OPI8HRw7v3BjF1vBQUifcKA5MpD6U4jsSaY5JN4F9dRLaprZtohuTYNoLBekyzh
	szifJg1IiwxF9Hp76LYApo9kfFCGyvHG0R2N+Q9U09RzYj63DOS6olM/Cpvd5tOuKWg0EmtFw3T
	gqtB3VEe64U7HReesH+tzhvsfmweRXNM+FYfRsht0F65qQuvs3G89bh+N+VJhvi70Mlud9/KAn7
	CQLmiWieHvRG4MRFPAL8RSxItwYYwFsJ/BuaJ0qxTxQZ5vxpuipw7Yq20S3zwfvG3MpBdu4qYqW
	Vjp893tCDHWVYJArrSmSTxbfaa8VWctKcaWIhJ4yXu9kLCL2u+wHlB1aaptQh16reGapNGEBaFW
	TUxNk6VolG7Cz0Lyjkkz99qcP49rkAkm2SSZdET3sFXjZrk4wMrDZj0hvZZw5oebSZh4Cnh6pt8
	kRqMy2bHSxD5SOnMCfiSm+FRBFsIs3sM67LfqCChwXbinlkTpoD2bn+6j4G/Yzaj85d8+saAGV4
	BseWZhs6RFh4QZ7dVIn+MbY3dUjSlb/aCvyms80IaSR2T4I9OfAzTZZCPIxf47Djo+09I462lvs
	H6Y5rhZgCQHK5kMyxp5WvfDldH/b7Fi7Iqj7Tldx/Pq6zewUCjsTvxQuWJfR1HKbFJxvX7TE4Fq
	KKuMh8fjUSNUMBDicLsE91r9kQA=
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr12936996eec.26.1798233549573;
        Fri, 25 Dec 2026 13:19:09 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:09 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 4/9] inotify-tools: Upgrade 4.26.302 -> 4.26.310
Date: Fri, 25 Dec 2026 13:18:58 -0800
Message-ID: <20261225211904.3868210-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135040
Content-Type: text/plain; charset="utf-8"

- forget watches that the kernel has dropped
- keep watch names right when files are exchanged, or renamed during an
  exchange, and when renamed folders had deleted files
- inotifytools_replace_filename() only matches whole path components
- fix the fanotify fallback with uClibc

The Rust dependencies are unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{inotify-tools_4.26.302.bb => inotify-tools_4.26.310.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.302.bb => inotify-tools_4.26.310.bb} (94%)

diff --git a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.310.bb
similarity index 94%
rename from meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb
rename to meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.310.bb
index b799fdfb0c..f3b1b9b2d4 100644
--- a/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.302.bb
+++ b/meta-oe/recipes-support/inotify-tools/inotify-tools_4.26.310.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=ac6c26e52aea428ee7f56dc2c56424c6"
 SRC_URI = "https://github.com/${BPN}/${BPN}/releases/download/${PV}/${BP}.tar.gz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "4c254f155b8787284443eb9ed3c648ad915d7052a1a908aad127613e2c91aef3"
+SRC_URI[sha256sum] = "b68728564d610714954d7d653b312206e615eebb841f66a886c4240519d4ca64"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
