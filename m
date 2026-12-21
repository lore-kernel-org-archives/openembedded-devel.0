Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51248.1797864977701461728
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KhuNZIs8;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso7331818c88.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864977; x=1798469777; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yUrVF0j0IP82eQVDNwZzdwK/IJYWZNpvVPGWGQT2hrw=;
        b=KhuNZIs8zZ/eGGVNtwRpX3e8KZnoPi29llozIqOexJhxcZPCIF/dFY9b+Eb1rDsclk
         tItzRlaBlJOr4caG3aCqcFdXiuMH5a/7EQTE597/DPlFhH/hz3nSs2LQtXV445zjuB/d
         w5/LEaEHRhSU6W8p9DbWYfEXbGytXXZ7qPy5gHbeYalimc8wc3LMs4+xOqYbLpekNK+8
         oyC9qCp+fEQwto8rH+gFHsFv5ZrJM/bRo9HOD5mVsjBFEC1QnRqUlOwHmN841IUm2b4H
         MqgGb3fy6GPYi7HQc/AhCzMFJPeimxeBvJ01R1xb/2eCmpt1M9XbLna0aMQfnWz7tBhj
         kgaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864977; x=1798469777;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUrVF0j0IP82eQVDNwZzdwK/IJYWZNpvVPGWGQT2hrw=;
        b=0CTHahCl/ld4tQO0afT0tS5L3iV6PDy05Iu85akattEsGSVAwPYrQJbbcoSFXQLpJp
         5aOZiAPRfHLKonVp7a7d18zvfzVucIkuFMdKaSG4Bcj8yGUOXOKAWPG8Av6pXNaOOtZ3
         ULv66WCqw5P8QlmEixK0oGrCAfkQ2jZCP9aeGtyq2JpiHfiA3fM0OSDAR4Kvn86eCHjZ
         U07hso9fD0jTKIhj5yJVyt884DQD8bcAtkZ5rWFF2nmABpDJg9IMoeh8j4JXGxvCccwb
         oTYooL2V1yYMZmOER2a/0q/R7+bvu/s1fH4X6+oJR0iaALUI5f68Kf4wG7RjrENUeKAc
         C9RA==
X-Gm-Message-State: AB4q+uE/mj/xuvI4bbipkaBchpZT/8/RHrzXoBQpNKE14fATex4ZiGQu
	1qXTDlSMN7E3OH5kcEdPIu145nzJtu7xuGmW+aM7QKmo5QQUCqSUnj3NQ4N8tD9ySBT04l1V
X-Gm-Gg: AZFdTZcOHOqy7Lw0tUa9bzmJ9jnmiTanckb+jYXBZoW3EZ8HXEg0H8vfbDp83PsHxvh
	FVfnNBmWlSak4HekfezmUPisdLfP16dQTr4BuU5xza6eo8K3sklZj5OZhFZsrXHO9Qui/UDYw+V
	zXZZgwcmi6pTdU5yE0CAlUXxqaDDb2Ifm2vawjaagb9u/bnrGtSIWMkpSkeB7xcR+//9iu1OlJP
	LNNSvvM7GtHSPEIfEHKk2BA54/Q9XvOxpRPq+Xd0LGBT3fHMrHUfjXtwLxVJX347+CwbJVnXGab
	7maS5CWgvTL9mblQnE8xXK8/AoRc9+wch77BNncnKnZ6AMguRDKBbT/Du0bV5t9muexqiVCgPin
	aPJEAf5DUF8KDTu3I3QxqCrxNmmNjDri4ZAEcoqI4WARceLf5bGIQ81FxCWRYq9eAgEATSK+Vau
	7YJ0kALdl0ERt4C9lCBhsmqOVXvWhq5/0AvT2CFmMyO8xKXY5DLIUCotwgMWhvr0TQURdDczkQz
	Ipb+UUiEvTKR+QCNudgWUTRE0R1UmQ8mFcbql9alK9aRoyig06ypgGKreRGlvKBfoX+G+1AQVeg
	t6VpDwLssODhaA5Q7cDntfMTJ/IoxiKyQK9dZX8GeFbVfBRE1HACK/UQkhW9C46u+qxuqTEKI96
	PMHvnc5pyWT6zNxcHvU3wBD5a0666ZX4XpuAD3C1IfS4dNrni4Pc6pZhbFO+zCluu1j+ZHvg45d
	GIXrJqohGSWaaq7cZGa/sXD5JgqmNsA+UMSFGwbw8DOlGwq57VbmVu31BK8dtAvV4V7w18H6q2T
	RWgVeDKM9uX9Mzdj4NB9Lj/MmAEjvcPCnq90/+vBldL1iegA53+xfD4/dULrFzz6z1ruPD/10Aq
	zu6NMoC3YKPWHKK5BgNtNqgYtg==
X-Received: by 2002:a05:701a:c952:b0:1b6:2e32:f5d9 with SMTP id a92af1059eb24-1c14fd135f5mr6848055c88.30.1797864976953;
        Mon, 21 Dec 2026 06:56:16 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm27049450c88.10.2026.12.21.06.56.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:16 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Derek Straka <derek@asterius.io>
Subject: [meta-webserver][PATCH] hiawatha: Upgrade 12.4 -> 12.5
Date: Mon, 21 Dec 2026 06:56:15 -0800
Message-ID: <20261221145615.4042806-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134782
Content-Type: text/plain; charset="utf-8"

- Several bug fixes from an audit report
- Bundled mbed TLS updated to 4.3.0
- The EnableSandbox code is split per platform; on Linux it uses
  Landlock for the filesystem and seccomp-bpf; new hiawatha-sandbox(5)
  man page

Add UPSTREAM_CHECK_URI/REGEX for the download directory.

Upstream re-rolled hiawatha-12.5.tar.gz on 2026-12-20; the checksum is
for the re-rolled tarball, whose only change is that the bundled
Let's Encrypt script accepts HTTP 201 on new-account requests.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../hiawatha/{hiawatha_12.4.bb => hiawatha_12.5.bb}           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-webserver/recipes-httpd/hiawatha/{hiawatha_12.4.bb => hiawatha_12.5.bb} (94%)

diff --git a/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.4.bb b/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
similarity index 94%
rename from meta-webserver/recipes-httpd/hiawatha/hiawatha_12.4.bb
rename to meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
index 87bf6e5409..66fb9c8225 100644
--- a/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.4.bb
+++ b/meta-webserver/recipes-httpd/hiawatha/hiawatha_12.5.bb
@@ -12,7 +12,9 @@ SRC_URI = "https://hiawatha.leisink.net/files/download/hiawatha-${PV}.tar.gz \
            file://hiawatha.service \
           "
 
-SRC_URI[sha256sum] = "c80f87b5f9f04520b57af96ac52905198f96de38c3b7d988abc0f758cdd46d2e"
+SRC_URI[sha256sum] = "4535e5591c4da4284cf787f094f8126a0b4e6b01e1182ff0c8c0a50f42ee837f"
+UPSTREAM_CHECK_URI = "https://hiawatha.leisink.net/files/download/"
+UPSTREAM_CHECK_REGEX = "hiawatha-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
 
 INITSCRIPT_NAME = "hiawatha"
 INITSCRIPT_PARAMS = "defaults 70"
