Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39016.1798270101418672613
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dOgTbaaq;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a2a394335so5222490eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270101; x=1798874901; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GioAkB9MVgwFUNeE+gVyPxYPErHNeDSW3Y+wcBvheyw=;
        b=dOgTbaaqLRXfrkTkoEa4FZjnlYVVtKrHGjzljvcCYOKNT71pg+Bys/QgwhiQgaHiSi
         zvIWqCPC/WqfXtCN4qetVwdC02KCaZK/yYqSIy7z7iV9oTjkT1szkLw5OysQDwPZYAr7
         jNSu8bbzArajYDn2kpTLNJoFIO01YV41/2Vkndr5hCw/ygj9gM08qtYcSG/MgiXnlwcX
         MnNk+4W9McacIkYOLXker07U6D+MeUMSscEHgmuBKC/ZHCAJ0mO9OHejxGzM6Us37suj
         iZKSee/oQ5E4w6UqoE3j4vprEQIQcKSxTvXoYXWnjw2EJ70ok6gTNF+HIlHfmq+9PJ8L
         bPAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270101; x=1798874901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GioAkB9MVgwFUNeE+gVyPxYPErHNeDSW3Y+wcBvheyw=;
        b=1u7WZjeJZ9u2QT3ZPyNohQKz1AqKA32mfLBN+cpfVA9zHHiqgRsVmQSsI3bnUXBFNn
         3DswBjXjWVaW7JCHijWdtygBRx6OlRmZBF5VSCiGJSCXbY8qdJR48yGNsBuYTl6sjrdw
         zBABKeFUls6I/AWY5/acup9ienT0WRPdPf4GtOQk4AgC1aAVlWK5rGOLYquldvYtWzxe
         yHWiR23+LKlQgBcoiSTHp1xRQ9Fwt8VESef2b8FkMAcRVLzJF8VU5ednyblx8kCaF8s4
         GcEPNRHUWQq7V61yrT+tLaDM8NEpEcmGM1YKc/hEzH3fSAy83gJmWaBHAZ8RDw5L+/NC
         Un8A==
X-Gm-Message-State: AB4q+uEndUci6p/vVkvfYtmS8OC4Kys4cELkJefUPgPzuIGQsOCaaH+0
	G82/PxQtjYLf3HQW/vUDJtlxt4EA7m/EooiKChDyLx3U1SoS0Cm1HUZtYeF7t03Cobg=
X-Gm-Gg: AZFdTZfznFU2IR1a5UhvyXqZb0cpJMzhxcHwazwoVg5NFcwImHFslB7u2MFJdlLSZ16
	mHrxn4YLIZiEkShckJev8AqU4tsdWwC8RC0qgO6+aa+qmzcLKbVQl5998KdRLU4pv+od99vElKB
	/trw0vsyy0DKNS26B3OKIItr+/74+nW0YjqDlhOAaNm6YMC+APV4ysytY4/qcoMmJAlrIfN57zm
	piFeYqQQbSuhKlDVe9sTLE+kcU9ke6WtQjQjr1AEdU8BeEQ5Ju0x6jdRntLwvHsDXS8mionaIpm
	uOXFUX9hAlV8wL6g3paet1LqQyVP7zO+mVQWNM8Gw6tMZtRPKKo5g3FBKsjaiXaiTjiCKM41tf2
	O9F8Ze+sBy3NlCuTkSK2zvFYt5V4Ad0OjUw56BZlvAjSTc2PtyPhZSMsG088oyR+mraSO/KMJkW
	PKq6O71mqWq9UK0vTjb/j/IF+bdzZiKifseDgunGgK0SeZgpaYpAbCkjumTMb2FvJ6YD3DuCMDe
	dSqMf81gpxxH5Mea2KFbsawDbC+4mCsxy8UR/Pf82Qv8NdUKDJGk6x7gT7bKv9pS8ddgPQrcTBg
	3OldRDpINspMoESd7vrSLTqU8nDkF30MHJbL6uVz4rjsng82QHlCvAYr14Q8w5WL3Sdb1EY0rBs
	bzSdnPc7eIhLUHQB7eIWW40UBmPipaPxfRK0hw+f0IQqDYXUgVH4p7EXL+xgtpWd2BaBg4uCOaQ
	uPu/+5G4hBBfoSIP9yiFSPrLCGyCwleveSCYNpoKktIOPcwP53hFfzJCf742846uYa0nyD/K5Ik
	s+pF31MEigr9NAYFGaeTuQ8E6f1Brmg5sJBsHzeiEvGLH79JmK7oUVc+o+g7Ts0p8Gyq9CaS7kk
	PIq59iuBiHz7mLkfk3xXP3hKzFySrfmTIMYx+O6Ky1zrm5E=
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr17712268eec.24.1798270100759;
        Fri, 25 Dec 2026 23:28:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.19
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 19/22] python3-unidecode: Add missing ptest dependency
Date: Fri, 25 Dec 2026 23:27:56 -0800
Message-ID: <20261226072759.648047-20-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135076
Content-Type: text/plain; charset="utf-8"

The tests need python3-codecs.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-unidecode_1.4.0.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-python/recipes-devtools/python/python3-unidecode_1.4.0.bb b/meta-python/recipes-devtools/python/python3-unidecode_1.4.0.bb
index 9d3579c485..8cfab7dba6 100644
--- a/meta-python/recipes-devtools/python/python3-unidecode_1.4.0.bb
+++ b/meta-python/recipes-devtools/python/python3-unidecode_1.4.0.bb
@@ -20,6 +20,7 @@ RDEPENDS:${PN}-ptest += " \
     python3-doctest \
     python3-unittest \
     python3-unittest-automake-output \
+    python3-codecs \
 "
 
 do_install_ptest() {
