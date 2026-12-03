Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11814.1796296537848057462
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E0PAF5cu;
 spf=pass (domain: gmail.com, ip: 209.85.216.44, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so8058466a91.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296537; x=1796901337; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAeahs7pGAy3vQH+BdAdfWzbRIMGSa2ArUUVXf4Z8qE=;
        b=E0PAF5cuoFOaKzIP8LlhCmKL6ntEyx9JNyVsI2THnIWRP2wP7/luFWSTG/6CQ7rs4T
         fVgRZ4LVpfezIbcgWH1ItnocSwb0bOZ9qIB7es2Ya7SR9NwwTEMe0Erf+ab430h4V9eS
         NsJ3aGcbKlYl7IyJrat60D59CEiPWDJzFEfeg/IQJpv3dG8/e7uOddJ06SqHuA49vSvb
         8o1U0EEsX8oxS3RvUy5fjS+TgkT4tvpwhFT2zi/KPVRWJ1rUX3hUmRWE52Z+3sWfOsyw
         Do/fAJsUALFpyuDS5qbfOLDXvczSxbgDKQ62Cg4Zvm+pAbNRsveiy7dojlb2CZWPJIId
         op+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296537; x=1796901337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EAeahs7pGAy3vQH+BdAdfWzbRIMGSa2ArUUVXf4Z8qE=;
        b=1R1pf/6gbOnJ+EJHcSSzBtsEIgTe7TDVSIzulHfkU2FT287Gt7xpXWQ5gKtePnnpim
         nqhPaELMIh9wLvVmONzkok4ZhwoRFnIMJxetwTCL1kN7m5bcRSHyMRSn1P3mZpAUFESB
         CAdPWo2DDH0Nds7rL+F7ej3MQlCw3SXjiUDjHfM5HMsEa6zW7MH00fdUzVWCKBsM33Ui
         yEuNo+Tw+ehBZNXKrFEjdMo8BIixzNQcFLdD5nGryM80jCGUa+ipZzN3QgcC9MWtGbA7
         H+LNLV4tw+IRbWQDHEDDYo4gHw5p2yIYBbfDdMpKzTyUi4oPe917ixxYiLwQ0kP6l1uH
         IEag==
X-Gm-Message-State: APuU4Z9FQzRk3qN8QNh4/dXP7yoy1H+muD+3bxldaeSk0Gn0uQKIxjMZ
	PTJiVxHApNFpPhuRHm1KhRM2D6/jlQtKFN5Am2xJvkK7bRyJuflxNvcPnnUGcw==
X-Gm-Gg: AZFdTZf0LKUag0BXJY/a/w5lJSOIZaYfyMYRbiBoQObuEbLu/6qOQbI+zqOzC5y9WeC
	zQ61M9VMeTg++EtIS8tMgmmGASS+0RXU3eijOgV06alWxUn4TQzOMgZymvyTIFpliUKLWODakZE
	eFB34gYcUAZRH8mnJtMNFHQa36rrrEZrQ+2YkcJMJtOXkbnhXBqUT988yN29Lt38kL1VRhkjgsf
	lXVeK2Q7nC7xYurK64F8f5saZ77RtHwrOawHojjyUdKK8gEejro5BfiXxz5iulORuCeE7avyj0X
	O5HEYDJgri6VtQR592YO28egaXocJCDv9LF3TVxFSRzbBnxfddlMFbP8DFYRUhIJ7gZbzsGadjg
	z93TEUvfuLngcXFmFZxSIk38YPkJl3YcDd8XgzfEfyFYpdByS9ehjxocnBLFRI/IjIpYpVKC9qw
	eNB5HQl2QdNJ9va3TmKY6V2rTZWwukYJ4/ETVTu1ndZ7NDr0nmzFemUPGGkr4DN4OzFTlYrS5H/
	lQvxlOe6kksKPZxto68b0reA8cGS7b2zC7ehdbxcy1m/Zu8VQFm+IvgvQUkaxEoWTDX7AYtUXQj
	lmsUfDOdLx/tYUi8L8eKTEHZOVr54Yk60u6P/4z4uo0+w4eFc775AUYRKu7OVwZPwL7KyOg0cUU
	MwOPqR3YeHMZS+j/APLVdCw==
X-Received: by 2002:a17:90b:180e:b0:3a4:f8da:2478 with SMTP id 98e67ed59e1d1-3b41c9e4a2dmr46003398a91.29.1796296537291;
        Thu, 03 Dec 2026 03:15:37 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:37 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 26/95] iperf3: upgrade 3.22 -> 3.22.1
Date: Fri,  4 Dec 2026 00:12:57 +1300
Message-ID: <20261203111406.4182597-26-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133916
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release: iperf3 builds with OpenSSL 1 again, fixing a
regression in 3.22; the 3.22 release notes gain an erratum about the
swapped CVE IDs CVE-2026-101283 and CVE-2026-101276.

3.22.1 is tagged on the 3.22.x branch, not on master.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit cb39c2bcc13a749dec2693f2ffda95ce547b9b74)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../iperf3/{iperf3_3.22.bb => iperf3_3.22.1.bb}               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-benchmark/iperf3/{iperf3_3.22.bb => iperf3_3.22.1.bb} (90%)

diff --git a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
similarity index 90%
rename from meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb
rename to meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
index e6d60f611b..84a1bbcc09 100644
--- a/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.bb
+++ b/meta-oe/recipes-benchmark/iperf3/iperf3_3.22.1.bb
@@ -12,12 +12,12 @@ BUGTRACKER = "https://github.com/esnet/iperf/issues"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f2eb355b6d3b9d63b6b7a861cdc62440"
 
-SRC_URI = "git://github.com/esnet/iperf.git;branch=master;protocol=https;tag=${PV} \
+SRC_URI = "git://github.com/esnet/iperf.git;branch=3.22.x;protocol=https;tag=${PV} \
            file://0002-Remove-pg-from-profile_CFLAGS.patch \
            file://0001-configure.ac-check-for-CPP-prog.patch \
           "
 
-SRCREV = "926bd905501b792bd082d2200d1d1a84aa543e3a"
+SRCREV = "acc0ed500fb2c421999948a72bb6a9e05af528d8"
 
 RDEPENDS:${PN} = "libgcc"
 
