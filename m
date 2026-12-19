Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10330.1797657093826243646
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kYVVhrdC;
 spf=pass (domain: gmail.com, ip: 74.125.82.42, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2531055c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657093; x=1798261893; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WHNBV1TbR24LA5tVzkCGNfoDVvA/jkUknA/+CFxhzXM=;
        b=kYVVhrdCULoEDyjqy/W00UZaoQ1r7CA+jDgu8N2Ogu3bTk20gOptmZlbIdUFbnT0HL
         Q6nkqDxLolq2o0rm1ZrtSSv7PC6XTR4+HYmGuZdnrF4AYCMbO357mV2c1OftcIfw1B6B
         8jQex+kUCKdqMwdiiLXxfJE21loV+dAoJb8M5KcHiP1bXWjzPR0BCrDcvv/Eo+f/37CG
         bn7BbIRTEQturUyBAw6k2Lf1NraHKkpnfkKMJux+zFRgNgF5nlRBZXtA30yKn6B+eezu
         MSc2A1cNZj0ee2gioGstWBikgms+35Oy3mnU0ZrfksoyTamXS9kDsT0ZOH+jt21T8YAJ
         rR1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657093; x=1798261893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WHNBV1TbR24LA5tVzkCGNfoDVvA/jkUknA/+CFxhzXM=;
        b=2gWXnd0RulLRPWtROVcZBJ2gSC+GV5A1RWxzTN+IfcelbHTGBU3wxPzy/PG0zK3j42
         IFukd96xhPkTwpCNddnL01tKJgHYb+ZU9XUpN53o8D0N3h87Ww1LouGzondLPjBN8DiT
         k7ca6kfwxBnkttBRWLzLlzWvvVkkZJWleEGW5SAG2eg6X8I7k4DzC6AtXO0LOJbXjThp
         kqpXWYFYP9qwv6O8dbHzyqN5UariQeyCtxQCoMC7JYA6aNrZggGuQrrkDxmubg2dtv/F
         67okQY84IJv9tuUcpcy4MbPz1rqYiL+5o/wj17gb7meMVL4ZfMsQlvgKvfoVKjKpmyJw
         U4Cg==
X-Gm-Message-State: AB4q+uHYo5xZD5ptg7kn+b9waVUuaRNO5/WXRe1UT5amkwTof18XS2fB
	zrAZClVa80lG4AyX+VSYi0BRaOrMeLHe9MPPo8FeeG89TGAtQJ1pr9YsHJqjdn3cai8=
X-Gm-Gg: AZFdTZfb3/3g+GyvhB67W1q5ub4Mq4bqYgtQYjLpyjHWiHWa0hxngVC1+Ja66lwRztU
	zsbSGLeCbWlBYhTjHPPvmAYNLj27Z8AMIKnqWeoGTa0Wdl/5Vu9uWGYi9sDDTBZNhhY8vVRmJ96
	A3OEL0Hhl6IOXEKiSM9Ir8tx7/H5PGigjvSZ+cdN2/syb0oM24/pR8KRqxbU2Ma0/1jVrkFULC5
	8pGt1QseuW4o0NFO3TJvfgyHXi7H1gUZG2jbY93eQYcwROUroZ63dzbTm0NX8adpvU6J0wxMRnq
	l95WWRdljEqDI7qrjQnLqPv0XLvpafQstevtgQaOx7WUh8lq2/vwddVdRKJLfuG0P9nVN6FXmW2
	knqZVE5Yoz08xoq4/zcpI9H70AEjbd0demrajDDUTA9U+oXFWSCxrThRPnAFyKdZMnYp3xGQKUd
	xLfwEQP926Hxs1Je4t/ksCZnN/dvs+Bq5dyzDUP5U4aabhNVP5Rry3q6pLKYNh141IilYD7QaoH
	kJtJxwoomB4XgJ+HH0cVZWIYyWeEZ0p/fSF0WErSF3Nz1iB+M3GBzsQ608tOOpp7pPdqCKJtcy3
	n4yLhTuclznQb9lsU0KSHO8+h8kFvPWT+53y36YWQLWl28d1YxEx8LewIwGtZIV6NzWWSoLFJTv
	QrK7dBO0Z1BHnpnw+xo5i2mBJzLnKEegNgLt4aX9+qNqCJbe/MjLXLhrZJTuWt55/4n/a6LEDQi
	cEMmDIIjB+NbgkwIBs3QdXvT0UQ5a9tJ9r3HF0foFjpKYQsuUU3CKt14Hu2Zu2mpvHGkyBU9zws
	lxdOq/7ZhfXBkW0BroRYNL1xjoSCQEoDVJLVkdjp8xTU/AQFJRYRlcadtuLM/Uue3du2DPr4Ss9
	92ZKIM8e4Kyszm6SDAKURCnjjA==
X-Received: by 2002:a05:7022:ea81:20b0:1b5:43af:1bde with SMTP id a92af1059eb24-1c1c351b8c4mr400978c88.25.1797657093188;
        Fri, 18 Dec 2026 21:11:33 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm2485223c88.14.2026.12.18.21.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:32 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 02/12] xmlsec1: Ignore release candidates in the upstream version check
Date: Fri, 18 Dec 2026 21:11:19 -0800
Message-ID: <20261219051129.75099-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
References: <20261219051129.75099-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134656
Content-Type: text/plain; charset="utf-8"

The release page regex also matched "1.3.14-rc1" and reported 1.3.14,
which is only a pre-release so far. Require the closing quote after the
version so -rcN tags are skipped.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
index bf5d0a09c1..d67687ac40 100644
--- a/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
+++ b/meta-oe/recipes-support/xmlsec1/xmlsec1_1.3.13.bb
@@ -26,7 +26,7 @@ SRC_URI = "https://github.com/lsh123/xmlsec/releases/download/${PV}/${BP}.tar.gz
 SRC_URI[sha256sum] = "7e500061eed734c55d74c786998e7562e55b1aaa72a2dff8ce3130b4c5b832d5"
 
 UPSTREAM_CHECK_URI = "https://github.com/lsh123/xmlsec/releases"
-UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_REGEX = 'releases/tag/(?P<pver>\d+(\.\d+)+)"'
 
 inherit autotools-brokensep ptest pkgconfig
 
