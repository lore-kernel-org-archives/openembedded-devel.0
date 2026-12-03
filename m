Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9382.1796284317316999071
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=fPsppzVL;
 spf=pass (domain: gmail.com, ip: 209.85.216.45, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so7949373a91.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284317; x=1796889117; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WcjqPgfPIa1EZ//7EnC+vkVNOC+2wgANzed1EXiRAmk=;
        b=fPsppzVLscmu9QHRwRpX0TqrSTcMBgJV1Yfow+GYF5uCw8BUD7SSu8+ZrdXAyV6rzd
         48/z5bHSFFJbzpBZhdiTbk5sj6TNJ8k8CfzqM+3Fg7rln9bPX9zPcWEtLXzhgz3TlUwe
         3eYX3Y80GUq3vxVP39r1n9NAxFGwvDlGKmScNkmCH2o1R85K7pv8onBXL8AfQDAYL8PD
         eurDi3+HcO2RaNHgA++NFdgsHXnCsKk4DHJUv1Nd9DwqSbU0ksdyr4e1W4uZXiQ+zdGG
         Q6CqNb66hezBqmXmvScEWsHJxfoPWRxVsm3FThTN/5xiE3LAwRFUDfe+TOfZHeGFqAv2
         D+Mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284317; x=1796889117;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WcjqPgfPIa1EZ//7EnC+vkVNOC+2wgANzed1EXiRAmk=;
        b=gwx27nIP4Jp/5cbjWhpR7gDHzSpQFqDoGAY5tmidx8s0ZxVJByCDM21IoR/VukCFRQ
         q63bKz3JTu+U6mIy+LyyQ/wrWVmnfm5zRDIAWmeDPDZLfFpgmxQxu40/yUk/Fs2gZbWh
         xwd0FJ6b6BH7tdph5hKgzGbdV0329rdttBZ+Gbe2NsJZdlJnMIYIuBAqGRFidiQqCDIj
         ImYiqFlG34c7DvDZ5Hx5HcCt+o4KfH3XQaSjRnUnglQd0QEBohUqs+gJIVgJcXWPfYbU
         laNToqrZxCdl6WKRKI6Sm0Vu26EiiNfvijvQO1Jcnxz9p8tTUHqE90AUnxYScI4jOBPU
         49ww==
X-Gm-Message-State: APuU4Z8aEQk99vSdmN3JHSmeKv5p6iZdDzDVF7W1RHjjvzuh0MpJDvjU
	4f8V2O2Tc7G3Pz+H1SDrx6k12ttW5E5RE6a8u+nKGeLXscJLBW+jXDGpCGPe5nfL
X-Gm-Gg: AZFdTZfUQip0aVGbcf6bMgodnRLfdzFZX3prTzOSUDxuP0pkg0H/VjqGU5NMwZa+rix
	KeeHKrWY9Q4SauS4QOb/SiFvlPWh8zRBiey3wQmNu8r+/617YE44wkUyecFnv4dDQKokUyr0vxz
	qYpOiS6BIWwEf0vV6cDSfCLFDsxBR82e2qeoMaly2ohtGKXspuGrvM1VBVbpLn04u5DFM8DjsMg
	7VUxDdlnfiMITkRwG3Ttax26suqgmYAOvUU0RW2yuX6vTlPhDVcgwacltwvHc8J2+CkXiVjGf13
	gcUBJ6xC40jr4tybIhQz683wdiY0PQIM4zwi+lfsPPdeuIH8o6hNa/xh5/HSGsQvzeKUEihpnAT
	06E7GJm0eNkl8EyCyHRLLW6X0WJ+HcAp94NH0MQHrkrSbCFoDG5Cbw3kWJ7FjkIYu0jUQc1n8GW
	1e5hJ+rOjZvbNYsTu0NxYVi4v6/e0T0HBVKnYOn3ZI45TVy1xH4mK4HbaQ2xXuigbB2uOhwdnfd
	/AInO3xR3AKcAqRQRJ0fPT9q4xYGH+X5KsFegu3ZrhjLHfwqgQ1d6VMmkWrdSfQo95Es8IURxyh
	64URmSR2lUI3HP1lBFfws9N+Yu4TVGbWHoDrP2sEm3B1G5DbbjFlEeKV/nbHJL3H34EIq6zp/E4
	uX6MZLeCuwYcm1BHnis/nvjvog0S2tJ6+V5Xep0U5YKfXMtN5v0upWWfSNzd2kJ78GweOJQb/Ps
	xI2nBXCMNV02ugiBInzk6+DFtPeXTP017wlx/bFKopb1G7uIAfI7Nkl/SDx4FQHKuo8g5Jn6SKt
	dilpZ524H9Y0GFnqVPzl4KHpU8W6tQNYHaEE/JJCtxVCiHyMSJX4wepIoY5YJtyyNdZuCbaV2fi
	jrPXyyMNT8vHeOSgFkjjuf+PnMs=
X-Received: by 2002:a17:90b:4acc:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b41c9e4b1amr45275411a91.30.1796284316450;
        Wed, 02 Dec 2026 23:51:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 4/9] python3-imgtool: Upgrade 2.5.1 -> 2.5.2
Date: Wed,  2 Dec 2026 23:51:45 -0800
Message-ID: <20261203075150.3403376-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
References: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133858
Content-Type: text/plain; charset="utf-8"

imgtool is versioned together with MCUboot. The MCUboot 2.5.2 release
only fixes bootloader code (a build failure with MCUBOOT_BUILTIN_KEY
and boot_scramble_region() skipping the first write block of a
backwards scramble on devices without erase); the imgtool sources are
unchanged apart from the version number.

Add python3-pyyaml to RDEPENDS: it is listed in install_requires and
imported by "imgtool dumpinfo" (yaml output), but was missing.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-imgtool_2.5.1.bb => python3-imgtool_2.5.2.bb}    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-imgtool_2.5.1.bb => python3-imgtool_2.5.2.bb} (71%)

diff --git a/meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb b/meta-python/recipes-devtools/python/python3-imgtool_2.5.2.bb
similarity index 71%
rename from meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb
rename to meta-python/recipes-devtools/python/python3-imgtool_2.5.2.bb
index 9e91584bcf..5a7567b296 100644
--- a/meta-python/recipes-devtools/python/python3-imgtool_2.5.1.bb
+++ b/meta-python/recipes-devtools/python/python3-imgtool_2.5.2.bb
@@ -3,10 +3,10 @@ SUMMARY = "MCUboot's image signing and key management tool"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://imgtool/main.py;beginline=3;endline=18;md5=0645fb61e2f961a110302fbfdb227446"
 
-SRC_URI[sha256sum] = "1bf05d3ffbc547c5cb8ea73244f9cdd0b18816eced95a3c44cadbec37ca3bcd2"
+SRC_URI[sha256sum] = "887c869f9c24376c63a7c3c64f553c3d0fb69fba5684274fc26d87e40363ec74"
 
 inherit pypi setuptools3
 
-RDEPENDS:${PN} = "python3-cbor2 python3-click python3-cryptography python3-intelhex"
+RDEPENDS:${PN} = "python3-cbor2 python3-click python3-cryptography python3-intelhex python3-pyyaml"
 
 BBCLASSEXTEND = "native nativesdk"
