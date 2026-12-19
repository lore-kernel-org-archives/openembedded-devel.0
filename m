Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10337.1797657108114781134
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OY3/rBJB;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so4492563eec.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657107; x=1798261907; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4B7aFdg1Uz6bzyur2DIVMM7DkdeQ6eb8/v90SGEaRNc=;
        b=OY3/rBJBdU2cbFGGcHcmd6LuJFu8IV4OMGyU56nRglDtb9+YXbCGWidK2mk7/6+xAw
         3MO/Mq6lAp4RLzJU6C3D7waA+yME14wz4gGjZ2Ddp5DEY9J8z35MLz5y+HX7zf1rmF3U
         AB3I9o2eFbCJ6gpGR2A4j3dChsk1386musUnPpYp+w0ggIDziBPydzn4BSlKqTKrD9qL
         RUmokJtOfJqe5nBLGL8IPr5ul9w6lVWmzPc5zClDDpEjA4jYq+HliNM8N37JkFfVJQEw
         wMk0TJCtMlrtEe2kr5jbbqMQxU5mMB4CRNvFmoFYArnaUXrGhAav9TUuwidssty9F45x
         KgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657107; x=1798261907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4B7aFdg1Uz6bzyur2DIVMM7DkdeQ6eb8/v90SGEaRNc=;
        b=uzfhjOe9cFvsZVP/id6fpxDSO8oxmyxNkSyEaFaf8UDWK6ImqsS+ON00UtVb3fifDg
         Q2lsppGAYE1YVqFvUHydHu/F5y0hiutECumY4E8UizQYm8hg+KlVqjigCseS3Sr02r9P
         ullSEmfXUf52icDdAPHYMIKpx0Fks2W90GCSCRbNt53x/0ybTr2NFS0EclgL6t1QCjcI
         lcA1buC35xdODwQGIc6jkzIRi2Dlnr0eb3rgYK4+M7T4zMI7vw6wykW7bHU5shv+fop3
         Sv5TMWNKrkOTi8TpIGOPEEpDCdCaxygpCIB1ws/ViElMJvAXIUFdhUXzRnih/rO4IBZT
         ZkxA==
X-Gm-Message-State: AB4q+uHIzn+c/yQCTmLPtko07Jw4rBlldUVT/hJ0+CEXlQMFverYZ/vm
	f7eUMNnTGlzXO1iiyg/n9WTbGEfzy3IjSR/bmAErtwDpmOEUEyXlegv2u97CDDAY388=
X-Gm-Gg: AZFdTZftmi6gYZ64NG6aBD+hECcI0P9zZ46upA/DXSo28fWGYZT+JmhUp/puzZnDyI6
	HPbY2Sr5f165F8LMebDAgp2xre4SFnrVMxW+0uS5mO+aKK8hd5OiPSvjAzF2SaQQ0x4F/nIULb5
	p9+thNnxGkwLrPn/mzfGWJuM30YDo4GFlrDxHnTy5Yfpg/rZXWEIfteKZqw5ZwldnhN50F5LgP3
	DDNrN/5KvXG+AK1W7slrNXQDWd/DgSknB49QzwQ0Arwbntl9WFQjphvFE6pR6B1s+Zfq0goY5eN
	obJ5lmvYM/ZPjjNtTiuhjkiFBfjJ44SlEm7wb4zjz6xmsYG+vzX2tY4H172o6lpsZZhdh4oIvGZ
	iQ4s3OJxyWkZ5g5mxvVCLB4sQilk92ke30Md1dODHkxtpaYfyQo3pI6q1n+N4iQbdrNols1gFM8
	wxP0pXYeUgollw7npj0KCSSfLl+n0NTBLXf59GOuU2W7VXRv8CHC9S1CwjqDlexy0vQD2qkioS8
	4luOosDKpt35u2FZ9d+qsgey2XpNTxAU9DiQb5w64F5HeqeNw7cb6pHYPCKSpVyXhnSIF9xHGXw
	r3zL5f11aUATrLTXzTk3PCs9lRmKRS60/bI6A07syNdfZWFJIrlePEiQ8JHBVGEOCRSsVIu6pXZ
	g6wFhsFsCxb8py1hLCyDhapZRXpIdEKWHx7OtmuHqd+mMUpMsjtdaKtlWjxhFxp6RhgRkXAslRx
	XstSs1gaK1U3OFDuNQ5GlfeypvRJCQ/7mLGxceHfd+JuVXE4CMZQWtaJa2vzt3XRBx9HiQdkior
	MR9g6lquwokoiD8PogwIHkcbxD0iKbGy+JlIl0efyYzJRjwSZcfOq7hk2lR9xnp1wJ5MWFHeP7+
	GhBXGKNLqUM7U/gGliZNcT+8vQ==
X-Received: by 2002:a05:7301:9c83:b0:387:464a:9778 with SMTP id 5a478bee46e88-38a9a371244mr1203384eec.13.1797657107448;
        Fri, 18 Dec 2026 21:11:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 01/32] python3-faker: Upgrade 40.69.0 -> 40.75.0
Date: Fri, 18 Dec 2026 21:11:13 -0800
Message-ID: <20261219051144.75146-2-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134668
Content-Type: text/plain; charset="utf-8"

- New providers: en_IN automotive, id_ID ssn (Indonesian NIK).
- Valid en_IN Aadhaar numbers; id_ID postcode, license plate and
  phone number fixes.
- Current-period date and datetime providers stay within the period.
- MAC address first-octet upper bound fix.
- Raise AttributeError for unsupported methods when using weights.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-faker_40.69.0.bb => python3-faker_40.75.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-faker_40.69.0.bb => python3-faker_40.75.0.bb} (93%)

diff --git a/meta-python/recipes-devtools/python/python3-faker_40.69.0.bb b/meta-python/recipes-devtools/python/python3-faker_40.75.0.bb
similarity index 93%
rename from meta-python/recipes-devtools/python/python3-faker_40.69.0.bb
rename to meta-python/recipes-devtools/python/python3-faker_40.75.0.bb
index 1cf24708ea..90cf3af686 100644
--- a/meta-python/recipes-devtools/python/python3-faker_40.69.0.bb
+++ b/meta-python/recipes-devtools/python/python3-faker_40.75.0.bb
@@ -7,7 +7,7 @@ HOMEPAGE = "https://github.com/joke2k/faker"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=53360c4126f7d03b63cb79b0dab9e9e1"
 
-SRC_URI[sha256sum] = "1ccba55ab7fcdd47cff18d9e6454130e700b3785c2d4723d66c8180e4883665e"
+SRC_URI[sha256sum] = "ae6caeba3dd9927c8d91cce71e326a8242fdd250df5bd4a5d5fa911d6924779e"
 
 inherit pypi setuptools3 ptest-python-pytest
 
