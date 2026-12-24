Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4809.1798097498698210249
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lpwLTQAv;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38abd922fc3so4111964eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097498; x=1798702298; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rRc9FoLNEwvaiSykvxA//umtUtAsupRvMkqaEMtEY8A=;
        b=lpwLTQAvxLAC9BUrLW69LN74RjS6JEgHUjO411l3J8STMqaU+OVnGpD4bqGhB58o+/
         h5rhTO+Pcd25aL2A6YOJm84UYn0gxVOF9eirpaHqVdU9kar3+k/2tkK69rWrlg5i9JeC
         eNYIfunimF9AR6+X5C7/Mpu1W3bq0K2VfvlPXgGyHmHQW77sIYjII8ERyfQWg3YOyZ7b
         JIEYccBnqWsMMr8B+WHNlee+sI6hb3WRi1urd5rZdL7LyyX8agWHe+wxN7ZTbEx0yOti
         hPMR7VW8nEqg0PzCzzAKIle+CSMAKInsy18TZxHKgm3y0ZoN0voN3S6GNIHn/dxOt2BL
         EGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097498; x=1798702298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rRc9FoLNEwvaiSykvxA//umtUtAsupRvMkqaEMtEY8A=;
        b=0LpoQ+FxytEdThrjq0W1f7vgiMCaCWpUEdkeDdJ5jiD1i+GkcJkyEkZ70+T3fOLFIO
         046Bz4F+17FcIFjoLTo0aAede0F1VUB/NgjW/q/vxWJUzdQ07C3T2qJDc0lmVKniPL3M
         vRU8mKu5vsxq2bJMm7/lRVf+p/kvBSoAqsPLKZUxrMCord5GsASyIFJPv1hTnlexir+d
         YIqTM2ScgMDR4dv9B2KFo3O1ZMc8b+Uhnuel3awaN1ZQjMTD4b8C8f/b0DifSMg5lpiD
         6fVga0l9sFDgGe+Rcsg8VzNL7iAIDPBpAWnGWJcyaHR0XUxheFlc2GQ2adeByj38aoeN
         BaNg==
X-Gm-Message-State: AB4q+uG8R9AgU7DmHXZHqbBMh08Aam62aE7Mzf+leDOqe6d8rzhUqxj3
	Kx6cmtq0V8SCCiNHDHuDuyAqpms1pqbEkaimcmACZ+HROOmvA+6uTP5dOWijQ2z7aYWwiItk
X-Gm-Gg: AZFdTZd5OBXHJuLwe3lsNqQtZ5XfTEQqueg4XZ01IFPbtlpRz2u5I7of2A4jEkVb9Im
	T1NRXz+MIlDDpCgJMPfn/jrRoC9LBLETwgHIHS4v2GvWiLoPmpKJwITuPbqZIuCnL5iQo77YwJI
	VGwBVcCxoiFR7REKa3HekFtkhxnvSZfwZhafLvDFalEMW3vc8Zp0L/Eug/+AraE9XTjXjOck5I8
	SRnGOBvaA7NLs7Vl+5fU/rBOtdyFS4PlWAORC6bS6tcwD6n6YhLD1TFF1l9HV/tktTXG0yGn8Vx
	HlAJ79ptwdhRrEF4NPubaFKjdNmejm8rpaESJYmDkCyTMZclaHfTf11m9t8654vP0I6X0zbKOLG
	CMDZ/ilPQbfQrOJpSAjJkLBiyU9AkgSvUdU+b116QyZJxQ9694oBFvJ4+hW6dGVOCZa+x16LTuS
	3+5GjW1tHGTe77OK5m+WRB4YIQvE/xep3jgclyS3AJisux8w1a0CbqHpFHvArRunK6dez4GP/3X
	a0JuKmVj2z705LyIce9CSFQ3dqdWAnAHRDe0TwpKikO7MF8ZDZ/WA+wCaCkpG5SsuitPqSEcjNz
	JDn+AugdTHEVQIcgMp8IU5ajG7x6J1gcOKZq6sJ3GOiE600G94x4UY8rIhEnQNJhGtqmKYZtDrx
	Bl2nYg/rqNPlycJn76rdQKheFFqidRDRr1TScvRC2Nmg2UgrOo2++SE9bCxkgknlqTHDdtpd9tB
	+/O6+rOqk4euuOmjSx4MQRKbHmUPKsyv1nWuNc3ciYO1r1r0lx0PVTKTMwDNW+JAsFSQDVjmEDm
	T2y4lmw4Gaye/gDfVcC0wBmzal3wl/CVXHryI4ozeQ0OnDMimpKbUIbZTCnUZaIROGtHub0wUIr
	/uOqntBJuNIxWcA+IZjkz24YPg==
X-Received: by 2002:a05:7300:7312:b0:386:bc19:6a30 with SMTP id 5a478bee46e88-38b278b98b8mr11108062eec.20.1798097498018;
        Wed, 23 Dec 2026 23:31:38 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm24235196eec.15.2026.12.23.23.31.36
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 07/10] python3-simple-websocket: Upgrade 1.2.1 -> 1.2.2
Date: Wed, 23 Dec 2026 23:31:19 -0800
Message-ID: <20261224073122.706846-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706846-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135005
Content-Type: text/plain; charset="utf-8"

Fixes the check of the Origin header when the allowed origin is given as
a string instead of a list.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ple-websocket_1.2.1.bb => python3-simple-websocket_1.2.2.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-simple-websocket_1.2.1.bb => python3-simple-websocket_1.2.2.bb} (83%)

diff --git a/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb b/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.2.bb
similarity index 83%
rename from meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb
rename to meta-python/recipes-devtools/python/python3-simple-websocket_1.2.2.bb
index e9683ff2b9..c590eb6d00 100644
--- a/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.1.bb
+++ b/meta-python/recipes-devtools/python/python3-simple-websocket_1.2.2.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=9d272c9fe2437531b5bbecf4fcc82e24"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-SRC_URI[sha256sum] = "f2a6041bbef09314e3d9a750c073d883a97712b18b9a6398575519cedf73c023"
+SRC_URI[sha256sum] = "740d281a7463ffdcb924b4ac8e02b08a2b117fcee4379f7dfc465939a2cb72a4"
 
 RDEPENDS:${PN} += " \
     python3-asyncio \
