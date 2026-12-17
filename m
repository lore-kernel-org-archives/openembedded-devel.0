Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17944.1797503747453354966
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IK+8WfLD;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso758797eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503747; x=1798108547; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZzWWRCEiiRfqR2tsxL1++B+bCr1bDqSdtvA43KZjMQM=;
        b=IK+8WfLDXzY93WrSFaeSqWUAAa2MSnsj7vcwG8fhgqy0ArHblK5PYhou4szAGVvSrV
         HXFRVypGJwnSKAdRviSSynyHllqKdMzs03sA0R5qrvvHeSNZG9+r+2v6vVCt/fzdg9xO
         QbwxxCUOkTPXxI3Sots2GpHCF59xp/jpQG0CpZyaSGBmCrlhDaEgBMQRP4Wt3vCGBQQk
         arHGgOdhHE22tDTIoe3ESUQd4aayM+MMNeSdYoECwIv1O3oFelEV+mvmojeznKkWtdOy
         3aISGzzIwnhTWpih3nvBGHkZCyu9T/VkaMuf98AC4ZnzoYYjM6q6EMhNwTp9PfHeZ7tg
         EKhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503747; x=1798108547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZzWWRCEiiRfqR2tsxL1++B+bCr1bDqSdtvA43KZjMQM=;
        b=JSR9dUJRz+g2EaiQ7SDbfsIaKG3VJSyLnSfNTDW6d7Zvp5SP1EsZyqNGtJTmT78Pdq
         a8C1WCHGCNWn/ZLI47MdvbDxf+ng4Q7j17bBQyabbYmJOkegrtAnRPVLbd/ijAdw0HX0
         XfACKqPnbFyC5G3DXvzFSmsYiFOAn3OT2VkJpnIRsIIqkx23PA8qXLXoCKwAFI/3G5gB
         O93saO2HCjeWPNlk+OE9RrA2PoJ+ZemVqt2T71Ts0M7zwOsZavSQMETktc+zA4PDMqrT
         xV8w84bt8WwzzwpNswy4ifCdtiWyOLhvWXvgC3zMLfY/N7WJgbFQV6RMVf9rwRXQ5jpY
         OeDw==
X-Gm-Message-State: AB4q+uHY+mmxhpnDXb5t1XqLVlGPDifABtX3w+HehplTIJXzpfKo1P1x
	YOazV+b2fD2PeHzInyNfsc7Kq3kln6F5JoBaFJO2A5MTy67qe5OKV/nyB5W9pTRpfqI=
X-Gm-Gg: AZFdTZcB6aT6TaBpKIvWUzv8KkzooO2JyAApMssu0ouimQcrkp7++WuZB9HfNsCXBig
	UrvAGXcu/jQkW2KVWpwBbd/I+sKerYrSy2IH2N2nKIfu1Kezvr2cTQ45iSyFTjUyn6fDM6v1wRG
	QVzFVcMlMiZZtMt2Ycu2zxSW7+5/u0QN4SH9BvzUXmwqvEhBrdHDSHDrKYlpj6LF5aEDOctVcfL
	rJiIbHtQFNIAxddpemk9XvTLrePBq0vx96pYd7ByY9Fniiq95AI7ONkjbmd0+fueSg1rpLxE2BP
	SjUurVqvch1E2fcKjAWFBq9e4flVRY9/jTHnPYv4BL1gkNnoxigLPr38UUPcLrErAmTm81Igpbc
	CaNEfTwdcD7Rpi56+deqlxNnlaV7vTMyT8Upffj2gLtUnhr/Grp2TVBrN/yhav5zHNSib1B++IU
	I7AzWO0MAk3Xhx08agkhnCeagpiNTy+COCHA9YAa07HQPFaDnttQkifRO/VHnwowMWOGKo5JIWJ
	GzZtvPub2WG2GKIBBMq0gGrYd5JaWcmLfm0afWEvs3emiTAT0R2NIdKqxaRoy+wtr7yXpwGK2x/
	oyaZaEDAGvO0OL7whUQKmIxppKwo+lr38Gf2iJIWdIx3qDhq2AZJMlw4P2ViTPuQ/ZLBOtmw95p
	w/ek9amDsxakGSfIz10P2G1MS9+cEvtcw99zRAPy3oRCblDZoM1to4cuajEYGOwbHRPNctb8V+j
	BF1OuIL1MjnZOKj4MnA1fSCqlt8b9Xt8+hg12nHCe9xP72t2jM9QTLQDiV3nf5KXBhOIs7z+WyP
	FBCrXeqHKg6Xlwa5X8n61ZJZq9psLrIujp9D6KkEMLGUfrSuv80fUxFQdHyqldxB/drORTOJXdY
	VWMVt9gwHXdNeIFWkkMzlKQJPA==
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a7259458cmr1652355eec.10.1797503746664;
        Thu, 17 Dec 2026 02:35:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:46 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 04/21] fluentbit: Upgrade 5.2.1 -> 5.2.2
Date: Thu, 17 Dec 2026 02:35:22 -0800
Message-ID: <20261217103539.603366-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134547
Content-Type: text/plain; charset="utf-8"

Maintenance release: backported OTLP, Go output reload and presigned
S3 fixes, validation of formatted Elasticsearch/OpenSearch index names
and HTTP/2 response offsets, bounded include patterns in config files,
and bundled c-ares 1.34.9 and nghttp2 1.71.0.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fluentbit/{fluentbit_5.2.1.bb => fluentbit_5.2.2.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/fluentbit/{fluentbit_5.2.1.bb => fluentbit_5.2.2.bb} (99%)

diff --git a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.1.bb b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
similarity index 99%
rename from meta-oe/recipes-extended/fluentbit/fluentbit_5.2.1.bb
rename to meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
index fecf42fda7..209d78be0c 100644
--- a/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.1.bb
+++ b/meta-oe/recipes-extended/fluentbit/fluentbit_5.2.2.bb
@@ -17,7 +17,7 @@ DEPENDS = "\
 "
 DEPENDS:append:libc-musl = " fts"
 
-SRCREV = "d83ce705c6abae6526dfdeecbc736aa199eda339"
+SRCREV = "959d430e1bf106ce359efd04da1feb0a394e138c"
 SRC_URI = "\
     git://github.com/fluent/fluent-bit.git;branch=master;protocol=https;tag=v${PV} \
     file://0001-lib-Do-not-use-private-makefile-targets-in-CMakelist.patch \
