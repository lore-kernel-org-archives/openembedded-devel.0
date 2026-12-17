Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17760.1797503749696091903
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:35:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=o1VMTvTX;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so664873eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503749; x=1798108549; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VpIsX5/ojzr4C8OvKUQRwOesIbdPEpMH5NzQcBpYKPk=;
        b=o1VMTvTXdrO0xR6Jp3N66FreTuQR/8kKYWYJeymqYXdagwtRHDYaLOMRQHQmD+OW3z
         fulWOnE7kqEEb6vx34pvlNhFWF4L8OnDzFpUDyWj3ZdmzPVnZo8+5AhYEgRvjkQ3a60b
         CdbD5brOPlCJSOkq4oBtyOolULwFABfi7GoVeB36qwvlbgI44TEtfK9BFyMQ4x6cZuYW
         OEpdVNOX2fY+KSzmdstfeqOtm8/hY7YYBOseKAW/Z+sBLB0n2ERLCKgrI1jISMGbCThP
         PLP+Mw6axfc9qg2hxWnBlnnFeoNE0dktGx6StiI8vNrP9i+WBLJXIjrvtk9jtalwkOWl
         Falg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503749; x=1798108549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VpIsX5/ojzr4C8OvKUQRwOesIbdPEpMH5NzQcBpYKPk=;
        b=T0OUaVo8uOUKDJa56Vg4FnCQ2r9sTr93vr7TW8DMlQc90/q4Qk8Oxa3ys//jVyUNcP
         aEfL4h5mh6biUyNmhIw7ZSVYZylkLcc0Qvq9FFo7LmYt0MiyAr4NAXU3MIz6SHx5rLpu
         le1UE7VFbSTylFSe7JVEzUFQbGdctXRuNbuhBI4IFykn+BGOC5QdtG4aC5Qns9SFCFNX
         3umivOBLfUNA75KujV6pCJBon1f49+dNIIrr+p2mAOtJ+0J4dSCKh5kNHPFwu2VsIugi
         0fFYZo0knXA9pC72jiS0iNC+0CgZBW8machtWSE3gGhcgIMnOjWue1xwq5elu6rSqPDf
         ZzFg==
X-Gm-Message-State: AB4q+uEdjcv3jooOtrEDTJaGAeLHzIjX4LD9TuNvLKaWHGd9dIYDSfOM
	3IGIzdIIqYDn5XbQXAoBlKZdJqaaB6mKAQ8VtEApCJUpeteqjCdG995ld5DClpxO0BE=
X-Gm-Gg: AZFdTZfn9sxHkTvurFxSu1oWjl4r7h2RzNNTzXZ4IFbW51itRhJpr/N0AIjNScoDQn0
	h5uDAmifiD6QD/pqEEXTqke6HtOEnw/SKr/0mWloLds4dfJ94gnhLH+hpcPjrgGLzWZE16UrtPE
	sRbT+U70dHlONA5jtRJK1LJtm/XViMlbbnXxBrhEy+PskuKxYj8S3ol9vOl5EDTqGBlwNmd4HET
	XVugsAggfqEDM2MN2i7h+Pp7j2Z5nB1kY3jKvGBDuxjm0c7G9dKwR/THvYcDfHKpPE0bXb119yz
	9JYXLR7YdAa/ffdib+OB2pRmaZ3UZ4be3CHt77HP0t50JFqEW0N2RaCG463TdlPa218UgaFRFAa
	+tqBhoYvbTU1g+eP23DY0TBuuecxt5mEyrdDEtfKQpyRMaUGyOXeI0vyV3oB0Zu7j3qTeF/OEK5
	GB7OTQy3J1IlMehdnzrmNHEQC3NYqXhsymX8Ht6MHFQu9urlTS5UonRTB6dinwV+YgrJ3xeeWix
	irhFmouF50rHBlC2kM4uYFzKzjerIbHwxVZ+iYhvMorNTZBA9XKwq5OUQAjtvRXPneT/YR+2uUY
	5ztoHxcVYjFOcTd7pYzXwARju4gP1ktXvxUDq7N+ps6Tmj8baNYJ/O1NF2ihDL+DxT7e2q2dzOd
	s3VZm+FkC4jA01Q8RMiDL6wEXhu5UYR197eBXYFyoE+yyA2GG1BT8s1R54tC3donjSCvVMid3wb
	dfiL08Z9RsFO6+uyWCb8Wd9yw7F8zG82Sr5B21t+uSmvux9kEQ239JKtTWIxNWEofMakQO1PBnD
	QnS4MkU1qjG+eLffzQ30TTU3/Imi8bUbiXGd1b3ghRMMEU+VSpBYTyyahbwj8pwDJVo405W1Sxi
	yHkOl0OoEMGBHPA7KDQPAEISSBzIKlhPyDKQDRqAYyoZvX4=
X-Received: by 2002:a05:7301:d80c:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a7260223emr977288eec.23.1797503748940;
        Thu, 17 Dec 2026 02:35:48 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm6008358eec.25.2026.12.17.02.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:35:48 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-oe][PATCH 06/21] libyang: Upgrade 6.4.13 -> 6.5.2
Date: Thu, 17 Dec 2026 02:35:24 -0800
Message-ID: <20261217103539.603366-7-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
References: <20261217103539.603366-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134549
Content-Type: text/plain; charset="utf-8"

Installs a CMake config file (FindLibYANG.cmake is no longer needed),
with validation optimizations, packaging fixes and input sanitation
fixes.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../libyang/{libyang_6.4.13.bb => libyang_6.5.2.bb}             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-extended/libyang/{libyang_6.4.13.bb => libyang_6.5.2.bb} (97%)

diff --git a/meta-oe/recipes-extended/libyang/libyang_6.4.13.bb b/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
similarity index 97%
rename from meta-oe/recipes-extended/libyang/libyang_6.4.13.bb
rename to meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
index a6d23f30b8..7b9cba46a0 100644
--- a/meta-oe/recipes-extended/libyang/libyang_6.4.13.bb
+++ b/meta-oe/recipes-extended/libyang/libyang_6.5.2.bb
@@ -6,7 +6,7 @@ LICENSE = "BSD-3-Clause"
 
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b69fd3b2815bbf1cef5c97f0eee2519a"
 
-SRCREV = "f7e0cc1bc99ec9280af1010a94ba8dd8ef448f6d"
+SRCREV = "e92f68f894ad8d2dcc5e8a2cf16490178ddd17cf"
 
 SRC_URI = "git://github.com/CESNET/libyang.git;branch=master;protocol=https;tag=v${PV} \
            file://0001-test_context-skip-test-case-test_searchdirs.patch \
