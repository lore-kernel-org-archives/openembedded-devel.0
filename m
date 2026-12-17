Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17976.1797503810862075626
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GOFVJyfU;
 spf=pass (domain: gmail.com, ip: 74.125.82.177, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so847342eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503810; x=1798108610; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nkyo75ljTqdpBWTgFaqRidsuJbTScxSxGckVrMvP084=;
        b=GOFVJyfUF62dqJRz083MSKtxsRUwY2yU1jOHXe74S44z841Cv3GWdHtNsoXBDBLpS7
         qpFSdk9EeKB1YfoPRxWA0BzkGeAIiEiytVcHHhiCMm3yif84Dly7GnueKp5GUlmjY8aO
         iOQ8PKSAZGfPG05EJozxNvar66GNn8EZeVXgCkQ+ai4HDnvAbjTAa/D7OGrASadF5TEq
         aDpCslyFhDsXbfHZqvHoZDbxONnfN2D/MEdND95pYlawZsu0mvxXoiItNUF+/UEgo7IQ
         r5sbDk0SQYHibUA7zEih9htRPAMmmxEFTGIHNddzAserfNKy0KOMA05tph5a+5sbZefS
         NzJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503810; x=1798108610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nkyo75ljTqdpBWTgFaqRidsuJbTScxSxGckVrMvP084=;
        b=2fy8RyVSuczslUtKJ/V9f54VglNaNLd1pwU56lAXm2mBsVAeSzhsQ1KyVQayoLru8Z
         T1tlxX5DJixPGpBQBIArPNe8Nxbx8F8mv+YmVUTgrko58UfBcsuqPYxyms+X4W+jgdNw
         vU5hLAa+EFrvRHCEpfqUxGiT2IjRg4eyBtcbk6DADu994KBOtKlTFvn4RtIkgmoR5Avy
         ssNdXBxiRSggUScz5Uug0lKU8jdZ/qMLDycCfG7wiyaKAwMHRFlWy0peQwvNuMPSNzr1
         qjdGIvJifPdQYze5XcIy3eTGQ6VmWxIskVmw3YJfnpjsMKjlsMSQZUVmPwGi1Zi8JuJo
         Qv4w==
X-Gm-Message-State: AB4q+uGjqDWwkrbUBoASGrrIUliBfzKueeT/cmf1ffPnOgxVNKVBOB9V
	PYAmrRFVYUXggRgJ7p7uz9IqLS4SgHy8L8xK8BoIT1m8Nhc1rMV5DOxAsHlLA62Njjw=
X-Gm-Gg: AZFdTZcuTfKv76Pk226kuIqmW5uzmkukrNl1Enrp7/WfvaV0fCb3cNrREywSbXiMduO
	ZLKtzpmDYqjbXuYaaxsCvko3U4Huu6eX2zkE4CV561ZNrIy9jpW4vtl4HMafciqMNZxQOJgTlzZ
	VZusg4zTyrYGN1oekkVjFgpB2IFcibD2wFOs8NuupFoopsgP5s6XREUgt7u283mxuq+1EH0AFV6
	sc2Cr4h/duTlk8PS5jUeIyUT9YryAgnJLmHDj1QSGyNP/lNNw3iaBZpAqUTa4zUl70hxmNbalP6
	Z5WMX+vbcN9gG8HfuJnHzS7shsM6Kxs1QT3Evq0gzt35ojjsG72F7FwgR8GmckgRGdGRCzNjYw8
	TP4jVzUpXfgHVlC5j6OZ/iz5sBoS7BzKnQn5QL9XfYztwaw0LmA6QUa7sNph1EPMEWh3wp1EYX3
	euPG5NC0yzj/qLGpItfdKscfV1LSn684ckxrv9dr33LDpW8nKYW1QdwKoHfjbIbfw1HCrf1v7Xy
	lNyLXd8JDGA4RBhHJVO+eeU0JwyUoRxtkA72pC0PontRHpeanAV/Jy7whzMTpOpBRLz6mallFD+
	6m0d80/GP7l1zRD+59agoReD0NbfTCYUZBC7YfbirEuUOmnkypjH0M9EX0CX0grVIWQPYdQfZH3
	ZksRNSruD3SbLvWSYZNce7hGcfOS7OdwVqQmqQ+fCix/eebuB1av0Lh8sc2SQ/1uZ3nUYKYUL1v
	J5MjeW43n1h4HU+625ucmM8zP5KqtAtjc/ZK8AMsAOpGeIa5hKTAwbKtCmH5U6MLUw8LzWCDpYL
	7m1oQQ9H78oZQOsdwx5PhUHIhRhIIDdq1xL4hPzkHtoFg4GoMBmyYY3x3dM7mlbYZRY03xx/xmS
	9pLDe2ohUw/Z6cBOz7uyAZ1Nvw==
X-Received: by 2002:a05:7300:f3c8:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38a655ae51cmr2779792eec.0.1797503810093;
        Thu, 17 Dec 2026 02:36:50 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18804308eec.11.2026.12.17.02.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-xfce][PATCH 0/8] meta-xfce: Upgrade to the latest Xfce 4.21 releases
