Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12335.1798908058186036520
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mWzZSBf4;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso19314653c88.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908058; x=1799512858; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vJvWxorg++PyJDT5LMXcBuslOb6RG9RKJlTqPMaRv18=;
        b=mWzZSBf4OYYPdgeGQ6v3TCDb/ifjI2cLBeb2UGhq/8s1XjGv7mj8vhxikgPk01p6rr
         z1k2HbqZkD3X4+ot/BWU4V0e1BLOvm4TiKvQ+yju/vyoT6YB5XleDJWG7pm5+NdLmFeE
         u0fEyzcP0vz/QKMoXN7w9Uei+RsVv9mRCLbIp+AX4kNY7tXHDJqt3eJvmZyRXWzcHJ+6
         m/D3eJGi6gLPuNvh3Zm0r13eJclmamA408Q1hjwne8diz1kLOU3Wx9UDKTdS2+iItYq0
         S2frSNVJZlZmYQXW7vJ3ciUyA5dp8w+ojy0UxFnucLAMr19pJEm1ACqPt424al2wh42n
         EJug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908058; x=1799512858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vJvWxorg++PyJDT5LMXcBuslOb6RG9RKJlTqPMaRv18=;
        b=l4QYUFAHptoJE6G0I1IddApqUlP34f+8hXw8QNyC2c+BI9SfPvxTDHOCtqw5pbChJE
         uJS0+/5aMDCdg2uLruO5TxlzhEaCoYaKgJTqAMuOmvwX14HkwQ3bxZbUzqG1ZwQMxZgQ
         Js1mvFMPygKfbGg2i4+++KKR7rVRscFSbbbH2xrRY4ene7X4XPfyLQDPV1+Kuy8T0nCL
         FK/5stcURAciAz8tl53+tRS7ba1xoY1RvdYYkphQLGyRVe3vke5KSbi5uzrS/Pb0i7+S
         0hW4f0w6MO4jr+tT6ucZK/M9VJ5faQ7btx8JuwPbwXQQZ2nSX8oHWC0bUsSUROGHRwzb
         ZdzQ==
X-Gm-Message-State: AB4q+uFqbYpatsMsZIK/tp2jnZkMOSTKyW6c2TzZRQRiEij5PnNJ1DVC
	KU+EQsuiefm4yKV+QQBUKADWW/xB87iviPJpElbY98xpktaHXc8k4wO5x357IXwAa1E=
X-Gm-Gg: AZFdTZeasZvwDS6mJ44q1afpozSvg6yV8YAhBNI/lzee4hfXtsFWkUs0YeAwKdcRwg8
	nI5H25QmbpwXruoXt/EEIWnB9R5RWpbWGg0gzIj+4FSMwfb+X2qstKorLHv6R6iTgcSaY92bA2c
	EYaFZwLYkSb8KyPs1wXP7cvVMCvfo7ZXLtZTGpsVYxEpS2SS4HrzIBbeil1LJxa5zoAKmLN5amS
	RL52p7Eo+sSdZiidM5H9Moco5Cte4QTpRtabeTeivyVyAKzfqP7IZBuXCuhBrT/sNoMPJUqn5dC
	nMhsKRZxtgOufSioWoan9FaXA/Bc6tBox/YBPHSJL0DWKVW2Dmfh+rRFUVlxvNPhi+AbSIyFup6
	Bjq+l2res8Voa1r1f/yeze4e5kOJAgODNnpz1kEUqbnaKY5s2SIaKI/RRO4EgFqCWb1wyuYR9bV
	8LjeaoEj3ICriJSWW85tmaWFGDOlIrbXBYZNm0f6dC9yrQHKMwuJHynLO9eHTxC8UjS45IdSa+0
	+JiHwNw03v9+KKSrCJ/SLPfrWp/t2G07jaApYNW12F4ei70x3ywOdyADEQZw31qnoRZsFof/2zy
	7RtjrVa+S31KhViNgRXxA05Ef1zfGfrxMpKzZjTpISbhmV6vMfn4JWQJ39r3yQJzSOgeY6rz6FF
	5jbL185DC1YBjXmMuFox7/3WINIqX5d4QqETdH6ic3aWb9O7rpfy6SvoaPZrfIDrW5CWztEVFQT
	qeCKEsPsW0LruvC3TJaU4yl7MvaIIdfZR/VQMqvrmBoZeqdz06KwMk7lMtkd0XzgwqYtlib/eQH
	G5jR0vlYnn59DpcJmXMoBmfY1mMJJNYtx23b6NfxzuL3mCxvFpfF9NjANAzxtLXlbdD7y3zPbHW
	3EMDiWVPnvAXXDQkkguJqOljtw==
X-Received: by 2002:a05:701a:cbd9:20b0:1bb:5bd:be0a with SMTP id a92af1059eb24-1c9b893e253mr32791404c88.29.1798908057527;
        Sat, 02 Jan 2027 08:40:57 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.56
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 5/6] libspiro: Upgrade 20261208 -> 20261231
Date: Sat,  2 Jan 2027 08:40:50 -0800
Message-ID: <20270102164051.3684371-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135268
Content-Type: text/plain; charset="utf-8"

- Fix the scaling of the last code point in setup_path0().
- Reject input with duplicate knots, infinite or extremely large or small
  values. The finiteness check is on by default now, and
  SPIRO_DISABLE_FILTER_IN turns the new filter off.
- Use one memory pool instead of four allocations.
- sincos() can be used with --enable-sincos, off by default.

Make UPSTREAM_CHECK_REGEX match the release tags only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../fontforge/{libspiro_20261208.bb => libspiro_20261231.bb}  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20261208.bb => libspiro_20261231.bb} (80%)

diff --git a/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb b/meta-oe/recipes-graphics/fontforge/libspiro_20261231.bb
similarity index 80%
rename from meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
rename to meta-oe/recipes-graphics/fontforge/libspiro_20261231.bb
index d7fcc6da59..e0d20b8918 100644
--- a/meta-oe/recipes-graphics/fontforge/libspiro_20261208.bb
+++ b/meta-oe/recipes-graphics/fontforge/libspiro_20261231.bb
@@ -7,10 +7,10 @@ LICENSE = "GPL-3.0-or-later"
 LIC_FILES_CHKSUM = "file://COPYING;md5=d32239bcb673463ab874e80d47fae504"
 
 SRC_URI = "https://github.com/fontforge/libspiro/releases/download/${PV}/libspiro-dist-${PV}.tar.gz"
-SRC_URI[sha256sum] = "26173531494e2da8661f59fde227449bbe447c1b5f88f78b416643be185d100b"
+SRC_URI[sha256sum] = "6e365b1e4114cd97ee476fccd99a0221c7ab17822d557aeb4331e2ee8f056fa0"
 
 UPSTREAM_CHECK_URI = "https://github.com/fontforge/libspiro/releases"
-UPSTREAM_CHECK_REGEX = "(?P<pver>\d+)"
+UPSTREAM_CHECK_REGEX = "releases/tag/(?P<pver>\d{8})"
 
 inherit autotools
 
