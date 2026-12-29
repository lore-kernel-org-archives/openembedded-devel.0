Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.650.1798569911261509616
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZX2p/jra;
 spf=pass (domain: gmail.com, ip: 74.125.82.45, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so7738296c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569911; x=1799174711; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ww6g1z3nFqJ6I0QxOpSWPErCp+jAG9pGMByQMwbdaAg=;
        b=ZX2p/jraS0O9wN7arDDvhRWKvAuUXKPrFlXO1rx2A+Dmnh0XbVb5hHlSnN9hBAaKI5
         2YWoJzOnEaZRobef2aqyT1psIYlvk4ai6Cu7WfKj0KI8Gt/uy4DC7g1oTmLVYognrrwt
         GLwy74dJ+VgqJG3uwu+cIowEmQMgMMUlkjuxM8LL22QUFc/y6Jvufrk5/EtF4nARzqB5
         d/1B5/8krosQc+H3FMeko66ltY+rGExZoFuZMZoj8rhd85jnPMTX8bK7afYlac5VGrMk
         RY7OMuvnu4N+5GfuGty2ClzurXKzlVZyzbs+ITpZCaSjnTsqCwYBWWvV6Wr36oKtsyxL
         MTmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569911; x=1799174711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ww6g1z3nFqJ6I0QxOpSWPErCp+jAG9pGMByQMwbdaAg=;
        b=HOlyi+/TNnJIzI4/PJtg2wzQZE0iNKh0eQ2Sk5TPzHF8UZHWuzO5MJeTKARqTaGIwt
         d0lbB9eWPx8vRlFoV2nEZQ//gQrc1ySLgb987tm/3D8kTPq0uAfstyOFZIz04/LIl+33
         WeK/AxsIOrkNquOv6Z/Rf541MY+I8rzy5dF7SJl2jdHK4KKtyH9TlEbrA2nFJcp9WyCW
         qkomSBiOupzZRUKdXukaU5WbIM1tWFWIz9xsJvsqMnLXx0nVQrReGYj2LuvYrxeHqyqZ
         0+mnB+f40D/WqQLbbIAd2MNKY7O4oDBLoS0illQDMlc3byKf/E56G5wEgK/RaATToZK3
         AsJQ==
X-Gm-Message-State: AB4q+uHDB1x7ye7unDQadcpFgP4SXRL7iNZ8G9IQeBS+L4pCyiEPPWie
	Toedr+JU3EgCiHTWV+RTwJ0V5y6wK/TWBsrHvHT90U+gl5Yy63yvmABCZMHM5i3XULI=
X-Gm-Gg: AZFdTZdHLlIGkEQ0//+QaYXgi304MH09MaiDddicFiSlFImx+Pk8BTuGAF6NSLhbR0x
	7oC/Jf6k6uWDO/UyxmjyH9Hlew76Mj4MIESkuJpGZ6NaAHK1ZxhbcUJiIaNHGkWZ1qh9BMBeLOc
	0siouirCCiRRwtsrH4o9iZ/xMM460RCXrfnFiLoE2/Y+kg8TQHj52l/a8APG2hZ6ggMUnLVFcVF
	8mtp+9C3n/MVV8b2fTNsWyrt2+SmhAl0MpXBCjYsQ0xwiAT4BYod38kJ5i7eepCzQOEiCTxKXnd
	uyjyu+eM9ZsLJcrj3fSsA5SbGU5S+xMPQzp/edII4wtesiijn5PVVXabJFTv2IyoQxxMRahv2KI
	ri4rkrgA6RlemyWb3GZfmgCx3qZAz2kIV62naQryGUQKAXceehnYdOXnsDHreN9Q2jjkXR68INE
	+FSO9GkpQpycS1BHgon3DeK9Qymeix6o0stZcDSN6++fIs3wyZD70xoIXO4bGTHqdfMIjRMOMoR
	BLdvA8p1bAawCss9Ff3vh41PAnPGEbS6VpyPbf4XgH4Bvp5GuSOny1l8SnrzAI3nqv1+zRka0iX
	/EJzdQoKBU50gXIp9cR3QDCaaWlU9Pj/gL5nH9NRNPOEuF/84wpusCJ4SYOV1xMlvDXYYusUDE5
	zE2Z3wtNDzefaGI9jwfwkAenLSxJDnWg2Us+7Kt7qEtQAhhqbbr8gFVT9hDkspLXQEsOlh1LMBU
	U2H63miZZyVBtD9SRKX+BlxkOAnDZevLNWY0nv7CLXZOdEDfKC2at7ss/tsorujXsTDiWqFVy7h
	ctK3CWkKaseUWk0RLcfqpfTQL+C504EJvWPpBjfbaoZGzX+aou1QyknO9kY+ljKD5vbuPiDCvoN
	leIIWpilUQhEIuBrberIkF3qPEh1ym+dCzwwuks=
X-Received: by 2002:a05:701a:694a:20b0:1c5:8625:9f9d with SMTP id a92af1059eb24-1c9b26d2439mr20489987c88.2.1798569910636;
        Tue, 29 Dec 2026 10:45:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm92161542c88.14.2026.12.29.10.45.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH] libio-socket-ssl-perl: Upgrade 2.099 -> 2.100
Date: Tue, 29 Dec 2026 10:45:08 -0800
Message-ID: <20261229184508.3644289-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135141
Content-Type: text/plain; charset="utf-8"

Fixes CVE-2026-129891 and CVE-2026-129892, both in functionality used to
update the public suffix list. SSL_OCSP_FULL_CHAIN no longer sends OCSP
requests to URLs from certificates outside of the verified chain; it needs
Net::SSLeay::get_verified_chain now. OCSP responses are limited to 1 MiB
by default. Adds chain_certificates() and can_ocsp_full_chain().

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-socket-ssl-perl_2.099.bb => libio-socket-ssl-perl_2.100.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-perl/recipes-perl/libio/{libio-socket-ssl-perl_2.099.bb => libio-socket-ssl-perl_2.100.bb} (94%)

diff --git a/meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.099.bb b/meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.100.bb
similarity index 94%
rename from meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.099.bb
rename to meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.100.bb
index f157745262..812809e73d 100644
--- a/meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.099.bb
+++ b/meta-perl/recipes-perl/libio/libio-socket-ssl-perl_2.100.bb
@@ -21,7 +21,7 @@ RDEPENDS:${PN} += "\
 "
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/S/SU/SULLR/IO-Socket-SSL-${PV}.tar.gz"
-SRC_URI[sha256sum] = "a0be800ff4852b1567ee5500e772417ad7a360abff80c01b5b875c15d44be832"
+SRC_URI[sha256sum] = "7393c161e1b0195b4a7512527f901f78796a057e5e62abefa9c551ba8eeb9273"
 
 S = "${UNPACKDIR}/IO-Socket-SSL-${PV}"
 
