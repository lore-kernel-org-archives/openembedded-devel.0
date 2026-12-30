Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8704.1798599044590771085
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nkxY8zOv;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2963089eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599044; x=1799203844; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddlYl2e64Su2eTYo8ovRH0n/y07+6Wn668Gh9Yl9ABE=;
        b=nkxY8zOvEq+egtRQiiHZugK9gL5pOW2W5pFtsXoGjJ6rxr+s6QRnc6Cnu991W55suf
         UIAsxqzVjWC9x8NDqOPO4llcSpLKkwPU+v0vcNVvYlMOgAMb+eEmyDXqShTGUWm19D0i
         p/tli7IUY4KBOSoN0azSR5CiAnnNOWZNaqGZbYzX2fTD2Quo1hj1tpoW7mw2gSmx+Ry4
         C/es9m+uatjQez4e+7Oh68iv7llOIA1rna55NwrINc54lkcyT294rzfmAIU8Fkj+ac4p
         GN0yRpuroqLLHYwi2WvcqDLpJ6KVjpweRcwvKKjOrL1nj/EpcWXTgw7VkfejfLk3Cbkx
         qAig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599044; x=1799203844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ddlYl2e64Su2eTYo8ovRH0n/y07+6Wn668Gh9Yl9ABE=;
        b=bIQWrrUSgEyBkGr1A7Dic9QyMUwnaB3O016dn9nY9wcfR2kw1b3sYnInmhY85/uG1q
         Cs2OPiey9f2TWTIUptfNoZzp/cnCYA9pJHSEbE4iBkJ1YOjJcoxAvwYPt0gmzC+sB9ZK
         qqSlxAx77nerJjcd6ZkB+GztGqgXUexb6UFQS9dres240x7WKU2lmg1TSEYpAy3D3q2o
         ySyLPLHHqlO4mivN/sTW/95RwPxwIxgf1r0bWfzweDSCw7tzRL/aFtd+cT5fYTYTLKdf
         4Sq1d0Xcp2QEqmJPsnw5fuObegY4oX4Y6j0pE1oGB2a4ZWYXbaAbeErH2Ov1yteXvoyB
         HBsQ==
X-Gm-Message-State: AB4q+uFB7cDxrwqEWqC8rThoegkwOeCy2Y3tloSGnqMEHDckxrxWywaY
	Sf14DMVUYd1THBmCnKwZEGoOWKmKAG/umqQ8J9wMB+ocjnQHwMGd4WQ8NN/UxbJC2pM=
X-Gm-Gg: AZFdTZfBfqi32kD/ZMFa+iHjLjTIV2UspAWo8Kuj6eBpfHhQ+W/gQjYYTVXCsUsQLP5
	O+8z1JMZaU4/DbVUtJo+XCx/e9SGsTQj6R31CDycKIekGfKU87xpUzVEL8VemYl2EerBPpnmikz
	duCEQ+YkWzdVOgNl+s2kppzcR0b1T7XfZ9tiL2FJl0jJchDpWeHFOyxUQeqqMcdR2N48D306lio
	ckJLwhbKdI1/xiNiwMNqPX6WREccVjlOKlNU73frMlvETe3H/id1SMPNybEz5aekGdI8krMyaB7
	/gqnM1SpZt8cTumIsOYLye/qXdVpzK9Zwne9KI7U4jvmZKTW0/kM0EFjxmKWBvN4GMOCW4W70Nj
	jhGopMEosZRwhg6MigWfJq2wJ2PpfdWyIUPE1oinI7IWz82GrFYqjTDWLMji1HmF0DlsuRp3xqq
	TE/jR73Y4/HtUg/JvYc/U1gj365u9rFN/mvP91PCOqdiKO/lPQlgCFGZoN4W3I0qWFv6r1SYT9q
	HGSqv0ygo9DtYaKIRn2lIoFTf3v1gQPcGyHPYW/Ma/prlG8aGyApuaOH55cQXeuak3P1rU5a+Vv
	i+UBlrFMlCKE/NYtkGBma7jtKrtDG2apFQbbc35u3NVt95f7tCzQQURD+YzWUgwDNf3xeasYNl6
	DL+lbQSK69qIQQGHPFiUlX7dNoiY+UkpQU0XOPfFQHb/Jis0BJa7e7gou5x81TNGsil7bSGvd/R
	Eb+5CQUS/keV54rBw6hnKxdF1d8nq7JEqojeZl8tYNYYeMhD4IDBkspoUOndlpJB1OfDvCSQdEf
	GSmZbts2LfkLA2VoeNFlj0JNEJpE2GQlV8cvQHbrgtvzcygERYhlHTNZtMi8V8eXdOD2TlMqeTz
	A7UfFwWL2Ge/BDZJVg==
