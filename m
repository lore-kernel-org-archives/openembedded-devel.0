Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3854.1797998864060137105
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:07:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eR4fvdoz;
 spf=pass (domain: gmail.com, ip: 209.85.214.171, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f7726a6457so7275415ad.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998863; x=1798603663; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YWNLqwa+MbTxsjphQotJ76FUDvCrUu/CFPlEpwTZbrQ=;
        b=eR4fvdozMkgWGT8BXrDFEm3fuiocgNyxLE+iakkq7D33NyeOmyMxrNQtn9iRW79jxD
         +4H6rN0kG5KDHMvbkl//gjfVNMoOkrJqKkNUuHltvZgoST0c+wxmcaQmYPEg05DEwXX5
         hrJTEHQaHay85Z1hrSLehFifGxOtUSI/MNFYHLmWa64Y+JF+DeO3UPalndX6j3rxBF1D
         k+vs143xGBXUSHLpUZp6WaPNdHj+OFgFR45w5dsLkuQ9VxOZb4ykMIHOGTJAq3nS9o43
         AHhOATuJDZRGhVV472NAiUatP16k5uIvuAlsbYZUNQVT3TKZwnR5Madgypm1gXLhrTFs
         mCvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998863; x=1798603663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YWNLqwa+MbTxsjphQotJ76FUDvCrUu/CFPlEpwTZbrQ=;
        b=Ofv3HECyGDwSKt1fFE8vlFfpgWrpTMEEKJcsd0x//UR6CKGbi/C+oiijNK0glcqtXq
         muKHtiUNgTJBHY8JpFSMhgDw+3YrVF66Bn50Fd9Di5X5I2+xX+aAYpbbh93vmjiTmgYK
         HO3XR2HuKHDe+0CgWa7D+8GIJTS7CWNxFJf+AFu79vBVLeH6oHwJ00E9vUxOLN1EEy9j
         wrqqLIeyDDm51+43dvcdWqjuw4xuEWq7uPGrilWdj+JisP7K0PY/HyrSElsYESaa+ExV
         E9UoSbopyVhlY/z0JV/DfOb6hMWUsGVIUiFQeDynxiYBknUN1emxs5KyfQym01Ty8zJl
         nbCQ==
X-Gm-Message-State: AB4q+uF7O5oeCINLVCdv4GBPWF6queqGevbD3+dtYE2L1/GV7NDsmGTk
	OucjYRWBvdzzcxlT2u4pho5xhIaH68kptqDTHRl7P3kB9tOe4KciDtFVrrmiyQ==
X-Gm-Gg: AZFdTZeAE397ljeBtm9tt5JRaznnkkThi0PBdtFrBusL5EuiUYyfIu9ACaNIaB8vevG
	lPeWy1IEBw5DB/eEkDU395NrbTl4E8EuvzachJemuN7Ah9LHvSu+cdUMQz80HvXX3nEbA8GXycl
	2s0mrPL/bQBZ8diyGXuj20Enw55hUO+L3qkuxpxGCRV1Up4cjF+dxeiZd/TTa84GSSLxKpfoLd8
	RUbnN61D7ODgxijPdgyx2srpClMkMmFw6AA9XilnNciYefsevMm9N/W509jtc9haGB46fXTFX66
	/7tctkzNC1OhkugAPOg+YXXmosxiiYzjNLjoU4imr/2rjCrGEovCblRkiY6Z1jWgKCz0qgInhlh
	va0Pp5DK4qYtyG1JkrdZIOFfHTbSjxoreoRnhiY1hoBgt+pwWvy/4rQsliIjXzhjIAUEcYDMCMJ
	LMVfOzl5Jk3n0PF+DmRJpvCalfywMiAfsDSS8DDjwxsLwAb8WChUBzp9VDQjC2OF5YRNUNFAx77
	6x1nME2MP2LXtE65afWZoczmfrxR4dp0MmE01pCuYPfKeIaDqe98MTHmRXrYgBWNdRhXYAk0uGf
	bARYB0+A+rV/eTBn5dC2c5pY0anncoWQBhHrDISAP9tHdymZkPSdQUfODDz1Qa3XungmQ/XBK5Q
	Cp1UdOgTzFb8WB1bJV+MKtY7qm0BRaabFiniG2ao0jjd+7w==
X-Received: by 2002:a17:903:98f:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f7722fee26mr39531495ad.50.1797998863295;
        Tue, 22 Dec 2026 20:07:43 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:07:42 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 1/39] hostapd: Upgrade 2.12.1 -> 2.12.2
Date: Wed, 23 Dec 2026 17:06:55 +1300
Message-ID: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:07:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134894
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- Fix a likely theoretical use of freed memory in group key rekeying
- Fix bounds checking in MACsec/PAE message debug printing
- Log less sensitive information without -K
- Fix security issues in testing tools (CONFIG_OPTIONS_TESTING=y,
  EAP-SIM DB, hlr_auc_gw)

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 874114f59b7134bbc603a40f4a7890058b2aaee7)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/{hostapd_2.12.1.bb => hostapd_2.12.2.bb}          | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)
 rename meta-oe/recipes-connectivity/hostapd/{hostapd_2.12.1.bb => hostapd_2.12.2.bb} (94%)

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
similarity index 94%
rename from meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
rename to meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
index 64158535e2..573fb8df92 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.2.bb
@@ -12,9 +12,7 @@ SRC_URI = " \
     file://init \
     file://hostapd.service \
 "
-
-
-SRC_URI[sha256sum] = "994bfae6b4277401eb34a605c8183505408ee85eda4d9648366a4300aa04931c"
+SRC_URI[sha256sum] = "f5288647328d761c618929a5b3f012ab534bbaaff597975f4f53332126e31f44"
 
 inherit update-rc.d systemd pkgconfig features_check
 
