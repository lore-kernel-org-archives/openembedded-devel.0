Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70271.1797233324800515113
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=f4MTnTab;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2dca7d39so6138eec.0
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233324; x=1797838124; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGrOH7XfFDTY27Xsyqgp1d85P/+aHBtASi5CHcivJcc=;
        b=f4MTnTabUSuUHwG0MXy4nsR6YvFJsy7DQTDxmifPhR6BKe3Jv7MtMo9BDJOVmhTQni
         OB81A3UqOeFJ6zMxLFlsHWrDbTJnUfkmS1NO+OhkS+48uYlTmZGM6GxxUrlvA6OmQ6Em
         XhfXCbfu7BTLCLfJv3onrAWN69+u3hWQGTRu0OT3hm9Ro0SOqIHLSPmweS2ZLn/7LwMV
         LCF/W3E8Gw71GGxjCpM5JHz/PoTqTPYwjTfnDBi4LpPzT+wxKGgnlnSydpoIVAw/wMEo
         lexreXnmlIdyj8rZWTTmxipIdkhSmwOWM/vXVEv1LVOasKZHUXuqIvqtkvTJPI9sSubr
         wOKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233324; x=1797838124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uGrOH7XfFDTY27Xsyqgp1d85P/+aHBtASi5CHcivJcc=;
        b=tgil4e5nmS4EEabrFYC2ASLYTpvqqNmjejD0agwM3th49/AJf+aBwAzBQNiUE7tVY2
         O6DSDd7QvELV9DCJyjBzpJAI/p10IFMxE7bVDxeq7JUg/35pvDHkMnF/2a3BQGtnASow
         faYi9CCH3ZgwyQpy0KelhcETUtTfKiHNF4nl/7Yesp2W0m6/m3KXpKsBdldRMyNWC7NV
         olA2uvi+T935fv2RmlHHux4Ee9NTYvFvyDuQmu4/rSnSnmneq28A0Y1u4qAMGBpkh/ZQ
         NGAC8eNQoxNjPrQdAF+De+eq+NLx4YlnN9U8NcKbNlakuXzFFU27tPjr+z0lEhPJ66dP
         WVvQ==
X-Gm-Message-State: AB4q+uFEP18Ov7lkyrR361gxYEGYI11w6XSkSa6bdJ3a8nOHJi2B4pT+
	dgCkxfd7EE6qUw76CzUy+iOTbLifz0kYUw2pa5/R8S06CDNXctcLn7+MgQgAPHqFhjQTZNBi
X-Gm-Gg: AZFdTZcdKxKVM+pfKU8EZe7u89I+FIvIPeX6Sre2Bcpru+/g8d/GTHq7Ipr59i6Cq0l
	vI5/rC5K0eaJUfIj4QVgqa1mL5t8OMpnCdjdTS1c1I3f/SboTVJzL1Vvexe4ddsQfFAWQ2HnHE0
	tSvbdofp0QlmjE2a0/mjpwJdhAsR/4W4XygUlDnrGd3DXDJ9hxKCu9sz0mPdfF/F4Dz7ED9eD1u
	tE0wvDcUAYec1Gi59a5ar3d6zg0dxCURDI3wxtSjbxOc8gflPJ6/jplaTt/tWAqH8MLyWPAaOJz
	9efNjBWfpRCt3a2bKNTMlBDY+FQkuhHc6EXPAcqUHGqM3+gdGndDXNcmjCx1kfUQ0aqSENg/m4z
	5okdIuBeGVtPg1I90oA31BvEyw0lyc7043X42tY/m75nDKIJVOerbSmZvSAdbab3VcDw99xnY2s
	spgfIOd6XDRHLaKAqbfOLxFo6hc/5Jk8NTalBRcKLQb3o9qyyB3yvGXSAPvPTv01ucw0fK7B9LJ
	3PevaIqS5nSIzEet9g9srwbCpzhCdQEdNFw1AQfe/2XUtLjuj93MHoTvNpX8HX6RGKKdJ1yWZoK
	u1svF+J4L9O8LBGr5NRoMA0dFT4Gq3xdhcMcpRzSTVKcAHp75w9Q7bVj4gZmfryH3/ezjLELumq
	vO5A+PtOySRjJ8OzXKO2oNPXO/TmEQcN3Zlt2QGfdLxh/+FyJaj9Zv0IBfdLqZQmx9dTrDPSgZB
	NQ26ixBZCx94tDYfOVEqedkVQrYN2niRXUS/6DzYfgh2DTt5tCzwW2Gy7xu7icKkBj5MU/fNv7x
	DreErbBHy2bEOYaSrtJyBVOX0DkN1MQ2MY8xMOQpvl1ijUiLOuq0YllierO41NEEeGZnU9i1zRF
	h312b8/Mv8nNbjL2WGvzEU0A/A==
X-Received: by 2002:a05:7301:650c:b0:389:eacf:dc26 with SMTP id 5a478bee46e88-389fc99a7a8mr6722966eec.36.1797233323950;
        Sun, 13 Dec 2026 23:28:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:43 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/10] python3-pyroute2: Upgrade 0.9.7 -> 0.9.8
Date: Sun, 13 Dec 2026 23:28:32 -0800
Message-ID: <20261214072837.1844204-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134421
Content-Type: text/plain; charset="utf-8"

Fix a remote code execution issue in the plan9 server, raise on
NLM_F_DUMP_INTR, drop late netlink ACKs and decode the basic ipset
ematch in tcmsg.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pyroute2_0.9.7.bb => python3-pyroute2_0.9.8.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyroute2_0.9.7.bb => python3-pyroute2_0.9.8.bb} (94%)

diff --git a/meta-python/recipes-devtools/python/python3-pyroute2_0.9.7.bb b/meta-python/recipes-devtools/python/python3-pyroute2_0.9.8.bb
similarity index 94%
rename from meta-python/recipes-devtools/python/python3-pyroute2_0.9.7.bb
rename to meta-python/recipes-devtools/python/python3-pyroute2_0.9.8.bb
index a0abcd2514..902ac53c7b 100644
--- a/meta-python/recipes-devtools/python/python3-pyroute2_0.9.7.bb
+++ b/meta-python/recipes-devtools/python/python3-pyroute2_0.9.8.bb
@@ -4,7 +4,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=dccbff78d7d79ae7e53953d43445c6e6 \
                     file://LICENSE.GPL-2.0-or-later;md5=b234ee4d69f5fce4486a80fdaf4a4263 \
                     file://LICENSE.Apache-2.0;md5=34281e312165f843a2b7d1f114fe65ce"
 
-SRC_URI[sha256sum] = "a678b098478c46ec51d6bf9a03c3cd2ac0172dffa590e9e8c1eeab633d0c17c6"
+SRC_URI[sha256sum] = "ceaf4a5920a9fa8052195a714013c5920ba7644c43c99c5be665891837c8ce2c"
 
 inherit python_setuptools_build_meta pypi ptest-python-pytest
 
