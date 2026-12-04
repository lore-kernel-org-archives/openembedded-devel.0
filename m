Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3474.1796349505015779344
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 03 Dec 2026 17:58:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BJXgWx2K;
 spf=pass (domain: gmail.com, ip: 209.85.210.174, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so92195b3a.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 17:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796349504; x=1796954304; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iDy7OOQm9xlpM7zuWjUg51s/Nm0btVDkEbbCQfjswlw=;
        b=BJXgWx2KIsIdrJRPMNT8G0ek1uCCsrXP8miNGsLywdnU/yRTa0X9QA0Rc6+RzeRS9G
         hyRp5AhQhXiHtVHVNxnkwErDJjBFRS96fFYLfKKhAlnAvwmCKrM+zGGFd8AchsSF1LZG
         nc09SI1+HC3PjAaAB0F8XoW6k/fh3qvpibhCaBOd3/6T0Bhr/l+RApl24R8prU5geQLD
         PSo1dijK+xLu1tTawBnvaF33KUCkyqqsYNBhUXYR1LX6ZDiAi7p8xxXrhmt859z9g0nG
         SF28IwGuiF6Y5NrC7WMY4eJerzeHeAJ2NhmMLXKwQE0Lsw3CZvuRdyYYj7H/h84uu4fa
         7whw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796349504; x=1796954304;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iDy7OOQm9xlpM7zuWjUg51s/Nm0btVDkEbbCQfjswlw=;
        b=Qc0b9MtSN0QxLwaerkLXmYEfcyzvF6H3XM9L7I2Ub9vomdEug+qhPDEEoUIDzpZRYK
         tFA7DQEv2e5SyQ7+h47dv0YNKWzcIimqtlDPNq5/QNx/t2L3NA6cNgUiLAMgDBBF5Ek5
         pyJR7Nbc7+0fWB4rubMC/fWg/L4/wvl1T3/VIe/k9cwMcnni8Bc9ePNRQ7UKvxDgicDl
         j+HqHdxQNzKkRXo4J3/ResbV9RNE+F9jtSSCqas0Tv+A38xTPMJ7+D7yH17AQFqu0rai
         CF5ud+HYBEe6lfLvmpO6t0ejgBI9pIa4ICw26CrXUMFbe1vmRjlFcR1t9kLtKkM2NJ4l
         JL7A==
X-Gm-Message-State: APuU4Z/RDaYuuEUYBXkFks7+jL+WczmQZ9+p4d9CKaQ9RmsPALYj65KL
	9DL4eQWMa8tXReSc4cvdQV90FroY5swg9OgIdNrIR5M0Sjn11fYzhiMcOVdRxiux
X-Gm-Gg: AZFdTZeOQi8BDuQ+x285+tHM5lRTt098qeE+kTXJtkAMQBZcvLAu9ka+d1HkR41eviG
	QWOg2VMeYme9Wdo3f8Li3S7qnwACck4odVkJBzFI9eoTYn0T65YbRdxVgA+sRvSnSHwehBYwvlx
	9DKwiG10ja9yOhNxT+91q0sMX+hYMdp5RZ2quYxDIe/wnGanSxWd4Apaq3HuxvuEImDy236gEKN
	3mS8CI70UViZlVtM7D6mDMMG8bM3gwZ2TUGTroouROwSpEH273metGrAFbiSlnYXWN83m8LhtxQ
	JPL+/T3ecyUtNcDrSNM8+pbYMt5hQKCeIflNqbLO+aZxj5DXJVBx4pC8kzIPy0f8ooUEIyAmk/P
	aljxgbNKE895nPG1C56u6KP0I/9pUqyDMvXdwt9y0Ht+DUQBRhP7o5DJIhc+qOV4FqzcHvdzNnO
	cze9Rlen7vCiNVnhejyI5+YMEdehFowVui4M1HHP++uxsRY7MKkjSyAOtrzhZ/SvFbENarNgfdx
	u5QXPXldEUTJ+mLPL0BSTAnHi34lbfN0nR5SusBPmyY79Sznv+yiToWdbziO7/+21+woKDsxwlr
	ZtoPGZgr/rX7ycADFzdkFlKYQYdgWGB2WHtWDE2Ce0w1rf91tHbiQdUcTQxlJis=
X-Received: by 2002:a05:6a00:bc90:b0:870:c2db:da2c with SMTP id d2e1a72fcca58-8de2d32f4a2mr672077b3a.25.1796349504420;
        Thu, 03 Dec 2026 17:58:24 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm473370b3a.30.2026.12.03.17.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 17:58:23 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [meta-oe][PATCH 0/3] ptest-pgxs.bbclass: three fixes from porting more extensions
Date: Fri,  4 Dec 2026 01:58:20 +0000
Message-ID: <20261204015823.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:58:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133998
Content-Type: text/plain; charset="utf-8"

Three gaps in ptest-pgxs that came up while porting more PGXS
extensions to it. The series goes on top of "ptest-pgxs.bbclass: read
the tests from a subdirectory", which is not merged yet.

Tested on qemux86-64 with ptest-runner on nine PGXS extensions. For an
extension that needs none of the fixes, the installed ptest only
changes in run-ptest.

Babanpreet Singh (3):
  ptest-pgxs.bbclass: install expected output from --expecteddir
  ptest-pgxs.bbclass: read EXTRA_REGRESS_OPTS too
  ptest-pgxs.bbclass: create the test database as UTF8

 meta-oe/classes/ptest-pgxs.bbclass | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

-- 
2.43.0

