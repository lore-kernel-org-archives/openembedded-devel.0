Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34398.1798721631966186732
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=cFuYwFaG;
 spf=pass (domain: gmail.com, ip: 74.125.82.174, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a2a394335so10708455eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721631; x=1799326431; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zn8dgAvZicGXoCWb+U2pXo4upasKpyIHpPcMDjKY4I=;
        b=cFuYwFaG06CHYl6VLsEXBn6737HpuuulW6jYce4o/BesnZZFDKqBl4skdaavNdrvOW
         10PEvNG6Bdu4bVlEsr82JeSfYpB3CJszAhm6R4ktgVXU02iIwixHy80pZsG/DJbHC5qy
         BdFBNxAkR8ADX1wSfu1XxPi4Yuv1kclZCG8GMMVXhM1fniLd84opggp7pNLV4CyAJW8X
         ArCFeihsZh0nP4WcqYodYpzcmBcQXSyMKlbDtYCUvhnRGf5NnVCAWIyBZocBaWz3xrGJ
         AUjms71MNuDv4Ut8u2Tmc3zTUD4usUSI6QjWjkD6ZYC3I4cJeOYMdBx3ReHWzq1/4ZBI
         RiKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721631; x=1799326431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5zn8dgAvZicGXoCWb+U2pXo4upasKpyIHpPcMDjKY4I=;
        b=Y71Icht6ekwTbovQpCs/fTPBx02CnP22Eb+MwIw2iiEs1HlhwhCjYioLBNh5aySyte
         L83snaEBi7M0sqi18rA9krj63ZEeP0XnOUbm3Cr/cKV+iYkfW7lVcjWO+DmW3Cmr2UcJ
         GZuyEI6OYZIUQVrvAZdQEZdZBIeun8JP6xEScPPosnezXWE8RaeM7v9q9UwWnbexDMjF
         2KDa2WjRzhh6qZx4+jsNVRCXvBQPl7QcaN9yXzZL0e4hyCYnMEC2stLYT7P5HMsTUxU2
         QPBrOymCZh3It0jlp7cjAaOprPwzGAkwoXWbP31/fikht5ur8CjQ/+k1wiOAQPgevyP9
         uP3Q==
X-Gm-Message-State: AB4q+uGaqg5X4/rQJXy5cH4fTzuLZX2zb5AEn7rkFUgbdmB1YOIF4Gmy
	JGeSs7eynPioCfC3MUjE/rKHvSHQzcCNLTjmMF3qQhH/oUE5v/MTqkfWWP8XUOgWgxo=
X-Gm-Gg: AZFdTZeCXw+UEIEBa8lkBC8lZZXc2PZ1rCX/v0CckFTmg+lEX15vaXXvv6ANo+QYhXa
	iFz9U9cVstvfDrSmjgw3Z9/GcmMbktOT/wkPWDKZ8Lr9cInleyjbUx2OTeXgXfaG4zDqyD1gJR/
	GoST9xoEH2U4n+nmeuYs5m8pB76dfHJUdLnHVqRmmXWHN7z6BQaHOuPySWn2vl90fuX3Ylv92xr
	dDXrrVZjolLbUfAOPzOMQxzdLzNOTEpkAgNFWypr7kadkB+rvAdMJg2emqG7cauoovUh7Ij8tcM
	sUGbimHvHcmml/vWB03OzFWUEZyEK73u0hyJ9zb9ZOuOBCVOQbD2pKHnEm82BZIk0415UuZpH9d
	bxldgXDd7F+Qqvq3qGwOJzw3cjQQcHoh6bu6uZF66rNBd28aJ/nYu2fJeZNUFzKMlrme0uLAP3n
	wycz4n7XqEJExF2Dofjan5xCvykqLM2kd2kBuRsXdehgYDXor+rltRNUzi53yL3ON+73OhRvD6W
	iJqA4lIAiPiMtyNwhU19TnnSnW/3DvNCH/yjKFqEKZvnuYzMoeg6UBwVFZmdTOYXrG+KRFKCcHu
	NKAzCO+Cimh9Utp0E0oXCWT085AzcsbbRIyZkJXXGHIQ6SbcDN1s1bp6cH5Be626kDr3oqyIVPs
	BP0fTJ12qrNCJ80xMpjR0d8b7RVGgXp6OZ/o9VsC8VDvNiQEk8WoYEPGAEBu12oUb4dB1WjvAtU
	YGrMotqK3UbHZacFVcOCzVK4+JXfEP7RxCeu98ORONo8sj0oqP+pPXdzBgJWa1BxfvwufjDUjWM
	BNiEx+gtg0WqjGk/8Z7WQxcXSdJTcVXalS/36wqZjDn2ky/WPpJStY9sdzPtpWeMlbyuQXW408N
	Ug/7aPxvkIio27sbILpnnV2xC/9rMux8sLjpIGOnsYMOIkQ=
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr49392007eec.3.1798721631311;
        Thu, 31 Dec 2026 04:53:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm83041925eec.28.2026.12.31.04.53.50
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH 0/3] Thunar plugin upgrades
Date: Thu, 31 Dec 2026 04:53:46 -0800
Message-ID: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135235
Content-Type: text/plain; charset="utf-8"

The autotools build is removed upstream in all three, so the recipes switch
to meson.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl.

Khem Raj (3):
  thunar-archive-plugin: Upgrade 0.6.0 -> 0.7.0
  thunar-media-tags-plugin: Upgrade 0.6.0 -> 0.7.0
  thunar-shares-plugin: Upgrade 0.5.0 -> 0.6.0

 ...rchive-plugin_0.6.0.bb => thunar-archive-plugin_0.7.0.bb} | 5 +++--
 ...ags-plugin_0.6.0.bb => thunar-media-tags-plugin_0.7.0.bb} | 3 ++-
 ...-shares-plugin_0.5.0.bb => thunar-shares-plugin_0.6.0.bb} | 3 ++-
 3 files changed, 7 insertions(+), 4 deletions(-)
 rename meta-xfce/recipes-thunar-plugins/archive/{thunar-archive-plugin_0.6.0.bb => thunar-archive-plugin_0.7.0.bb} (68%)
 rename meta-xfce/recipes-thunar-plugins/media-tags/{thunar-media-tags-plugin_0.6.0.bb => thunar-media-tags-plugin_0.7.0.bb} (69%)
 rename meta-xfce/recipes-thunar-plugins/shares/{thunar-shares-plugin_0.5.0.bb => thunar-shares-plugin_0.6.0.bb} (76%)

