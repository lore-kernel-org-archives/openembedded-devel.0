Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.24505.1798190947406184834
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 01:29:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wc8wQ/zm;
 spf=pass (domain: gmail.com, ip: 209.85.210.178, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e647b688a3so2028322b3a.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190947; x=1798795747; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12ks9gDqcPnYsqQY3+abyJTtXcprLsh1kcYpaImr+Aw=;
        b=wc8wQ/zm3Rb3qe4YZKLVMhMVs5ST6HcWP+5fpLSwuRkt+tv0RkpPDLpbpUy2S094SB
         IIzDJ40FIs1JTShVpvlGw9gCjlXszD/LBpOIUtoWBmUBJshUQaztQQEq4XHpyLX387Sz
         vGcGXX4MU9zmX3EkFtv2lGq2JsDpfVnDxN2sSIoIkv7EyPEFER2+oZqUxuujWKnS9l4/
         GYl+vKtg7i8C8CL4QvBmBPltuW+usBAqvIHms/UO6qK9B2x0CltA7hIERoUed37Mg4Ae
         tcLOmpMVui7VhSd5J6dgQ8442Vz0kigS/Da395xYkEUv54D/dJX+9N/MAaHxBvcBOhOx
         yABw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190947; x=1798795747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12ks9gDqcPnYsqQY3+abyJTtXcprLsh1kcYpaImr+Aw=;
        b=ILFG+7zZeaFpJXUk0+6ad4F2/Gr8KzbIlQGs7TJob4yFTS21ScsC4Iy8P4siXkseHt
         SYyUvSVnhJzuNIOj3799xqVXwmA+7iMeHlLEcZYmQN22XL9O2WSoDZvGWsncXDIUu5mA
         WMy1ZsznIezlVpXsoF0rhHc/iQGXfwNFrpa77pIqBU2CKKMNtpfK2oie920E35p8AYfm
         DD4kOR4nQFDU0M+AOGZcJqIxq/2Mmai5cfIzTrkPHsIBOLYxbyHD4aNy2AEO3TMkr8pq
         RtSfzyqimt+92nUzsVmY9jkdT+Zym6VMdiykJr1i/Y1QrcRFP0ilSY/qaxEIWnKKv8WG
         dKAw==
X-Gm-Message-State: AB4q+uEIMo5jB5bFgE2zxyHiYsM+pfnnlG3lz9t4y8pYceI27FOD8c7Z
	s9W6PQLWxCZVEzryBWf9irbbQT8IrWy+tpu1h9NPOi3iGVdboddqBHyb6ahZMw==
X-Gm-Gg: AZFdTZe0mnrC975HV5EQYoE9WIkwTtdUM6HYDG1yhZ7LliRcX14YM5AiFDni1aziBhR
	xAYrS+APDUmAZXmVdnvPe3udbDZR10+TEUPTzm1LyjIyqIDXCuTT+qvqHAxCWDr6lMSVTx/rCCs
	Ttf2STqHNeymhul4MkTCyZ+iql9NqQukKIm+B1ZFyp4QAXFKtReSiyLNPHyqKiyHmrQl67Ur5HX
	ODeBMOE3kRlwetGLWG0b8yNNGkWnptknacuNPUr68fVr2XbuI6GfIDFTR2sgMvJOM0m6sK0kLo3
	91JraxQ0cCIR9QbNmrBf9myH/dbUhl3O8QmDbB+sHXUUyRb2WV42svdKtbrcPCnWbKtP1d92TJN
	6/yW53IJO/QFtDq5UmGk2ZGOJ0yzwsxklTRipab5l4sZ86Ed2HXXhUeImrVUrC1vup0OakZ5QnF
	4eiuaU1Ahv/FwvSNlDUu7dspORE0Qvu2Lvst+b18AYd5N0CDo2hfqVh4QeM9SLKx3/qrPuaL4fm
	h05qyaIYgnL97YwTq+rmn6ORdaG+UYo/v/LYCDt0mp3m/lIm91yxYegJJXu194z8Kql1Ax5VWNP
	8NGCMA412H2/ORcT/AGH/GhYz7YMAwHP8VCwbwSbaMnjPz9x2/wY/4hRxMaWJ1K52fwhtcrXy18
	H7FPGCKEIf6P/mBc2OcrWsmSauIYg0UgSvoNvtpSJoN9N
X-Received: by 2002:a05:6a00:aa89:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f26fc40030mr8098132b3a.34.1798190946762;
        Fri, 25 Dec 2026 01:29:06 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628fc32sm14563927b3a.49.2026.12.25.01.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:06 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-networking][blacksail][PATCH 7/12] wireshark: upgrade 4.6.10 -> 4.6.11
Date: Fri, 25 Dec 2026 22:28:37 +1300
Message-ID: <20261225092842.1485070-7-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
References: <20261225092842.1485070-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 09:29:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135029
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fix release: fixes 17 vulnerabilities (wnpa-sec-2026-150 to
wnpa-sec-2026-166, CVE-2026-152830..CVE-2026-152845 and
CVE-2026-153957):
- crashes, infinite loops and memory leaks in many protocol dissectors
  (XMPP, TCPCL, ESP, SPDY, IMF, SMPP, ...)
- memory exhaustion in the TTL file parser
- code execution through the Export Objects dialog "Preview" feature
- NTLM credential leak in the Capture File Properties dialog on Windows

No new protocols or features.

Release notes:
https://www.wireshark.org/docs/relnotes/wireshark-4.6.11.html

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 36f493a2ac0dd874b2be60637392ccb2ac3a7be5)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-networking/recipes-support/wireshark/{wireshark_4.6.10.bb => wireshark_4.6.11.bb} (97%)

diff --git a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb b/meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
similarity index 97%
rename from meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
rename to meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
index 99ab82a7af..cf4967faac 100644
--- a/meta-networking/recipes-support/wireshark/wireshark_4.6.10.bb
+++ b/meta-networking/recipes-support/wireshark/wireshark_4.6.11.bb
@@ -31,7 +31,7 @@ SRC_URI:append:class-native = " file://0001-don-t-look-for-iconv.h-for-native-bu
 
 UPSTREAM_CHECK_URI = "https://1.as.dl.wireshark.org/src/all-versions"
 
-SRC_URI[sha256sum] = "268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd"
+SRC_URI[sha256sum] = "e6a0bc60dea54c49454b2b9eba3098410f5a36885660a93a6eecbc9296223cca"
 
 PE = "1"
 
