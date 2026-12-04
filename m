Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3475.1796349505578820161
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:58:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Xf9WBT5B;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a05b210703so247132b3a.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 17:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349505; x=1796954305; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTNxXnlv+ftpgFaA77E+yEBjzFPADOomgRZATfF6bX8=;
        b=Xf9WBT5B1SNA9RCY8G86/SKGzP5SE4EtV0ov+1hmJqPmpzrkOu/3GJc4pez1DEO84B
         7nbeptyC2fWDj+8Sg7HuyeKrR3H0Ox8TPW7qxrZhE9K/48U+Ag9rpePXfEJjW0J9rSV/
         s+P5zxX9AfBNCaJF/rZ3aUbQwi62hXhY9ImlJd21mq+NFYaqPT8nnZCxtRbfQWK/ZnO/
         uLZ4OF9gx59YKHNS6+WzThcsALpXYeHDvw+2Gg+rYEGl5aSaDyTZj7t5DVYmSI8L/5qL
         C1AQi+QZ8j+NpIYhIwYXd+D9dxdDAds6jiIX8v9/OUV6px3U7Jk50M+6ZFjTDRFxg2g/
         kMnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349505; x=1796954305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTNxXnlv+ftpgFaA77E+yEBjzFPADOomgRZATfF6bX8=;
        b=K7dNtrnYoRvRI/HgVUIgRwbz+Br8U5eEvazws+KSKosbn42oBqhMC84wtEzLqPQubY
         +u9vUZKDImhNi++Av6tXxXOdh/WUclk2ISuqIMY6EL0cyirEnLuIx3MNelwjgOXD7Jhk
         KdFc8i2g1gEfSO+A4n4WS4V96snYoGZhNeSsLG14slRfpAIg1LWLJVd0nMYs8ynDbDcG
         ddg3dYjvAqYEy6YHY2Hr3exR1767bBbNHVlvBMAhSCh9e8keTb4vYAsrdiQLxBydP+XY
         nkWNXDYmTS4b9dptKwbLmPGhc2rKDd5FpnnZ9VLKdJmEc1bInx6VzfJxuhgRuqEVgcvS
         v/Ug==
X-Gm-Message-State: APuU4Z82HBdUELnYvghnBlUZrLPCJBIC+Gjc68obNdEpirn2wA+UUwA7
	KDwigj2pypllPV5PJ8oqdmHXGjGFIeoOqpdrSGh8HxL6sevtch5S61+6ZgPOAXvo
X-Gm-Gg: AZFdTZf8kBdDdX4bSc1mUBSADhRsJXhYSgmnDisUmQH70Em9MfxcGB2QYmE7KdwbneE
	xA9aGrDYCnApHArrJJXU3LeWquGMqaZLz+QwHyVzu2040GjTTYZfrsBlgnIc2ZPtDzYLYOS4Pxw
	qFfnEeKF2Ycbwk80XFvVB67pkTVat+6DJaFL4kFx/j5V/6jkMTFPFlJuiBFwTQsgZlDy6rrAEf4
	81lNZdCBkPQp47oimc5m2bv6q3qzSMNGj8jXoMcXu61/RkbKtF+aH/xwQJEPDWqXG2MNZls/9e2
	OURxUr0Dd1xjtslhjaOIAFXspXkAcWRn21n2VNEs/Cm+tI/xvq9XZae6/dSRyOcq4/jBBvXsD68
	z0qvGQAjUyRhGII98QlDr51mU/7jh7G+ooH3C6dO7yRRB7OktoKa4elYz2m2BlVu1h5R5yN4JE/
	qgVQGOTwADzBGUeFVL+r7JejLXqjwmqBUvhCeDDLiPTqwcfcO1lMRZejQFpiY/GvI0OPIZViXo/
	tN8qcRErCmLn37SbYaGP36wj/Ts5I21TTRZhKMStrcsq5wtH06+SzZhyTvroCoxxOcsZzZi8y+K
	7F+Il18yyt1eFRobl9jBVA90sYYfIezeZTtZRQS8gz90iqQSmyTbbLk81cp/j5/vYIcHqhmSpyw
	9EukftqrG
X-Received: by 2002:a05:6a00:f0b:b0:88b:9eca:951a with SMTP id d2e1a72fcca58-8de2a69aa3dmr638604b3a.1.1796349504946;
        Thu, 03 Dec 2026 17:58:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm473370b3a.30.2026.12.03.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:58:24 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 1/3] ptest-pgxs.bbclass: install expected output from --expecteddir
Date: Fri,  4 Dec 2026 01:58:21 +0000
Message-ID: <20261204015823.7-2-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204015823.7-1-bbnpreetsingh@gmail.com>
References: <20261204015823.7-1-bbnpreetsingh@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:58:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133999
Content-Type: text/plain; charset="utf-8"

pg_regress takes expected output from --expecteddir, by default the
directory it runs in, and only then from --inputdir. An extension that
keeps its expected output there, apart from the SQL in --inputdir, got
no expected files in its ptest.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta-oe/classes/ptest-pgxs.bbclass | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index fd2832085a..e4dd4c6c07 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -31,6 +31,7 @@ EOF
 	conf=""
 	opts=""
 	inputdir=.
+	expecteddir=.
 	schedules=""
 	# REGRESS_OPTS is split on whitespace, so an option whose value
 	# contains spaces or quotes is not supported
@@ -39,6 +40,7 @@ EOF
 		--temp-config=*) conf=$(basename "${o#--temp-config=}") ;;
 		--temp-instance=*|--dbname=*) ;;
 		--inputdir=*) inputdir="${o#--inputdir=}"; opts="$opts $o" ;;
+		--expecteddir=*) expecteddir="${o#--expecteddir=}"; opts="$opts $o" ;;
 		--schedule=*)
 			schedules="$schedules ${o#--schedule=}"
 			opts="$opts --schedule=$(basename "${o#--schedule=}")"
@@ -53,6 +55,10 @@ EOF
 			cp -r ${S}/${PTEST_PGXS_DIR}/$inputdir/$d ${D}${PTEST_PATH}/tests/$inputdir/
 		fi
 	done
+	if [ "$expecteddir" != "$inputdir" ] && [ -d ${S}/${PTEST_PGXS_DIR}/$expecteddir/expected ]; then
+		install -d ${D}${PTEST_PATH}/tests/$expecteddir
+		cp -r ${S}/${PTEST_PGXS_DIR}/$expecteddir/expected ${D}${PTEST_PATH}/tests/$expecteddir/
+	fi
 	for s in $schedules; do
 		install -m 0644 ${S}/${PTEST_PGXS_DIR}/$s ${D}${PTEST_PATH}/tests/
 	done
-- 
2.43.0

