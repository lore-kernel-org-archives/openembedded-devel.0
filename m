Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2085.1796322898945850582
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 10:34:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JxQhUJHI;
 spf=pass (domain: gmail.com, ip: 209.85.210.169, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so66492b3a.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 10:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322898; x=1796927698; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hn3pa8a7HxwvW475i+xlP4JwcRqIdsnH1eX0dKtkENk=;
        b=JxQhUJHIrn0hLTobUWpFPrg4mfDcLcbAV/23oXlEeBJRMI7viMIwNtFdVkw06TU0Tk
         izldQLR+Zt8wDtmltikb4lZROiHt8QCL6aFb9l3EuNC3+2iRR86862ZfPyXUQUr67VRF
         +RolLjXAfzCp3JNf6ZXAGUQHgQ72yMnU9HtYmrA4ty9e7q2L8HjdfrbUSdRWLM/eGNDB
         3qfY/DK8blmE4nw27X8IjjMfEfrdgXE3z7t5RMF+KFkhb91E4xAtSSMzqaXsqYvOzTu+
         1fALz/Tr0dXzCEtEnIX90XMp/H9vnaapqYOPA0Cm6/kbRVhlliRD4vOWSm3VTzDXS2os
         NQRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322898; x=1796927698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hn3pa8a7HxwvW475i+xlP4JwcRqIdsnH1eX0dKtkENk=;
        b=pRa7dyNmD67SUlG80e/b76t/sU6ggpLVnRegSD5hueLSRj2sMXeh8f0h6l15YlA5JC
         tnKTRepI3Gs3MN+YZXuNBvM9dhtv6m2MlT7FblrZ6U09jgDATjuNKiTEmxl+/S2jcBfQ
         OLU3jIizL3DBYI6eMph4MkcPTSP4ZVIXOhegUkCLDnnvxt8Al0DMEW80RWs//RvYXCkG
         xFeV09i4DL46s87HPr3kKpcsHK0doj/ONnLyjLDEx86lUs8+mJv/yb9dsgXm6F9bSxxm
         dtpX0GJNTgXGYWfYxvsWR7sPaQ16HPSYMsRPtyaY6lqh277P4fTDUQLTjSDUxHsgpUeZ
         Q5Vw==
X-Gm-Message-State: APuU4Z+xoeQhP29iBn2qlHS4kzykyBfF/t/FrsghLGR+tgA0pcD1FrKu
	LO/UY5kwEEZS7HyQqN3kWLA7so58Yd5Ibhe104QfUou9vZIUJcU1oFSuvO/5FXFj
X-Gm-Gg: AZFdTZf4F1Ij5HGUKXQtObli+phF4GPvWazSda9JKfVIK9COfRoOHAupO0cJfpIp/gx
	+o5TFWzb45jQsG9QTMx2TwBfLeca2zi39oRSyzD2dDpkOntSz4aOEivUO9h7p9ixOmcOx8phbfH
	aw8SMvBBJfjJmxbgOB6tKKAXCysSo9Xp3feafd6FJ/1FYv4abE+1SuFDNdOt6vzOQSHrri+/9bZ
	R9oENy6aO9em5UFecbfMGVM1W7eRcGfpMiFfYRrtlwLpkGPg65TXUjwYlq4qIrMZLDrnXc8Tc4p
	jTN4ijlRWB7zIgjB/YtSXxJWyIqLUYeh+8IJWdqW42ZPb6Kje2zw24AwLBA2rqLWba39HNZ/OSR
	UldGQb5w4BwbG7x0tMGsgt7vz8t4bpvc3/22ojXuNzC2LCDlhdJ7QUBa+65J3TjKezrq+rwYer8
	SwLGIVeCJrhGHAE3+BSZWxV2stU0ytUg1i6oRYkXBEbx2FY369C95i7Ez4VcnEbI4tHHCRzfRn+
	WZ41PMKwxjwDadONaiuMJuwmS5py+D7QlP3ZmH21WpdSSSKybbrseEbBAAXlO6chyxdcaABBDL0
	0rtLzbg95dpYsm60K0ClMqFSBrutQ6EZ8Bagj6+t3J/IkOdEDed68Exejg==
X-Received: by 2002:aa7:8503:0:b0:8dc:aeb3:6819 with SMTP id d2e1a72fcca58-8dcaeb36922mr2429512b3a.38.1796322898170;
        Thu, 03 Dec 2026 10:34:58 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([65.7.19.138])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm23830146b3a.34.2026.12.03.10.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:34:57 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH] ptest-pgxs.bbclass: read the tests from a subdirectory
