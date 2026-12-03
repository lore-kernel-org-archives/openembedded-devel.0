Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11811.1796296531479949398
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:15:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=abq5KUhA;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso3613258a91.2
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 03:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796296531; x=1796901331; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8mWZGfYqHZy+kUT7NTWpYMYZGQaS+ZLNdnDCZurpo8=;
        b=abq5KUhA+fVbI62cIESuQkdWC7Vl2ygKfUnlrUWfZ8TIqE0k52Li8zh8Lv5s15tYXk
         F7OVzFGSCyfMr/9XXK0jYsDR26cmHZnHNcyGPcjORJAl5jd5vYV0s2mZIWbxVlumV6qX
         gS9oRU2xBe5Ej7rd+FvOHuFQMiV8wiUU//Ly6K0JmHbGW8ndpyLIbFRLYMgNVcgTyHnW
         VN5z07lli4ISfw9n/vc/hLgKLMDg6kxRimb8/IiqsegDw6fHXnnyRp8WBerhMGx40+1e
         751RW+R+e47ncePWH4uR7FoqdD/kqDmKN6njxmgUGstflr2DWN8dTiCqIYz18mBZtt7z
         0Dww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296531; x=1796901331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8mWZGfYqHZy+kUT7NTWpYMYZGQaS+ZLNdnDCZurpo8=;
        b=IU30Ax6+0aQHj6P9l1lv8t/1DZf9vi6VDIjnaM8wrNQZssqrp1axG6BtrtnUe/odyS
         vha4HdPN/r/cHiotCjSvfgpAMj2cUiozsXB4W8YUIk7HiYFQRWAMyhIf+VqcnfSQheRG
         Fo75oZiIXxJcKid5/rBVWjBn0Wof0Z8HuhfHjuoNy6Ds0XId67/Fihd69w36cmTkne+w
         563MjrphaldALdcs+ZxmwUljFQCwj/qX0V6NU8CD1+gJgZl5fDhnwNICLGQWJoEXxJMV
         6VQxCkXCviaCT9NWefbbYmTAhuKfZRdRyRLKEWkLajpzhL7SF4rXhI3sAbnCkVwJp8hO
         +krA==
X-Gm-Message-State: APuU4Z/osQNo+3GcJX8CSnZrvnOGrM6OHTcMDJCwT1XMQFMZy6m2f0R/
	xhSwMRUrdrrASOiGLEj4T3M3Yo64Zr7pTnCfwbMHM2/U+ZmUW0oRUi7IC98/F968
X-Gm-Gg: AZFdTZeOZmA16vIp/GwDCJQBnlClasF/dwWx2Rd7OSYjz5f4KjQlxdRZ9Z1XO40xSKo
	xqb2OtxDRVK27b7wo31itg7Ihvq7vD1GFnAyEkSMM0CsFwhj/B5/D/ewV3lgoMEUlIShLf14S/q
	MT5Sb1uYmjyahvy+swKxODn8iW3h1AXPZgQbdu+t0yACHfEJGjLRE6Mm3SURZX9zBxHnvmFtC5d
	2FQd6nxP9XgOwsCZykxnP+NLPHTc1/aLS/zysgRiaCNokL44l1/zh+bXTXW9K9uUH954cGL88Tz
	K9PZL+qo7pPZuSmigDbNM8SvAss0euKbTeXlKA0m+i+GcNPAri+fyz7fLQxk6m4uownzg49wAsJ
	UINZCHYenXoeKlQxDQWA1nXxOzXq/z/SL4pryOFJNYUgCtjRmaRMEExfu5WSA5YPHK4yI4AY2kZ
	wyC+RkYuhSVayKBI5ND9QBxRNilobA9XqsAQvpgXHhbLDA0fZuxcXqA76bpnQJj7mzL1f/bAi1s
	LBo4WYHjXdvBrIOQNUo27WGNkosHgRjyzhWHpQuzKHQCry5kJFzKrjBpi7l/gvFjwisZ2ZPepFc
	kPfqA4G3JciB1LqC6q35KM1/54HlhdOKelK+lLagnejPyVJ85+uJmyNv25qXE6zy2bKYGedkkNt
	8LqnVU5ycNFtZHJMJMpkT8Q==
X-Received: by 2002:a17:90b:2ecb:b0:3b3:c45e:c715 with SMTP id 98e67ed59e1d1-3b41c95e7bcmr39646119a91.50.1796296530939;
        Thu, 03 Dec 2026 03:15:30 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm3890436a91.12.2026.12.03.03.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:15:30 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 24/95] flatpak: upgrade 1.18.4 -> 1.18.6
Date: Fri,  4 Dec 2026 00:12:55 +1300
Message-ID: <20261203111406.4182597-24-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
References: <20261203111406.4182597-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 11:15:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133914
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security fixes:
- CVE-2026-133842: prevent a malicious app/runtime/extension with
  extra-data from creating setuid root files on the host when installed.
- CVE-2026-133845: prevent a malicious app from escaping the sandbox by
  manipulating file descriptor passing via flatpak-portal.
1.18.5 was never released; 1.18.6 also fixes the CI release workflow.

Only SRCREV changes; the pc_sysrootdir patch still applies unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit da9cc2c31d7acbcc7e54c8c7b513471122dfa30f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../flatpak/{flatpak_1.18.4.bb => flatpak_1.18.6.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/flatpak/{flatpak_1.18.4.bb => flatpak_1.18.6.bb} (98%)

diff --git a/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb b/meta-oe/recipes-extended/flatpak/flatpak_1.18.6.bb
similarity index 98%
rename from meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb
rename to meta-oe/recipes-extended/flatpak/flatpak_1.18.6.bb
index 3b1bf63014..f53bdaa075 100644
--- a/meta-oe/recipes-extended/flatpak/flatpak_1.18.4.bb
+++ b/meta-oe/recipes-extended/flatpak/flatpak_1.18.6.bb
@@ -8,7 +8,7 @@ SRC_URI = " \
     file://0001-flatpak-pc-add-pc_sysrootdir.patch \
 "
 
-SRCREV = "a02d0ba48abe9aacc377de15699e5d8c024b5669"
+SRCREV = "7a986ba376d9e2fd8857b0afcdf5d171ef733b1f"
 
 # Odd minor versions are development releases
 UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+\.\d*[02468]\.\d+)$"
