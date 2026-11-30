Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.36138.1796056343184262330
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:32:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0cjntRQH;
 spf=pass (domain: gmail.com, ip: 74.125.82.176, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386cf1041cdso9811048eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056342; x=1796661142; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFI5m1FLrZmDOtqT1IwAv76M68JLfleLTtdd2voGKz8=;
        b=0cjntRQH4UBeOYNAw20dZrGg6vDJmZ7Vbj1CAuYABMoiaQZIp3UeUZcW5wggLggl0r
         UJk57WJyoQcG70Roj77iufwmZeIdsn8lQgCeWyXlzPACWGiCAHDUa5KtGjMwdyOxGqq/
         yc6hu1ni6se5t7RaHm3JbWbep+wV06FXD1ckSRlRGqxT9zUNQwM8Wflc6djIzNFIfL5B
         jMpZ9XFNghyiURnqjW4pFdbcH0FotXwi0mpnf1otQZE2UelLYRcqChT4I8VAGoJu4/xk
         kleIUAQU/CtSlSBTK8Ja41XTiannqkFxCsb5briuBUxiJcdhRAaN13ZKJfLUOLd4BGWD
         ZH3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056342; x=1796661142;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFI5m1FLrZmDOtqT1IwAv76M68JLfleLTtdd2voGKz8=;
        b=rj0x414KbXoIK0uxM4Tio52rUK1iA9BXW6xDu5wP/4Jiicu8OoeJDwcGKefUlsnap+
         fiUUXiGzUAdNSGzv0qrWeqdrxGnlhGyzcq3ucQEtPvDmfd0+d0H9R+4eANqRKqwi5EBx
         BeIzMS16vfpTvHcN2uzTr06zij4nuBXiQ8fwLglnNbaEcHeChLQ1AOFbxIGJmAwMYbo0
         XvnHo7lR3Af/xLOt7CrnIbW3TmYmjbeb2vZe+hVYhr1pP7Ir67tE1NjnNTpTxn7VWIVG
         edHdjiifOeCYapxOlcge+5ioQonyx+7JbneRpNFNY6QREwtSerUEb4Epb9NRI/teKySX
         8Q+Q==
X-Gm-Message-State: APuU4Z8ZKpoQ4dHUtMC+6ESrN3JIfdoy2YY5gUtIUFc1JiwvtQ7wElck
	zsPHOEcShGCwvzNY11LYfIseb9+2aePDBwbiUKjlDHRpaJ59+5ipfgLePpgSSX99
X-Gm-Gg: AZFdTZf3d3njwpG5CcvwGU9OaQ6lt15ElYPRTPR81cwa+XjuI+VKGsGXme29zOsu3Wm
	CQYc+vLgyhHJITijEgBkdZruXC6yoK8zvnUI8iKws6QWGj1hL+r4VU23FTF5CxMtjMyhpt/rLK4
	liQNPJpgOGoiG6wylAxuKIosWcbbLbmb4cjcooQ3kZL4nwiZlAtIV1kvOC2sRrPaSUkmwqtlmYD
	OGzZ8j8OyXOXZTEjlnXb52xAMy9PCdmTGm7SXiYZBqRxMocCk+Bb5kp+NoiNds+F7zXraAUtg0H
	3vp+oQNS5ZXv/VRNu/HoW5/ya7vTgfaQC7Dp4nSjV8qi63qLYfsrV/Xq2XHhIJio8A08E6/CjGx
	nGSlMehAlftP36ZCMSs2V282n5ZZr13w5HWKPnPreYiNgyD3ohPv2ROXazd2De3NvHWpchrXmPh
	eYirIwK6vGY1t7YwLNMquEj/8wS+IYd02cq0pHPeBS0oHk+ftewsJcIKAyi/6A9mdTzL+nxUgQ/
	/xSZVhxjkYN9B1/FHojPR4KEdNLQPc3yyFW07a2na0nVk++flB5iWSyK8wwFX7fLDHJWlgvLI1b
	kwZqspRulD50Taw1SCCzrlaYE12HlzDLRGySnlLSYMoVyM93BX0Xtt0KUzY8OvXYD6S/1nm6HY1
	dxnEgboRCduQmYpyortAp19wxS747i0k/j+AYsJZJjo3dzMSUlTwcZNZkKrqVlr96VlgLwDajBz
	6ykdA3Rxl/ETW0gOrV2xFmsSFxOdDkc7FE3ID6arvdgrJ1okRjA3xlSkfct7t+EtUE/nK3HelEG
	OeQK0EPHLnHFEdt1YAhXXULiaN1Wc0mF+fs5nXZ67+SzmZqlwKhhy3q5FQ3Sx+L46nV4PQ6uQWE
	OYIyVR0SkybnAs15MD1pKCwTmw==
X-Received: by 2002:a05:693c:8210:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-386b0f2fbbamr26288552eec.18.1796056342408;
        Mon, 30 Nov 2026 08:32:22 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm113622103eec.24.2026.11.30.08.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:32:21 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 0/6] Upgrades
Date: Mon, 30 Nov 2026 08:32:12 -0800
Message-ID: <20261130163218.1629289-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 16:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133556
Content-Type: text/plain; charset="utf-8"

Point releases (aravis, libupnp, pipewire), mpd 0.25, and git tip
updates for tremor and libyuv.

Khem Raj (6):
  aravis: upgrade 0.8.36 -> 0.8.37
  libupnp: upgrade 22.2.4 -> 22.2.6
  pipewire: upgrade 1.6.11 -> 1.6.12
  tremor: Update to latest tip on master
  mpd: Upgrade 0.24.20 -> 0.25
  libyuv: Update to latest tip on main

 .../{libupnp_22.2.4.bb =3D> libupnp_22.2.6.bb}  |  2 +-
 .../{aravis_0.8.36.bb =3D> aravis_0.8.37.bb}    |  2 +-
 .../recipes-multimedia/libyuv/libyuv.bb       |  2 +-
 ...se-GNUInstallDirs-for-install-destin.patch |  8 +--
 .../musicpd/{mpd_0.24.20.bb =3D> mpd_0.25.bb}   |  5 +-
 ...a-libcamera-device-0.8-compatibility.patch | 50 -------------------
 ...{pipewire_1.6.11.bb =3D> pipewire_1.6.12.bb} |  3 +-
 .../tremor/obsolete_automake_macros.patch     | 15 ------
 .../tremor/tremor_20180319.bb                 |  3 +-
 9 files changed, 11 insertions(+), 79 deletions(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.2.4.bb =3D=
> libupnp_22.2.6.bb} (98%)
 rename meta-multimedia/recipes-multimedia/aravis/{aravis_0.8.36.bb =3D> ar=
avis_0.8.37.bb} (94%)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.24.20.bb =3D> mpd=
_0.25.bb} (96%)
 delete mode 100644 meta-multimedia/recipes-multimedia/pipewire/pipewire/00=
03-spa-libcamera-device-0.8-compatibility.patch
 rename meta-multimedia/recipes-multimedia/pipewire/{pipewire_1.6.11.bb =3D=
> pipewire_1.6.12.bb} (99%)
 delete mode 100644 meta-multimedia/recipes-multimedia/tremor/tremor/obsole=
te_automake_macros.patch