Date: Thu,  3 Dec 2026 18:34:56 +0000
Message-ID: <20261203183457.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 18:35:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133988
Content-Type: text/plain; charset="utf-8"

Some extensions keep their regression tests in a subdirectory with its
own Makefile. PTEST_PGXS_DIR lets the recipe name that subdirectory.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
A pg-repack recipe that uses this will follow once this is merged.

 meta-oe/classes/ptest-pgxs.bbclass | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/meta-oe/classes/ptest-pgxs.bbclass b/meta-oe/classes/ptest-pgxs.bbclass
index 8e1eda3602..fd2832085a 100644
--- a/meta-oe/classes/ptest-pgxs.bbclass
+++ b/meta-oe/classes/ptest-pgxs.bbclass
@@ -17,6 +17,8 @@ inherit pgxs ptest
 
 PTEST_PGXS_CONF ?= ""
 PTEST_PGXS_CONF[doc] = "Extra postgresql.conf lines for the test server, separated by \\n."
+PTEST_PGXS_DIR ?= "."
+PTEST_PGXS_DIR[doc] = "Directory, relative to ${S}, whose Makefile lists the regression tests."
 
 do_install_ptest() {
 	cat > ${T}/ptest-pgxs.mk << 'EOF'
@@ -24,7 +26,7 @@ ptest-pgxs-vars:
 	@echo "REGRESS=$(REGRESS)"
 	@echo "REGRESS_OPTS=$(REGRESS_OPTS)"
 EOF
-	vars=$(oe_runmake -s -C ${B} -f Makefile -f ${T}/ptest-pgxs.mk ptest-pgxs-vars)
+	vars=$(oe_runmake -s -C ${B}/${PTEST_PGXS_DIR} -f Makefile -f ${T}/ptest-pgxs.mk ptest-pgxs-vars)
 	regress=$(echo "$vars" | sed -n 's/^REGRESS=//p')
 	conf=""
 	opts=""
@@ -47,17 +49,17 @@ EOF
 
 	install -d ${D}${PTEST_PATH}/tests/$inputdir
 	for d in sql expected input output data; do
-		if [ -d ${S}/$inputdir/$d ]; then
-			cp -r ${S}/$inputdir/$d ${D}${PTEST_PATH}/tests/$inputdir/
+		if [ -d ${S}/${PTEST_PGXS_DIR}/$inputdir/$d ]; then
+			cp -r ${S}/${PTEST_PGXS_DIR}/$inputdir/$d ${D}${PTEST_PATH}/tests/$inputdir/
 		fi
 	done
 	for s in $schedules; do
-		install -m 0644 ${S}/$s ${D}${PTEST_PATH}/tests/
+		install -m 0644 ${S}/${PTEST_PGXS_DIR}/$s ${D}${PTEST_PATH}/tests/
 	done
 
 	: > ${D}${PTEST_PATH}/tests/ptest.conf
-	if [ -n "$conf" ] && [ -f ${S}/$conf ]; then
-		cat ${S}/$conf >> ${D}${PTEST_PATH}/tests/ptest.conf
+	if [ -n "$conf" ] && [ -f ${S}/${PTEST_PGXS_DIR}/$conf ]; then
+		cat ${S}/${PTEST_PGXS_DIR}/$conf >> ${D}${PTEST_PATH}/tests/ptest.conf
 	fi
 	if [ -n "${PTEST_PGXS_CONF}" ]; then
 		printf '%b\n' "${PTEST_PGXS_CONF}" >> ${D}${PTEST_PATH}/tests/ptest.conf
-- 
2.43.0

