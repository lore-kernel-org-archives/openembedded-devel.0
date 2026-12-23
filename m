Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3884.1797998932032153259
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 20:08:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C4F469/Q;
 spf=pass (domain: gmail.com, ip: 209.85.214.173, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7607efdb3so12201675ad.3
        for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 20:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797998931; x=1798603731; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FMWfd4RBVuF8p0SBhiFfLVh3gr0bAp9r1LlB+HgD0aI=;
        b=C4F469/QUn9DJyAMM2NT7JGAmmbZ7y+39mo37b12wNiVOEjVbLp7mvphvKbeIDPc3H
         rzm7VfOIuKvMN1Tvr33+Wlvl3QHuh6uxPN6KR+N/UaqUmRzdSDF4WIxIYjDeCqa/q8b9
         U8sKDIPphzKLme51d3t90o/7Nu96Z1ulkeaz9qCgq+gHbb2BCE17BwY9XSR7o5mZnnqZ
         ZxIFbqjfsuM2m+tFyjQtLsT8fTDUEm16upNaP5Z52EeBk3BzHFWrmSLGGoxI6Kf6mKZO
         bsz9CNt8lIQ3VeAJR05kl4mJ1IzgNi7t/KpmOumVSmplXBv96VTpzElYczB2eFs/WgCB
         ARUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998931; x=1798603731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FMWfd4RBVuF8p0SBhiFfLVh3gr0bAp9r1LlB+HgD0aI=;
        b=dFlSe7PqXxJts0Fkv+k6MNqxUK03wKxnsixBy2Nm1pIvzPr25xwguK7pt90Fc9BtXg
         vwnB0GwbojO9xdgeLBcN5XcBBbwCXapRPUZ9+eepCHR7cefDEjvx+SxJnP/h+FVpyvCn
         pinOZfhY3kflH8tz4GAmUKXAAKHgGl/IYw6BkDHorkgIJ7oslu/h1vpKsI6kogvotd7i
         gq/opFko4kS+X5lZ4+p8YFN3roLCVNAaD1cgRTCr7k1GylVHuW7iQIeJnYPpVQtQxx9t
         wgem+RmlMZwedTBGy7tQcpbKshAU0aS7JC3dsYyefBkyD4u1hUMwVlf8Ru96Gw9Bh5qB
         AAfw==
X-Gm-Message-State: AB4q+uFQ6O5GiJ+boe1uPaYUgy8NzFLn69SS6egnga4hxGjYktWH2ZaN
	/NsoRiljfpqvtGr3/cvPsNvVkb3kGCq5GAgqPaSSxV8OeDI25A8QcGQaUugCfg==
X-Gm-Gg: AZFdTZfD8MJFZX5GhMhgWX+xB2bzCt+XQYPfETew0qPOomgp9XDvUkCovkljyNleo0C
	ANxpISD9jfWDQ3ny2MzBP8dmnj/TetVrduaNuM7+mmh9ekH6TPjKJXZFq/U96vAua+JtHCrYCze
	9rZ/Zct8okO+kV0iN5Rq8WGAHb5zpM2QpxLZzrXHA/C9ZSjwr4D96lpR2JDimYYAwtndU0Us5iq
	po3hEztUHL7LAZJwC+cOD1viL45Ty6NBa9rkE9XEsOJrS8tVm+TGiVLNIJk5m690JC1zGNJRfdO
	VyxsDUVpcTZxeVOS7eegv4tqgPgH/HgRsPkTVi0P4EDr3UTYOBO6aa4zsuMwvudc/lh+YzuR7SR
	oR8AlOrQ5CLJGY5zfqP0WvQ4py5ytbi4QZLrWBunuYIoKBPmIlzCuxAWmq3B+A3IqOHLaCmWiYK
	u5tYOT2gZoZ2Qd1zH/xDN8b/Pe1/tBTV81EOYp8cHMu+l0FbEweUpO27nQMMdxleY437Zaf/sdK
	+YG6EZD7FybHhD7BZzvFc9ks8ZniUISFfg67DroV1b24a4VBb+6JM3LYOcQCrqEtj9q5Sziu18p
	pIieuqkw9W70cskzs5izXADoBwbF3CaW3FBYunbGIsEGuDqxNriSC3FEAaMoMtXXPcmKEuua8S8
	uSjKx+1M1rAMxuvtDAnGgVT9dh+E990RamZNS9YMAZhMCpw==
X-Received: by 2002:a17:902:eccf:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f772325f2fmr36093825ad.30.1797998931420;
        Tue, 22 Dec 2026 20:08:51 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.17])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50fcf3sm81808485ad.52.2026.12.22.20.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:08:51 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-python][blacksail][PATCH 24/39] python3-a2wsgi: Upgrade 1.10.10 -> 1.10.11
Date: Wed, 23 Dec 2026 17:07:18 +1300
Message-ID: <20261223040733.814184-24-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
References: <20261223040733.814184-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 23 Dec 2026 04:08:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134917
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

- WSGI: a bounded readline() now waits until the requested size is
  buffered before returning a partial line, fixing truncated reads of
  fragmented request bodies

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 6c30eb32d41743cbe341eec6bcf95e6d79216f73)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-a2wsgi_1.10.10.bb => python3-a2wsgi_1.10.11.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
rename to meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
index 5833b13401..d8b49a572a 100644
--- a/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.10.bb
+++ b/meta-python/recipes-devtools/python/python3-a2wsgi_1.10.11.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=e10d05d29ec6d8be8bfc503683f1bc9a"
 
 inherit pypi python_pdm ptest
 
-SRC_URI[sha256sum] = "a5bcffb52081ba39df0d5e9a884fc6f819d92e3a42389343ba77cbf809fe1f45"
+SRC_URI[sha256sum] = "a0e9a63d8120138cdaf63548a6cb4ea477d82bd8037a37ebf7f69448f5946653"
 
 SRC_URI += " \
         file://run-ptest \
