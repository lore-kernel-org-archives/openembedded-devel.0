Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.633.1798569902078079968
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a//RnqEA;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ab8092b33so9992509eec.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569901; x=1799174701; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WJf1LeLzRJcXwd6uGDfa5n3+20NPli+o+OyN19dmYa4=;
        b=a//RnqEASltcpYI1e7hRtKe1oX9QxISgwio61e4h1RD9Khp47K7lNMO7CfqEyMujwE
         4Kl8R56Q9CKRVDYmoNr5uSapdugKwjLV7ZdOgLEZXtvAVG42f9dVe4Qvx5Pc3TTKGbeR
         aDz4wIUDR6xFkEXeBh7jccLAxi8Y4ruacDrvBgjv1o16SRzo3cDre9cIQ/UBW3VsRej5
         rcD54DViw0cOl9ty5epN6sE1S7JFMTtpsanq0YfTSA+Gt0xRzo5MBDfrUIWO3HNkaz+Y
         bcGa3p9RtldypZvu8fAAvGOUrb7wSzhKsTFFXVfLX9ore2g646tnpKqJQffBNC8PbZ1q
         cntg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569901; x=1799174701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WJf1LeLzRJcXwd6uGDfa5n3+20NPli+o+OyN19dmYa4=;
        b=lrEPAOZHTGpLuRFjPfS9RnOB4BSd+GjvmMo5l3ky2cy/vh7s8avPETwLlqzwxQ3DNb
         +89vY1z856lMu7T3TGt1cTGHGZDs+4xROVZdlfUCKVuMfINlmrnR3O19r4u5v0Rc2wta
         ZichNLlJxxiAnehSQEw/+0REkcpu4Jfxb3xtQ8AF2Bzvvbg21KEItmhhjNoiEGXNAzBw
         bclJktu/trZJKmJGbj2D3B+35kG+wxm7dPrYbJPe/CA96cHwp2bd/uEshubh9Pr67Vz6
         nq53Y8LN8yrSNfZGXiLsQL9H16ajiRJudUrF93aoR+W09BDnsSFK/bgLSH4AT6b6zhmu
         OdxQ==
X-Gm-Message-State: AB4q+uEnHlNzHIMMcAB2/bfIIiY99WVQVr3whkiVv7BEjPjMx45iCK/s
	TTqCe4vDOyo0SJb66glgfrYudlC1h41KtcFnF1ZHr4MwfqHrVdNtYfe1YpmvPTZe5zw=
X-Gm-Gg: AZFdTZeJU3q67pnVmPjR/k1D6SnZw7ujIO20w1+rySGktINTGZNafNqk9WG40wFvgHn
	pu40ANoBrnEEpjcrhLwpr4nlQ5o6y/R0EhH2xTgXX+NsCp+qizhTGcYNt196qxvcLvvJvRzFTiu
	NwQCDFQgvzZ0klJ8gWS1dpg0NB7BT7TwfrKXceIhgDUF8IuReaxJHAYa71tiFnX4RpaSu+4NgC1
	6+H+DKwo82nnI4SvDSvd+aLGzyk5x9XbJ1oT9yMi18VTxllRjSQzyIOGKxPjxKM+hG6qC2EOZSG
	XJGyjd6n3oyR6nn9WdD7JBhMZ4FExZuXyGdvVZAVewjuPNbxSEuMwQCbCOOTe+IXycUKPlrjZVb
	WLSCCEl4p05oi6gFVzmftCv/RwgpxW95MdV6rq9eGcBYYN51vwWzqj+5SmgZrjkGBffmG8fAjBt
	575kFEkgifztyqCWBBjimeLZnQ6px10SlAnQiRNqAPhim+vkYzzGRgcihYZXAj64ZoAo4z1QQT9
	1Ag43jgMTjuTX3Tkxanj309+XvSf3jercGsC0+ROK5iFM9VgyiRojJtE2WBcw0rQXExhXBe60Ar
	bigiZIQfosokPbQJMFSYcelpvJF3BIbWBab+aiwnuwUOyv57UvrtJVVa0EI7sPbUwshlMPDPDUf
	5PADkKsRdilDTYiNzquhXQmzoPvUPDF6YRbER1mvIrkOuYZy+yJ2AmXI9Vn+BSwmhKTJmz5pZUB
	IrLcuRYpCVTSi2ixPyJtw1oLwmZ7NfvmV1T5nUjy72xWbCZbzAEZZw/SQLNWXXrIK/WITjt48S9
	19QKIrfbKdVH06hCB+/IqJz3Opn8LOdDZvVzu6YXCUUTEPQ8cwbU14df7VMubPYSDOv/MujGRra
	TPKnIVY/rvEF5cTTRHVoQIKOnS9xalgpGs6dCeg=
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr35622250eec.10.1798569901351;
        Tue, 29 Dec 2026 10:45:01 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.00
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 03/11] castxml: Upgrade 0.9.0 -> 0.9.1
Date: Tue, 29 Dec 2026 10:44:48 -0800
Message-ID: <20261229184456.3644234-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135132
Content-Type: text/plain; charset="utf-8"

Only updates the expected test results for Clang 19.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../castxml/{castxml_0.9.0.bb => castxml_0.9.1.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/castxml/{castxml_0.9.0.bb => castxml_0.9.1.bb} (88%)

diff --git a/meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb b/meta-oe/recipes-devtools/castxml/castxml_0.9.1.bb
similarity index 88%
rename from meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb
rename to meta-oe/recipes-devtools/castxml/castxml_0.9.1.bb
index 19a9cd32bd..f1a7cf3c8b 100644
--- a/meta-oe/recipes-devtools/castxml/castxml_0.9.0.bb
+++ b/meta-oe/recipes-devtools/castxml/castxml_0.9.1.bb
@@ -2,7 +2,7 @@ SUMMARY = "C-family abstract syntax tree XML output tool."
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
-SRCREV = "ca6e65192e6cdc729b1614c872d454a213cb8652"
+SRCREV = "2e35b16067d3d44b4e2ccda5240ba85d274f0839"
 SRC_URI = "git://github.com/CastXML/CastXML;protocol=https;branch=master;tag=v${PV}"
 UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
