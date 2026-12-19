Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10293.1797657124039217987
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XeMv2Qr0;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-389abda70cbso3849661eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657123; x=1798261923; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziLoyYzA5AVguDpERtXRYNfVuNOI7MTB3KV4SuuMD6Q=;
        b=XeMv2Qr07j/ephTS/u0Q8C9YdygWIJ9iDcTe1nMrIe2st59OEPOCjzpB+HdpIKRAnu
         gti+CDoNv/HkDJNsnh9AksH3ElJtFfLeHsyK3kBt4VqLAny9Sj462J7RTE11Y71ShO0h
         OioZ5tdgc255J7hFTscPT2fPRKRsZU027AwpWcAwe07vc0bPaXRs6UgTip8+13nJQ9G8
         tJC0KdjO96mr4VnMBocRNlLJ0hizAUJus1br95YsWufsTp/mDv8QP2yEPgnSGQJT/2Zg
         ZcPejPKdKV1So+MFKsJK+YkcA6UBP3cbHDIQEa/aGKeAZJU9ZUcg0Uhv8QnzRyON10GK
         eOiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657123; x=1798261923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziLoyYzA5AVguDpERtXRYNfVuNOI7MTB3KV4SuuMD6Q=;
        b=2xdWggiA0dKhfNdFsynf/iLpSdUcvp9+oK6dsZVkH5JX7gRLnbmdztHaWw08olVubs
         UbSyI2MebxdT4TRxDlrUNfsKWoKZD635Z5bD1+mLDKUb0d9OXUqbUi3cz6vClL3aPpri
         mWdnrEb459phjuRMDcRep2Akyk3semRY8FXhEc95XlVgARGFS7RJZTzpnSPgO0wsIpi6
         Ug1VV4XUJyVMjjrn31fUredKCVW03CuJ8zW4U2J9F6VzClorCZo6sRRMJjOJastTtyU0
         IOR+O3AvRIJQXiSpGkeTqX6CDPCiE+57GUm9vKiNUVZ0Bvr9XBhPdiBVR5n0YDWPHVMF
         ktMQ==
X-Gm-Message-State: AB4q+uHDZTnTpMw9jsragrKplBEnzRsY2JjvPExuoxut4BFzv638MB1c
	lKvyGryA6IHjnk2PGYsQk50i2XtaFRc3gqmme8QDe0yy4EmUfp3ieUmyq9Om701aQb8=
X-Gm-Gg: AZFdTZcYVhKYwr8Lnao/pWEXuvlKJlnjKog7yygw5bb0FX9w1psjOC1LToM9ZyVCb/q
	ytD7GQFvBA0BStsdE7PxyPJtN9o0ygncazc3tL9D6URDPNyGcrt8VtfIAkd1axxrUus5OpMeud0
	MMB5S7HwEoRyseh8yFNAf59tUFpUqJwFJTj0WgJIOtCyVLlt2hFJkYYOWt8apssu/uOHIboMHbI
	s8ZXdSbvSTUIxwWMDw7dm5iOyM+TdGLZ3Scgvt5xNZClRYxoudp2soa3rZBhnzm0fhXZzo76rf0
	0wFVIyb3jPXzod1y+hYOQHmF1EhrBzIz0qfGJtAK013UYwlgI2BC94f/IPXSqQ6fcWCQXj8rpyD
	4fGf1xWsSpINRBwcnEBZA+InUzJi+nPKYtqzOuldnE7VnELbDocGxZFVC42VwRpYP+GoAUYOBA7
	zIhN7lhJhjTOnRNh1Lxp6Sabs/4cXvJ24NJASQNR3Nwl3k1KAlC/XysrCI4uVKDHDhYRKIPcPgi
	74CAEWSbkK1Uw+WZkfXb67l4a0Iqt89nmFzyGtNxN96xY43s46nFTi2bBtzYzh2oRG/N0qJaAOH
	05q8cGDM1pkU+FEbMCLNhXTuz5xx+4qipIkAKZ/vNe9bS2m6pe+Bxo9KXlSs1z9/mnyDmOZtUdZ
	qEl2KNyrsbHDy3QRnUiYCkZHCco5xtgyGRie3ldG8Mc7yg25qYYHpd2bXRnAIxi6FrJXtUjbp67
	/8WgsTK1hY8jGKnVwmgXykwV8V7zuVAlytyO4JUaWnilIf5f2wVXwQ/0Xm1clqqvF2vJbQi3Dfy
	llf1mBNjNLGYo6gpBeQ3PXq6uPUr5/nhH8X+Jj6ebN7uFNvH/Hik/HCxvv4GbBfHRiMJEvCgoOc
	vsRbfljpnHEHGWdcPXEDWEF2UA==
X-Received: by 2002:a05:7300:2145:b0:389:9758:295f with SMTP id 5a478bee46e88-38a9a4d6173mr1039404eec.29.1797657123381;
        Fri, 18 Dec 2026 21:12:03 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 17/32] python3-vermin: Upgrade 1.9.2 -> 1.9.3
Date: Fri, 18 Dec 2026 21:11:29 -0800
Message-ID: <20261219051144.75146-18-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134684
Content-Type: text/plain; charset="utf-8"

- Fix the minimum version of the contextvars.ContextVar generic
  annotation.
- Detect async generators without an await expression; treat
  'yield from' as a yield in async generator scope scans.
- Better return annotation type deduction; detect generic subscripts
  of aliased imports.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-vermin_1.9.2.bb => python3-vermin_1.9.3.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-vermin_1.9.2.bb => python3-vermin_1.9.3.bb} (77%)

diff --git a/meta-python/recipes-devtools/python/python3-vermin_1.9.2.bb b/meta-python/recipes-devtools/python/python3-vermin_1.9.3.bb
similarity index 77%
rename from meta-python/recipes-devtools/python/python3-vermin_1.9.2.bb
rename to meta-python/recipes-devtools/python/python3-vermin_1.9.3.bb
index 59ca917850..b9c2c00321 100644
--- a/meta-python/recipes-devtools/python/python3-vermin_1.9.2.bb
+++ b/meta-python/recipes-devtools/python/python3-vermin_1.9.3.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/netromdk/vermin"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=0303dc5537dcc0e24a5b259af6fc0bf4"
 
-SRC_URI[sha256sum] = "ba4e01ab817c6baadf5f057bd6ea691e1147bcaf00c1ac8db54df0e25c6d2c6d"
+SRC_URI[sha256sum] = "ea3e7aab97a77544d416d64bf3827950ef88d74c288736fdf366a87190874b43"
 
 inherit pypi python_setuptools_build_meta
 
