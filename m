Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.39010.1798270092117367746
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 23:28:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X9l0KUqd;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so4730383eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798270091; x=1798874891; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=08XL0IFifwj+620IABWRGfKUxKlDv76yY6ZXbhgMAY8=;
        b=X9l0KUqdGoI05qpzSOE/vI2GsQi0uO061haYeziwq5AVEHMCQ0Z5Ma0/QFkZh8cbsA
         wXmXn9zGcYhOqE/qWZRYzLDZSYW93BIX9L9XvLk6wnRBXAbrk2msxnQdU+/cpXxTP2id
         XOF1skktIIWCmOxeWjiozNLDG9q5TLcZszRcoZNdsw76deIKNkKeQ/qBlLOU1Lc/9Uut
         w1CbaP5n/R+EQ9KRQ0/WajnLl0ed5j9p+9ngOBW8ClqV+0z3YmMQfT/Y/rsLP0KjpbEf
         fEd39x8LL3mpYMODZRXf/O/sPrZC6qowlaMeZqLH4DxtsAEAjizOIvp9ltA/zN5pWquq
         b0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270091; x=1798874891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=08XL0IFifwj+620IABWRGfKUxKlDv76yY6ZXbhgMAY8=;
        b=GY8+xv+uukxAJzepOkIB6b/n0wLI+LpbGVgNW9zfEEsqxVmpRs+lkHFKpQsmAQnFC5
         S+mZLWY/kChV1UOhZYChJyYTSV2MdbW+2D0bxBfmybrAuJ+vyY8emW4bW3OQhvz/NIgw
         bFai0NHVJqzgYjevI5JYXGDX/jwkmiuJ+eAoZVmuMJkX7Si0aTKQSv49ywgn/mP11SBY
         OnW92YV3tIqji82KEsh28EUVJucKfPIekpC48hM9fjn9ulrk1dAoNmBFAk+1SpRVDMvR
         6itNt3Cr3q0JbYYs5IXnOdPIVMz4DeaBHbd6WTlQEDX+L5jecSoE86vektnFq7b+j2Wv
         hORw==
X-Gm-Message-State: AB4q+uHI8Jg5gocf1VhLXIG83/Ao3VjkYMKS62tXhfGQnWiA3f3/K/tq
	0kq5/p0ZAU9HwhfmOOzyRQL4TL5sQLJPCBt2FVhsH0pT16zvO6UXMJwYZWqqGBKBK2w=
X-Gm-Gg: AZFdTZfkxqIZ5vJmDLQTwHYzpiIQPp7wEPa9K3znprgUixr+hZlhgRSX2uihmo8L+tw
	WOidalLUcEDivQhNQXCh99fch82+0MfDmDkJ2guacYLWdnoEJIkNttUWiVcOnqEF2K/Vr9ZUPbL
	OGZL9/RyGCf9CRfGK7ZQjJMVOgHZBg1zbrHyY5rRbaXfni7EtzWB1VEwtpf4FGdl+yNFhIdwEe4
	sRXmGDRJlxds+THRXr1NrzV4ZIHWT2l7uiXa4fxAMEtSk+IwpO7fsyYjaJOOM9AHaoykjAwY/ZD
	J31JO3cCREXCcQYscxtzNbDV3HMKY7BnCkKmkfXeszPh+H0Rhsf7SDzZ/9xGBN1aqjb0QZOcMlc
	wuqw67QocFLMFUjPtqbDRb7b4w+D1qck1yS07BR3+yTmPUGRpFGtphLYqW3tT/oR1PmOjiaP3dY
	ksweK7X/eP/UMHlZYgY3qch5paB1VY06nTkQYN6BkjFpFL0YhKPH1FZaIRn9qDtR0R58eFHWr2q
	HBXi6xbMVvOiNnGFAIbWESGNuUQNxKcdacBOWwUZjJPVrtr0/vKd4B6SNe/ZIANzhaOFq0Fcjs2
	FtiW3YyVXIrbhkp+DrscXDZZii+gA9fiWjFCn23nt42KHkIHaUuEI+TsE4It/MwcJmFTXcJtpS0
	34MW5Vw0t7/gvF3xZuszQlVvmIPKPC/JIO0e6JylhOJ7rzubD1NWS+Oq3tsUMdMEf/4E1kTh2t9
	ZT27PM0T07XLdhaku4RZ4ny6YblGyY12B9dFBIqK7yjMxfanyIDL7v/KAKp2rtVPrHrodQ6UKYY
	K6xmLxR2qtEaZRYq+1hBBH10oHKF4Bzw/l9BgxsPFT9e88vJ7HOGvp5XJ8mECxCRP4bhy2/bVxL
	QkYiTpMooLRN8KpitLp/yoQzB6sij2NIcEloF0HacZCgKQA=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr19586863eec.4.1798270091459;
        Fri, 25 Dec 2026 23:28:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm20604021eec.7.2026.12.25.23.28.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:28:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 10/22] python3-odfpy: Fix the ptests
Date: Fri, 25 Dec 2026 23:27:47 -0800
Message-ID: <20261226072759.648047-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
References: <20261226072759.648047-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 26 Dec 2026 07:28:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135067
Content-Type: text/plain; charset="utf-8"

The test files are named test*.py, which pytest does not collect by
default, and the results were not printed in the automake format.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-python/recipes-devtools/python/python3-odfpy/run-ptest | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-python/recipes-devtools/python/python3-odfpy/run-ptest b/meta-python/recipes-devtools/python/python3-odfpy/run-ptest
index 5cec711696..1e10616358 100644
--- a/meta-python/recipes-devtools/python/python3-odfpy/run-ptest
+++ b/meta-python/recipes-devtools/python/python3-odfpy/run-ptest
@@ -1,3 +1,3 @@
 #!/bin/sh
 
-pytest
+pytest --automake -o python_files="test*.py"
