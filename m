Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11836.1796296596070747012
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:16:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=DorjU+Q9;
 spf=pass (domain: gmail.com, ip: 209.85.216.52, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b413997581so9646363a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296595; x=1796901395; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0d2t2K3eflTlSkrK8SPJROelUBdN6lHY9SqB6TkCOv4=;
        b=DorjU+Q92kbQFpOooz1Lc1c7DgUX9GXnW9DTIdPRA9hz9E+u6AgWu93Xr/1Qb5Df0S
         yZlmV65GX0yF0frw12H554nidAu6q8q+C/+8uYpaVPaHc44AEyr9GBaRvCiIwPelt4IX
         t5ML+ElFMIajGlYz9qTZZgrA3/KwPEdNosy8PhP4mzr8QLuK7DTfBEIVZofkVCs20dhP
         d+NVSBIyjevuct5yvRtNwlYCqALHh+KeDAtGNR0ogS/87n1uJnbOClk3gBpLLJ+oa9fB
         uhT9h8n1rp6cjPtkxJTlxiGFxdtzbh/f7GUHLuLMLov+LB8/CDCX1pySIbb9ia0rMtYH
         Q38w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296595; x=1796901395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0d2t2K3eflTlSkrK8SPJROelUBdN6lHY9SqB6TkCOv4=;
        b=IaBW+E+tFJHWzUWZv7kb9ww0FASZy9fEEX9yAETaZx6mF16TxNlmGFwY5CS4mjMsy4
         Ta48nLNZQ9MbZVaXKo2G009dzHwY1ADouocpzmx277JOXGzbMkXDWLbTmdUwX/tmX/bN
         M21g57rJ5P2ShnoDW+j+Kw53m7gLpObRQNugoQLnyeDmjugRXOM/ZO6J6ggnN1kN7anW
         qjEeF7ysE/1a5wHlX48dTU7+GZ8bHUPUIjIdT1O7HyED+B2hVRNt5Y7RXVWzO555GGap
         u4xPfk+b/2C46vZ0Ki2kTPDrEjk3MPjTwwnvfA63DUwFa3Q+/HRTEmDjx3Ux3xcCVcv6
         0Kaw==
X-Gm-Message-State: APuU4Z8bZ4XTWulGdipu+SQrqTa0MKxt2e8L2WeaDyd35LM6i05WV0CZ
	bdgCciLnVrskjYQk0+TfJe7Yg15ID1UNP7Aj3hO7fRP70atBhHKW+lVuZ52i9kn8
X-Gm-Gg: AZFdTZeAc4KqKwsMQZ1w/MM+N5PqO0IE62TYwI/81ss8gnkS/qkxS94uKzvFLrD/bh0
	yxDgqir4QDqtvtgcUJ+OM7o4L/9Tn2wqG/9qS8k9IsfkmS64fNr1RsHY1iiokSKuRm6mBFcCQzS
	YUwqTt8+rguM4esVUXPwC2BHJByMWD4DU/okgmH9uf3OaDyrySIEHFI9bu+3UsNv5p8lee/27qP
	HoUOaU1A5dz3vwX3bRw2nBHNJb63apksVSM9EdoQxFK3LgXyOm8XKVUDuTMyXKAJnrp6SS/IgTW
	a0VEBob0fUUHTSbpPIP5pZ5PxVDAjb8U4QkpxzekuC4fCb0d26dPytpIQ/hrr4KE52NTfj0zDuu
	HmNZOnaUpwYBjm3KqUFR4lVnBYAGtT7c9mmPUKeHRs9ELw/8A2SL4f3ncnurRUp7s3tn7gfkhI8
	3W7bmvE36tmxLiXxTZlSTp2aQQFv9GDUOgJS7ASgXZD1Bw+1UOFHPcPgsCLbiAKpjE3XoxF/FQM
	1uDFKGvmel991QiJ38de30mAenUsviX/uDoxVMQdJWnwG4OPLtd7M7JKE4HhwQjD/rqcfFDsevN
	zpZukFZSHJhznVVSB6p9XVqiKzJqPnaw7QN0X+E+Innt6kOvWouGFNSn/6XCpSow0oqbebx0s5F
	8kmlvyoItYivotWxeYt6Y2g==
X-Received: by 2002:a17:90b:240f:b0:3b4:ab19:ae09 with SMTP id 98e67ed59e1d1-3b4ab19af51mr22014640a91.52.1796296595468;
        Thu, 03 Dec 2026 03:16:35 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:35 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-perl][blacksail][PATCH 44/95] libauthen-sasl-perl: upgrade 2.2000 -> 2.2100
Date: Fri,  4 Dec 2026 00:13:15 +1300
Message-ID: <20261203111406.4182597-44-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:16:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133934
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Fixes CVE-2026-86219, a replay attack in Authen::SASL::Perl::DIGEST_MD5.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 196886687457da3309d55d67171f1541535204c8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...authen-sasl-perl_2.2000.bb => libauthen-sasl-perl_2.2100.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libauthen/{libauthen-sasl-perl_2.2000.bb => libauthen-sasl-perl_2.2100.bb} (92%)

diff --git a/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2000.bb b/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
similarity index 92%
rename from meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2000.bb
rename to meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
index 4d99672840..b9a7cedad7 100644
--- a/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2000.bb
+++ b/meta-perl/recipes-perl/libauthen/libauthen-sasl-perl_2.2100.bb
@@ -14,7 +14,7 @@ RDEPENDS:${PN} = "libcrypt-urandom-perl libdigest-hmac-perl"
 SRC_URI = "${CPAN_MIRROR}/authors/id/E/EH/EHUELS/Authen-SASL-${PV}.tar.gz \
            file://run-ptest \
           "
-SRC_URI[sha256sum] = "8cdf5a7f185448b614471675dae5b26f8c6e330b62264c3ff5d91172d6889b99"
+SRC_URI[sha256sum] = "4f0f100aeed34b52977a94b7df973e7f0b8f92d167b09f2b249bab81e8590e57"
 
 S = "${UNPACKDIR}/Authen-SASL-${PV}"
 
