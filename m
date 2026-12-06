Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2143.1796528416639963647
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 19:40:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TlU9guNI;
 spf=pass (domain: gmail.com, ip: 209.85.215.179, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso1584062a12.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 19:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528416; x=1797133216; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfKypa4E5LXJiqG71EahEUAoNG8p7EhMfsLd1SkjY9U=;
        b=TlU9guNIAsk1r4LatAQLu0cM1zXjh1wMfjPwRGEL86rRq00tLsp7jMnLQM8Y3W3nhQ
         nj63S3bjhB10EaDeVwAH1EuF1yFlY8DaDNLioO+7CzycSId3KhewYUX/Xhn1q7Amdwcd
         PYhxy4V+Hv1U2gLpFM3q34DbP8vkYQqE6U4gDPNGKbKiDhP5y9buFODXwFNI81S8HdQ3
         /dF2w0BD9XcMZlLWJ+tiivWYLmeueN5hzn+tHtAnR+iiltiz90ZojrL19vtYcrMN9gB6
         pglGCc2qZNWaYuMqvqxN5dFog6sBRcNJ7zV6dQ8KejXLuAqy2vg1yAsY/2l/fliNKAMf
         66Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528416; x=1797133216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jfKypa4E5LXJiqG71EahEUAoNG8p7EhMfsLd1SkjY9U=;
        b=yZSJanaG4wMOU2u3rdTRI8el5cFzqJCOVrAAXDNnntpPSpwI0UmK0TDD7h3qg7Hkb9
         m3fEvW9izMdaRJ0osttDJICz8ndOD5p/YqeQiup+FXvThpEZ7t+ycPWr+FzCWCCvZJOP
         7kJP0tYKd+K8PPHy1yGnO6JP5lMGwoJW/uojghH9lCoIByQT+1fSGDDRnak2d+dW28ys
         7JwhBydq+mBhf8m59NihnTD2tH5ukUiR9O5Osuwt+u38ix6dxLRNj/zzW2Rm1iafLRyl
         5LX6XhvplVP22JhkLMretOb+6M5jMiXK5l/IDwN2L3INkVjL+DlrjEjxY/Oj0xgNXdm5
         5Z/Q==
X-Gm-Message-State: AB4q+uH3lyJnG0jMv/3gY/85n018Hjn5O2F6K4Tezz0V95fTyLTcChZj
	vt9NaobzRL/HqpfYcWnvfYUoCWpuc3mEmtzIn6dGB4qBV64rZuxWALaw7q4Y8oU3
X-Gm-Gg: AZFdTZffYL+NgCN4k/w61u28zvJyCbVbitpIfTH0c3CmC4nAgMcdOmtwKm6XOS2hWmb
	N2hnJvc549rwg7l4fvcFJpKQ7GT6T99axoYjc32TzBL31klPCWAYzh2n6tHlqxYQaro33J5iVHW
	hQEemfPSH0b1uPdvcRD9tXOhzm94nUkx9TIiMF1nQPDiUHwxaEIWsONdrr5KM1+8P8Loe7N0akO
	9zUeA0/73A8T+XJ6f4bze60eRndPQybQmXC88AAMEuBzaxgS3dlFh1UH1cN+ariX4qsN8BmgySB
	3dLvcUlfB4JKRSX3snkkrSl3566buohJzAM7IQUeRWemF+ThnU0d1zjDZA5/wg9bL+6vc00S9UP
	FHbA3yTUbVbnmlQ1VIb5GIB+l5rSIj/8y4O5JKUpkQ1a2wpnts3iUEZEdHJYIKKT6dXenc00u4P
	CCahqdGKx7rpxfEYFyp7IX+s5NPlCpCsWcVeJVeOXck+z+7BeRzbO45DVutebrHx0d6/sti2BOR
	0Ihc9OoYXLTcpfVj+2WXeYH6rH+jsvcP0Rdr21HcNqamFF4gZn+/Gh4VQsRtO7KLuFxgI3iiiCJ
	Xk3ko+YeBG1kfYeKi5ssRS6w9NQa/+nwEKUZtayHkeRfLQE+kKc+xgHvT1mx78n1N+wIHF31AO7
	bj4rUnEzutqRz/BDoRVi6EQ==
X-Received: by 2002:a17:90b:224e:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b5e063ee1amr6477391a91.19.1796528416055;
        Sat, 05 Dec 2026 19:40:16 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm10915161a91.8.2026.12.05.19.40.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:40:15 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 3/5] mercurial: Upgrade 7.2.5 -> 7.2.6
Date: Sun,  6 Dec 2026 16:39:52 +1300
Message-ID: <20261206033955.584654-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
References: <20261206033955.584654-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 03:40:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134137
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Critical security release fixing HG-SA-2026-001 (code execution via
archive/cat writing .hg/hgrc or through symlinks), HG-SA-2026-002
(integrity check bypass through cache poisoning), HG-SA-2026-003
(symlink write during parallel update) and HG-SA-2026-004 (config
injection through malformed .hgsub, clone and share paths). Commands
may now abort with "path contains illegal component".

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit ff9b1bab832592bcd8150dd100a16e6ba3ad205e)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../mercurial/{mercurial_7.2.5.bb => mercurial_7.2.6.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/mercurial/{mercurial_7.2.5.bb => mercurial_7.2.6.bb} (96%)

diff --git a/meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb b/meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
similarity index 96%
rename from meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb
rename to meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
index b707c3ae74..6f81ebca36 100644
--- a/meta-oe/recipes-devtools/mercurial/mercurial_7.2.5.bb
+++ b/meta-oe/recipes-devtools/mercurial/mercurial_7.2.6.bb
@@ -12,7 +12,7 @@ inherit python3native python3targetconfig
 SRC_URI = "https://www.mercurial-scm.org/release/${BP}.tar.gz \
            file://0001-ssl-do-not-treat-ssl.HAS_TLSv1_2-as-authoritative-wi.patch \
            "
-SRC_URI[sha256sum] = "717da551ddd9feb301454cd9a24623122c15d5d1929a55b71afd8ae0c0b9e239"
+SRC_URI[sha256sum] = "925cae0dda1a97406ef999e53c92a1d18ef375add42e2d35415bf48115a31799"
 
 # Constrain the version to digits-and-dots, otherwise the auto-derived regex
 # also matches the X.Yrc0 pre-releases in the same directory and picks those.
