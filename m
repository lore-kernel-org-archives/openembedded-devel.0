Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.42645.1796073578230320549
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 13:19:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AgRFBfdk;
 spf=pass (domain: gmail.com, ip: 209.85.214.179, mailfrom: raj.khem@gmail.com)
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso82367765ad.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073577; x=1796678377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6MlyzGjLxXA6F1Ab4JP+RkAAudGJBXrt63VK60LjBw=;
        b=AgRFBfdk6JlGxmz2cSG9q+3lSNWDr1eCte63PvikuZjgxI9J5OHGj/U33ypsM445W2
         f46dVmdyWjL/92jmHnbjYH03gE+X7wfrceCmG5MS+/4qt3O4K/S+tw5qJrAPSG6/h18R
         tgQ7z8omR8T/FqapMayYmvSOBwTVmtkoOla/+n2m1cjhjqV+PkhiELxrU/El4w4VreJd
         B/LM5eBJ1uo4KWwmvYjee03+swijmin9YAPJYjrk7dbUvehygj6M9In6BKAO1reGgEU6
         xkZ0jKmzoYUHAIgNY6h9sdcEp2KKuMUewZtbbNh+ExFX6pLfuqHClwF90+JigmxH9G4B
         nl5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073577; x=1796678377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I6MlyzGjLxXA6F1Ab4JP+RkAAudGJBXrt63VK60LjBw=;
        b=VnLnit8NIicC8CZuDAgVzOWycxayA1kdxNYmXlqEJEBhXsZWQxJwm8Y7VZRKLb5nrK
         R0mxyunpxWESGlPCwdlU1kDipfkTrZZlL0QEYh9Fo+JTF46tEaLzsPbjHBmmWa7MFqc1
         tfgAPRGscVBBpGJI3WG8ejZIr/B2TOYPQZhdDLLzREcRr6AFaUPYk9li7Cj8Hn5URtzB
         peQrP86v0zMxrQ5JnVlW4zP7fPmuFMo+tYKbdaubdmvzCUSgEFSDVD37fUJkrWs6LkIY
         O/O/a/cc8kwH20knyTRSWM8WQ/A6IfXWjlHK5sXpoR8HKI30GMU6zEqgRHT4kWWN88IT
         AkUA==
X-Gm-Message-State: APuU4Z+d29fMemgnlMkC65Vh+SFeg3HCBfOVl6rTNy0Un4zttKfGNTqq
	7lLeX5siY2ukSWWVVUVj5CQs8KosRfCggXARLA71tjQO+M/SAA6ldths05b9V0Cg
X-Gm-Gg: AZFdTZc3Le9Byiig2g1VaSlOpEbaX+z1rpDSzU893r533MJ6Tvm122cJJ9j2j2sMCIH
	LbYbEJnpPLrtw1wP4W2yy1G0JOC1tK/sxhS/MPBG3WMT15OIlFqEYg76+9ZNsatgD2jcuymQnJw
	a7cI+hP9xZC82z1S0OnbPRUKMBe/tJ2ezAim6RmRx+vVm65JcCMbxQ9E85dMFK6V4PCEbg8XAfG
	crYQapEb+xrktiGkGNr2W0N58TUwP1BhFFZGFpgJtIVoZCGIE6rr+e3Euf/nSy9V2gLGl8Qi1eg
	xyAiJM2Xfo2mb3zT1hpA1hDr+DNRDzCBpOEoSMAAJh+4+rIPOwzhGRDi570+LxOfD/9f2z54Yp4
	Ng0VPhr4URyKqTTPGTIdi5/DruoXxXp52Q9nKQ01Pui527lNuAXgwOgdDFweqejFrTWSAvKoOww
	wvVLYwIn7p7zHqJeG57Xf5DLjUZFAjXZqHf+vzHAWo6UXmXqvSe/gQdWdc5eg24qJxuC/MN9h1t
	4gP9Emq1WdnnpMy9K+9NhRPd99S96qMYwpCB2qYI8vXfqhu3CsU2cehO68dHfoFU0XZo35EmdE2
	HWHOXLFqf4F+W4SbSFdD3/p+3irmnwec8SDVeIhzDUtLs52hP2pGgyf6C+vanvIWBBfyCuRs8fe
	p/IFe4Vl1OSNQc0b1ofYuWi4hv/lQO6lFEjnroDM+c2xUF5hhyhsm+NKoE3Wba6BiIPEerwCLYy
	J7BkJ8MQ1Bu4fqG3G4jd6xRpgnoKzbe3+G9iMr0zCpJWCHC1axloKqjFj+uZrAaPyedQanhNTH2
	+lxkZEwjr/39B5Qc9W8TjhmP3Acw/DYbYR6XOhutzf1mrkqT6+j8dMC9bcpjvVNIJnddekC7Z4F
	JOd8
X-Received: by 2002:a17:903:41cd:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f03f239407mr353838115ad.44.1796073577533;
        Mon, 30 Nov 2026 13:19:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f13aa98101sm33997205ad.28.2026.11.30.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:19:37 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 2/4] python3-pylint: upgrade 4.1.4 -> 4.1.5
Date: Mon, 30 Nov 2026 13:19:29 -0800
Message-ID: <20261130211931.1887381-3-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
References: <20261130211931.1887381-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 21:19:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133609
Content-Type: text/plain; charset="utf-8"

Security fix: a user with write access to the cache directory (a
predictable PYLINTHOME on a multi-user host) could plant a symlink or
hard link there to make pylint overwrite or append to another file.
The stats cache and crash report are now opened in exclusive creation
mode, and PYLINTHOME is created with mode 0700.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-pylint_4.1.4.bb => python3-pylint_4.1.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pylint_4.1.4.bb => python3-pylint_4.1.5.bb} (97%)

diff --git a/meta-python/recipes-devtools/python/python3-pylint_4.1.4.bb b/meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb
similarity index 97%
rename from meta-python/recipes-devtools/python/python3-pylint_4.1.4.bb
rename to meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb
index b5e2ff6109..bb27c8b8e6 100644
--- a/meta-python/recipes-devtools/python/python3-pylint_4.1.4.bb
+++ b/meta-python/recipes-devtools/python/python3-pylint_4.1.5.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://www.pylint.org/"
 LICENSE = "GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=c107cf754550e65755c42985a5d4e9c9"
 
-SRCREV = "edc8e376ba4affd43bc07571bdf3a90efc281ba7"
+SRCREV = "66f15584d893078464e0d8ceab88db0a8117e8ec"
 SRC_URI += "git://github.com/pylint-dev/pylint;branch=main;protocol=https;tag=v${PV} \
            file://0001-Adjust-test-expectations-for-ptest.patch \
            file://run-ptest \
