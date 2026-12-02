Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.30231.1796191571522967048
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mBlXTuMs;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so19525287c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191571; x=1796796371; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DF8T8K1Mam1l/2mEFr6hyDoeTCEv+FJZAiN2UXG1HU8=;
        b=mBlXTuMsaacPHVDMumTzb7+b3JJrTxPPfMzi912e8K2BOFwzuzp+K+HOKqe1YiXpLc
         5PLmCRkcj8ksYmjntdEtaQxZmbnhtw3WjVgPg7OB2N81SQzddD7JwHE/SSMpGQmTe7ak
         aQhhi/4YBkDz1kgnFcRlyheAv4c5EdMvy2Dbn+bXhtygPJkXujb6le/GZw3OORWmDZVq
         K9iGfmpuvaO1YOYofdk8AEbZPJ0CMTOS9vQ/pMhxyf6dCmSlKq2CT+mKGbAZkQaxykF0
         zV1DXCCATG7dynLFenz1W5osUO6HBSxpV1+mnCdKycWsCWaCkgnWB83H6JuG1BakVn08
         nx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191571; x=1796796371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DF8T8K1Mam1l/2mEFr6hyDoeTCEv+FJZAiN2UXG1HU8=;
        b=i1kYZU0VxBv5ERNcAXcCbH44PWQAGnKlN3Q4TX4kvlnHBlOwgb8tF9ZB5ruf2QaYED
         aenn7dgg1YUZmAQZaauifGuPSxN7Z5HHSogKWSIJP0Hcm2Kc/4IbOUIxiibIhzAVsCa8
         UKlvt2FNORm3I476Xu3XlMoWCWPhOjMPzZypwsrW2/seW+VI/7UYNyCvgp+1uYRca7C7
         svs8qgifrQ08X13TqhRObDEnLrLapMwht+F+VkrKzcI1m+y6nw33pxcpH0Pbsu2AtjCJ
         KB9MQ5GZarGoEzOBSBFrxW5j808yyN0d6wt7dG9XO7lVnWXMVq8uQ4kCqCmOS20MvVA+
         rx+Q==
X-Gm-Message-State: APuU4Z/KRj4q/dhIX9BbffM+7DRqpR9dOKhvVVx8uC7kmrAyPA6F1mof
	0fAsw3630MbDU4+4xjuOnarRrAvu74/PkwOsTy5r0OT4tuUWSYf8tzYk2LP7NGJv
X-Gm-Gg: AZFdTZfr9b2VFbEJ9riymhCPvgqAq/QzyQRDoFFF/Mw9J6PiM9IBX4hgWdb4/cRdCNe
	odgr1JFtRrnG9QCPLfW/MC5Ar5P1aME9dxKb+FM7EYOIVnZZ+amgG9cub28mMv3ws7/5cgFyjVt
	B3LwvZlxFwovNwRB5XDw7tX4I2FOKp1qTvKLDTGQcvWGK2V6zDAwsUk/uP0CbuINPBTdPJMVZdj
	Sp01rROZKVMYgONRFpx5j1mD4t1Mx7vp4QxVo1NnqkdATJ77DYRm2pXpCpXV9HWs9TRhjL34F0D
	//jetZYmRk5sSo6Ta0R9fhDXOh25Tq/wYn632XNib2nrIrtgFMhBMb2+8H/ge8eAVwOuqYUUJ6G
	ZOQRj+ATUsdvyc+VkHG7RIYPmrf+Obwy5y/eAnFZIDi7+5n4bPthJQGRHFUOPsZ6W4kxYSP8UAj
	6dTyy+/fMwjihnqsKGNV7kpOM42bCd9WdZcXswP+mEOtwxXTMkmQhlbWWQQn0yvScvkSsivLFKp
	Fta/eJrpHJX/mzrVKG16LBaIW1BtcVne0b76xERVqdWc7o2x4T5VaNuL/M/GJITN04l/HMfEDfw
	O88YuXJ3g+x2Vq31Oxmxgyhw0BbRu+1RrA9exuMrnfDN4L+0oIwEf1MgEL/Wg3WgxjKfQ2mKmFX
	r5PeKrhEPefE5F0CNhdzF3Q0rnMUYJvB8LHSKgHM6aEQ2+K/gkQG/Rr7+uR9Ykj19RemXPJdSMF
	Ld/Sn+4SsnPX1phlyhy8y3EKJePVOEJoftauwjfDq1nXOAn/yvmSKIgakYgWpwUBjcxJCT2kC/8
	3olUzuSVYvODDTf7KrHq9Y+KxDZRFiy0k/y/79WSo0FGKnHCTgd9RwPHbkAkIaNWtKjT1X4hAiv
	jYM4
X-Received: by 2002:a05:701b:231a:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b55686d1a3mr34014293c88.12.1796191570839;
        Tue, 01 Dec 2026 22:06:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.10
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 4/5] dhcp-relay: Drop the unusable upstream check
Date: Tue,  1 Dec 2026 22:06:04 -0800
Message-ID: <20261202060605.3378483-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
References: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133808
Content-Type: text/plain; charset="utf-8"

ISC DHCP is EOL and 4.4.3-P1 is the final release. The regex extracted
"4.4.3-P1", which bitbake can never compare equal to PV 4.4.3p1, and the
ftp.isc.org listing is gone. Remove the check variables and say why the
recipe stays UPSTREAM_VERSION_UNKNOWN.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb b/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
index 3988ece8ad..4c2b4f964b 100644
--- a/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
+++ b/meta-networking/recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb
@@ -21,10 +21,9 @@ SRC_URI = "https://downloads.isc.org/isc/dhcp/4.4.3-P1/dhcp-4.4.3-P1.tar.gz \
 
 SRC_URI[sha256sum] = "0ac416bb55997ca8632174fd10737fd61cdb8dba2752160a335775bc21dc73c7"
 
-UPSTREAM_CHECK_URI = "http://ftp.isc.org/isc/dhcp/"
-UPSTREAM_CHECK_REGEX = "(?P<pver>(\d+(\.\d+)+)(-P\d+)?)"
 
-# As per https://www.isc.org/download/#DHCP, software has reached EOL
+# As per https://www.isc.org/download/#DHCP, software has reached EOL (4.4.3-P1 is
+# final), and upstream "4.4.3-P1" can never compare equal to PV 4.4.3p1
 UPSTREAM_VERSION_UNKNOWN = "1"
 
 S = "${UNPACKDIR}/dhcp-4.4.3-P1"
