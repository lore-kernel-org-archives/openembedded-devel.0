Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3890.1796409169226967765
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fV78yQ/r;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1458279c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409169; x=1797013969; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WU7qhPTDRhajdqk7Vhvw9WlVq5zpWSXKjj4uGUP+bQU=;
        b=fV78yQ/rgH02IuURF+MwqUc3KXAqE8uelSnuvfuB7tdEoCgqY1y0dd/4cjKQ30OQ4t
         faAcgcIv00cuBgjxRpVK0JcSS+7+lK7npOa/K6GvPSbVi9dA4nFkGCcceAlv70flxPG9
         Lutx1K6oKaGzbYigixIu/dXzv2lOm7Qi1keF4SCFW6kX8P92i8hHaSAbhNO+MFw/k5Bb
         /lAUCPnXWEB91UCmMJtb5ghdJwV+9z8mgrsk8R9ZUOaEAtUH54Ema07dfIdNCcPou38i
         rFb7c7wxdEtFFTjDRy0kzzHFadiHq8vMVKRe+h4PH6Fxb4tpoZOUprpfjvvMarTZC5FD
         XWwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409169; x=1797013969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WU7qhPTDRhajdqk7Vhvw9WlVq5zpWSXKjj4uGUP+bQU=;
        b=jF88B4kK7KChsphzosoH46zUMHFyo6IWLpwxx7AmE2FT4RtBtvZ04Mw4ZmWnIymkuk
         gGS8bozeaml7/kcXDorUdISk0c88vZwEPTOrI6aBwSS4OFEy7HbJogfMtUeJfY2lsrPd
         CWvWWoWA2M7u6XnZzRnTZDgYqnzSNmhAGvGAbInU+fBKWT/nyQQBMRn6GQzBJS0A+ays
         R45A52US+Hdj3I+5uTSyVCJ4Gz63AZXS18iWWO+XutFwlp/qpFDon5JovjXoFVI3Jl6P
         8SnpRKa7eDEApZjppd1/+A5nz+QQlL3VFqKwUuwme7YxcwhgT/sryxo4nBEgU3wIjR4d
         4aZw==
X-Gm-Message-State: APuU4Z98rezZg9D+tZZ9xO5lC/39AjMEMADVxStE2Q8jI/SVtvb/H6+H
	ACGB3s+sjyLI7LJu/AAzZuPb8E7gn8KwwZ1Zz4VGYrOjLBvXUNFGYn5vop88ANYr
X-Gm-Gg: AZFdTZeU1806eqNGbdIsadfmYqFNpKokQAjuP3qyaTk1dZqe6vJuwxoexpuhEnrkgIT
	UTg7lbLwKOoVRKbVnyvsWXoDasppCbaGrwy19mM7/qqBfMeONmBcfcffKg+llK1plzCkb8NM0dU
	hgz0bp0+Oq7O8dIGBP+CClZJ6HTagSIpKfPKZwiwlzV3XJCPNN+cgxPbaaxiHgecInSIWKk/trL
	l8qwRvzPQeHCAjk6FgWJkNh07vT9/tO9Eu5fd+VOUAYdjs3NnT30f0A2gRoCcs+bkMaZQKioNEU
	fV67JxyiFo8Tp7mKVzqXv/iIvDhS8eSlAHafrl+gD9U4kBpylJCXPq4hYLYa7aIZuIhue0CwC77
	o3vACcZ0rA+MvEDKyZ7fcYv1S1ZacLaJiL1UhtZcMmvHHARUCA+tLEzmjPv9P91RdQP7aYBfEMa
	2Ne+Z0ZrbT2ovpjx+vS6CwFhcer0Ra3agJbcZVuIohmAuuC9wf+v1YcVMNyt7zAhgpjllGwmCER
	90fuyKbd+vZm0CP8H8Y5DHEwjKGiAbe5afnCWQDKJsElHF670yVTexJLmCoqFULX8XGk39O1TET
	a5iqqDSHwav6AeoxGMFUjsQXe3lAvU+VMOXYXPTRMtzJtkn4yriPa4QDM7hG1ntBiS59Ct6u9LT
	BBwOxHFZINZZ07LhIhR/g1KimgrYrMQQ9Rc6p51FVHsAR3IepCG9TPxPTZ7LCs/gZClTkK8CNYB
	yZYN05W9/f4vXW3glBhmfDzvoTNGL6F5vnOB9xstoW6auOZ4T1bNR89lrFb0sTLzQlluEOYuARo
	KQyfZuMSR9F9wi2n/VRjW2e0w6Pql3pFiiKh+/2Fq052XOmvfpE884D3G6qsg0NCb27OgotWiQX
	M0ew
X-Received: by 2002:a05:701a:845e:10b0:1b5:4b48:b9ee with SMTP id a92af1059eb24-1b5d70febbemr2669344c88.26.1796409168625;
        Fri, 04 Dec 2026 10:32:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/18] python3-aiohue: Upgrade 4.9.2 -> 4.9.3
Date: Fri,  4 Dec 2026 10:32:29 -0800
Message-ID: <20261204183246.546189-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134067
Content-Type: text/plain; charset="utf-8"

Keep idle connections to the bridge open longer than the keepalive
interval, return room and zone lights in the order of their children,
and try https first when looking for a Hue bridge.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-aiohue_4.9.2.bb => python3-aiohue_4.9.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-aiohue_4.9.2.bb => python3-aiohue_4.9.3.bb} (81%)

diff --git a/meta-python/recipes-devtools/python/python3-aiohue_4.9.2.bb b/meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb
similarity index 81%
rename from meta-python/recipes-devtools/python/python3-aiohue_4.9.2.bb
rename to meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb
index f326ec8c55..edaea9b3e3 100644
--- a/meta-python/recipes-devtools/python/python3-aiohue_4.9.2.bb
+++ b/meta-python/recipes-devtools/python/python3-aiohue_4.9.3.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=dab31a1d28183826937f4b152143a33f"
 
-SRC_URI[sha256sum] = "3f1e0e33b5f9b4b75b305d852bea0693234acb669cb9d1625842755a28203462"
+SRC_URI[sha256sum] = "f85f136702321e24c8f467c2d5623b82b22cc422a59ba15dfe45fe9d44830efa"
 
 inherit pypi python_setuptools_build_meta
 
