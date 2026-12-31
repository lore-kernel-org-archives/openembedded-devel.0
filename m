Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34439.1798721633646504752
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 31 Dec 2026 04:53:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=OaaSqfoh;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so10708482eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 04:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721633; x=1799326433; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y/lhbJDEg5uei1Pjp4B+QRstaVVSW2DiMO75dndIH/A=;
        b=OaaSqfoh5KCFFePA7oAlQlpp4ezQ/nnOTSOU+lM3ztlNztbo79D+m0BH/Z8CwRLnT+
         K1N5gOnvzrTelSRIkDDq5A5L+8b9Fk3Lt/9JOmJX5yQGv1yl9qa8mmeuQKn9hfrJ2n62
         hnT3KZjcOw3XOzsptvgeFpFpvzsDsurqjocX8H4j+gCFyaEF5RKduVM2HOzAISaRf8Hn
         qwG9e4aYjMLD3mQae4jtLEflwa2K8iNwsKL7Yzj9D6fHzm7jHjfZeQaN44hMf9FWWIJw
         YZhFw43lq4i3rm+z5YebEL9QZ/VyW/N0vVAglfsK3rAYmRGA3bsNZ+JroM/sZ8NDIyOu
         geiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721633; x=1799326433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y/lhbJDEg5uei1Pjp4B+QRstaVVSW2DiMO75dndIH/A=;
        b=QqcPA6x+okj0UwvHuLIyk9jCAVRqae7nKmEFsUjiXnQbUj1r4ybHPW+dNN48X3Brpz
         nEUgDRtKy3oTPHe3Fys/MmPztOP3GAf3w93W8bOtKqX6ipCIkxjqiUFmO61p5YfH9D3q
         KaVghpu3AFC3pYIz5PKQS6YV4rI5vMLq36SY9+/o8zYLP9KUwYFbrOmZsJ+zAx0dyDO2
         MBGNKTGDemSvyWvW0JKjdFKPf8+6B5TRLuM9hK200I6YZJ8lspGh32+eQmJO87pGmDDa
         egwX01r9+Cct5Ych5OF90wveThwLUvBkU22YepaOUyZaycQLhWxxyHK+UudaB/jAYU3w
         f41Q==
X-Gm-Message-State: AB4q+uGemWnbKrkHcywC8ViObzt8R22cnGYOReOsIh9OokwoHMGu2mZr
	mHDq8Y4ED/iBNmEKxRee6MWIs/vOzD/ODWkyaXITNBRjaeXT2o+UICLDfSaQzdVqQvQ=
X-Gm-Gg: AZFdTZdsYIx9CVY78dZgKV9yOm/62Sp/aZaGXZ5m4Dep5+SuDd+r0ztmZlTrJNo/4z0
	ljYGOJH45NATO+4GhojmOlA7mwKxJ9FQ8ExTgN/4z8Ym5PxDrbtwIc2k1fAEAswbewAizmmpxBI
	pNUGSk/aIxAjTYcCiaIDtYt35mZXv/vcrw+2g5kOZ3Idqj7SRnYJWf+lvruYZMAWL6skAb9PaRf
	84nb8IO242dHvJtVU2P4V+S56wjdYx/YN7ZdAIjuVaJJ/YZ6F1C+f283A0K4tRmHiD6KwtWyT2B
	G5CIoSWEKixYMsd7jiwSfL73CgUr2pAeCXerxE3boC16YcZlTVEycg4dC2P1yIHIy8ehSGqWVb9
	nFb1tRmpMNfP7YAXr9P+544bYDQQLc+2NRSakCfWVOQ8CTYwZzz/5MM4Ld4jhw1R6VSRqwBn/Cc
	lICWRm4FU8M0L6O5MEvtuZkEFasxYhDISpv5DI7owPs2zckMeYB5uty9wrN7y54gKUc7Js+JAKq
	OaWn9DVPYiL3W/JqltX/HRxUTyqgRBugg/eEvaQ/RWJf8V4ByS17rNEjE4UV4MQc5gwHYQmQg6h
	5wA/GAQjypRDMb+NoPpKafbVj5LJBYM6LZThCs5RLZHkzYdDW6sN4wc1/LTOZzNEUnOidv6N9pN
	FZuce5kMFonjXyDSZxZJLkFjfVwiXjNGqnd6GJ6kGtkSQ0Cu/ZyJzTYV/10m8/WaD/YRqZ4A/h4
	PcMg04stabQ65zW4/6j3WBZGm2uBAc/u0ALECN5I92RTW1XKTat/OjMkbInOM0Fojb5FNn3/MrM
	MVxakCHAULXB5wsFag1M7lHj8h1uIBwZQu0mRyVHB72UiAlxKXZBrAIGeso0zOZ9kd5cM2VCnWF
	Cr2NLdxcLA3fFwxQ6vRqZu5Qiw==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr41664083eec.30.1798721633007;
        Thu, 31 Dec 2026 04:53:53 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm83041925eec.28.2026.12.31.04.53.52
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:53:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-xfce][PATCH 2/3] thunar-media-tags-plugin: Upgrade 0.6.0 -> 0.7.0
Date: Thu, 31 Dec 2026 04:53:48 -0800
Message-ID: <20261231125349.167982-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
References: <20261231125349.167982-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 12:53:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135237
Content-Type: text/plain; charset="utf-8"

Build system fixes and translation updates.

The autotools build is removed upstream, so switch to meson.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-tags-plugin_0.6.0.bb => thunar-media-tags-plugin_0.7.0.bb} | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
 rename meta-xfce/recipes-thunar-plugins/media-tags/{thunar-media-tags-plugin_0.6.0.bb => thunar-media-tags-plugin_0.7.0.bb} (69%)

diff --git a/meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.6.0.bb b/meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.7.0.bb
similarity index 69%
rename from meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.6.0.bb
rename to meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.7.0.bb
index 5d75e43e61..e8bb3755e1 100644
--- a/meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.6.0.bb
+++ b/meta-xfce/recipes-thunar-plugins/media-tags/thunar-media-tags-plugin_0.7.0.bb
@@ -3,8 +3,9 @@ HOMEPAGE = "https://docs.xfce.org/xfce/thunar/media-tags"
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://COPYING;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
+XFCEBASEBUILDCLASS = "meson"
 inherit thunar-plugin
 
 DEPENDS += "taglib"
 
-SRC_URI[sha256sum] = "b62dc047100346324e63d46acaaa497e8d7fccd1d10ef5bfb8370fd666a48c4a"
+SRC_URI[sha256sum] = "4af5bc7dd3900491c620588db1ca3b30eb250199aa2064b92bf0f6e581c0d6ef"
