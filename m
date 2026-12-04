Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3760.1796409183986548107
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:33:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SVZdRSIg;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1375637c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409183; x=1797013983; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Utde59XC2SFExtu5/OyPyJMrW5sQTuBUyqPDSUa2Pec=;
        b=SVZdRSIgMBXVpAvONma5a9ImK5feKTvm7QpHlNpFxMHSA/FPNmwRuf0n0/ouSOqVxI
         tFUjlQLuWK6cPEAL3fMeY86EOog7amFa4fiyYFIUipMz1B5Dln1oGcbu7jeCLnlKr99h
         7EcyUorvN6RK8XGuk2iDWKkaCudbYJk+faQgphlAmxO3n5/EuTsAvyn357NwmJU8D+Uk
         Qsilw2WwCSwMvVXRQTLuvxx7aT2NXNhI5uh/+trar+1ELlhk2e49e1y4nwUyuYBTjpQ4
         Jng34upccGXcgaPEcPvob3EeQpSp2oTWDmPp550ZYA5wdqp/Xg0lAA7N6PnuQgAzMHuf
         5lJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409183; x=1797013983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Utde59XC2SFExtu5/OyPyJMrW5sQTuBUyqPDSUa2Pec=;
        b=bRVKV8HOdkDvOlPOsvnjV/OjSHbglNED5/yAnu26ly90q0/Ctem0guyxKIa/MjlNRu
         EX2EcRhj84kxOCNnSzrUEEhBQCnFAShduQfM2r86d+YAVbBFiloWIXK0UKPiOkA16tel
         nw9YYLjlj6pRpRFntIQ7Oescxc/9A7UK5Awo1QELfW8C+i0J9y8+ps4l92lkXWqVAUw8
         1v+ejd2osO07yCri1WLNAH24wop5AFhZ5p67vaLRCc7PJ32w+ySEX2/QKADjrcWFqgd/
         uf0d3YqEHhvUrnF59w8L2VWyqP1PPCQLKR6oAYq/1Poe9G9FC+Rf2q3/83ipjaBYeGsc
         XU2g==
X-Gm-Message-State: APuU4Z9E2fFCWqqjG6vgAZxqWQ+FihvJ8ZxTj/SNtvnaUSkqufaSZ/ps
	owNBlqLW/eHdS6UePMlGkMTP3kLs6KVOxga/lRBRrJGHVcMd1JUn/NnYJP+5swNZ
X-Gm-Gg: AZFdTZcqCYWxpdv4BdJUx5AQSNXABWu7gwvI8KfUkYT00O9M1a2fMoVVDl8h9cp2zHk
	CC0jLcD23V03j8GyFjxqxuKgYR8MiE3pis5VQ7c/Fuq6Wu8tTfBe5zcwPMZ1139SBruqcsmqceU
	aUDlBpf/mjdTsNYqWhDcqGYG0CweXCDxp0Y1X6NylJM1GTgK/tdYOCnwrQg90L4qF3u0bzXqpPp
	OG0sxKD1s4KOm1Vozq20P2780veKAQJGFHhxWp/6K4nVQyG0f+NVg2WKZnWP1/3k1apzFAHjRet
	qrp0xxkKfN0q/Dn29RjZ2rXtBS7BhQsLcw/IQL5nN1Cyyp4yOPtiNW5WoQfmHW8S8ptqd6I2CE1
	ioqgeuuANvxpJ6ylAQhTFJzp2U+Eg+AAD8aX1E9dG34yvkozbIg+vvtDe3QL3s4gf/HDNoWb68L
	iUK53IA91wgQBH8wIc3XTWUfxv/7JvjQ4QVQMJvgRB5DJy8jbs7YMzjkZPyAJ7UyHVnwonRnxoJ
	zPEFOE54GuGdfJMO1ojKggN4n6mKDc6nEW+/edbwVcczGPkt4FOLBy+fOyp1RT2EWVc4mDWS7mT
	3FmwBMkVfInHhDeGik851lAxZ8NOrwzu/pPGwr3+Mj5eSeixFdW3Au2nWAqCyfu3CHnMW+zs5VH
	jK8iyq8elU5km00yAnUrYm9COYkWWk7yB9atqlcqjtrdZZ6sIkz3IXt+WUsX9KC7Dl5EhwNUisj
	C9FmyeydarGF9cTQ+6IU8F0tauv77veH0jRqIvVprPyodBj4FaLrRc/wkJ8fiRSKnkMwuHeb1lp
	I7YrYXv/09zSKUTRixvamJSc1zw3dUOvMTqNFynQzWtfKfFwb5iBRiyEGH6CrfZcrs6qPfEwujj
	azKYnUW4zOfR1sIfmBlW9GA2ag==
X-Received: by 2002:a05:7022:b04b:20b0:143:26cf:8615 with SMTP id a92af1059eb24-1b5d7239632mr2565695c88.25.1796409183071;
        Fri, 04 Dec 2026 10:33:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:33:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 18/18] python3-types-setuptools: Upgrade 84.2.0.20261122 -> 84.2.0.20261204
Date: Fri,  4 Dec 2026 10:32:46 -0800
Message-ID: <20261204183246.546189-19-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134084
Content-Type: text/plain; charset="utf-8"

Typeshed stub refresh only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ....20261122.bb => python3-types-setuptools_84.2.0.20261204.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-setuptools_84.2.0.20261122.bb => python3-types-setuptools_84.2.0.20261204.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261122.bb b/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261122.bb
rename to meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb
index 429bd02d47..38ba941e0b 100644
--- a/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261122.bb
+++ b/meta-python/recipes-devtools/python/python3-types-setuptools_84.2.0.20261204.bb
@@ -6,6 +6,6 @@ LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b
 inherit pypi python_setuptools_build_meta
 
 
-SRC_URI[sha256sum] = "5c513edc18ac4e5feb11204c379e15c26b849127f569e8d5284e380986cbdcc8"
+SRC_URI[sha256sum] = "3965c19fe0184d73df7f3b1852e284491233b9b091ee036f0c26b80544c51762"
 
 BBCLASSEXTEND = "native"
