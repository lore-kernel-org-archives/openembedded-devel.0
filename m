Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4841.1798097507035364229
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:31:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GcZgsmB6;
 spf=pass (domain: gmail.com, ip: 74.125.82.48, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2279179c88.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 23:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097506; x=1798702306; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q12+chuRFcKWa3W1zOPCtnRytHMIUTttf0LoyIfM8+0=;
        b=GcZgsmB6PG6SdWRd1Qpz6ySO66IigavzwU3M3ugpbTNEcz4eaAuUIn5dHA2A4TIDxo
         0u793ovcCZw+dpUzL36U0W+T0A1wXrPwusIEiz6zmWVNrAftey6PhIcBlz+gispa6+Mc
         Y33O8fo6+ZtfUrqa1hzgkfpeqlQxhKstkHqTcKDtQcC1DGxkn4fvD7vVt93dQzrIpJW8
         l7QW3ROqdjWUoczgh0gaWzAd8yWkz82zftKJh0KuzSYbY0M1Aq3GlIzZrmAErOoNN2ml
         invDxDqZRjAHM7R7LlhIL12CQIJFcLm/Xb9tX2epifn9gcQcNNUG1WYug+1SbKe0FGe0
         NbGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097506; x=1798702306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q12+chuRFcKWa3W1zOPCtnRytHMIUTttf0LoyIfM8+0=;
        b=Ncl5yWmRr302BZXYn6OmOpOpuwBZT7DjI7Lrxs65XXF3pyYlponTGjG7KQfEs9EwkI
         /IEmPMTCQyvfKU48eP7FhVTrFR7ZuRFBQSMZ9oc07P9NQoWv5v/HbtNL0LfvXNmvZaGl
         b2rDLfQuNtrivD+NUINjR1w14JgbaUsJVZMGel6hi2lY0GSwARziaWXw7KHk/YivUErl
         YeMny2znH8QnBX468hVX3bIBTNIiUwPhRwCJfHVZkKH6Q0lWv1ZUJ9Ebwh4RymrSP0v1
         6HVDOETWpdqNYNlytwF9AvZGVjadH85WbPFzq27yHWBlqfXN4SR6a7gUdMz+ujLw6JTS
         EM1w==
X-Gm-Message-State: AB4q+uE67BVHPFo1GUVt2QwaCW97MT/NMdy2gNqle4gKRbV0sA74Evm2
	mQ+mUOgKbAHCavi/rVJGb80Rwkp/+VId1Gzysi3ISbW1nBpsv5ZeXwdpyWtkWZlEsld6hYXa
X-Gm-Gg: AZFdTZeMGdup9BkjmYHtxFDcVSCS6KO1GQn7OWHzo9UTKTLXqsi2LBu2zLITfg45N3Z
	i7gnHYArGMRZBT9AtvdhDF92jhLMorL+gVnkJ7bQiSaIJHmIy1QCHL4bypgxvBuDrJGd754WXFE
	uaZ/ZSZGkN1b6DwMY4NKBxJAnU+WzI6VOjOLuiUdB1EQ3/CjnibxKbtIateAL2ei5/gbjvsOjdB
	axlrHf0WA6EgaeP52yi93DCqd5bNGJkmZrO7T6b8Q204uL6uv8bXMpAEhj8TH/3ZBFJBEyOnzTT
	Cmwi/sitUCy++rJit9HjrvHdsZpkMMlkpivzVCmW+8i1bMzJAlbNJR8XA3L2gJ5x5ytW7OSAvxf
	dk/F6UlXzytzORtlitHQ/V41KVyn65OhVkQJGHvJzQXafqhblSYwvU3tdh2l8NkURdsV21DUQw7
	1tKnypZZW4b8Vhf4VoP2Zy6UnTxBkWqmM6vH0LOn/Zr1UHyapvCK17HybNsYNxAD9/yQmlfo8jf
	J2y1INUQkjo4KjFeBidA8/XgSex1MWqCOy1/rs4N1iPLAUw46krQBEKrM4okc5cY9KwRtYBoluu
	WAQh4MTqUpJdItsF2ePLY0Jo7rl6cgHyvcMZrZry5aBN/IQOxGgdcmt4+rry8J1JTg4c2CMqXhh
	5stDn2UEdCx0MPf6zA7M9/XgdoHvxTtKygumMeWlF0QAM/WEaDMfV6AznV0KxWF1g+JLGOV4Nxm
	2JjG8qTOmpLKVQDr1y2J7IKeRvkZwgDqCnOhpiUx+XvL8OWvlI8oPnywaivudXAgXaFopQ62zxX
	2ya2kbeyUnau13yTxsFMNyB+yXygi2DIdkFw8w8Cw3OVrC66yZ/V0/cOIW0AYCczfUs0Mn3sZUc
	edpRfIX7QmhBjG9X3/TYlWUg3nJimf+XAADIs8gDE0fy31+q
X-Received: by 2002:a05:701a:cc4f:10b0:1a4:c892:b14f with SMTP id a92af1059eb24-1c9b8188813mr6615160c88.29.1798097506350;
        Wed, 23 Dec 2026 23:31:46 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52540166c88.8.2026.12.23.23.31.45
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:31:45 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 15/17] rabbitmq-c: Upgrade 0.18.1 -> 0.18.2
Date: Wed, 23 Dec 2026 23:31:20 -0800
Message-ID: <20261224073122.706848-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
References: <20261224073122.706848-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 24 Dec 2026 07:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135016
Content-Type: text/plain; charset="utf-8"

- security: fix a use-after-free of the client properties returned by
  amqp_get_client_properties() after login
- fix amqp_read_message() and amqp_consume_message() dropping frames
  queued for other channels

Add UPSTREAM_CHECK_GITTAGREGEX to match release tags only.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb}  | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/rabbitmq-c/{rabbitmq-c_0.18.1.bb => rabbitmq-c_0.18.2.bb} (83%)

diff --git a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
similarity index 83%
rename from meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
rename to meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
index c58d4e1145..c8ce6dfbcd 100644
--- a/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.1.bb
+++ b/meta-oe/recipes-connectivity/rabbitmq-c/rabbitmq-c_0.18.2.bb
@@ -5,7 +5,8 @@ LICENSE = "MIT"
 
 SRC_URI = "git://github.com/alanxz/rabbitmq-c.git;branch=master;protocol=https;tag=v${PV} \
 "
-SRCREV = "dc22a7fa21522788310ec7f3f49bc3f028150b22"
+SRCREV = "5c67867fdcbb7edea9812f0706a1ef7bb2f19fd3"
+UPSTREAM_CHECK_GITTAGREGEX = "^v(?P<pver>\d+(\.\d+)+)$"
 
 
 DEPENDS = "popt openssl"
