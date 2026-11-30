Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28718.1796028419564196888
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:46:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HbDxxoVP;
 spf=pass (domain: gmail.com, ip: 209.85.210.175, mailfrom: raj.khem@gmail.com)
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so4824512b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028419; x=1796633219; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xoUXoY05Vqi06EFMrOSYWPyupJU2LaTPstFADpm/IY=;
        b=HbDxxoVPns1QYiVzpS4E76QQSyKNTpaTRAmJKieJQ0YNcmeoQS0Ds3kFhuEeQHL+X3
         qZdziVjuViODY4YEho4wyoQ/BVfvBNsq3xNdx/2Pj3JjwV5TN97HRuWmgoQWGI5bl1Ms
         QXA+DWG+aT59M8680hlKJ+Jy5tRBfSo7GgQZBeyA/TJ5XgcXyWtR7TuTc61vqdXQYyup
         2S59DtV4ZhE/zyIOP9L73cLQG8nQcZUoFv084guDmE2etUelLr+1zUa2jskgfc+xeZ0p
         eZmtaD13fSL9jLVWXDw9BUipWq7rrziQnRjKB+E85xd4BCzFN8uk9KC5WrRKaHIy40Ti
         tGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028419; x=1796633219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5xoUXoY05Vqi06EFMrOSYWPyupJU2LaTPstFADpm/IY=;
        b=hX+aFiiuQbe61Ci/j4CH5vsjAWQNM0GUE/Q/ciHzrjo3oRfpJN6pd2ztlaDCaqilPx
         wpF4nIZdUDD4IDgQJ7hC1j0rQ5/ClnadJ0a0VKQBRm1HqFlocLBi00F9MrBVHWEWZBJO
         fXNDWRwm8L6BVYwhG9zdy2PRP8Uz2SIk0+LUMQnXUZJjlvvqd+nR9RvkaaTrHNYrK5bS
         81/V55Ic4YQi9pN9D2pIsrWWC7S61XZVFfXNcyJFtgwnea4bcGYIweO+Bvaadg2kSC/x
         li+8itUnlR64fm0bFQt4sc+GJkVej0o7LjR/gbBizhmP2+OzqwU2E77nTeUT0vEJ+nlb
         Kozg==
X-Gm-Message-State: APuU4Z+e3nts1NBNFrNQSFLkD7IttOPuOZ0m0jjg0aa5IOPp+f2TlKiK
	20DNaa8OQXQrcCAht0SwPpm9hrCAygTjDnUKSVnz22DOlKJTmDk1c3o7Jtyy5oHG
X-Gm-Gg: AZFdTZf8Sbd9qrRlFB7ErzBNJ82f8gBGwAqKTeLZORbtCZAiQNy5NJOrBcOE/bf7y4e
	Pv6GZqWfuFBNU7p8iccduSg3Nt0gRc1RMmOD7/sFXumuzmxxFN9qPDiOVCJZxKbtyLo+6GUM3bQ
	h85lzJ49cnt86XGHeJn1PK++xLJYuuM+TGp9vwm1aWi7OvAueyJGHigPrQmMHB3CbdnOSomClsX
	raMLZzwV8ZNVjiO1GvxFv9iX5HdOm3D0wREjG7jm+JHUXzqfmH4KCcC+mTc+s9M56wY51bvpF4m
	O8GMIsaJHffrnUSTgnUWESB3f5nhP6JklfQ/YbWXuqq7pf1QPG0a9Iip6oJ0paYe3z3qAblV60m
	vOqE8e36DVhB5U62xtuZOoRESJ86WsiAQ/dvp4STfup+AvNmHcitPfSSnBbgd51gXqI+3Ud92Rh
	erIn208JmGN72Hlb8vmPX+ob2LTc5FhlQIhJUn7cJahLLGqyVXg7CeRf/zXO4KBANkrYvpkOamN
	uJAWpba4BQDI0dFMdu2KU1oAqwCY1eP2q5lMWMZEFB54Ru/KB5uO2k618RUo9cvd8yoiE2yGlW8
	IqxeZ9bt/9dtbkZUGJq6dfqhcZYW/8VMgvU1GRzOBe/hZndDmcElBA/BR+aJR/rSfAfqytqH3I3
	vK2ljLsGnL+34O3sYrde6sasBZB+Vr8xPEzFOTLJZojx5PPSivwc1UL1ERELkkctXYM0vhk3/NG
	oA5iPw8qN39RZLBAAEQnWf9c72v4TlHoDMfDPRCerZq7RzsNCeKn+hfEuEE2FmFtb/1+OojxsjN
	t0yrx8xm91+/GLmvazk13MpNlkZYWvLO4h+x0/RBuXHtlsMO49C5x1pOQ0zl+CvtH+7uxQzviG1
	p9LY
X-Received: by 2002:a05:6a00:3ccf:b0:89f:feb6:5d5d with SMTP id d2e1a72fcca58-8c87c95b6b8mr31633022b3a.33.1796028418911;
        Mon, 30 Nov 2026 00:46:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45eccsm17553649b3a.31.2026.11.30.00.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:46:58 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 12/72] libmxml: upgrade 4.0.6 -> 4.0.7
Date: Mon, 30 Nov 2026 00:45:43 -0800
Message-ID: <20261130084643.1500716-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
References: <20261130084643.1500716-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:47:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133449
Content-Type: text/plain; charset="utf-8"

Bug fix release:
- Fix a potential memory leak when reading invalid XML, a potential
  use-after-free in mxmlElementClearAttr and a potential overflow when
  reading real numbers.
- Fix UTF-16 surrogate handling for U+DFFF.
- The pkg-config file uses the actual include and library directories.
- Add Zephyr support.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libmxml/{libmxml_4.0.6.bb =3D> libmxml_4.0.7.bb}              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-support/libmxml/{libmxml_4.0.6.bb =3D> libmxml_4.0.=
7.bb} (95%)

diff --git a/meta-oe/recipes-support/libmxml/libmxml_4.0.6.bb b/meta-oe/rec=
ipes-support/libmxml/libmxml_4.0.7.bb
similarity index 95%
rename from meta-oe/recipes-support/libmxml/libmxml_4.0.6.bb
rename to meta-oe/recipes-support/libmxml/libmxml_4.0.7.bb
index 11a16618d5..091d550b3f 100644
--- a/meta-oe/recipes-support/libmxml/libmxml_4.0.6.bb
+++ b/meta-oe/recipes-support/libmxml/libmxml_4.0.7.bb
@@ -5,7 +5,7 @@ HOMEPAGE =3D "https://www.msweet.org/mxml/"
 BUGTRACKER =3D "https://github.com/michaelrsweet/mxml/issues"
=20
 SRC_URI =3D "git://github.com/michaelrsweet/mxml.git;branch=3Dmaster;proto=
col=3Dhttps;tag=3Dv${PV}"
-SRCREV =3D "874e249a0d3b506e883210b7ceece5316a8489d4"
+SRCREV =3D "799711d2dd3581bb125931abf7154aff33995daa"
=20
 # Package does not support out of tree builds.
 inherit autotools-brokensep
