Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.33078.1798233551307469518
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 25 Dec 2026 13:19:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=0QJIYM4s;
 spf=pass (domain: gmail.com, ip: 74.125.82.171, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7217480eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 13:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798233551; x=1798838351; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QwzQieCrbGH/XrhuQ6XTqQWuAdZEgOhqEs1W9fcMHak=;
        b=0QJIYM4suXyjpcMvBEVVqjnkzA7AwJNVoH1FAS50mwFD9vXkiSPgC6AAC4ZY5ujoax
         l1EisNMdCrXURW3f1RQ/yFHhLVmDxcto/7y60OP/aT+vB97fHyK3YOlABjTArC/0AdSx
         vKB5UZgb4OTyqUvFauwjZhuEfLZbJ1UPw9Qv/wXoU08gzkMvaWskjB+vATZHFIuJZTrI
         pObA2sEKR3EjOJ+UYfzpIYRVFxNJPgdQOWRkdpvnzb752TqlHQJUwXgnChI54mMJ/g5x
         91jNceteHh1/jzhoBKwg3q9nPbvq50TJhnoKKToJvD08LPuZ9LWi0wWz7y8o8u8Ka0S+
         PkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798233551; x=1798838351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QwzQieCrbGH/XrhuQ6XTqQWuAdZEgOhqEs1W9fcMHak=;
        b=iqXsRImFKIzkYhAHDJLDerQEzrwtw3iIEmRYi0jMafLMAHAUYgx01yPHHQrtbeagoK
         J+Ve3PYGc3zreqFGpEfkZu2zVy0DFRJG9PNakQgraBj/pc8Fi6YVZ5yqRpXGS2yFa5yg
         sPFM0GEMI7qbdMi3c24bbYatujRK+iahw+nUwQVtligllKYsnagT63aQUX87ivXneBvM
         Is/5j8W5CI10UeNkFqNSswt2vbaWLPzcjeAKwFE4fs6XrOwomztH6ctFeIE6c7ZBV4Bj
         ziLXFIB2r2gbNBHMpxeyG0oJZA0JEo7/3wdSnG+zUBO9SpJvfSkRa8bNdQ/GUS5BevWz
         W79g==
X-Gm-Message-State: AB4q+uGAbfqK+nSDhpYqcBYnhI/qZ/QHPQY9mMQMY7jIdWD4rE0j1NUn
	LGOr87Ss6zkMgsFVV7+f+e2zO81rsl3k/f7oOKsXa9O+//pAQHMnlXMuW4GVLMnDIZs=
X-Gm-Gg: AZFdTZe6RvayOMOCQosqUcUahGSBi1RBVYJudkkKB8HSV8Ypilj3pANOCTfD60KJ5Q4
	26dBofjvaNJIUnldKpFszlU5BiKXIIpKIhjhXVGYWw4cxW5V5hvdJyLs0qVnEG7W6mfkUIBFSAF
	B8G9OhrSEsOzJmuFQ/iOiZqTW8V/JvgGk+aTOIZnXx9UUtqaLg2lWZBnDmyDWt0L6xBN+JUas71
	T0i8KFgqsOZuhzhU9QJesc3oMAIvYb4VQwmBMHsS48rxaS89PnIVMuCIItBj5YpXpBzerNkkkq5
	x/Vz1xA01y3psCj1NJw95CbIEL6Gu5RrOIUnHYGK3uYmADbEAEAP3W4NtNbaG9hkd8PliEtEopQ
	4ODq0FfOlB5S5cdNGQwDfIEb7qBKQZV+n+OJMPg9fdntjEbrATD+pt1TpUzr5g3G7SecxxyYX58
	QcnA4Qqhg8ltqZN2ncnGQO1Ubh3kGXF/3/9ouc7W2rPKmJ5XD/+po7qzN3PLGnfJzjaDwqeCSaO
	AZtHl4DmsqI4h4jYI3+M5pBJpOj4vbADqRBnV1UCpfFMKnQ9eSoM/ghW9tVBtIcYVUx+6vf2PNp
	FOCCeWlQiJflsu5sCAnZMUK0vhVY/RTqfHl5KKZ4Q7VyLWyuLutLpalRsK3gOHdFCTr+Lij9b6d
	xqeJZ/f4wqdsJr5m93H9XuClug2e255P7e/+d7G86SYPQkNkj7zzgzkUWCREGmDSyQNgUdDik42
	xrANb7ZDQs23ngQpMnEBSGiQtwZM6VTSR14Jug4i9jX76vKpJ0vCYtgo7ghROXJmHr3DO1linvw
	SZFFMLYwZy4/DOx8l/qU7q5sSxhStjNp1xpsq5zPBPa5afKXrA1o6vHmEkK2xBOSkkOT7j8JZTr
	NNVbVop3GUO3/yieatgPqUuL8w==
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr5548126eec.30.1798233550547;
        Fri, 25 Dec 2026 13:19:10 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm15696699eec.11.2026.12.25.13.19.09
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:19:10 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 5/9] ostree: Upgrade 2026.7 -> 2026.8
Date: Fri, 25 Dec 2026 13:18:59 -0800
Message-ID: <20261225211904.3868210-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
References: <20261225211904.3868210-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 25 Dec 2026 21:19:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135041
Content-Type: text/plain; charset="utf-8"

- hardening: treat detached commit metadata as untrusted, check that a
  delta superblock is for the requested commit, validate sizes in archive
  file headers and checksums read from ref files, bound the length of ref
  names, quote titles in ostree-grub-generator
- rofiles-fuse no longer follows symlinks in setxattr and getxattr
- use a scratch delta when it is cheaper than an object pull
- follow-up fixes for /boot handling with systemd-gpt-auto-generator
- keep the boot counters when cloning a bootconfig

License-Update: COPYING refreshed to the current FSF text (address
replaced by URLs, example names changed), the license is unchanged

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../ostree/{ostree_2026.7.bb => ostree_2026.8.bb}             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-extended/ostree/{ostree_2026.7.bb => ostree_2026.8.bb} (97%)

diff --git a/meta-oe/recipes-extended/ostree/ostree_2026.7.bb b/meta-oe/recipes-extended/ostree/ostree_2026.8.bb
similarity index 97%
rename from meta-oe/recipes-extended/ostree/ostree_2026.7.bb
rename to meta-oe/recipes-extended/ostree/ostree_2026.8.bb
index 4a3cd76d6d..fbda68af58 100644
--- a/meta-oe/recipes-extended/ostree/ostree_2026.7.bb
+++ b/meta-oe/recipes-extended/ostree/ostree_2026.8.bb
@@ -6,7 +6,7 @@ the bootloader configuration."
 HOMEPAGE = "https://ostree.readthedocs.io"
 LICENSE = "LGPL-2.0-or-later"
 
-LIC_FILES_CHKSUM = "file://COPYING;md5=5f30f0716dfdd0d91eb439ebec522ec2"
+LIC_FILES_CHKSUM = "file://COPYING;md5=9ec28527f3d544b51ceb0e1907d0bf3f"
 
 DEPENDS = " \
     glib-2.0-native \
@@ -22,7 +22,7 @@ GITHUB_BASE_URI = "https://github.com/ostreedev/ostree/releases"
 SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/libostree-${PV}.tar.xz \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "43e0295e869927edfd41e7cb9cdf5ca8f8515a6f1460af4b381f1f701168494c"
+SRC_URI[sha256sum] = "d21add5ffaabfdbacfe267be3d6dfefb739935f07ae8e105ff0d3c1c32c6efb9"
 
 S = "${UNPACKDIR}/libostree-${PV}"
 
