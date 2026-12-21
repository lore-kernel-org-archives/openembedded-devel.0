Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51525.1797864965991470428
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mo6nRlQi;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1aefd1bf74aso236271c88.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864965; x=1798469765; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VyNn/hYH0r+euEMTaM4uqjGzL88nN2jmgeXueJPuD0=;
        b=mo6nRlQiVSsjBw2Z4NeKVVQWa/vErS8K6nlglLTg9BHV4+/sx9sQg9JoQZBv3kTJbS
         Mv7JGtpd+nXZ+oU8eccnTPTkqjbVn09NoHX2DOUuaCaYXqoBr1nGFkMKyR8fGuDGuZuk
         dra+7D3q3EJ/1ij506GMdKipXKM6VceNs/4nV7P/vDf+rJh2e2UZ8Gt/5LEtvK7BngFD
         5gWq3p0l3lgIsLtJ+N99KUkvqkIk3RPyxpK5IMAtr/CiWJomkOspnte0zxz/dLuqNqD5
         m4+chyGa/M/8NRfxSo1Dgvh0u1XXrI7PwumkoFXF6XA2zjOQp6mr/jdC8GulL25F+4GX
         jWWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864965; x=1798469765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/VyNn/hYH0r+euEMTaM4uqjGzL88nN2jmgeXueJPuD0=;
        b=H317GQQ11OAnnrpiFfgEl3SrKZpVa6+dpYjfgxgHF6I3uvquacMobFFRY4myuD38sz
         L12GSDEYuYOLvjC4matEx/7xdZKYDaDh4rvTmKteK73Ncyr3NzYUPZvls9f1rdt/9j0f
         Aa2sQ1WtM43d2Sk/dlGrnFZvDQblqRb+pM3eHLz9UiJhfLJAiEXx79GIp02M9ZzWCL2J
         wU991wSKbNSJltCuqPptKGKPKcGNiw/JR70i86kk9xaHzBfi4x1YmAPI59mSBocLqYtS
         uXceKqz1KQJT0iaFVe7OlJBKQyWL6/z06QKyd33tf88UJioCs9yFtzlkZlPAwqNcYUHg
         9ejg==
X-Gm-Message-State: AB4q+uGRqU7I64oNlzjsT4YgRJZz8l4P+iNyIUA1ljlWn9HQVBLkiS14
	xCZvxDV2akweEa6onFp/J6K3ljndSY7Z0hbJAuu83F6OShogZm73nFRcn07Dymchoe7weRG8
X-Gm-Gg: AZFdTZdGwBsObIGppi3wZZJWX3Rx+m1nEyvPglicpIc4muPbz+GFb8s0ewYO36IpHRX
	Uv+Zj/P2C+CglnPD/wb8kQxEfxpbW27ZddJQFlAGFqrQGrmUCF7W/trv/V9jlJS1AX+Eld9pX4f
	9WD1xC0H9PBtHzlkdW25V1E+HIB787aWze/U+vp1qL/EKzTZnfNiJ4ayMyji5MZxHUOI1fM6HxD
	B5YAHaDTlNqZuHW9ClM0MQBNQXhJ8gMpIIPFGfa87roe90fTwmtGMpAW8dVFk1A7cgjRuz0ldwW
	VAQQxehpFvsDwCZEAwv4r6OVUu0+R6yS7rmzlom6v1S+4nL3pX6cFekKAQJbQeTY9um0DxNUJPL
	CBuxs2HBfIPhJtVFemgSSfyGl3Oc1H6YP+VUGAGdgkL+iC2t6MzyA8jI4rQgeS3oyX4I7joHS2b
	1fFpZVpLBKHTF/UJL4RQMOQ7icowHzh1H8qtYKMpgE84YZSHPHnOQQquUG34hiRgleExCgJ8zPU
	9YsOwa5kjZVbesPz0gPuhWDDQPiwo+WUL/kEAFpVEUtrmXTTPSgloxnPHUbrfZ0ZHq4zB4zHlTW
	UaTmJfX+RVaFizCmaNY+1hh77dTTG2nWABlGTwsehDsPm3fwc9M/S8smFoINcWTVxYcY7RZfGRk
	j9tchxqba0c2p24wLeR57cwVLXdIuxBYo9qjUxi8g08xcKWcgAjXMjFXls59Z4FRqV5o9A/kXm7
	SDIRCPmZH2DUYXB57g7arm40Y2cf8b4a48PfcZmz4BLTatTHpWZQGkv6G7R0/nQCjry7oY3kDJO
	nz+6V3FJwCmR/rWtBeiQnZeY+ulyMg6IQ1mSO5hH2mVXc5/49bi1rsk/BTFJF8znNQDWT6+mq3y
	00rpXCB5WfgGETZAXeda/0o9VA==
X-Received: by 2002:a05:701b:4591:20b0:1ba:87f8:19bb with SMTP id a92af1059eb24-1c8b15df99emr194112c88.10.1797864965241;
        Mon, 21 Dec 2026 06:56:05 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm24253124c88.9.2026.12.21.06.56.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-multimedia][PATCH 0/2] meta-multimedia: Recipe upgrades
Date: Mon, 21 Dec 2026 06:56:01 -0800
Message-ID: <20261221145603.4042725-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134772
Content-Type: text/plain; charset="utf-8"

libopenmpt 0.8.11 fixes out-of-bounds reads and writes with malformed
module files. libuvc 0.0.10 changes some API behaviour (power mode
constants, error returns on short transfers) and needs CMake 3.21.
Both get an upstream version check.

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c2ec8e300d.

Khem Raj (2):
  libopenmpt: Upgrade 0.8.10 -> 0.8.11
  libuvc: Upgrade 0.0.9 -> 0.0.10

 .../libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb}  | 3 ++-
 .../libuvc/{libuvc_0.0.9.bb => libuvc_0.0.10.bb}               | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/libopenmpt/{libopenmpt_0.8.10.bb => libopenmpt_0.8.11.bb} (95%)
 rename meta-multimedia/recipes-multimedia/libuvc/{libuvc_0.0.9.bb => libuvc_0.0.10.bb} (81%)

