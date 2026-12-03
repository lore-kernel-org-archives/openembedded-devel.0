Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9285.1796284335500007632
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xBPQn07d;
 spf=pass (domain: gmail.com, ip: 209.85.216.43, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so509613a91.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284335; x=1796889135; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blysVusGvW29/THEmWsrAA2oJtqpotau6fy17m31FZ8=;
        b=xBPQn07dcbBR//mnr16pFyLbTNVUoC1ViZmsiJG0KwnnLawAPW2E0v2scqha9KuGTT
         Ldb7q8JWRRIFWsNUeJdX4/S225KbIxQys5Wo3T4qe/UjGsN2WttHUaKJvcKGtzGH3rMG
         JbVMYrD4HHx9EnqwWUnpsNVIlZvG+aaTwi/tRNQwz2hAYKhFNDKfL8D7at7rFVdCLA/M
         gd7q1HH6XsckI6Y49LqV6PSp/PA4Zy+EO4o0b5aqwipwMmaF6up68U4zlLa0bIltMHez
         085kC1rA0MJI1plHJ/dixfELcaFKWujLueGJIHiqeOZcvciSPQV0BQv+R+5RyzOK+dQs
         HioA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284335; x=1796889135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blysVusGvW29/THEmWsrAA2oJtqpotau6fy17m31FZ8=;
        b=myfBwSjaunNeJpBDaLV4G6u72ZtpMNg2EZOFZyWo5QiUwiJ52KOpZMG1lxmm+71YtT
         a5JVlTSRFCJtZSR9cc8qsTf4Swlw332E0eu5oAQIXgeIBDC8iLcsTFUIH8l4rfFLRQyN
         GyGmhrGSJAy4BixXFVAtwr3uQ1o10GF3e3bBLGex6/JR68xgYEILzjjY+nAnI9eXgYCG
         /HCLpWvvAfkSe7UpW0XCtp8YLa2L0qxS/RACLHrMBhL6exnaTbv2rKeeAZDuOFxrYM7Z
         JOJgna2dyES4lfD9fMsHUUnzmpfikFNZHKV8JksTs2+fnugw1dcah/eyrbh8yse7wb4v
         e59g==
X-Gm-Message-State: APuU4Z/INOwM3qM+L5lX6WndRAkvBQvmP3NB1YlGLOI9AAxjwlaUGwak
	woAScKOC2iJXK3N2PZmaMhQ/PvTWYzu2SzJsO4W2WAh3vTc3Thagv394HzZhy7xl
X-Gm-Gg: AZFdTZdjfhTUF+zHiE8qtvgf2m2j97946b+/dv7WMjnidEMo4M0huGUT4CiUUJ7AstA
	STetV6jhD7sREdNJ590FcgsuBYp5b6XsEArfXMJbcQ/IYzLX+PV1cuw3jCxECezHtdbGap2CNxG
	ksQZgK+1q/IOEjB1+VxHgFbFHVzjIWsusYEYktlEd6tzX4XpDhhUPaXQm0NuJD4FY9q0tTammhv
	+GCX5Bnq1xXVQz3oNVoZwRSheORPJPTabdgkz+W547Q/xBQGehqwdAwNrbwPG/zmA1eAa4Bi51b
	KBX8nLYbacgYzG5ICHpqI/YP/rbeb3ynpDygBEPk5Wza+kGnfHQFvedr3Gy5eBFMKr3+9X1js7Z
	pI77bnjKrF9nyEyqQGOSZ5gVX9pBS56Exzr94G4qSzdyZLEBrtee4Oq7znmZQi5mt5D8zYk3u2u
	khn5IYTB25yDJqyhGQQxTXUTwCBIZUGxXE9zIzPzHk3nui6/J+RdlJIPNXz2zV03nfYHTxk6Ky4
	adnn48hAHlCMWXLLoMVt8upJY/O4lkbHghDNf7dFYVTxIGcp1M98L2kJO2QFq4VjK/br2TlZA2W
	tJsWvIV4smTwH+6OTJkVCfQVsZaBQOzNV+bgVBD1FAp5I1XdrPQVe7MicwABCBx9s6n58Nz22aQ
	dZTId8l5IC18y3i6z0r+A8Hya21vTjEKtvX3qZK+IIOlyBdsN9eHm0uy7LXn9QNMR6N2utzmiQ1
	0typXUy8IbmF7RqYOxJ1jAMAKCJkY6XNmSU+1X58ZXtQ3Egb9lguJ4AqWNvkL35gVVzwUroi0O6
	lVEyxtEGKOWZezMF2+nccZqDA0BBnvhPqvt0RxxlBhEwJCyf4zLZWAo33QntAdvYeoRSJ8kOSZb
	GaA4fw==
X-Received: by 2002:a17:90b:56ce:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3b5cb697781mr804728a91.19.1796284334851;
        Wed, 02 Dec 2026 23:52:14 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b2156c2sm30558208a91.0.2026.12.02.23.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:14 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 10/13] thingsboard-gateway: Upgrade 3.8.6 -> 3.8.7
Date: Wed,  2 Dec 2026 23:51:58 -0800
Message-ID: <20261203075202.3404502-11-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
References: <20261203075202.3404502-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133874
Content-Type: text/plain; charset="utf-8"

- SNMP connector: SNMP traps support, per-entry community override, an
  entry timeout no longer stops polling of the whole device
- REST/Request connectors: OAuth2 client credentials token refresh with
  configurable token settings
- Periodic malloc_trim() to return freed heap memory to the OS
- BACnet fixes (bacpypes3 0.1.0 RPM field rename, empty port addresses,
  close() releases the UDP socket); XMPP connector migrated to slixmpp
  1.17.0; faster RPC-to-device handling and device renaming fixes
- Minimum Python version raised to 3.11; setup.py/requirements.txt now
  pin exact versions of the gateway dependencies. No new core runtime
  dependency, so RDEPENDS is unchanged

Add UPSTREAM_CHECK_GITTAGREGEX matching the plain X.Y.Z release tags
(skips the old vX.Y and *rc-python tags).

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ngsboard-gateway_3.8.6.bb => thingsboard-gateway_3.8.7.bb} | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/{thingsboard-gateway_3.8.6.bb => thingsboard-gateway_3.8.7.bb} (96%)

diff --git a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.6.bb b/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.7.bb
similarity index 96%
rename from meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.6.bb
rename to meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.7.bb
index e39d69c3cc..2e9d754275 100644
--- a/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.6.bb
+++ b/meta-oe/dynamic-recipes/meta-oe-python/recipes-connectivity/thingsboard-gateway/thingsboard-gateway_3.8.7.bb
@@ -8,7 +8,9 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/Apache-2.0;md5=89aea4e17d99a7cacdbeed46a0096b10"
 
 SRC_URI = "git://github.com/thingsboard/${BPN};protocol=https;branch=master;tag=${PV}"
-SRCREV = "4401209296528b6f51e6e172d3be932694e1e6b6"
+SRCREV = "0ee58ef72ec608aa2f321d1cf0fd6a30901529be"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit setuptools3
 
