Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11656.1796296658514332827
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:17:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cOkhfqyF;
 spf=pass (domain: gmail.com, ip: 209.85.215.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd6acc50b8dso7224987a12.3
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296658; x=1796901458; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FY1jOI4aaD9k2Qf6Ibs4tKQGZrOfT+m7LanqFFR0cGg=;
        b=cOkhfqyFMtLQ22+qgqvTfBK9fkwdjyQPsb+f9ju/2fYdp2P+x0vZbl42E4o5a/cc3r
         uArfkPXaEBjw/hDW4TRecXBVqUNf69aqIly/qm0IkM7fsX1+zex37bVkJCFCZcR3TwQH
         MfuWpaM0gYkOjDM12tsh/SWRorO9XA2g1JhVPKMC69VtlGdNOuiPWk0H1eFNii50JvIl
         MEt1DjvXMXijuT1ItKYo4CRWFCCGn18zBCM9ERHIwaHuc2YiqAKVKrUTMGLuotgurAkP
         pIqgEj6AVIE17HOB5HWieUuhoLro5MIl0Lg2dzZfMe6QzvuPvqcGN/POR4cB9dN1nHNt
         OTtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296658; x=1796901458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FY1jOI4aaD9k2Qf6Ibs4tKQGZrOfT+m7LanqFFR0cGg=;
        b=MB/fVy6JC5Ashq0UqUK4zGspp3BfRElEMHAKOkQgqfQbyxkOM9QkruKKHUoyoBwdU3
         dz2cP+Vu3aBo3kikYsGAkHy2qngIsSM/FNK1L1lua/sz2WVsMrNR+bdgMhZannpeotyq
         ihZaMYlVK6od61ks9kxQHlwvuQcZaWcDB/5yEykekHvkgSwE6mrvnGuNYyujvvLaGtk4
         xjQ17A8sjDRh3eGLQ0bfq76tC+OdZGTh/GkqIdIGOlV1jPicPjyUecJNqc1ObhK7wAhY
         vjzoOIcrZwiYUXOudrB3dJ54fmxaK/k9HHSy7gX2WLW4mgryrOcixzctMnBKVOrQ7Qxz
         FGdA==
X-Gm-Message-State: APuU4Z/5aUK1fQXtZBwJnvrVMXPIt6JaLciJWM+ybvN/8zPpv76sSkD0
	4Qvd4HjrZU9yGyUYijaL+pL4rKr0vBCrTkeH3R4unwWCkTGyP9A6obnVBfX+MA==
X-Gm-Gg: AZFdTZcybAdM5j6GWey9oNkg0DxRndJ4W/k8PqwDBxjRVt9L94YmxKG2IavKBI2pgpx
	Emr1N/GU3ACGehsYM5VKETS5opp5VUaH7iDTQC2aSLBeh9HL2e4rYgMqmiONs14JtDKtyoNP/SR
	/nU8BeoznBe570Yi1w5y0YuBvJ2yxtQpk8/wfrMLYtWwalc10ykOO1vwwclqLB8CKy61onzFPFi
	EfYChpAfrtQToI+f/n3hZmet1WdsZr1LHt/L4xFlpptYMNFLotvQKpjMMxGsbaQkooYCFWf/Nty
	7o+psS8EpN8E3wDmUm/fTiDT1W1GO6OZiD7y/LQMT1YvlvZBYZLxhiJC/be509wlpV0Ph90o+jv
	ulYJAdOrGWDDoORdnRoFMhTTkFBOq5s/0eoBwNNg6MjUq2NPT7T9LVQiMP93N57r1B56FL8opHW
	+rsbA9xMZ+4BFpO6IwT8Irf0gP84vnG9hEm54/8KMFrJ4ygOrMVWoB6CgGtKpLnyC4dp7nh5sol
	Uf01gkD2zvmqOnAgdVR+cVPXkD+UYBKPBvdSXQ9Y3XKybdRFUZaDCqV/xxex//2D4ShOJBwwYgu
	ZC6K1HBhz2t2WWYTNfOOigNVZRJm0ZyfqQ5Tl2sCUM/8G+7qkY47QvlRJa1EOGYWV9C+0csxuCx
	x5yCq+1AmMkUNJZH4Dj7OkgZadnOUDfynNDVWGLG5YsY=
X-Received: by 2002:a17:90b:2cce:b0:3b0:9a1b:b709 with SMTP id 98e67ed59e1d1-3b41c95f64dmr45402318a91.54.1796296657888;
        Thu, 03 Dec 2026 03:17:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:17:37 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 62/95] python3-texttable: Upgrade 1.7.1 -> 1.7.2
Date: Fri,  4 Dec 2026 00:13:33 +1300
Message-ID: <20261203111406.4182597-62-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:17:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133952
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 1.7.2:

- Recompute automatic column widths when redrawing tables

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 674368bd679a47e3be6e2d54c042ae33b6c7a1ad)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-texttable_1.7.1.bb => python3-texttable_1.7.2.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-texttable_1.7.1.bb => python3-texttable_1.7.2.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb b/meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb
rename to meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb
index 65472dfb9e..6815554d00 100644
--- a/meta-python/recipes-devtools/python/python3-texttable_1.7.1.bb
+++ b/meta-python/recipes-devtools/python/python3-texttable_1.7.2.bb
@@ -5,6 +5,6 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7a97cdac2d9679ffdcfef3dc036d24f6"
 
 inherit pypi setuptools3
 
-SRC_URI[sha256sum] = "ce71fc5928ede6cd7a60dbe3cb2845e6df8f5598fe435252ea1b31722415fda7"
+SRC_URI[sha256sum] = "dc16ea6b35fbf5291ba6ef79d79e37d9b3ca6acd7bae3ca3450488d7c2e19c99"
 
 BBCLASSEXTEND = "native nativesdk"
