Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70268.1797233316173444719
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=z5iHHfBD;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3713978c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233316; x=1797838116; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ksTq58T13VX8i3kEkhT+9H8qkXWn6hqfVRs2xMmVUvw=;
        b=z5iHHfBDJFyJt2Pfwj5wMr3XiHw4Fcdl1L2sRZ/FX7gM/bjzXZf+fs8ALd65HsLYHN
         SWXTej8jH5gFVhp1hQoqcAkwUe+1tCSghWQppV3oixEaUhMK2tTTPI3XNpcCNL0kRjNe
         +dcA1MvOsq4jnp+3L3FBP8vkB/V+Sm7c1gGpou15y18U3JC9VPdQQAsNAVyd3UnNh3Ys
         fZfa9Rc7vs0X5zzM+MKqB00EMW5DYIUHuZayMoooYLtgCaRI4kt4mUtM9mQ5NX5G08Lo
         J8+t8DDUBGdYls0HeZgfWaMFbRAT7Xn8H5V5FLnfdp9412JZak1gYZSaFlcYo1KqeOyE
         L24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233316; x=1797838116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ksTq58T13VX8i3kEkhT+9H8qkXWn6hqfVRs2xMmVUvw=;
        b=DaXEyTJRc+wYpaKUnQ2Iut+JWnigAfXbTSgMK7itz9nYE3RuH29CEY8iOSLGlaF9FJ
         LMAMt67gnUG/0I0fqbVAtPTtffe8/zkzfNhNEWwJ6vuPIy0wlVvQXhf2uK0WxauwooRP
         i+cS4YY7ubU1t6RSoETyfaiq0meoQuZtvtTgV2elCTwivGIswsLW2HGykeyi2JPhrKfY
         0vYlibIkGDGgG+vYCoM2iHoklAjtVjMHpmw6afVJCE0yktyJhOINMUrR1r5KHqfq6ChU
         srxny5YsWbZsnztqUP20qbLyt3Dhit9oFw2+/y1Cg1vEo8AQSnQcEKRnxsNkKjy1zPsi
         YplA==
X-Gm-Message-State: APuU4Z81LRcGK/d3YLeGXkndxn7Lt6zidBEYKxcJPiUsSKPGh0VJRno9
	O/iptcLFpsMqezKiKt6STWZ/9Gj2sK7bdybBXI50XwvoMsEbID80TGi5sB8X23AF9kgEiMS/
X-Gm-Gg: AZFdTZcl7Wqydm6kzN+Sqbjorj5p45m4PmfSqGQO725r9axag20adSgCHhh4N9ntREh
	vrJRLdrdx5fGOSiAxVo+WsztjptywJw5sJ+z/bd+l+NY/nWOfDTl2fzyxt204Crie7uTY7YSaeK
	N5d4H5EI1eqd5cigg3gNCSfDoltPxvQGwAgt5gzVJkD+pzba/0A/xFrMLWGx3Ojf+Ai7A/kCn+m
	HqcsPYm/WL9Y+qe6/35FOIXUWGfkQAaRbKZcClAaQnzWxwNWnC9wwfmpLAl0cKoxWhxmutMMcnE
	3iGrKe8l0b60dOG3YkCq0OBxO/0CG79f2P4cRnvwEqj18S5VG1pkI+V8ofwLMNYHbHddEo12q4f
	RxiD/GZejzHRUwhWmHAUrGom0wrzBfvA7HshNZmablXrOy7VIogZ75LInZ/g9SPIVcMNmVamdVN
	HSH5NHgoAcBLH0KVSSn+E5TfvUm9xpr4dpHgH/9ys2igRxEwc4c2z5HpfKJXP6jjVgAMl8LgBQl
	1nBYcqeZd2tNybZmEbeUtbd515PnfwSGXC02BZAMCKVgfoPXazzpmh9Dt2kStGRP/833+aEw84/
	gZhmv7+zD3fxByfqUsRYf1/i6Cy6yz2W/9JcQOlczQAbSixsvm3upghEz4oJrNSizo1wQSJKpMA
	9L+6UgqAtl2I7NfJZtLGtr27Pwx7xSMEv/ZfkZpk/xHWF0BROLkAKFs/nYDGJAuJ8Q52G0gIrIE
	UxJ2xv+mRM2DR1TnUhGuVT65juFWdwJQwl51uwCgf3BexUI4wD+IzadCIrQlp20ZASLj4wpo+jl
	gokRyZYAceX+xU0sDKCUfgdvb+tnSML8J9jEjKikOKgmSqrB3SGUthfTlKsMPC4tMdl/1QJMkDn
	ueJINfo8R/a0TWdeNJ8xgW+njw==
X-Received: by 2002:a05:701a:cc62:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b621bdc3damr4523710c88.36.1797233315480;
        Sun, 13 Dec 2026 23:28:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm20803004c88.9.2026.12.13.23.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 0/2] meta-oe: Upgrade ctags and psutils
Date: Sun, 13 Dec 2026 23:28:31 -0800
Message-ID: <20261214072833.1844169-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134413
Content-Type: text/plain; charset="utf-8"

ctags weekly snapshot 6.2.20261213.0 (JavaScript and Verilog parser
fixes) and psutils 3.3.18 (BoundingBox parsing).

Khem Raj (2):
  ctags: Upgrade 6.2.20261206.0 -> 6.2.20261213.0
  psutils: Upgrade 3.3.17 -> 3.3.18

 .../psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb}            | 2 +-
 .../ctags/{ctags_6.2.20261206.0.bb => ctags_6.2.20261213.0.bb}  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/dynamic-recipes/meta-oe-python/recipes-support/psutils/{psutils_3.3.17.bb => psutils_3.3.18.bb} (93%)
 rename meta-oe/recipes-devtools/ctags/{ctags_6.2.20261206.0.bb => ctags_6.2.20261213.0.bb} (96%)

