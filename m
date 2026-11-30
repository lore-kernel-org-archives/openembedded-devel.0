Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28346.1796027299759527250
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:28:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eC2GOlqS;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: sympthicode@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so67814045e9.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796027298; x=1796632098; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=piy8rwdNL3Q5E239suVw1/0plaJO+sFluZbMdMLg3UA=;
        b=eC2GOlqSQw8MfW+I4UxAi/gFIJY8TSYDexnyXTH0o+2Xw4iUOYWtMX8ngSOcjJWba6
         5WpRIYS+6emwM2AcYqdkzcn+4PHb4dywoIsA3W7GkqZZPeZmo+WjN6MZ0CUFpCCXipNj
         xYAj6JQKBd3l/PCG/0IZi9IouvSHEXOux6ugAnROj/g3vddbdGWOQjMr61RbHDc8CSi3
         ET4/AFdw4V6Hi3FRE5p0BVNZI4C46vLRfDNqq6G6oTV88SD8NOR6N2nQH9cAdkQ4tPJ4
         NFUmD0VfLsp2K5fcug0h0oZbuLDGmZ2pTB+wdj5ltskzEvq2GRbEagLY4jGds9lpGE3h
         ub/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027298; x=1796632098;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=piy8rwdNL3Q5E239suVw1/0plaJO+sFluZbMdMLg3UA=;
        b=rRAcWWq3G22EERca9m8U6lyVtAyQby+j/rRXj8mlQ9eIBTgit3xMKFwN3CyWLe1Yip
         Wt48/UecOOaMaBP7xf/ZwX4TYcoTY+B6lwCtLM2/Dgr8r4ZI8T1W36teITu0+5QAizwT
         WMzTyl2iBIqfIGtSwQFJiUidLAKM/U9dJfumiC2g3dGxP2d4r76K6uNwYB1NSJmAbkdw
         wqBNu91dWRM/QteKkFx7nWgTRqvCloqZV/Ys/kIOVbz/OVHuu6NmXUgiPOsU3uKz8pPP
         9jpKSmzOMu7MKMUMqQ9bphmc92IaoXEv5jgHWFcnRg+HZRvGdAY7rFUlNI8ENKxHL3rx
         QDjg==
X-Gm-Message-State: APuU4Z9E84m8e3gyh/AR7CiAkJUtGO9lLNU3qCOAeDJUZwVHqeBGXF6q
	f7Y28kCuXm8hpQfgZmhJ+GSnKkq+S8PCs/FwzL/CcnO3p6M9t96XoVzcz9jdOg==
X-Gm-Gg: AZFdTZf1gUgOlgVRIZRZ5ETqINyVyZTfVhB5Z2XzxJGmVW+ZHciCWe+XH+I3G8CS6Xv
	rJfZY7gz/WmJvB2WBWSG9uRh8F/fzOIFYAQKmKYCCKoCX7U1MW3dwjKAsFTTeqUgMVlX3zKpycL
	7w8FlVIRRV2ZRXnMaK+jZ5jyh/HAGXdRBUdmR1Im3LpUa/8uPrHz18j07VFAWXIfpKnYKM/Z/qG
	3LjXgPpNjoGajqaj0/dzBXPcBQSVj9nzmRb8WukATxhoUjjA832Xe/jWbjOdHL9f+tlajShlTSi
	DGRT4sEdNM+5BN7Kpj1jW/sO+27zleqeEqGVevq9VoO7Fr4EHbuagNEMvu20OHKPzF18OJ8xRPH
	42Cv68JvvjL5aTp+L+nq4UN4pgFzq9mkP+Mye3mLe1MzFQw7TPRkY0ovgt+g1xlVB35QpJ3l+da
	TAzF1h8yShbBS2zXimQABtXDlFwlC6Adgzr5O5k6lylGa05Xd2jSKnEFFoARm6ejw6Yb/gzDMUC
	Vagn2jvziBRqZ0dMDO4uUaCUj1YT7Ca6ju6/tup3+03YwCgAypW4U12C0b8iWdMcMT+Rcar95ZC
	WK751Xxm7NWO1NNJMf/8Mi+6//I0a3p6bkVaBnkbP1jyjNDvay1xDpCy5xhhjcYYV1CFYARjjZk
	xToMR+it8HbaB
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id 5b1f17b1804b1-4bb8880015bmr741050395e9.8.1796027295243;
        Mon, 30 Nov 2026 00:28:15 -0800 (PST)
Return-Path: <sympthicode@gmail.com>
Received: from FLK-9XB2VN4.fortive.net (217.97.73.124.ipv4.supernova.orange.pl. [217.97.73.124])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm241351545e9.0.2026.11.30.00.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:28:14 -0800 (PST)
From: Krzysztof Kaszubski <sympthicode@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Krzysztof Kaszubski <sympthicode@gmail.com>
Subject: [meta-oe][wrynose][PATCH 0/2] gpsd: backport upgrade to 3.28
Date: Mon, 30 Nov 2026 09:28:01 +0100
Message-ID: <20261130082811.124016-1-sympthicode@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:28:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133435
Content-Type: text/plain; charset="utf-8"

Please backport the gpsd upgrade to 3.28 along with the follow-up upstream
version check fix to the wrynose branch.

The gpsd 3.28 release includes upstream commit 8f7a59f7
("include/gpsd.h: revert shmTime Sec fields back to time_t"),
which restores the 96-byte struct shmTime layout on 32-bit architectures
built with -D_TIME_BITS=64 and fixes SHM compatibility with chrony.

Commits included:
• 2b91faf222 gpsd: upgrade 3.27.5 -> 3.28
• ceb3fd7abf gpsd: Fix upstream version check

Thanks,
Krzysztof

--

Khem Raj (1):
  gpsd: Fix upstream version check

Krzysztof Kaszubski (1):
  gpsd: upgrade 3.27.5 -> 3.28

 .../gpsd/gpsd/CVE-2026-58459-1.patch          | 48 ---------------
 .../gpsd/gpsd/CVE-2026-58459-2.patch          | 46 ---------------
 .../gpsd/gpsd/CVE-2026-58459-3.patch          | 58 -------------------
 .../gpsd/gpsd/CVE-2026-60122.patch            | 45 --------------
 .../gpsd/{gpsd_3.27.5.bb => gpsd_3.28.bb}     |  9 ++-
 5 files changed, 4 insertions(+), 202 deletions(-)
 delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-1.patch
 delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-2.patch
 delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-58459-3.patch
 delete mode 100644 meta-oe/recipes-navigation/gpsd/gpsd/CVE-2026-60122.patch
 rename meta-oe/recipes-navigation/gpsd/{gpsd_3.27.5.bb => gpsd_3.28.bb} (95%)

-- 
2.43.0

