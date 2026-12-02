Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32830.1796207061073407212
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:24:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=kjcyaJu4;
 spf=pass (domain: konsulko.com, ip: 209.85.128.47, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so115330575e9.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 02:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796207059; x=1796811859; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NzC5OKAnrOipOtsaEtE4R85m+6qsG8k+k6UdwKFqqzk=;
        b=kjcyaJu4jGJWZTl/rO63lMxg1ZyGuNJxxbzUoYRAJQBDJfXkZLAbxyyhxopnGTf7dZ
         OEeOOefkbFhTXJm7mnICrOB/ouRhKP2acptjPzXlProx/YR0xmGm8YwbF3zzTbdJsAj/
         aoRkph2wSOxDJ8VBZpnMpBf9bI5X0zfPo4yF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207059; x=1796811859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NzC5OKAnrOipOtsaEtE4R85m+6qsG8k+k6UdwKFqqzk=;
        b=dRHXj0yXg4leJFV/HAN9e+5gqbMXko8fWUNXu3yrhwmuFGpTCuV+DmZl2zRCWhXb6p
         F5Cq2PMeanOykXDS0BJhCA5mVOGwhae4jIHVQETlBAcvnHIZ6XzKUJYMFVsNA53lGrMo
         B/ggqDLIg33uvtpAIa6Q7R5zzXiZFRIirAoIbh/zhBqX1mkc9g8kAVc2CUPHbyKKE+bT
         L4ImZZxSB02YU3YPPm4nlq1F+ugV88vKLM2kcOM0xFaBzN2OlLuPfrP4M7o9sJhp8POB
         y1B7i+FYtZM5DUdAT+or2TZLnXYLoCLhBTmoe4513ke9/PCVydmNcz1iGGYXZiSz7EwN
         yIOQ==
X-Gm-Message-State: APuU4Z/XqI0uvkcxib4lSq5AgD6hrBa3vYdV7xgM5WSvXUx8llA9lviL
	HThu3hCqqFUR323z1CGAJ7R+IfUtKkrUJTD01MpAJS65ypx6ha6MSE/R1l/VQqpHPXvfuXflcch
	amjQN
X-Gm-Gg: AZFdTZeg2Mqrw/1u5bAncr+d0DV0ND1LYzFddFJvS84jsGoAf0CLRjxpvovGXhyYpRg
	1VF2zHVpf4D83x1egMz3Zguwp2szg6fR5OlI2SZXy3iTEy2ohu4e+dZJrektmFGpRWatu60PxmG
	i49bJdhxythftJNEXicHMO0WBN8IgNfCBu6tYsrUqWkXB0myT41lsOgsQeSX4g4Q6YJxwOpLbnh
	fYQZR70aLS4GAH8kNvBC3izVcS9VisiNnAC9+8cg+2vwyRnsjojwNlG9TKSLUjN+aJwTtby+vF2
	JNHjeMpEWzWs95KryipVf3G/Y+uI4HsX+Li0wiV5dax5hP6KInShD/RHn18aLWj6f0k6wx3nL+B
	mkRJQZv/+QPjRMj9o5OZaWbvo+DrX73gyVBN4SC2u9HkgxxhqH3NoG/pupTvWhjTCiIVRnTbdhs
	4AfokPVWxGZswbmkALbir08t2Lb43oE+JZq3lqkMyFeST+Eaw/1Z7YwkUAQMoG96TiRVFE5F6w2
	WKqgkqpcloXqnfCz/rLkVx1MU8FiM25aBTg7YjlMWx9OFxETxWFpqslg9Iw4vIPrPfsoQ3rtEx8
	YwA11pYzBOBglLRK5y9M4TC8cWBBeG68Hzu9vHPmatvEJzcT9lyDqrkgGfB2L4TR6nCks1pEuIX
	qlxbZTMWUnTOTcTsiCjoUU8vS9RYt0isp4TBSPhrwbQTZTQPM/zWmbQ==
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr766695625e9.28.1796207059464;
        Wed, 02 Dec 2026 02:24:19 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm1030949455e9.15.2026.12.02.02.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:19 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 3/6] hostapd: Upgrade 2.12 -> 2.12.1
Date: Wed,  2 Dec 2026 12:24:12 +0200
Message-ID: <20261202102415.431921-3-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202102415.431921-1-leon.anavi@konsulko.com>
References: <20261202102415.431921-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 10:24:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133828
Content-Type: text/plain; charset="utf-8"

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
 
-- 
2.47.3

