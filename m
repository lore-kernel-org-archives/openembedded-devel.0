Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6880.1797372282417997699
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:04:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=iOBNxIhp;
 spf=pass (domain: konsulko.com, ip: 209.85.221.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so784339f8f.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372281; x=1797977081; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SFwbI6hTg9FINcHk6+PqBKd1vf+wFnHjIRRJYtSsB+A=;
        b=iOBNxIhpAhPwXuNTBbhZ+Y5AhNrP5Ww8P4EZmJ9+hzPgX65LWw3hOQZbNdO3wpg/n8
         yzjE0WIeRFNvHjvJcwg2yzK2aY8JvRJLjhMrqfmUx5D7CnDABfEupsd/1E7DtlixY+l6
         7wRzzA/OMIrKPrvTXvBPUFj6Iy/mlunYu1klY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372281; x=1797977081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SFwbI6hTg9FINcHk6+PqBKd1vf+wFnHjIRRJYtSsB+A=;
        b=RzZu4gYUhwl0q8ZwMSS92ka8a/1iuMnyloab3oEy27bt15oX44nFN57aXg9olef+Du
         s2H3Bo6Y7nrb7rU9bwwebr8mPGcGHwEzrKt62fTrDf+M/iAxoFw0umShPAIhP3PYbBbk
         C9B9nzDu/U9SUedp5Z8/hHqwOrcWfDvl9aGajIVP55/9tdhEvfCKI8n2cbf6eY45TxYW
         oUi4alknji1ZCKwjxy6cob+qrGjOZ80Yg6oii7Lgm+Lsnz3IoqVEzajwkIILiKBYdHwm
         5PBAbLeAChsEeF+bv9hX74/6s1wyTVSq1+hby2kdG+A+R+JYDgRjKR9iXDBCzHqfRc52
         NhOg==
X-Gm-Message-State: AB4q+uGdVkOgUTLlQwt1av0Jyl9TF2KJjtwKqzQ0EXNUt3S7ORlLXq6b
	Iwlp9MSODUJXxkV7nBpjT65a4C3N126hGj/53ga3IT5UQdlKm//MeC016X09ItQq69S6+nDVk8m
	pa6Qy
X-Gm-Gg: AZFdTZdTlzoRR9nl2q1lQsKPtbqppU+k+A2P88/pZW+RE7MbRwTKMXEGx+W8K+P1rkS
	uIwJVuJFwBbGG6vChqR14Y5QKq1FNhUhJ/VTAszLHN2tqjIq2GqiJJdWjgSJGolKDE5MALzVtQc
	pjtxCJ97vYJvdXWayhAxobgAknf5HTrpdZGYc61fVBldB+TmTbieSNL3Bt0jEg5gb9POt2MVggr
	sgFUir8iy08SSXEzdCjFpjEBlv6IGunm7orV0n/MyExqSatA9rFmOzpBVlpcWk9FU+x3KYtmtWG
	sWCNWGoVHmAQRvyyZs6LYxnoqFdLOlJD/vcf1ReFVVlZlvuZfcGExb6pfM6nDqB13lKcOZuejQF
	bVbBkadH/HBh6vqnJ5wVGbYn4sGVfQuofh3zcVvyKW+h/4TrSwsZR+atWslGu81TL22LqmLk84+
	mmQB98BEjVy85PGCUHzhMX5TZ4F14kokac3/h/o6ny6xLjF3Dh9MIAbVB0lyxGXRshWW318Ox1V
	0SvXYTqGtP6XzbZnW+46mIWAhNmotF4RcAk5BolpYFak1yxFGVpwxbsZyhg4+WJDUOCaNy14+7J
	84OMKKBqBDy70xkANbtMREea7FSRvTH6CyJarJM6AKLa0NftwH9ehupdvYdFCraywojrFGLyM+5
	FOWRQdTgz4eMPQX2nBrnX1VhXicbbpmkyJVqfOCNK8Mk81E4nv1n7F2RD6dJ/BN0fnpX5MwlmGG
	E=
X-Received: by 2002:a05:6000:250c:b0:4dc:aa9a:aedb with SMTP id ffacd0b85a97d-4ea5cbc9e13mr1184301f8f.52.1797372280331;
        Tue, 15 Dec 2026 14:04:40 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:04:39 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 01/21] python3-astroid: Upgrade 4.3.4 -> 4.4.1
Date: Wed, 16 Dec 2026 00:04:17 +0200
Message-ID: <20261215220437.827542-1-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:04:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134487
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.4.1:

Bug Fixes:

- Fix a memory leak in the narrowing of values after guard
  statements. Every tree it saw was kept alive until the end of the
  run, including the many short-lived trees that brains build on
  each inference. Memory use when linting astropy's
  test_quantity.py went from 1.6 GB to 250 MB.

Performance Improvements:

- Reduce the memory and time used to infer code that uses numpy.
  The numpy brain built its ndarray class from source on each
  inference, and several nodes kept caches that gave them a
  __dict__ of their own. Linting astropy's test_quantity.py went
  from 61.5 s and 267 MB to 5.1 s and 165 MB.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-astroid_4.3.4.bb => python3-astroid_4.4.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-astroid_4.3.4.bb => python3-astroid_4.4.1.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb b/meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb
rename to meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb
index fd4c3e40e4..2822f9d414 100644
--- a/meta-python/recipes-devtools/python/python3-astroid_4.3.4.bb
+++ b/meta-python/recipes-devtools/python/python3-astroid_4.4.1.bb
@@ -4,7 +4,7 @@ SECTION = "devel/python"
 LICENSE = "LGPL-2.1-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a70cf540abf41acb644ac3b621b2fad1"
 
-SRC_URI[sha256sum] = "d515a105722b72098bbe82d430d65e635f742b6cbac3bdfaf8b7c188b87c5e39"
+SRC_URI[sha256sum] = "952df3bf8027f232a88cbb723d76add49f3f1a6a6876052489154b835095c82b"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

