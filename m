Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10276.1797657086905348219
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Y76Nn5pp;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b589050416so3268159c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657086; x=1798261886; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJiECxdiGBMBvJCfbZHo7M0X/DONc+Q3Gh43qWcWNNs=;
        b=Y76Nn5ppm0ZHiKQt2sGodgPCcAYdH6PFfp6c4yW6N1lLyocK03fvdgNSmOBYH9Xmzj
         7ZInFR+ESvKeOpx7hO5Mn5XPnU9szgygC3IvPuPuLevZX+poKHPamrhxjF/Q0ZMEN85q
         zYlqCUuUhheK+/uzeDdVIDQZt3G7VJqv5Aa80FLd2J+v93onDSrl521ThZ48a+QFZyCf
         pqNAtdE0YfTPqp8fOhu/zYrThpddXdeZ0jOCXbvcEKUSk/RtMtmNQSld076DqxBIgYbC
         iQ9CJ8C/JJ6escNtuZJdHdkfcJE3OLAASRIAo8TiEMZJuBDOzpX799yGhpECyJT39/D+
         pQgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657086; x=1798261886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJiECxdiGBMBvJCfbZHo7M0X/DONc+Q3Gh43qWcWNNs=;
        b=xHnirSr++LWRm0heCLd/UBGCUS7Dlu736Hgsmtm1LNcYQ39+0esoWvew/WsCVQNvvc
         KsxeQI8dCrERIkhyibtOiZWZmuZaXnhe2abPQCdPOSWgh7aUGsO5vsUq5o9kNTwS1AuA
         mqi3QSHzbEfgxBpGfJFG4RQL8Z8Li0XqDzECNoEDPDvqmNixQsqJ4j+IvDOPU0Zpylmo
         Enz3i6h/zJ48x/SMdihCBrYN4vgDi1xcAedxS8Vh16XobXKAdgfejBTmExko0y5m+890
         XHXdejmqXMajVZW33w5zndcpYmbhRCxBKtzTdutQheYP0DBqTOCmHNXsx6WGrm/CTUPR
         Aj0A==
X-Gm-Message-State: AB4q+uGJRpsLcMoXPTqWQMpSOKGS7OzyJdiTxsYwHfvX6naO55Wt4N4z
	T/HgeatdjC+aCue/UWmR976FDrbbmDsKrMHRyerbROjdYEwLOaiICwSpsaAH/xEFVDM=
X-Gm-Gg: AZFdTZdooeVem/PzzLeNS4SIjHyMVvxt2MyDK/MrOyHKuwQq2jOaaGlNMO9o+t6pW8X
	dUQQVHzftZX8uG6l9pYo5bYOBwP8EGKMkESfx+BYAa5Coh0RRYxlp4GzZ4g2HzJPh0zyYmDIM9H
	jSV1x0FH2XEBGB9kG6ARLpvb2P5HKv3g1TyV2JlphuSegPdOGRVh/VJly0O9fhFaUAg05KshkZf
	WdG6GEOWf9CSZ+qj6iIfjhP2zkM6A7sF/QhTNXpjK5l0KRxjxs8hG17soMABOHSMvWCeOcTcN1b
	EerERbe+9v+1hAMhF5cUUQxa5AxKDwHbl1zp4TTnaWpD6qMrUJo42eXR6vzlE++xR8VO9dO+noL
	DNLErrCf7+ckeA8Rky+ADMkBFQPyHv9M50nJO1T3D+NgEgEoI2Hfxlg4KGQXw8Tb90SUBwbUg+H
	a8QUbkwBwgZXFQKPAAqEVAP4SSZzRegfQU1kuFP3Z7LJ2JncHRh8pOwz+yjiPJHwr09cAQ4K54q
	/MiJjrova6jWb91h3Ni+IC05urBnWgZLHqxTfNYuaS4XTRfQxYfWnZn8gP92HkrZ8ZJtNPwx6RF
	EgEnZkq05Zz0nu2yFTSdFbpIT3EgeuS8NyZ/GNStvyFdHQnO00PfGu06uG7fVb78da0cv42UQ87
	pqIyeCsdQUGm3G/dKFgNvow19GUub/2t+Ndz3JlbH3rEWBshTkYsoFyEt+YeJ+ikJziCoql8qGO
	saPVZbIsO2g+WIorfOOOLAjfn6/38miakAfxEJgwMTG+DdI8AbyD3iKSRxPXCMSVzjQkRWbkwgQ
	gXsrlwSsN8nlrJhWMJ0gIIByfNyO/mlxm59DJXOzWmwDFu1b+jC6m+qY+rg6J+7Zm0YQbhLFWvY
	hkeOMbxywIjkTOr4H7fpsEYqGQ==
X-Received: by 2002:a05:701a:6953:20b0:1b7:fa12:62b1 with SMTP id a92af1059eb24-1c14f466749mr980622c88.6.1797657086176;
        Fri, 18 Dec 2026 21:11:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm2692989c88.7.2026.12.18.21.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 6/9] samba: Upgrade 4.25.3 -> 4.25.4
Date: Fri, 18 Dec 2026 21:11:15 -0800
Message-ID: <20261219051118.75060-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
References: <20261219051118.75060-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134650
Content-Type: text/plain; charset="utf-8"

Security release:
- CVE-2026-151236: talloc array functions truncate large element counts.
- CVE-2026-135115: local privilege escalation via ncalrpc_as_system.
- CVE-2026-125632: unauthenticated heap disclosure in the svcctl RPC
  service.
- CVE-2026-125636, CVE-2026-135112, CVE-2026-142144, CVE-2026-142146,
  CVE-2026-142145, CVE-2026-142149, CVE-2026-120375, CVE-2026-135113:
  AD DC domain takeover, heap overflow, double free and resource
  exhaustion issues.
- CVE-2026-142147, CVE-2026-154253, CVE-2026-154254, CVE-2026-154252:
  Heimdal KDC heap overflows and PKINIT/address handling issues.

Needs libtalloc 2.6.0.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../samba/{samba_4.25.3.bb => samba_4.25.4.bb}                  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.3.bb => samba_4.25.4.bb} (99%)

diff --git a/meta-networking/recipes-connectivity/samba/samba_4.25.3.bb b/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
similarity index 99%
rename from meta-networking/recipes-connectivity/samba/samba_4.25.3.bb
rename to meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
index 9047aeaec3..0e17e81a58 100644
--- a/meta-networking/recipes-connectivity/samba/samba_4.25.3.bb
+++ b/meta-networking/recipes-connectivity/samba/samba_4.25.4.bb
@@ -35,7 +35,7 @@ SRC_URI:append:libc-musl = " \
            file://samba-4.3.9-remove-getpwent_r.patch \
            "
 
-SRC_URI[sha256sum] = "c16093f019b82c36b18e261d7719e6ccb3a9cbe4c86da3c94f2474f7629f0f34"
+SRC_URI[sha256sum] = "1a9e4545100e412e5404879689e07be8d9ded2b9675745984dbe115ec3e61355"
 
 UPSTREAM_CHECK_URI = "https://download.samba.org/pub/samba/stable/"
 UPSTREAM_CHECK_REGEX = "samba\-(?P<pver>\d+\.\d+(\.\d+)+).tar.gz"