Date: Thu, 17 Dec 2026 02:36:40 -0800
Message-ID: <20261217103648.603687-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134598
Content-Type: text/plain; charset="utf-8"

Xfce 4.21 development releases ahead of 4.22: xfce4-dev-tools 4.21.4,
libxfce4util 4.21.2, xfconf 4.21.3 (adds --export and --import),
libxfce4ui 4.21.11 (helper for global shortcuts on Wayland), exo 4.21.1
(deprecated; 4.22.0 will be its last release), garcon 4.21.1 (now built
with meson), tumbler 4.21.2 and thunar 4.21.9. Patches now included
upstream are dropped from xfconf and tumbler.

thunar 4.21.9 applies on top of "thunar: Upgrade 4.21.7 -> 4.21.8", sent
on 2026-12-13 and not merged yet.

Built for qemux86-64 and tested in Yoe CI (qemux86-64, qemuarm64,
qemuriscv64 world builds and ptest images).

Khem Raj (8):
  xfce4-dev-tools: Upgrade 4.21.3 -> 4.21.4
  libxfce4util: Upgrade 4.21.1 -> 4.21.2
  xfconf: Upgrade 4.21.2 -> 4.21.3
  libxfce4ui: Upgrade 4.21.10 -> 4.21.11
  exo: Upgrade 4.21.0 -> 4.21.1
  garcon: Upgrade 4.21.0 -> 4.21.1
  tumbler: Upgrade 4.21.1 -> 4.21.2
  thunar: Upgrade 4.21.8 -> 4.21.9

 .../exo/{exo_4.21.0.bb => exo_4.21.1.bb}      |   2 +-
 .../{garcon_4.21.0.bb => garcon_4.21.1.bb}    |  17 +--
 ...ce4ui_4.21.10.bb => libxfce4ui_4.21.11.bb} |   2 +-
 ...4util_4.21.1.bb => libxfce4util_4.21.2.bb} |   2 +-
 .../{thunar_4.21.8.bb => thunar_4.21.9.bb}    |   2 +-
 ...here-there-are-no-plugins-gracefully.patch |  57 ---------
 .../{tumbler_4.21.1.bb => tumbler_4.21.2.bb}  |   3 +-
 ...ls_4.21.3.bb => xfce4-dev-tools_4.21.4.bb} |   2 +-
 ...gdbus-headers-are-generated-before-i.patch | 116 ------------------
 .../{xfconf_4.21.2.bb => xfconf_4.21.3.bb}    |   3 +-
 10 files changed, 13 insertions(+), 193 deletions(-)
 rename meta-xfce/recipes-xfce/exo/{exo_4.21.0.bb => exo_4.21.1.bb} (90%)
 rename meta-xfce/recipes-xfce/garcon/{garcon_4.21.0.bb => garcon_4.21.1.bb} (55%)
 rename meta-xfce/recipes-xfce/libxfce4ui/{libxfce4ui_4.21.10.bb => libxfce4ui_4.21.11.bb} (93%)
 rename meta-xfce/recipes-xfce/libxfce4util/{libxfce4util_4.21.1.bb => libxfce4util_4.21.2.bb} (82%)
 rename meta-xfce/recipes-xfce/thunar/{thunar_4.21.8.bb => thunar_4.21.9.bb} (93%)
 delete mode 100644 meta-xfce/recipes-xfce/tumbler/files/0001-Handle-cases-where-there-are-no-plugins-gracefully.patch
 rename meta-xfce/recipes-xfce/tumbler/{tumbler_4.21.1.bb => tumbler_4.21.2.bb} (94%)
 rename meta-xfce/recipes-xfce/xfce4-dev-tools/{xfce4-dev-tools_4.21.3.bb => xfce4-dev-tools_4.21.4.bb} (91%)
 delete mode 100644 meta-xfce/recipes-xfce/xfconf/xfconf/0001-build-Make-sure-gdbus-headers-are-generated-before-i.patch
 rename meta-xfce/recipes-xfce/xfconf/{xfconf_4.21.2.bb => xfconf_4.21.3.bb} (82%)

