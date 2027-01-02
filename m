Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12331.1798908053612897500
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=n/Cb/VHK;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso9338501c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908053; x=1799512853; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+nZWxgvx/4Odj+aELvY/s4eHv9cslDcK2JkU3X06Oc=;
        b=n/Cb/VHKUVoRRNZgnjgUlNoppdCX4zRTKtkuDYcqkQhINtBFrFzaYUr1v5ilce86pU
         +z9piraEJKd8qh+3o66+JWhHP9gJNjEx4w/RqPy2SVRHcZ9WdX8amMa0iNHerPkDgthL
         17xVPhdg8Q3yH03up1+6Agi2yk/tnYgmrVU4b271Hnz0bZhXNx+7RtBjeCKwjyR7C9ta
         EboopWSh82PVnSPcdw1mCL98CF6ZECxrckJc3nNLwP5AVPwb3mKqPjXl+043usJjWWGE
         LGn9SdWxrpeYO9YWe3NSzmobBrYpJwYt6hXtsBl8MTna2NBWlStRBOCFWLzvtOid4esr
         yQZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908053; x=1799512853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G+nZWxgvx/4Odj+aELvY/s4eHv9cslDcK2JkU3X06Oc=;
        b=s5Ht/VPG2OsrS+5/sPtycZ8c6Dx8fjimZ/A/AzSxQgQEwoXUK+Dcvj8OTD2UgoAm3h
         80Mv7WViSXIsdZmF3LXxzwLQVSYUgHXEb/PYi3Fva6lfoFI03DSzPqzMgtraBtgytCbW
         HgRAZwrUwob1tn6y9BseR7AKSh63uor27vHG/MLRhqR8kWdxQu/q6PedgK9XEze1uRzt
         H96xwOQll2+lRF59CjC1c7UcKXAmrsUnZxjpi12lIqg9UKQDgqEOVF7FQy+ujesOEetj
         mB8dKnTcVek9DWnCrQ75RpM1rFMeVSQp70K7DqkRj6raUOiv0RDzhaOPxDbZRHp2siSq
         ecMw==
X-Gm-Message-State: AB4q+uGIgXol1wLgSFxNvAKT2+VKENars64ZWQA4t6ErEiEPZvm2hZ0B
	6Jx99OQDlw8J9SB6xLox2nfATlSYTxRwLOs1ocJMOwpQWqbhtGCaHMcqne/ExEexvPA=
X-Gm-Gg: AZFdTZckcdI4jNZLWYPKvvBI4TfBSN9tBduv5l/1HSJpDCKpfsB8/LkVAl29WK9hYM7
	ETsjoUpghz6BE1dedK74HYFercnOX0DoNI0Gb2ygSiv9MY3ltyGi91Ba7KvhDeEJNVxWSIBITJs
	HR/dow+2ol+AlK9dXy+76MD0JWrd6ifzvTprtanmj6btDg0bXAr1zLkO8EJjtFjuwAigZkblb7Y
	hrHDqi3+njhtTz5HGgLSZQ5dTBHI9uy0zj0I9X11ftFhN8lnv8Nvjd7SyGJRlBFoEGmYENO0wyr
	SmHEDuUDX3vS9uFhSAi13uGsEhPkLh/eXtAW1n6uos5oGluwxuyklqI4c0rKDd1jRGrS9qkAT99
	wklSVOK02MoSmFqK/m40ffOtcV49z4hmAdTAVgGJu08YykBL6mlsVG6C79ER6ugvgXn8LCc+wR1
	kNe4+1mCnXY/ULpUi9ZLdu4tdA6b8Z1dYG5xTrsToLkJmnqiARxIz1C7kOPmM/PDXJtCx9QPkv3
	t6DArYfdcbPhGLugWVqPi9SDWWx25xusAm3L/Zwwrw3kDTzO+j+R7YlbDtEfVB/He3zvylQKJLq
	7Gk8SdkR35qSFZ62OtVEDzoUtlaRiHZJtULvlD52GAMGNKYAqjEW71hYdNOW74PqqmGQPFhgh5t
	XOadJG3gz9TMX1pgbez7REcI1sDO5+nuZZlyLQrs/hRg0XoeIeTxRoV25tTHtKVhT8CriIHCazb
	m5G4nKAobFa8u4wWZTBwRea54APa0OIgaKgrKUbVAw3GdE8CWmDgEZZ6PkwmL8T0MGoWIo5rYVv
	BZ/ymLDFjVJgGOmA1A4rHhf5wTlSANEkJXJ7MemSXXzq9c3ozH22+r6ezs/d/VaGR5gXcsN2V7C
	VwvuepoLHdsnEQx9hJL84uJ5BA==
X-Received: by 2002:a05:7022:b18b:10b0:1b5:ff72:bf58 with SMTP id a92af1059eb24-1c9b8753fb9mr34659999c88.28.1798908052860;
        Sat, 02 Jan 2027 08:40:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 0/6] Upgrades for fluentbit, ser2net, libconfuse and others
Date: Sat,  2 Jan 2027 08:40:45 -0800
Message-ID: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135263
Content-Type: text/plain; charset="utf-8"

Point releases. ser2net 4.6.12 fixes a security problem: allowed-users
was not checked when the user name came from an SSL certificate.

libconfuse 3.5 and libspiro 20261231 reject some invalid input that was
accepted before: a file which ends inside a comment, and duplicate knots
or extreme values.

Built for qemux86-64 with glibc and musl, together with bmon, genimage,
libftdi and fontforge, which use the libraries. The inotify-tools ptest
passes with both.

Khem Raj (6):
  fluentbit: Upgrade 5.2.2 -> 5.2.3
  tree-sitter-cmake: Upgrade 0.7.7 -> 0.7.8
  inotify-tools: Upgrade 4.26.346 -> 4.26.354
  libconfuse: Upgrade 3.4 -> 3.5
  libspiro: Upgrade 20261208 -> 20261231
  ser2net: Upgrade 4.6.11 -> 4.6.12

 .../ser2net/{ser2net_4.6.11.bb => ser2net_4.6.12.bb}          | 2 +-
 ...{tree-sitter-cmake_0.7.7.bb => tree-sitter-cmake_0.7.8.bb} | 2 +-
 .../fluentbit/{fluentbit_5.2.2.bb => fluentbit_5.2.3.bb}      | 2 +-
 .../fontforge/{libspiro_20261208.bb => libspiro_20261231.bb}  | 4 ++--
 .../{inotify-tools_4.26.346.bb => inotify-tools_4.26.354.bb}  | 2 +-
 .../libconfuse/{libconfuse_3.4.bb => libconfuse_3.5.bb}       | 2 +-
 6 files changed, 7 insertions(+), 7 deletions(-)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.11.bb => ser2net_4.6.12.bb} (92%)
 rename meta-oe/recipes-devtools/tree-sitter/{tree-sitter-cmake_0.7.7.bb => tree-sitter-cmake_0.7.8.bb} (80%)
 rename meta-oe/recipes-extended/fluentbit/{fluentbit_5.2.2.bb => fluentbit_5.2.3.bb} (99%)
 rename meta-oe/recipes-graphics/fontforge/{libspiro_20261208.bb => libspiro_20261231.bb} (80%)
 rename meta-oe/recipes-support/inotify-tools/{inotify-tools_4.26.346.bb => inotify-tools_4.26.354.bb} (94%)
 rename meta-oe/recipes-support/libconfuse/{libconfuse_3.4.bb => libconfuse_3.5.bb} (85%)