X-Received: by 2002:a05:693c:65d0:b0:38d:2174:1145 with SMTP id 5a478bee46e88-38d21741434mr19674209eec.13.1798599043785;
        Tue, 29 Dec 2026 18:50:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm47433939eec.26.2026.12.29.18.50.42
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-webserver][PATCH] netdata: Upgrade 2.13.1 -> 2.13.2
Date: Tue, 29 Dec 2026 18:50:41 -0800
Message-ID: <20261230025041.67255-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135167
Content-Type: text/plain; charset="utf-8"

Fixes crashes of parents that relay to another parent, memory corruption
in the Netdata Cloud connection and missing chart history on 32-bit
systems, and hardens ndsudo and cgroup-network. Functions of third-party
plugins can no longer reply with HTML, XML or images; such replies are
served as plain text.

The bundled SQLite is updated to 3.54.1.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../netdata/{netdata_2.13.1.bb => netdata_2.13.2.bb}        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta-webserver/recipes-webadmin/netdata/{netdata_2.13.1.bb => netdata_2.13.2.bb} (97%)

diff --git a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.2.bb
similarity index 97%
rename from meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb
rename to meta-webserver/recipes-webadmin/netdata/netdata_2.13.2.bb
index bd2d9d91f1..613c5515ab 100644
--- a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.1.bb
+++ b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.2.bb
@@ -30,15 +30,15 @@ SRC_URI = "\
     ${@bb.utils.contains('PACKAGECONFIG', 'go', 'file://go.d.conf', '', d)} \
     https://www.sqlite.org/${SQLITE_YEAR}/sqlite-src-${SQLITE_VERSION_NUMBER}.zip;name=sqlite \
     "
-SRC_URI[sha256sum] = "324f459aca8e9d7112c13c17aa8621d7b8f68d68016cf2840c13d3468859d869"
+SRC_URI[sha256sum] = "4316c6d093f29b867e91756bb1296c8ca5a64d9f95f122f5a2d813125453514e"
 
 # netdata bundles its own SQLite and CMake's ExternalProject would
 # download it during do_compile. Fetch and unpack it with bitbake
 # instead and point CMake at the local source tree.
 # Must match packaging/cmake/Modules/NetdataSQLite.cmake.
 SQLITE_YEAR = "2026"
-SQLITE_VERSION_NUMBER = "3530400"
-SRC_URI[sqlite.sha256sum] = "d18fa15aec74d8c17e1463f861095adc01b5ad190256acb4f91d22f0368d232b"
+SQLITE_VERSION_NUMBER = "3540100"
+SRC_URI[sqlite.sha256sum] = "387e7f6cad4797b17848c07d453dc6606917bb356a6cfe5a3abafd38c240c71b"
 
 UPSTREAM_CHECK_URI = "https://github.com/${BPN}/${BPN}/tags"
 UPSTREAM_CHECK_REGEX = "${BPN}/releases/tag/v(?P<pver>(?!1\.99)\d+(?:\.\d+)*)"
