Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12336.1798908059263846353
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 02 Jan 2027 08:40:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iI9qe8dZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b7839816d1so14635980c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 08:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908058; x=1799512858; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xcwahU5FzCeaH4fTloWUZIvUV2SsW7f/ssbUkkPByus=;
        b=iI9qe8dZSMjgs32QUTDLEMIuYHKdXcRa7/ZdNanSXk4O4TU2whE1gEP9GjycbxNRBa
         KjK6CRqWjnom7foXJ0n97VyCv3LrRHLz2M6Jx1wWivdxvuQE3NwD8b2Og0E0camPiqZ1
         A2C5pfwFH4ypJnbwWefLO8LNSUnfF6sbD/aGcHje+WUSTW4dPMMbymAMMqdZw7gIjLI6
         W9sGwBruIiBRsEkbT7nr+xQsu10Bhf5EBkTMErrv0me72q/hZYNFtAEy5MroxGAykvq9
         4MfXU+pgka2UOKvmlLZ5Aa4xG7TLIZ51O+R3yVHjOpPPzE8QvCiJlIm29B5bAGjAuyh+
         XW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908058; x=1799512858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xcwahU5FzCeaH4fTloWUZIvUV2SsW7f/ssbUkkPByus=;
        b=Rx3Ek1GULwnOpYcWl1s5Wp19gmRzqLG4lgMmNeLEt1kQSEoVMm9NaudD3J9cqTuBhz
         1h77k5qCR9Xwj4ejmTsQyYvWpfltVbevKNo/eWJNg4Tpf1NnjlPv4kEZbkGjcgsCT5I9
         BwWEZJrMVfMt7z98j/Oym2qntFDCOXfo2YmR+bSrrdWspEx37/ylVYKylXhAZjWPDsPZ
         qmZQY37gCD36dZZcE6Ejx3PQpbTqocgTGuxuNeHQj5Omaw468uJ0+jYp0HWIbUkBDXQa
         VznW3vs/CynApdS5JLe5CR4djITRku98CNdFdeveihm9ufP0yu4ZsPqJRon4L8oVEqRA
         ROVQ==
X-Gm-Message-State: AB4q+uHSJj31XBTBrzixRbp773NbTVJs0sCzinlrGGS0v+No2dEoFrVr
	Qf3cze4VEgA5u/JVNjmeDB/Co/PMXDRI42qOUq7MEyHVylzE5e6zUgvQ0eCwQPAG64U=
X-Gm-Gg: AZFdTZcmBdJKA/qETvnYwYZstSbCU5Qa2hA310iznNHBuiPEbLGFlUJ2rgTMZnCdbM0
	NuxJXe+uS+mZ6RFD4NxLDlgHCPrn5AO9BEog31vNvgXmKd+FrvL+ForD+SvO8dv0JBD6qc2h6fn
	rSfGg1BUfb77mQcUt0ItrS5224QtukMzp8kmx9GLWcP/dn82Da4TmNSqJJBESZOZJeczABj3sFf
	+5TqDCjXBjovKSJv0kOyf2QTKlZjBiJP7TUNlE10IkGUWCLGeZ1zWjzOLsR+UjuLTeKRjQBcjjM
	C/HLooITe2xYF0rPOJu70aPYuArIx96FDfwpCd9CsI+LRFlXUI7JNjsWwiANGH6iCHa1g3w9MzB
	YhLcaG9AP7mPhNbOoFeHQk1nbUwU9j5JlTmKCtYShDKHR7kN7pZ3iq05I8Bvs2pEL8UTv4hInjd
	fFQ+UlQ4Z+mHMLEBswIduMZT53On4XvfLIcIRovHW0jJZdKaxKRXfALNxzhB2LJGcSTuRCt4bQt
	TO+A7H9oGjn19BJSPZdRenmr/wfJHSoNwmmoGLyRY2sP/2vGfrTVN57+WUkusWUdeuqy8QHlqcJ
	BhmlvDnP1NGtjavkPvGyD3clXl6Tr8wPHfSCas2eWdn53oOco2Zx0DbSt5m2datyEUmP5fPppXL
	r+2sgWkbArYKPIXom1acM2X7v622tgCCdYbleailR7m9Q832Wk4EVnRmBO6Blq3dcMzsgNLsU4h
	Z3UHtKOw2b70EfYJVDZooAZJYL7KsINgZFUN6eUr9fyayciT4hr9tuk4WO3rvbPV9Gf+ybX0whV
	dFI3DOECsdHZ4fUrEQSyJhzq/h0+qd7AFx2IBNrta9rG6lgSW9m9WxtBdj98W0dqZxwi/PmqTU4
	qc/SW+U9XEVEGfb7WZ7TZM0h9w==
X-Received: by 2002:a05:7023:c9d6:10b0:1b7:83bd:33e7 with SMTP id a92af1059eb24-1c9b76f9b50mr34495279c88.6.1798908058385;
        Sat, 02 Jan 2027 08:40:58 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm125714029c88.1.2027.01.02.08.40.57
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:40:57 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 6/6] ser2net: Upgrade 4.6.11 -> 4.6.12
Date: Sat,  2 Jan 2027 08:40:51 -0800
Message-ID: <20270102164051.3684371-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
References: <20270102164051.3684371-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 02 Jan 2027 16:41:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135269
Content-Type: text/plain; charset="utf-8"

- Check allowed-users also when the user name comes from an SSL
  certificate, it was not checked before.
- Don't allow ':' in user names, openssl uses it to separate directories.
- Controller: fix a missing check for incomplete YAML input and the
  shutdown of the connection.
- Fix a race between a new connection and the removal of its port, and
  endless loops after a write error and during shutdown.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ser2net/{ser2net_4.6.11.bb => ser2net_4.6.12.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-connectivity/ser2net/{ser2net_4.6.11.bb => ser2net_4.6.12.bb} (92%)

diff --git a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.12.bb
similarity index 92%
rename from meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb
rename to meta-oe/recipes-connectivity/ser2net/ser2net_4.6.12.bb
index ad05601963..e830835958 100644
--- a/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.11.bb
+++ b/meta-oe/recipes-connectivity/ser2net/ser2net_4.6.12.bb
@@ -11,7 +11,7 @@ SRC_URI = "${SOURCEFORGE_MIRROR}/project/ser2net/ser2net/ser2net-${PV}.tar.gz \
     file://ser2net.service \
 "
 
-SRC_URI[sha256sum] = "0d941b70b1f52e51f0bf32c346acb211feb4bdbee9bf55001371779a16266539"
+SRC_URI[sha256sum] = "b2189735f08c453af5ac8aff809b6b81f098c1d0d2587cbe5005b584acb271ed"
 
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/ser2net/files/ser2net/"
 UPSTREAM_CHECK_REGEX = "ser2net-(?P<pver>\d+(\.\d+)+)\.tar\.gz"
