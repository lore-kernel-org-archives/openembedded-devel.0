Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2610.1796458379486976805
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 00:12:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YBMIpUuC;
 spf=pass (domain: gmail.com, ip: 209.85.214.169, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f06ff94acfso12062725ad.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 00:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458379; x=1797063179; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aol5YF7wk5BlC057BWbUBEVFtPt3COxBOPH4/mEMl0w=;
        b=YBMIpUuCmbbP/RLu3BUONmbmqJmHOTlPbAfN38+nqAAiwCVgBa5qrfzuUDkKG6pjJu
         EPzh93omu34mQtxPad/CLZRk0w3dDRPkEK7Qrf395BhGKDzwdUquuPmPkUgXbeUuJCXE
         jh5Z/o2haZKrePL+EiJBcd6JT+6bPwK+EjF2mCU5pXhb1poEKVYHz1cJZC5+WouUkNGA
         ZBxoDS3IZS14kAgWj0PZOoW9tZ8u7p6MmCdrhDaQPNpuOgqufnt28q33OzN216RDwZqj
         fKQZrI8lzC/isugIIsSImO4YZbwb+v/cl1BklOzS4kWsRkaZMumlZZGkOjOrILS9O1Jl
         J7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458379; x=1797063179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aol5YF7wk5BlC057BWbUBEVFtPt3COxBOPH4/mEMl0w=;
        b=WEWIKkf7Uaxaj3/g6F7gNqc5Z+SBPnXUhgvlBpKD9CDDyLm+0O6x6sckkBjInxyLI9
         MntJyQegejrXSBq05+EgLZC5EakVbQ2t6KrJkq2Zxxm7vXLOoJQPD4MVRvp0GCfaKrba
         UlGAbvt3/VeRP+JAtVbO4T3kNXTlDlJTTb6KmuV4bVw/QA75HV8XDDI8QtrEKsnE/hWg
         J345X+PI5OjEX4fqn4ZA4KNHypQATHaRymFnHLdo1+mlQRh7kJZ/1r/yThWGprDf1eA+
         MC+GR2SYAyIECvGuRm1SH/dLWOH+JknTsdyJTA5ItCuTQS3+Zn1cB2nWWz2ymNxgat8q
         mgDg==
X-Gm-Message-State: AB4q+uFg/zbzsQcl/5DEklV0nzELd35T100EoKZX2/nBvOsSYVhCm7r7
	BTekLuUmSR5+kyi50VXsi8ABMYYUehLqu7MeatJWDgC4b1W7T9Z/w+7BQNkvqLP7
X-Gm-Gg: AZFdTZdGXs4ant9/mCK9rNJHr+8mwR89RIMEaDXNYz67+UhnkWa4RlDXrl8LJiaFlLj
	27pKUWlVmHgG1tYEoFzMvxVi1R1OS4KfedmVsb1CP2xXrRoFg8hcW7qTpXEZhaejTIaIC1HRYQ7
	BxJggqwpx0yrfsIu9zfPRGBQQA3a/+bG2JmfIiQzTozhps0dGXd4rKHUzJBnGWjLjFusc3ZywVJ
	UBl09u9Y8snZCoYDioiCqU5sn6Ljptcd+BXDp56+MUfWD3qxeIb51MXQAvE8fG15cpUo/w07J5C
	ODS/6s7hgr6v0g9N4WyPxraB7HuwpluCL49pDoE9pkEct+916KB6aXuPjfWw/Ycng/FaOVSH2p8
	ITXaH++S/GGX9x5Fmkd+qqYNQmdo9hz3/gY7R4qWaE1SKQXlWjkZ2KLoFn7/zd9wo6VB+ySTcEY
	kj5jcbwQKhcrEvjPFG8ncWHsuTUqGeDfUF5ts/+zTMqxtPz/pr3skZmAP3JwPThVCpFKfTlfkGF
	Sy9eRjeJGm5Wrv+pc931Ae1UpLKFtey4zXDlj3vdbUvi5d5xOW9QlEVG5nFVQnmLhsxzwRAkRBM
	6ioKwNbas5uKIvr2ZzWlHDtp4QN3C4Wsfw65KBQ9wPhl6b606y+vWChE9scCc7BXKWKzGZEukmn
	xnmCrHfPc4mX4BUgXiI0NR0EOqX/diw+EbSULuZqvE34=
X-Received: by 2002:a17:902:ec8d:b0:2f0:3618:f170 with SMTP id d9443c01a7336-2f1ba26272fmr42896885ad.66.1796458378746;
        Sat, 05 Dec 2026 00:12:58 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm24187445ad.28.2026.12.05.00.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:12:58 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 2/3] hostapd: Upgrade 2.12 -> 2.12.1
Date: Sat,  5 Dec 2026 21:12:35 +1300
Message-ID: <20261205081236.3691247-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205081236.3691247-1-ankur.tyagi85@gmail.com>
References: <20261205081236.3691247-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 08:13:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134112
Content-Type: text/plain; charset="utf-8"

From: Leon Anavi <leon.anavi@konsulko.com>

Upgrade to release 2.12.1:

- EAP-TTLS: fix bounds checking for AVPs to avoid reading beyond the
  end of a buffer, fix a potential double free on unexpected
  EAP-Message AVPs
- RADIUS: fix an issue in Message-Authenticator validation that could
  result in process termination on receiving a malformed message
- fix parsing of link reconfiguration to avoid reading beyond the end
  of a buffer
- fix off-by-one out-of-bounds read in NAN USD frame parsing
- EAP-PEAP: fix bounds checking for SoH TLV, fix key derivation with
  TLS 1.3 cryptobinding
- fix SAE-PK KEK derivation for groups 20 and 21
- fix SAE password tracking for cases where STAs change the password
  they use
- fix RSN overriding to not require RSN Selection element when a STA
  uses the SNonce cookie
- fix FT resource request processing to avoid cass that could end up
  writing beyond the end of a buffer
- fix FT VLAN ID determination with ft_psk_generate_local=1
- fix DPP PKEX processing to not read beyond the buffer
- fix DPP-over-TCP cases that could result in using freed memory or
  dereferencing a NULL pointer
- limit PMKSA caching to cases that use the same AKMP as the one that
  was used when the PMKSA was created
- clear FT PMK-R0/R1 cache entries on RADIUS DAS disconnect
- use the newer wolfSSL API for EAP-FAST ticket handling
- fix Session-Identifier derivation for EAP-SAKE
- fix per-STA random IGTK generation for GTK/IGTK-disabled cases to
  not use uninitialized stack memory
- various other security improvements and hardening, and general fixes

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 78655cb9fd056258716336f4671790db3a80bcf4)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../hostapd/{hostapd_2.12.bb => hostapd_2.12.1.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/hostapd/{hostapd_2.12.bb => hostapd_2.12.1.bb} (94%)

diff --git a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.bb b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
similarity index 94%
rename from meta-oe/recipes-connectivity/hostapd/hostapd_2.12.bb
rename to meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
index 7673ce0d38..6252b44da9 100644
--- a/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.bb
+++ b/meta-oe/recipes-connectivity/hostapd/hostapd_2.12.1.bb
@@ -14,7 +14,7 @@ SRC_URI = " \
 "
 
 
-SRC_URI[sha256sum] = "f43502561c28ba47ab77e18e1a973d07361c68cc8b14178e619bd5796b70eabd"
+SRC_URI[sha256sum] = "994bfae6b4277401eb34a605c8183505408ee85eda4d9648366a4300aa04931c"
 
 inherit update-rc.d systemd pkgconfig features_check
 
