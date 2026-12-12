Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29866.1797057937834771885
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 11 Dec 2026 22:45:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Zx3yaJjq;
 spf=pass (domain: gmail.com, ip: 209.85.215.182, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded697ba49so726037a12.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 22:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797057937; x=1797662737; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEKWuewhSSwI9PS9CjOoX6162vQERxBtLpscljo+wgM=;
        b=Zx3yaJjqRlzVK7p4See9i6zUMfZp8bdt8v4nMyicNG3zA0AjPffuH1Y4631oNmVdz2
         HLRouVyKJeq++mYwENHmzk69O4Bba7cyplGBXp9IeN0fy+74cEofENyEDaLJZRPlQuG4
         W7rAUDwYQm6MFC0ho4SHXP860vpnYo8DB2V5wW8ff4Bwkmal8SLRTUiFrrrHX+H9EsIF
         zJWkm1M4nUjK0g391mFLTXREnUyrSc7Pff3qtbzd0nA1Wd2jmO71+l6+RBjR2TvMv4pr
         JJSqX0YDwmYNXlgoyxPT8rjlfxNNBh9ZBGvRF0tu7HO6Dv+wUiKNOoH2BbAOgicYdn6k
         hfsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057937; x=1797662737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEKWuewhSSwI9PS9CjOoX6162vQERxBtLpscljo+wgM=;
        b=cn8lMGa2jDJUhctbqTX6NL9/VKAr9sf2mtZU4BRjBtIaWXPenXcwdUQS4W51ncFQEQ
         ia23BxOZjhHYMz8gB6Vh+lYzWXF/nmRmszJhJJTG2J9Hq0K1BHREQcnNo28eJvZRTOi+
         ufo0qo8XFet2TJIYWu5gGZGy5SKA8tCP1Rfn1TuPaiTMmjvp4kkAG/SNknNF+CyqGto2
         ytmY12/gRTUU6rdOhxkUL1CSBoaMc3ahITd+OcvXfGjChbE02SIQvYw+XxEi7UW9B6X4
         OoG6EU3+TC8SS2VbAt9a4t9CZsjUpD4P6j9+3/6gVhaTiJx7KRr9haPD2XIG9deGL87f
         +4EQ==
X-Gm-Message-State: AB4q+uH9ttW5IVB7Vmn/oWdlKEcVG340TeS8TMmauN4XhPESBk9sZG1q
	SqZzFe4GxMTWnXNAXkfOiphzVTuttmhxSBdMjybFVPVt95JqM8TARpBJM7ndzA==
X-Gm-Gg: AZFdTZe5qeeDtZIhgzS14FOX/mRmmhfh0QqfUcMevPl9tdabqqAOtaIfvvdzdp0zvzZ
	ELxeVcUTtCi8sZ5c6VMxBeF6i8hdUbEclIVJ94VmWDpbPXWcRqlt4tjABFf/7CK5wJof6pD6QBU
	BzO57DBPh1+F2WiWdwgFa7I1ZYmyYBNC3xBbe6cbZxj2kQKhpwQSMf3t3j6aPZaCGtibCA2hyfI
	GXfaBVCfs7NXXsyhmZvDf7FGVy0s1k9pi9uL1MVtA8+p0Da4V1AyKuufKDLn6pq145MGZvIwjMQ
	i56HQI3EkXiZgyYL5JmeG4wZ0QCteXEpL/ZasTM3hG3yYo4hktq4QqTeh3/Ma89eqC7sHMnyKFS
	BcLMmSyCfQb1B+MKDiOxHHHVH7Cos8UJ99ZdcE5Asee1Lm4cGJ284X5f6ocXDeUePJE0NxFcHE8
	ODAubJHzeSAu+fQl3C9s9inWrfSMvaY57PUovLHDRberjZ9kSHLZxrS4k4PaVfzBdMZkQX/NPtf
	yGjmZVfj+AneRdYKU9sVw8r3ND13pPpK/bGWClGnAUTuFht6iQKGd8N7ULs7rXTPKRgPp/v+vJs
	dI7z4NGPcpue1XOj7z7c+qCRFmkn8fzLTCzEmhbahsS7h2/ENooPjdeqWtL0oPB4y0JaIcTg473
	Eo3tLeUxRD6CyNkZuz8MDH8ko
X-Received: by 2002:a17:90b:4483:b0:3ab:2737:3392 with SMTP id 98e67ed59e1d1-3b8e071d6fdmr832632a91.53.1797057937167;
        Fri, 11 Dec 2026 22:45:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm3413936a91.11.2026.12.11.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:45:36 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][PATCH 3/6] python3-grpcio-channelz: upgrade 1.85.4 -> 1.86.0
Date: Sat, 12 Dec 2026 19:45:16 +1300
Message-ID: <20261212064519.2037385-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
References: <20261212064519.2037385-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 06:45:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134352
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...cio-channelz_1.85.4.bb => python3-grpcio-channelz_1.86.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-grpcio-channelz_1.85.4.bb => python3-grpcio-channelz_1.86.0.bb} (80%)

diff --git a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
similarity index 80%
rename from meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb
rename to meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
index 47178c4015..47ad9a2ae8 100644
--- a/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.85.4.bb
+++ b/meta-python/recipes-devtools/python/python3-grpcio-channelz_1.86.0.bb
@@ -7,7 +7,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=fe8c552b7748e45c00ac55ac0257f6c9"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "c3214e0ca13e56b05157b7954dd1811937dfab9d0bd4b0ca2dc6452397d89e5f"
+SRC_URI[sha256sum] = "c7342a2ca5ab821051b04ec23e82d4e384a36b2fc2c6f5f0f8fca662268645fa"
 
 DEPENDS += "python3-grpcio python3-wheel-native"
 
