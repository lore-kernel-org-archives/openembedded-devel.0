Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.496.1796519034232092449
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=peJ6qMtz;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso2709990eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519034; x=1797123834; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YU1+ca0/Ca3sYKzZ3us5pC7wEQGgdoY0xAgumnGNsVE=;
        b=peJ6qMtznupCOmUVl1OMjY6ZcTO+dekKPSrudhH8HCGfW1Waoy9MtWl0tgmvzcnuVp
         lHaopqaYOKonoKJ+aBInp3qrwVVvS2bDb8AM8KUj1f8xb6x05yhxLMLxNdOzLsJsy1Pg
         Ac2kY7vAXn6P6vtdnOuPhfAaBuhRsH6FKvyRyfC+PeCZu0w5/eIV0D6dt4VH0Id8fne+
         1b//5qWry5hnyxM7vliMsTqOFWy2PE0p5AxbtB3l0nhuZNC6SjvzGu7soEmWjdQGerJP
         X6bpAQEWmCgSBfSCjPFkHC4IvmHzvTW402Wzz6NtjXAfxsHzYhx3p/Hd4cfrP6UVvDGS
         3R7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519034; x=1797123834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YU1+ca0/Ca3sYKzZ3us5pC7wEQGgdoY0xAgumnGNsVE=;
        b=t88uPluJjf/sbsJyFDuyCdySPgYdWGi859p0xPZPLnE9DN7g+pgyNtRhB3Blf60qxU
         6MBgwoQtTW9LgWeq5zvBoiI6txdPyExAuIRHPsoZKQU42f4GNJBaBs6AvPRT4n+1x2AJ
         QJV0Awkra110YeA2R1We3h2yyWBUDLKt4CCaMVbaNuz0Y8k2cxWAwIGTywi4Uuu+vzoL
         Ykh3m06MCQ3L0OinhrPCBK2GHhlzZ5cWak0DfnS6/QWdtFguWSrnbKtqLxl0YC9mZgNy
         +8wxoe4BdRexYgKvIT+8bse+fPYlsYjLDIp64JPjgyux36iZb6+Y/4/Qn1bmDaI90dO1
         omlQ==
X-Gm-Message-State: AB4q+uECRidz8HPNgf2fo/IWlthY+2r3DMccGyfqV1VIDNgukEmlGduT
	4ij2MuDEk1IXAjzBFp6az+ZE9EmAJyKWE9ehZ7HdTE1E7fIcfX6NRwl0c+e8RrqNZ8knLQ==
X-Gm-Gg: AZFdTZfKglH1cNhcrgWK1KBgV9+inYcN7amtcW6m8ICyQP3GGwok+QmQ5jG+5Q4OLYR
	VmqX7YuPrzWtLqjTCym2BghtsDxjQTvnMXuwPuOHWv2hoC3trn0EeTBi1FUga+z74hKDZKWX4BK
	h6K0GUULaerDR8sz33v+gxmW5Y77zPQA1l4ZShy7yKlz9rpAAA9L3yEUndFrIgi3IJWSjOLFG7m
	7FaNvcK5rGA5VvXosi8ibYByCIOecMgM4ZHStc6TRDTh1CEyDbPO5R7MW0tmhwjYroN6sqDO8ii
	oHPp8VmEt/wUdiaMRFftSQLv+WSzu15dzlwkdHfdpt4l0Q9eHTux5xudxLX5RdrOF4cPSI45cm6
	uh/vaH3F6xc75XrCgqsWti60dbzDGFqHeCfqBNQWq2LkCCOPNUmRP5lbYHa9wn8VLrzo3r2JYUu
	4uBikHSmHGzwK45yb8IU+Jv55wVLM35T566yjVDLzON6s6MTtu9ZvHVafQ/O3ifiJSR55ZGAeaU
	a1JOx+GdQQTzfXpo95nRxK4eVwcO5NH7hfV+AaF6v7wCUgQ4oEld3JHtth6vJ6NRNiFEcv0xCsn
	JledfCtrwBiBIF2r7wdItQIt0ym62bAXiGMBArfKpDMIn5EVEia3cTgujIYNzcw7KuI0/JNc+OM
	rzuOK+LX3qvTDCFJ83PPNi3L2SGrq9TN46NAIp9/zJvQWvCSO0Q1f5ZPUmpbPOt73cgH7x1jMMr
	NI6SwJ3rzsZvJT+aIZbjFvSqtLcNMEq3GJ5e+KQCpfEIHw/Wf+ETflWz9m/oSCeG9MoASH06T8u
	tPNtNycC2lvb6xEa8Ix6bP2IyE6jDwywalrns0z4vfPGohzusu6kwJsZWgUQ2FYslV00Iq6/hJA
	pdGJ
X-Received: by 2002:a05:693c:831a:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-387521b31efmr6712121eec.32.1796519033528;
        Sat, 05 Dec 2026 17:03:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:53 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 6/9] python3-pymodbus: Upgrade 3.16.2 -> 3.16.3
Date: Sat,  5 Dec 2026 17:03:42 -0800
Message-ID: <20261206010345.1254213-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:04:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134123
Content-Type: text/plain; charset="utf-8"

Bug fix release, the last one before a rewrite of the PDU classes:
- Framer fixes: keep RTU and ASCII frames after skipped or corrupt
  frames, decode frames arriving together, fix ReadFifoQueueResponse RTU
  frame size and ReadFileRecordRequest record length
- Answer each UDP request at its sender's address
- Limit Write Multiple Coils to 1968 coils; answer ILLEGAL_VALUE for
  invalid Read Device Identification requests
- Add ModbusFrameGenerator to build and parse frames without I/O

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-pymodbus_3.16.2.bb => python3-pymodbus_3.16.3.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pymodbus_3.16.2.bb => python3-pymodbus_3.16.3.bb} (90%)

diff --git a/meta-python/recipes-devtools/python/python3-pymodbus_3.16.2.bb b/meta-python/recipes-devtools/python/python3-pymodbus_3.16.3.bb
similarity index 90%
rename from meta-python/recipes-devtools/python/python3-pymodbus_3.16.2.bb
rename to meta-python/recipes-devtools/python/python3-pymodbus_3.16.3.bb
index 7497a9772f..0fa453e6b3 100644
--- a/meta-python/recipes-devtools/python/python3-pymodbus_3.16.2.bb
+++ b/meta-python/recipes-devtools/python/python3-pymodbus_3.16.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/riptideio/pymodbus/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=12a490c6cffa2e76a6df8aa1fa29e183"
 
-SRC_URI[sha256sum] = "64057981fac117ed4b75ea8ef6035369f6ae803247700a5efdf75d76a2be8aef"
+SRC_URI[sha256sum] = "4f1c36b764304356e13a74732f85175c5f661aceaa25b7e7dd0faa340ac03a15"
 
 inherit pypi python_setuptools_build_meta
 
