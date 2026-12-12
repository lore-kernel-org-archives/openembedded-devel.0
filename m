Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32491.1797073466894930656
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:04:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rGtlYGdu;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so2794641eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 03:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073466; x=1797678266; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nHxP9R3Gg7ejdt6sQJBV+q3ub3V1iJBX02JHcYb9+DI=;
        b=rGtlYGduhInhevZKmoufrWfQduysCOMwnxd5rATKl8L4aZkblai6EyYHgo/IhVLBcz
         lz8A9/bnG7ky1DggqY8CL2zIeiqkluMR302Kj6DKRvopI6eerBi3rkOs3GZmjdPu8N09
         1cnovxixaPg4agFhrVF+0G/76/Lmp6z2KaKXJ19Usr3y8A1ggClE4PkZGUIeQZQVPvWP
         asDpH5IMHx6zy1RvQEfY6eSDyu8Q3FlxP+CdccVkSbuBwy2s/FC2QNCegpREW2NS6eZk
         r0DsCGEIZsSR2aej5Sc5I6+s/C7yE0z+5ovGDDCesX9UZi0PbgFWxayFE3ZMozgwYHph
         kJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073466; x=1797678266;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nHxP9R3Gg7ejdt6sQJBV+q3ub3V1iJBX02JHcYb9+DI=;
        b=V4XJ2ceWgxPHPbhBttcyXgR+HscaxYY716AlJ66Pb40v8defaApi+nFFwPMaJe3gOR
         VjQegcEU1fqs8p47j6D9QWnqd8FHyKRGMQff19QvsQHKD3yAc5yB6PvyYIchuWS06xEI
         MaNJ/Cbz583mWa4zXNSOXkKp+2jTmW/lX7fIOjVsSJCh3gb43ayJoq7PBHTrBtvSla6p
         hIS7RA2zyhMvuU0Os8sk+SWfFSBbMZQzs7hG3v+RX873EzKPMLI2GV096CgCHcr3tqDx
         JzD7bWx8O2/GJgxlb3yNr01CFEYEE6hdkLtUpUheC0W6lEVkiVKc8TbzftlzLv7xvRKi
         UbyQ==
X-Gm-Message-State: AB4q+uF/2wWhyuJM1jREDdo8PeYvSbZ2BgPjc5YqOZeJ8IzeNI8Ot6eP
	AZ0L4bkrCvC6H1lqO5ITSQasMA+KiPziU9BvJiDn2r+u77RkIZIIhFW8y9PwZF2T1eE=
X-Gm-Gg: AZFdTZcVmb1vvxTQOWTLdjs47cvkguAVsusdOnGZMdzJ/RkeEF3+fWd3+aTp5KWyFIC
	kecswZNNbowxLJgHKBw19AmIKDsulawSW9M7UBgx/v0OQfqNcpTDFHVwocXQDA+LhKUw2NNpAPL
	v9WlnGkpnimCvzVxv/VB0dIlJCuRmFWuzCoKMdddKNVmnqwGhyHBnW7SZQM5w0vSs8/48N7t0fi
	YrUaDfFX2k8wI/4qGTL7TR4m1xQITdKJlHZf0MEcDD5HAmXvaXBKbM6Tr6/iQvrFmRaG/3P3tQx
	5H6SsIJlHIGiwX416HSHhQStU+5yOm8PJjY+UDBq54oETf0yV8oi7IbxGsnz29dMQLwxZ/7uPVv
	aLc1kW7hjSBATd+zGumIPpvORG93lEGFfnxUxQ89IPVXtYCYefbcNdhRB72O432OfWCBrCXIOW6
	3QKOuZwZ5ZkDhAymqBNFchiRkuJ36tTrBPrq218fu30P9kwFm7v79kLdVoXO599yttF/KABGldw
	GV6OTLascIScWRGKvs+isf3IwsbvlD1tQSm3Nwif51dU93PpPBnnrUcmFSYvK/J55dM6NEDbUtm
	Rpbe8PMB36mAonAghFXrg2cyxvvH7RXljj1ZjHClJP7q/2biJXBv7eQrwK25IGqTLHcdgVmEJbL
	uUYwqTBtisFPwho58cZQbRO/30qyuKxYS4+ZPBwMbrvqe1h0DtsXxyAgdooa7Hbq6DFP30yObaj
	xAdDhrtr6hVji5lyH4zInppuQhjtmWtRpRptC1lv0hSqHw5lNJSo3qR1pt1ensuEuCqCTYm4IzT
	Hvb8xiqESFxHn6se13lvVGmV4Ny6vB/SOb3OcWnzaZzb+FrmTmL+8FN6rZQrOWld06PYNtSaN1d
	o+CgLq0HcJF0WgKHIRy53ykG7T/QApNBBGXRjLE71MzyD+0=
X-Received: by 2002:a05:7300:231c:b0:387:4916:5f47 with SMTP id 5a478bee46e88-389f63cb32amr1577543eec.30.1797073466087;
        Sat, 12 Dec 2026 03:04:26 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770bd70sm5814397eec.24.2026.12.12.03.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:04:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/5] meta-oe: Recipe upgrades
Date: Sat, 12 Dec 2026 03:04:19 -0800
Message-ID: <20261212110424.3650877-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 11:04:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134359
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- exiftool 13.68 is a security update.
- hypopg 1.4.6 prevents hypothetical indexes from exposing protected
  data.
- vulkan-cts 1.4.7.2 keeps all external source pins; only the
  generated sources include changes.

Khem Raj (5):
  cpprest: Upgrade 2.10.21+cpprest-lts -> 2.10.22+cpprest-lts
  exiftool: Upgrade 13.67 -> 13.68
  hypopg: Upgrade 1.4.5 -> 1.4.6
  plpgsql-check: Upgrade 2.11.3 -> 2.12.1
  vulkan-cts: Upgrade 1.4.7.1 -> 1.4.7.2

 meta-oe/recipes-dbs/hypopg/{hypopg_1.4.5.bb => hypopg_1.4.6.bb} | 2 +-
 .../{plpgsql-check_2.11.3.bb => plpgsql-check_2.12.1.bb}        | 2 +-
 .../perl/{exiftool_13.67.bb => exiftool_13.68.bb}               | 2 +-
 meta-oe/recipes-graphics/vk-gl-cts/vulkan-cts-sources.inc       | 2 +-
 .../vk-gl-cts/{vulkan-cts_1.4.7.1.bb => vulkan-cts_1.4.7.2.bb}  | 2 +-
 ...st_2.10.21+cpprest-lts.bb => cpprest_2.10.22+cpprest-lts.bb} | 2 +-
 6 files changed, 6 insertions(+), 6 deletions(-)
 rename meta-oe/recipes-dbs/hypopg/{hypopg_1.4.5.bb => hypopg_1.4.6.bb} (91%)
 rename meta-oe/recipes-dbs/plpgsql-check/{plpgsql-check_2.11.3.bb => plpgsql-check_2.12.1.bb} (93%)
 rename meta-oe/recipes-devtools/perl/{exiftool_13.67.bb => exiftool_13.68.bb} (94%)
 rename meta-oe/recipes-graphics/vk-gl-cts/{vulkan-cts_1.4.7.1.bb => vulkan-cts_1.4.7.2.bb} (95%)
 rename meta-oe/recipes-support/cpprest/{cpprest_2.10.21+cpprest-lts.bb => cpprest_2.10.22+cpprest-lts.bb} (92%)

