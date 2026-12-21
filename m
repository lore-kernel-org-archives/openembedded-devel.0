Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51531.1797864973162542752
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:56:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PJBbQ0qb;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1718753eec.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 06:56:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864972; x=1798469772; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXNdvU8WIyhUK40B0skenJNiCk4B9E5UOJiwgIWj3Rs=;
        b=PJBbQ0qb9iofXb9S/zf8itn91fk7SIjLQVo76t6iFfKXZvaMcrLsmKkVDaNgJZhT8H
         3O42MqOopUcfhNk6lbappkLoDoQsiwhdNn7RIPEyrAsxzJ5JQ//ZjSyybG/yFg3qPQmg
         U5cYgB5eZBXZFZ0kFdWoSjWiKMwPAmQwAZxyQye5y411gK7t9xtwKHD1+q76eaIwou8C
         U+KHoZO1ejgsZWA2DRmsmX+F8GnKNwyG2ISzwMumhxg81rUXgmq+VF6fijRTZDJPQFbt
         CVjhGalKKZx4uyhEuCdwj3aHSj3/OLX3enClvzSuH/O6B6KnEc0ITTG6WAf9O61xyc29
         e6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864972; x=1798469772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IXNdvU8WIyhUK40B0skenJNiCk4B9E5UOJiwgIWj3Rs=;
        b=hCLw1z88mzRSL3z4hD+9VLC+Nfy1f7ReiKJJMS4X2XYmTaCEo+AY9Cbklxcvi7N806
         sob1L5mPnsIjbdQSOqnk6x5hLzj0K5EWVI5ed9R3fTEGPC2s/NyYbObHTPz43pWJGSSh
         zg90k8H59TBr5cXwpyc5AS7gcn019NR6uttOXqFYzFa1xg3tnT7tSpQK8+UH/109dEIH
         vFKmsap3lsLslhQhULkJSlG4kuIyNHeJ/ubQAJp2zUUPurNbTrTXJekaHcPwuGFJZFud
         hFCpQtzwgHXzsHcIdv3pgsaUwPMAgkKlgYTUKuRbJYl66fRFO1Je2DUkGBkGRIVOcoyA
         I7pA==
X-Gm-Message-State: AB4q+uHYlLYYqb8vfQPq69sHWiWoJ1ffPxQqF+3zaOBHGDdaQ90uDjPE
	U9hTZzBl8zj4yQvttEndeDJ3sTniJehD+8uTnS2i0YxWq1Xg+x7nfQ8STx3VzFjbxI1z5fUT
X-Gm-Gg: AZFdTZdzrsMRZJCRfLIXCYNfG1jt88vlkcwc1HcqwiVuv8tURumxenq7dUSx5NlU+9K
	r2ZwM5X/jQ318jcwRqzQjVTXuG0tbOryBUMmj23Ha/KrBS2HmvOjcRW+TUK2WzPHbWnP/i46Pvk
	E7qau9lp6+sk2m4G3reBtrBjp0C5qj0LGXM4Dv3PRpwBzDkSfdf+CwAFgn/P/W6GMIyxVu2nSy8
	XwUrMNhPcevfQ90V2RtyHDLLytb0Lz93eJVwe7nUEyfar3e+Dygy9xcrPV7edBTs60r1+nfsXau
	8YO3Rgr/43+pU0qOmOCSQJ9oV/dUptgmS1CrBh4a89uCuk1dNjYmw5YRPH0Mw+Et9SIm8gYcIkp
	ajGB6i0GVcbVfUZJEYmweRKeJd5BzvKngZvHGDM6YkWhi9L9JdU1QWg5skKXu6UEA+m4DtfWmk2
	kHVmgnP/qSlsqrVJq59kFbh0JRRTktfWf1SROfOCfEYxxgAiz+3wEEc9MRm5LxYVkCx4k5iazPT
	qInPpf7A17JmiYm7OZbnXJna7w/00Mp4iV3wNEl2lrKq7O3JjXJdemSYK5qDN+uG1Qtx5NsX5fT
	BB5u7r+n2Qk6DLKkes0OsvYOceU4/g1swRtIqytmCjIehFNq9zJqx5hB+J23vUR13msePTUuicp
	eHfUovxBTvzErcUrck9aarBF1K4hjVXNqQwGCSO30xos3oD/B+DjAQxFEHO99MRmWGIXQuqvFdq
	N4JoP+FXclYgFKqDyb8x9k4QU2eTCKF3jn7WbHdb5TfxzrbY+OHrOQIk0kUBNnrqCTTgYiMthUu
	FmY9dkHlJ6YyAhbodHl/La/C8IquJE2L+Yg+h6+vTfpu1/Q0fOTZobBIH6uRtggoleW5FB5ys3R
	6tiXyycuibBSHnq9RksyXBgonw==
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr10413931eec.30.1797864972341;
        Mon, 21 Dec 2026 06:56:12 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c46ccsm24918177eec.28.2026.12.21.06.56.11
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:56:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 0/3] meta-python: Recipe upgrades
Date: Mon, 21 Dec 2026 06:56:07 -0800
Message-ID: <20261221145610.4042781-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134778
Content-Type: text/plain; charset="utf-8"

Bug-fix releases of python3-astroid, python3-pyee and
python3-soupsieve. soupsieve 4.1.6 fixes quadratic run time in
:placeholder-shown with nested textarea elements (reported as a
denial of service).

Built and tested in Yoe CI (glibc and musl world builds, ptest runs).
The series applies on master c2ec8e300d.

Khem Raj (3):
  python3-astroid: Upgrade 4.4.1 -> 4.4.2
  python3-pyee: Upgrade 16.1.0 -> 16.1.1
  python3-soupsieve: Upgrade 4.1.5 -> 4.1.6

 .../{python3-astroid_4.4.1.bb => python3-astroid_4.4.2.bb}      | 2 +-
 .../python/{python3-pyee_16.1.0.bb => python3-pyee_16.1.1.bb}   | 2 +-
 .../{python3-soupsieve_4.1.5.bb => python3-soupsieve_4.1.6.bb}  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-astroid_4.4.1.bb => python3-astroid_4.4.2.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-pyee_16.1.0.bb => python3-pyee_16.1.1.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-soupsieve_4.1.5.bb => python3-soupsieve_4.1.6.bb} (85%)

