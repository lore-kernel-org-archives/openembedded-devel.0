Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24118.1796918689088092224
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 08:04:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=X1J11ZtL;
 spf=pass (domain: konsulko.com, ip: 209.85.128.52, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so10600735e9.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 08:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796918688; x=1797523488; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pZa6l2wABjCpScWRTAODmQOQ6Bzm4kHT+AiowJC1uDc=;
        b=X1J11ZtLjljbsNh0gu6PEHs0Rske+oTagz6sP+wmqvB0zSBuaDGlzDZ0HcBd53GAwf
         NAL4voqaj9wNwWuMIQCBWlxrBMvdK8AGz8xkX8/Ih9tVgUcu/Aa8a7gbwJ2juvJjnj8r
         ZiDG13DaJjB90PZ6DGPUTl3o6AoB62NpgrVko=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918688; x=1797523488;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pZa6l2wABjCpScWRTAODmQOQ6Bzm4kHT+AiowJC1uDc=;
        b=fREEFuGonDFrlB5yd/1ERdllJmfTaBYNEw6uhE2rUdrQuybRo0uE1cZz9hgmo3sung
         xGBTBXx3ZsaLtE+j4db+Hmy/pqDu8kVxKTmcTxanRnst4DNvMN1uUB/xxeYPrmkwpThg
         TWSZnSJKW0gNI8gCAwUr5lSadVQKzVUIzzJ5699qxr+G/zyGqcaaLx2ofctPG3inOufG
         Ue+gogW3DbYswpbWkt39LM9d4KxXZqFKlca0ZY77q0ac8FPcF6nRTTZV352e+4m7WlD8
         FTR/5AUDKKiNzJkf/h1dbrIS3NvVigXjtRSgx+uexb+T7hA4Hq4tUBqdK3tieykoKubw
         b9NA==
X-Gm-Message-State: APuU4Z9E4wQZkFdTsDDjQIOj55V+rTc4w4y5rRi9VQ/JAARTsRkKpY/a
	2HapOAK6Liu/pKzUlJK05QqntuRnQD7Fdial1CY8nixjZt0Z/t/lyA7H6h65obmNFEV2VSAZjHv
	eZjGM
X-Gm-Gg: AZFdTZd80ibuv4hjKXoCLsaszwonSYCup7i+THjNLH/LmoIK+/nve5kRFAwwcm43t06
	oGmwsWgTVCcLoYpcfONIALec+gJ5ImEPAaelAGeMtDqL9EgT9A+EptK8bj9DO+tWzHgxaBpqYqP
	CVXw0+2RdXWDzmQ8lAiZnqMB/oyuvKMSlX/vV2h0rTVJfc6EPSno8zBFZq+SOCxuq16m1hcu2Uz
	QaGgiplgCih+nrv2OqTlvIwlN90KKxqYt+sbr7aKcBHModHJJVTQd+9GRsQ1GQYw5+6RDIvMMW7
	I4NznfmJ+FY0pHcfGvUJYvmN47USHRR9wlKkACKDBBQ/2rwtJJlVO/931bGUYht6i4kZ66BBME7
	MViMNjW17Xyuuqu/k8V99tfXKWljKg4auHur0k3djBMzsZbBlIJm4RjmQscq7KXlaEurW20UBFJ
	2z9EIkqtV8itZOdvYiekPshn35bxiSBmSm1yo/FCAR0ep2ZU2NK0APm33OSiLKqVcy4PsaAMQqe
	ET0Q2kR934+wLBs1HLKRnyo2quzvF3N3FSQvBi2jKjeHi7LYNlfkRSJZk/ucfIjWnQngq2AVv4j
	KBDwTFq5CwVZeXtY0zuft3i4KRSA2QJGRgMwawEeRfxsIHHL1HNfVh04s2btybPJSeHx1CyIB4Z
	HE984E+wxIh2TVjPqoN6HoNIEjb2Nd09CWFsiLbwQukt+9LBK5lwEsA==
X-Received: by 2002:a05:600c:8b70:b0:4bc:1d2d:840a with SMTP id 5b1f17b1804b1-4bc1d2d86f2mr47465455e9.5.1796918687722;
        Thu, 10 Dec 2026 08:04:47 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b6dcbsm70465385e9.6.2026.12.10.08.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:04:47 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 5/6] ser2net: Upgrade 4.6.10 -> 4.6.11
Date: Thu, 10 Dec 2026 18:04:40 +0200
Message-ID: <20261210160441.1619112-5-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210160441.1619112-1-leon.anavi@konsulko.com>
References: <20261210160441.1619112-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 16:04:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134314
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.6.11:

- Fix one security defect
- Update the meson build version properly.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../ser2net/{ser2net_4.6.10.bb => ser2net_4.6.11.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.10.bb => ser2net_4.6.11.bb} (92%)

diff --git a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.10.bb b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb
similarity index 92%
rename from meta-oe/recipes-connectivity/ser2net/ser2net_4.6.10.bb
rename to meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb
index c2fae4b7f3..ad05601963 100644
--- a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.10.bb
+++ b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb
@@ -11,7 +11,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/project/ser2net/ser2net/ser2net-${PV}.tar.gz \
     file://ser2net.service \
 "
 
-SRC_URI[sha256sum] = "b6b6128be60a789900d6918c32dcad422a3f111b15cd6d268873991e4e3d131a"
+SRC_URI[sha256sum] = "0d941b70b1f52e51f0bf32c346acb211feb4bdbee9bf55001371779a16266539"
 
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/ser2net/files/ser2net/"
 UPSTREAM_CHECK_REGEX = "ser2net-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
-- 
2.47.3

