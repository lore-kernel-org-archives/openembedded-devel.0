Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9400.1796284352166607773
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:52:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=e/JdB1Y7;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0414c1062so84567945ad.2
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284350; x=1796889150; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T8/kMcd8c0VolEZ8QNp3USBodjp7zBd/rHBQN+KLNec=;
        b=e/JdB1Y7u1XejVnH4eaRMKb8NjfADWizWlTcSkf/tf7GC+M4OHyySbBZHLSW4D3yXU
         cFftcq3gklb531VJDNhvCzJfvexQQQNG7l+nrhr5/rukr+m7o6sketuA84up0bopb3hN
         N1A7vBfyQK/g+IULJGsahWLy5wZ5ufyXBuYe1A8kPtKRhU2qxmnOmy9HAAR8BPuPfCtu
         qxMpjJLOHoDLdwTxy2gOY+F1iXdikj428frCssNLerCgePHUf88rTb4LvUGRLrzWFIxR
         aZCqKd7isx8PbSzQcB1MB9C34VNuBdfKo6ehYzZlhw6bU0JqWQgmNk8iNXflEd5wvcCu
         1Vtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284350; x=1796889150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8/kMcd8c0VolEZ8QNp3USBodjp7zBd/rHBQN+KLNec=;
        b=eFX2iPTNdbT2pjFhVa2TQ5EZj5Iv4hiQn+cZKh1FiZLaUbypF4D5IkBIQVHZJoA1yS
         C/JGDdlzD4xyDpetkpn4GJnLZQjVjfmHjUikhURrabvBUf0716dMRFUcp3anKXv/t4oV
         CU1mO9SiU2BBs8X6+hTVZse3qeNi/sk2/5RoHaPze29oeEu7OfQWQpaVPqEDmODlLBJp
         FT+kN3pwvXtV3twZCmbakhTLM583sMTra0iTvTEu5WsWc58wMMA/Pt9nfK/N1caetZ8h
         Ar56490dIOdTWmAvQTspyRizE65qhYSiZM4YqLbcNqGuV0eseXhXfNeC/OTB23HLThDL
         qEfg==
X-Gm-Message-State: APuU4Z8sxKeRLuGWKSILN3By6dPeUiwV61TWMUpxz+w4WXHhYONrUdKo
	3OOlFuuyFF+b6dVG1wkn0o6ebHfZTFiwKUdo7MjVrkI0inznCD2h/h1F5wzAZFLw
X-Gm-Gg: AZFdTZeuZyI+eTDXJK1fP4ivQo6rgFDo1tchdSmxdJYb748hcc3MGvq04qLuJ6EiMdV
	YrLycgL81RwO0KakmkrQoPO8BM0u9MgjhIdVyxUdDVEu/wTst1mnTsyJJBuhtIivMDXGwKPgfC5
	WkmptPAuJJg1KMwYx5gW0x3FNr+UTseroQY24hnuzdnXaIQxYmLskUFiz5Dj9PCnqnSnv/PfGFp
	7LnHqOQ+KBJwoQjFIDJN7ruTa8MzLmg0x12HZneiENzKL9SYFs5ZGlaan4cwOmj1r5zDfrMoISv
	/JbI4EJO0TY2Hz9ja11VxfeT4KRXA4CFNZ1fzm9E0Iw/SyodWEElsviT6Jv7gH12p/wbCp98U9b
	LTVrmToxZ6fS0/cVCFpRD7lS1caEuOknWhfPTRbNZfJvRmd2ZQ9Qp0KHi1U/mJGyExJChZf49vS
	IAMNG11nseLZxQR0Muxljg9LYHSGHkypiFC+Lderp5b6XQPLvk+QioF12xoIahVdMtAvgvqfZ4p
	YmjmdgL9gXy3gQlng5F2aVjoO/RsHuL0vgd6hDtLf7wzCS8oermGWtezGAk1o8OXovoDW9fHTE+
	zuyQcxWwcsW+9RULhDyhr02KYYmQVKWamwU97rY3v/N4QkYSwNWKs58QZ2hbdWeyvObsTMcm0Mm
	it7IJJQpJEUgzjIk26zqmg3T9N33ZFle3ERiNFW5SbEz4ZaLHDleNAdMaYPXc6H+SiaARYhcWzC
	3GlXK4zqLY8StYfotyFLLsgadMw02U4l1JZSRDCgdVvcuA8tLlpSuFotUB7btHVZG5BteROgg1i
	W2ogYADODK4j+ITw13zVg4i3idg+I7VI/7tdVdvvStur78LThDDQRLD+sx/Zfe0kjXE+5VuHnG1
	6t13utJS7e6suk3S57LeDFGgXQ==
X-Received: by 2002:a17:903:22cc:b0:2ef:d99d:479b with SMTP id d9443c01a7336-2f03f181fe9mr388403565ad.56.1796284349633;
        Wed, 02 Dec 2026 23:52:29 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04a49cfffsm206819435ad.46.2026.12.02.23.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:52:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-gnome][PATCH 0/2] meta-gnome: mutter upgrade and help files fragment
Date: Wed,  2 Dec 2026 23:52:25 -0800
Message-ID: <20261203075227.3404641-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:52:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133886
Content-Type: text/plain; charset="utf-8"

- mutter 51.2.
- Move the IMAGE_LINGUAS_COMPLEMENTARY setup for help files from
  layer.conf, where the new layer format ignores it (and bitbake warns
  on every parse), to a helpfiles configuration fragment, enabled with
  bitbake-config-build enable-fragment meta-oe-gnome/helpfiles.
  Distros that set the helpfiles DISTRO_FEATURE directly need to add
  the IMAGE_LINGUAS_COMPLEMENTARY append themselves.

Khem Raj (2):
  mutter: Upgrade 51.1 -> 51.2
  meta-gnome: Move the help files setup to a configuration fragment

 meta-gnome/conf/fragments/helpfiles.conf                     | 5 +++++
 meta-gnome/conf/layer.conf                                   | 3 ---
 .../recipes-gnome/mutter/{mutter_51.1.bb => mutter_51.2.bb}  | 2 +-
 3 files changed, 6 insertions(+), 4 deletions(-)
 create mode 100644 meta-gnome/conf/fragments/helpfiles.conf
 rename meta-gnome/recipes-gnome/mutter/{mutter_51.1.bb => mutter_51.2.bb} (97%)

