Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30596.1796191578851964131
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ssqGeDdf;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so4795230c88.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191578; x=1796796378; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vBZB8GCdVJiyOM7Y6Y6M3Cxmp4Qz3LLUUdUXaQeXiJM=;
        b=ssqGeDdfRaHcXIVb5FGvJItnu6+WP95wma1Xlz/mx24UQHr9ZDHLyeFWI0JD/bYdQk
         MY0dlJ7BIZBFJgw+Yd6qqEFvE+QYPv1xpXKOamrIoZC8gGzuHz2A66jBGCyBIaYx5Nar
         bsAZqeQ/l0qFRzk0mq0sjP7tfW8BseEkRjDbsOI6qWYqf9s//VeZCcFDr5dPXohL+UML
         0zA8XUtIoC4KRDj9o61a972BuvFPuR96/M+QcMIyl2tVBXwej9c++D2u/N88OKd/+8w/
         I7bgadTXPu1f96ozjdnFVK0C6TcS+u9bxbcZ06xb0zPT/9dZiBXKP21uH4qlFHR4EMvr
         T1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191578; x=1796796378;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vBZB8GCdVJiyOM7Y6Y6M3Cxmp4Qz3LLUUdUXaQeXiJM=;
        b=LkhpD/2G9dsyXnJvb3NBbviThmuWh6b2iVnFv/m1ZuaL+zFUlikJNkKdEL/Trj75e2
         dRVT6wH5AzthPlcCMk8yjBTQiGZ7Nug26+GjZyuMd0Pm8ub4cwXpQbX+gRNYNzfJAnfs
         QFxHWYIpW/mZr9Cchr+h+l+AX4Q7kgC74iSb0v3sDoh+yVH6fYhPKrwoLU/A05W1prE3
         R3G0YW88Wn0pHVaQr9EjOpOIaULc7vU/jnK4sYYBm28t0ASsP7xOIXrlsuZGRhTG2tj3
         hwuTJKgB635e6GJME05/ZvdFin18web8vorpBXrxPbY7RJLMOffKHhlCw33Jv0Sfyvc7
         WSKA==
X-Gm-Message-State: APuU4Z9jFhbfBdm0c+oRWg5U/grG4ay1V8szib70cDZ4jOjzEyL/rcZj
	oubDe0WUuJSWJEZNmjoAEZlobcy1FXM79WqZ/Yjrn8jAQkjjpE7acR9FXPmaZsgV
X-Gm-Gg: AZFdTZf4VZd/9afs6D1GZncxGHH8j7UbHSy3NvDY6rfPqEUSSYs8/ZcoYUFn14lByzu
	foDhiWizC1popuqsXk23UkTBTVEC9vFH6itnsJmNEXDr4guA/wmexBIqQk/VZcNprALSun324rP
	0OAObOGBi7mQPR+sie2EHJ4qWdK5XcNGpiwONZCjMIwQQhRYlMpkXbtCQQlprjOrNUZZKSf2OaK
	M+Ofk5pOvoZVTiXn2FBLr776mfwSOZsm5etByEmlyKDZjLjWSjnzpjyLGa1Z3pBEkB7t5vPR5gl
	7UHgIHYCSZHcPZKeIpQKgFz+gdckDz5+vafQ99J7iZw/i5A3ui/g5UWiqth7+SLIwmykQYvP/z2
	EYFHNkswJXKnVm0Uo3k2lZtZlXLbklemCKCSHCJmgLN5F46//41dL8MCU4zFVaJ2XHrMkyxZFLA
	Zt1NkcVWdC9jzRRD0/E0WdH5kFH+33aZRFBmFC+C4LTaWjbQdokRRGF7Qcxqr0blbo0Tbsvppxm
	6moI9XehYdu1WfQzY2av8+wH+qNIhig9QPhBKW2tWWuMRXleFY9FKRhjJcTt+CFLocZ/qzRee/B
	HWRZ9fOUDcfJSdhiABXXLL/pHp9Ey8W5XGpyPTqHjR8yXxmb3J261xIqCVH7QJ0hd6qNbALc+4g
	qzGMN8zxYQKj9CFmP7lpxWChsOq+9OSnmHnQI6fRz9/Y1kfkhuLMbswyG8WnVKyIG39wQTHZAYg
	xRErZEzRdPLGy/AKEsCMBTPd9xfEvZrXALnn1zMcDFlmT3ULU+IFiSGVmQM4w+AYiavE1hgfAPd
	oEwPLnXPgjKI3jOIuQe0LawunyNxi7a28nTwy4IwrECLxWRIhVoJE0Mq/KM05lA+4onYvJ6qXqy
	OpLQCthILCY45Q2W6ZE1q3vVBQ==
X-Received: by 2002:a05:7022:3b8e:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5568f3283mr46959961c88.30.1796191578216;
        Tue, 01 Dec 2026 22:06:18 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90498541c88.8.2026.12.01.22.06.17
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:17 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 05/12] wvstreams: Check the Debian pool for new versions
Date: Tue,  1 Dec 2026 22:06:05 -0800
Message-ID: <20261202060612.3378528-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
References: <20261202060612.3378528-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133815
Content-Type: text/plain; charset="utf-8"

The Google Code archive has no HTML listing, so the recipe was declared
UPSTREAM_VERSION_UNKNOWN. Upstream is dead (4.6.1 is the last release);
check the Debian pool instead.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb b/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
index a4c81142af..59f0953b35 100644
--- a/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
+++ b/meta-oe/recipes-connectivity/wvdial/wvstreams_4.6.1.bb
@@ -28,9 +28,10 @@ SRC_URI = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.
 
 SRC_URI[sha256sum] = "8403f5fbf83aa9ac0c6ce15d97fd85607488152aa84e007b7d0621b8ebc07633"
 
-# The code.google.com/archive page is generated using Javascript from a JSON file and does not
-# allow devtool to find the latest version
-UPSTREAM_VERSION_UNKNOWN = "1"
+# The code.google.com archive has no HTML listing; upstream is dead, so check
+# the Debian pool instead
+UPSTREAM_CHECK_URI = "https://deb.debian.org/debian/pool/main/w/wvstreams/"
+UPSTREAM_CHECK_REGEX = "wvstreams_(?P<pver>\d+(\.\d+)+)\.orig\.tar"
 
 COMPATIBLE_HOST:libc-musl = "null"
 
