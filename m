Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17786.1797503802009993381
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vd0HP2zO;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387486ad5abso944181eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503801; x=1798108601; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0waCsPOmD8bWJVlxYSECtfEPxPaNBYTytUlNe5h5TIY=;
        b=vd0HP2zOPgxZHtxhLboBkPml+pzIGRAIzGWjxdeHTHSxO6Djwv9hWI1c4JLrKf0bgC
         j6vVrE7FQoj4oECmu5YmoJ8qkMD0ZUKT6goASlezLM4n6VMlMp+gqK87nIGnxBC7aJhQ
         CPjR4IGwrEVa0wJkqhNuKhjOtpKUZLSBi1MKcPZO564cyRQDbmUiA4kgZp2pq3GOtKvy
         8lJF1pY+fb7RsFBsmNk5/X2z1dWFhF5bbPPowuTX2rQ5mtuBZtKdVloXnZVuXZcF8LoP
         4wWw0iUDXzP3cq7LeSZLhRKDOikx6Ff9mQqFi87K8ERt4pO4ezQthCXck2e1wzywVgIA
         icSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503801; x=1798108601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0waCsPOmD8bWJVlxYSECtfEPxPaNBYTytUlNe5h5TIY=;
        b=wZuPffYyZmvjGx03yMuMsOrxqS7cdypmkZQwnB1jHVdocz1BieoFj0C8RyCiMWLklS
         KWaw8Ht8H4JXB1uzUU0yNWs5g3cvRgV11UihLSSUzgEdutAnavsA/HitVJpl/sVAyGrC
         8RPAo0aJDVEk/PuEdBu24z8ijBTeDPV+oQrLKv+JIbMJh5sPf/Hqi94qtFBoKg8PvnbL
         6Snql1jlw5OQL8HrQL42HxOnIKSBjqLalzdF6H2AIDCXYPUPkYheH7w3wylU/4e8IptV
         837pqKf4/RD5LzhLtnhK7suMbOhD2sKhrD8sHbT6aE1k+MPkAvcOywkMBDvrSuMyfaZZ
         UyZg==
X-Gm-Message-State: AB4q+uG1/9VyEu5nCXGMs8TuLTijWqETPUq/2xRNlpdF78d1UCTKx9ta
	Ug5XCrs4POiZOm6Btz1oCkriBkIlAEyKEtSlzMYg9TRleGbhZ0I6lOWlzQwHkiccSyM=
X-Gm-Gg: AZFdTZePtgYoHfffm2J40oVpbPKzrxX30su3cHMD/PoOYXXOZCPEHpWy2YbU1D767Lh
	lphBuEt+x6r1dQAIC0pXArHi+xVuUXx1Ssp6uBaA2/bdy5VhdDP45ut51LGPNWfm4fF+3CRkeic
	PuqaHjJssAUiVUdr4a1Oh6YyNhMF4KLFEJ7VXFj+LYYgjJL5sgJjxAm/AJu42ibJogz3p9CgtNI
	ry4QnjXUbRi7UzDCvSjQZIev4HKvJLkR46T+Bcprg9SwPqwC9JdppLXDKkPP8InnCK1ijDA7L0M
	Ag/e0nJ/Q3kEtDr5V06N2gs5O2UmavQIedA0d3TjwAtVQlTiLOZAHj1jVWXyWkatr1I/yD454cX
	/M4Rkg6b+OyonlPD6xz1NsQqEVun8z4ZX0R/hD53jBUCMSFq4rl12xrmee7217zCPPKeFcUKXPB
	kJeilRHZDTBbxqdGLQgmMpQJDBXvIrYQrliKXGUCVop1S5U4m28d19P2l7OX6GMO/oGwtwbPXqV
	lA1U3LYkQqx54+wUrc1XeNAvKlJAoYD+7ojnQpwGGbweYojAhxecQYCGKlMM+srMkKgY3rYTlhT
	S2PxfkzIQ8RaQ3OpkygLcWde4Tr3Ot76ntwDMDR/uNlCCza8fZ9kwmK/FufIxQr4xilpJ4ClhWj
	+hlWVQ1CyawiZz/hl2MPNC9bE/OG5ubb1SyIhM4nx6K7gIkiehn5ub++4PmULn7X0SVzNIW3tFw
	sc3KdVpzuEOmwDPzoG9zpsJWZuL3fivEgthWaQY5QdV6YKF8082f2QKMe7fYQGaJBSpz/BIQzsc
	1xmrNdshPevTPQUmOV416XjRjRMrE212YZAYLqNjKXm67znY3GO8OXsydJc1zjPyaOvhdkf/rOa
	qEZ54SHdzzfNiL2YLM7auOfWhw==
X-Received: by 2002:a05:7300:5408:b0:376:b957:bfb with SMTP id 5a478bee46e88-38a725e3725mr1665749eec.17.1797503801210;
        Thu, 17 Dec 2026 02:36:41 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:40 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 26/30] python3-filelock: Upgrade 4.5.3 -> 4.6.1
Date: Thu, 17 Dec 2026 02:36:06 -0800
Message-ID: <20261217103610.603544-27-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134592
Content-Type: text/plain; charset="utf-8"

4.6.0:
- Type checkers infer the AsyncReadWriteLock / AsyncSoftReadWriteLock
  subclass after acquire_read()/acquire_write().
- SoftFileLock reclaims stale locks on 32-bit ARMv6 Linux when atomic
  file exchange is supported.
- AsyncReadWriteLock uses the supplied executor even when it is falsy.
4.6.1:
- Less overhead for audited calls such as id() after the first lock use
  on CPython 3.12+ with fork support.
- Build backend is now python_sbom_backend:hatchling;
  PYTHON_SBOM_DISABLE=1 builds without python-sbom.

Add python3-python-sbom-backend-native to DEPENDS.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-filelock_4.5.3.bb => python3-filelock_4.6.1.bb}   | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-filelock_4.5.3.bb => python3-filelock_4.6.1.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb b/meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb
rename to meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb
index 74c649e58b..3717a79393 100644
--- a/meta-python/recipes-devtools/python/python3-filelock_4.5.3.bb
+++ b/meta-python/recipes-devtools/python/python3-filelock_4.6.1.bb
@@ -9,7 +9,7 @@ CVE_PRODUCT = "tox-dev:filelock"
 
 SRC_URI += "file://run-ptest"
 
-SRC_URI[sha256sum] = "d61a1ef06e7eb38e07eff592fc365bbb57e1811fc3f916cd571518a1f2743f60"
+SRC_URI[sha256sum] = "b72b07931ad7e6033dd8c056d539727a97ada691de0b78cdc4c6cdc917fcc5c0"
 
 BBCLASSEXTEND = "native nativesdk"
 
@@ -18,6 +18,7 @@ inherit pypi python_hatchling ptest-python-pytest
 DEPENDS += "\
     python3-hatch-fancy-pypi-readme-native \
     python3-hatch-vcs-native \
+    python3-python-sbom-backend-native \
     python3-python-sbom-native \
 "
 
