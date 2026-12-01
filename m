Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2984.1796092535998135786
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=b2L6EorQ;
 spf=pass (domain: konsulko.com, ip: 209.85.210.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5915843b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092535; x=1796697335; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WE8Iu/iamx6a6Z7rw/10c7IoP3u+Upagqdqyi/RJxz4=;
        b=b2L6EorQB4+Q677yl9ShQeuPenXtVP+uK821nYM7cOh4VHnY7XOpx2hh5NhLUTx1Ws
         BN2rmp4+GpcWVqvrATGiclNquwmxcXCcHo/94DN72oxGRgVY0ZFo8clMextQEK11fQJS
         sR3KUr+FnCsfkQLBGkSowmS8PKKUz/zYPGF+4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092535; x=1796697335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WE8Iu/iamx6a6Z7rw/10c7IoP3u+Upagqdqyi/RJxz4=;
        b=2jTeWfMtprV1xvqo4xYOC/ql8B4RrBJcYm11k/RgSYxfMwtaKsRQYDA6BBGikzpyFV
         bW0UxpIIK7DmvmxNW4fmrxmTwKWPzTvwmiNJyGpfvqmguISeNdNzFzQ96TTLW3vZGvtW
         HplAWE7eoiEsoury0YhVoi2ZmcPQLYjtsbpieKqbkJcd6kA1HsO63Ou+9anDtcBEbBuP
         HiiJOVmf2sVnD+bC6xhoxs9DUiQwNyybMFc55d9FL/Ej+d1+LEl5TuvtPRoX6T+4w6Ux
         +xtMRyV4uFGzCV1gladDIKfGUaMh855PqXwwYKnHTElsJ4d7ramAIrzVAfTtNtzzGCn2
         Yg6Q==
X-Gm-Message-State: APuU4Z9ZCOYllCnhdd/XdCFHB5mBhEbepemqZ4nRQUKh6Qhcow5+tGiW
	Ltk0pxVxsXU2swZNO/wPP3VH1spQC5Fvq9SrHstiEZO8jW09ZS5aAE24lCKKtI/fOmZ/c43PCle
	7d5Hx
X-Gm-Gg: AZFdTZcRFW7vAIfOWRB1z0G/QW6wO3MItSeyyx2DjxEltmiQfgE4Sp9EOklfbzpknOh
	1Xb9Q6zngcj0lxBu5z/OwqK+z7wt9ggvsUdM96q5PBNMRQtMo2s3CY5N43MHwvUnb+RbZhma53r
	2ev/xJaUOhH10HMfuTkRpVLVGMOw0BoerIrtm3OMcmAexbOpRu4Q5nQZ7+RcSjSXJuLi279D4rN
	hgS+iJd4B3ekIGNoqtYB7ZxIqgTNltjXjvGeKgG711Jd5FEvSiI62uOdpgp3ZY3R5/o62MIydVv
	3wXaJFzMLWQumOkr92+b8Eb1o6wVG33FZwcnMLbo4hngqYl7wHDddzH9xaZ6JdKIgT/7vpglnnP
	kPfn0Kh9rfTQq40iW0KtXZGOiTg8rLb29+aHMedzei/o2QAY2MsiKWzUUgTtskUz6WAjkgIX6lo
	/MRcQ36BJypOuy8mliIY9vl+8Esmrzgvav0Rm1keSK3v+IPuxGcJU6Nh8UeFy1VIp1N4Ky4nSSv
	YrE1PXVeO7PM/+ieVMJk7aBqerxM/qFmBE85El81z0b5T6PNLz6xJf1qtjCNZvwigXcXFHN762C
	YGjLiKH+Fp92GhFh8WVVR8IihpHUop5aF/y3v/xIAGegr8g5Ap1LHZVpj/wQ+SaEclLn0/oSt0d
	L5ooZdGzLJeSaOY3/+AaoVk7e4wtF
X-Received: by 2002:a05:6a00:a904:b0:89f:fc75:6d99 with SMTP id d2e1a72fcca58-8c87d51f15dmr32791435b3a.60.1796092535399;
        Mon, 30 Nov 2026 18:35:35 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:35 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 01/31] cpan-requirements-dynamic: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:01 -0800
Message-ID: <20261201023529.2821291-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133653
Content-Type: text/plain; charset="utf-8"

The modules in cpan-requirements-dynamic need perl-module-carp and
perl-module-parse-cpan-meta, but nothing in RDEPENDS pulls them in, so
they fail to load unless something else installs them. This was the case
before "perl: generate perl-rdepends.txt with perl.req" in oe-core as
well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../requirements-dynamic/cpan-requirements-dynamic_0.003.bb     | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-extended/requirements-dynamic/cpan-requirements-dynamic_0.003.bb b/meta-perl/recipes-extended/requirements-dynamic/cpan-requirements-dynamic_0.003.bb
index 8716737c66..4bdd50e73c 100644
--- a/meta-perl/recipes-extended/requirements-dynamic/cpan-requirements-dynamic_0.003.bb
+++ b/meta-perl/recipes-extended/requirements-dynamic/cpan-requirements-dynamic_0.003.bb
@@ -11,3 +11,5 @@ SRC_URI[sha256sum] = "0731694542ec57aead9f20259ba678f74e5602e655b1833eef3e9336f4
 S = "${UNPACKDIR}/CPAN-Requirements-Dynamic-${PV}"
 
 inherit cpan
+
+RDEPENDS:${PN} += "perl-module-carp perl-module-parse-cpan-meta"
-- 
2.47.3

