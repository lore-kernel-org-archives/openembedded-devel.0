Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29952.1798694633104232024
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:23:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YL/5GuZr;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so12900592eec.1
        for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 21:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798694632; x=1799299432; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8toQOl8a3fyhsALJZpD+2fPcH+aFXOWxtGxBSk+2MhM=;
        b=YL/5GuZrMqceE3DvGVbuJJXF+Ci3l5K1GLzhh6vF4NWfI9mMGTkHl0IOfgpdV5IidU
         KemRXzq0UddJviX0BzTyKzAkVd4NzEMSeQiSBhnbYQzW/oxf+ontiFk3cAVgmtdHrgIY
         FmaKhVyux+Vytj5iZC3Qtk3EBcevNmpwVsToJcSVUquqOeAaZ+3YjMZVHmId+hzCGsnh
         nzW00531FJ0JmqjMW01yhzCZnFPqL8yJD+w8QsZU89TSSwZQkJ/d0GW7p7Wo65WdQzqd
         tUL5z0lqm2bjULxfTjUP3AASlrmpTadxCXunmviEMzReUIXzBw/UguOX/vx0aCOCnKk4
         cLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694632; x=1799299432;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8toQOl8a3fyhsALJZpD+2fPcH+aFXOWxtGxBSk+2MhM=;
        b=im2Q7WZguf+kMSC7RnD/3wGNE+jneA/eRgEmTk9uPDaCxUn3h+mu36tI7YW9uRWFW6
         uR7GIUTTSvIYlfhaWcL2YfjgTa1AEAfn06+qLYZJXJdaBX8zceQwziSNDuHYCIDvJdWv
         PvgRFgCZiZ9H4OdOpsboCC19pJjD245fmeoWIA1nfTee8xqeTzq08+xMg2/S12ajQw/a
         usTk152Z3pi3iTih6wvw22DHEPAwxRNF0snmk2vh6rWEqd7+67zZUYncGKeOTfvE6YVo
         lz+sGvNQ7BPRlEC3pjAdZlIcpydcbDVy4ZD3cAWwBIfE+6brudsLMjDq1UnU6fzmD4Mm
         culA==
X-Gm-Message-State: AB4q+uGIWpYqkFJrtI6qNEuDFhp4mWpEOgHyl1TDQyU/NdNCMqQQgpdO
	DeVLZ0TZgvRw/oE7B7jnp+ZOZODPUau8Gp8Q9BYzvIqzfWZUxbyQws31wSQEpiWL3Os=
X-Gm-Gg: AZFdTZeF3X5RKILHvzPpLDojFOAwRNHb/AECCA+k7qLiPrPmlnBq9An0zn+LibddU7f
	bcnKRz/ocVxWRzqq15PE5Uew8RPP4xdBpjzkKDvybG+zu9p4WvyUT3DfZNzgiencG+g/O5FLFO8
	keN1JU8Hn6OArVPiU+RnlDEz/05O2WgW/Nmiya3ai1J41izH3EkFyl61dfQwCTXYaNHQNe8KQrV
	Jkuf5GPjd1Iirh7Kkfus29ObAG0iawdULyKF30ZMJOeGqWOBi1EQnCJ3PF9EYTVsHt2FrZFgPDV
	ULtXTxigyx7vMUEVT3iTlZzLra9BDmQUM/kt/vdPKR5BFtqmnLh7cS+BZUYwMaM6lfnoZZ5b9i7
	mgfenT14xjvn+MdjNDEgOfhCwPZUGqzXY2l+lIWuQjXrO5H8JDTLf6R0Sk+FzPpHZIxcfJd6LxU
	V9S39lDJkBhPJGcPi0oLFGVfds03YNnUsA7aOJfadkNCTygtmA3B+cqJuRoeA86nxPKup2/Zkvg
	RVRFOgd4Rr4yvje0gwilXE2Oze+cZR5Eu3JOtVHqe54mua1JwbSX4M6nfdszs56w2rqQQVBPExg
	nN2AgRs3ASeIz53xBkn9XV+xiLnygjI5zP0MMmLg0XrvNMYap/9fSUsbVxu1YEZDxyxSDkbvuu6
	g49KN7WJpHaumLyIBxRfyIL7yVy9Ncr8dVneOWsBl8sfbncsUPYcX0RuEDsOfPZ4m/apBb88cjF
	HjpS2GV/xAzwv1DnpEizxkv4B4qwSziE+cIwUcT9n8qaxIC1r62EeResR+pTTyewqQsQxJiCzPs
	M3u+LYCHH4Xs9QFkfhUO2pzotBS6FjGLBjGHAhJ+xZt1Kw1CKJQ4atpPh8w1PuvHa3BiKtVLZj3
	BNyeCauLl5UeXNVMWJjbWqGIGw==
X-Received: by 2002:a05:7300:4305:b0:38d:ae9:2fc7 with SMTP id 5a478bee46e88-38d0ae936fcmr36071912eec.10.1798694632484;
        Wed, 30 Dec 2026 21:23:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm72198650eec.23.2026.12.30.21.23.51
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 21:23:51 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-perl][PATCH 0/2] adduser: Fix missing dependencies and upgrade to 3.162
Date: Wed, 30 Dec 2026 21:23:48 -0800
Message-ID: <20261231052350.1581545-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 31 Dec 2026 05:23:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135190
Content-Type: text/plain; charset="utf-8"

The first patch fixes a bug that is there without the upgrade too: in an
image without perl's PerlIO modules, adduser and deluser do not start.

With 3.162, deluser terminates all processes of a user before it removes
the account.

Built for qemux86-64, qemuarm64 and qemuriscv64 with glibc and musl.
There is no ptest; adding and removing users and groups was tested in a
core-image-minimal root filesystem on qemux86-64 with both.

Khem Raj (2):
  adduser: Add missing perl modules to RDEPENDS
  adduser: Upgrade 3.161 -> 3.162

 .../{adduser_3.161.bb => adduser_3.162.bb}    |  8 +++-
 ...-set-default-shell-with-sbin-nologin.patch | 42 +++++++++----------
 .../adduser-add-M-option-for-useradd.patch    |  6 +--
 3 files changed, 30 insertions(+), 26 deletions(-)
 rename meta-perl/recipes-perl/adduser/{adduser_3.161.bb => adduser_3.162.bb} (88%)

