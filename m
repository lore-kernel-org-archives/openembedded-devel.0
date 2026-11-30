Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28584.1796028512074755367
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 00:48:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YQRM+wnW;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3863db981d4so14271098eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 00:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796028511; x=1796633311; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YLi4za24OA5r05CZXpqAZNbY94tWCCJQCoJFvrvkz8=;
        b=YQRM+wnWJmhQ0oWJMQZwOV4LaOzKDzwXXXzwF93kfpMyzrXAQTP6JAWZZH+l2APGWP
         Q3YTRcORtUUi45LuQak7IwbCgX/jSpHaA/D0WcA7D8HS36M9GeqnNju9Nde94U+HaDOv
         JLT5cFgi59jYRP0MZG+H8GDOxAfA7mpBoXx5pSFOxUVg8DfE1eqCy0gidBHHGIQh1ZPK
         gNew3Yz5NshDlRqo3NIoHh2Dseh+r41080vI+DxcVjss24jGergG/EKIVSVJjiIHUUQa
         tcSKp2aKptzXK4aT+JZuua45ZRbO/SHoduxhfInh6QTPFeuWid+63SpPhQLqrbENOhyC
         YX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028511; x=1796633311;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YLi4za24OA5r05CZXpqAZNbY94tWCCJQCoJFvrvkz8=;
        b=LuajU4bMPFjf8CKg4hZ4RU8TPxqveS73V7y6crsxvXSseoTel6/UPc5nU1xlglL3zA
         TEko9LEb001RxhdNEgneXhTyUHQ/IuNgUJAboUXqLB/6DzK+9IbIwyk1kG3Y4RSvKAwd
         Hgr09z1yeVDpVPSbVLEXNpkr7296zxH0is7bt4KE7A+iw9Uz840QKVUxFydgAeAq2JWZ
         fTIu3Q8+CUp31VINyWZIhyVsNjEBe4J4IwShZmpaxc764R39EWukSTR3Lm/ab/hcdrIZ
         RHkWs0k5Tsql6SUU7UDNe3cApZr0b8NobKEezEDefTRXCaeYsSZmp5laK6VvHuMxu1zU
         jYuA==
X-Gm-Message-State: APuU4Z+4OOcCAdRkcaKAIXYnTUBhWHdRsGNUsNyFZeyT4dX9vPBB3XV8
	4IQpQsr7HhSy/50yfZcAMXu2tuPg5MvXTbPRvtbXBZNHDeDthz2Qm1TDsfSt5XPI
X-Gm-Gg: AZFdTZcl0cW4jRyawTARL7pUrswZYbOFug0eRfjqXVPiLJAuM+tDn6AR9XrF61uyedt
	ec3OSXjQeFx3v6lKfoKDg/rC5bblirUFFO2kiheGT2WaMph/QeJi7amNAVdWzwyiESFEOJO9zn0
	4TWPXLHANdajuyUNFSHvCQkvj3JYrbWhVjq2eVN6K2aaxweRtPyR1jezA5SCA1TL7FJHIMKjTSW
	QPgvBI4SNAPOaZgnC6dnoEOLdUjADpdsThI1qRPZZe5x7oal1DL5Einde5hwpA4pUPV+sJahpx9
	erlHXJ+XClfvLsuM17jA8RvVS52Ad4PdpFI62pfiuJILDQc6bSEHFwd9SCQDWXtzSCVMtlDmPwM
	OzOcUxXfdEfJzO9jMx0Q3DoEwkppz9ueFH9b4Q/m8B1OtU/RATJWr/OkksT51A6VkhiOB6aO+J6
	bzLk86nHtPqWY0MCfU3QHwv4EY8RTE1A2fbUrtJEtdvEYkO5BkS++ef7GIVm4xXQur1/HAgr8ao
	DpqWeHcdLHIxO8etGA7PiGyHgmwXub+3+QmulBvPTOxfv6B96df7WLnVcYsnZvTMVB7yM942kx+
	Z+Z2p4CfzkACZUFTCTTHLmBTM2pcIDzJhHH2Q1AoFSYniS6VK4IMn3uPJaSsfx/ZKa69sZhud54
	sN8XwQ4E+eFgtsvAJueV0S1RRnwpSjxNzZpmrgaE7fKreS5Vc8TrYqgfpIZ3PbgQ7rLiG1Mk8BU
	QyL5gJn8iqQSQq4AoDvlOyDVf7hjUnpivIuSA/fHJ21fyUW1qMUXgELK/3Vu6giLMKgwGvBZF6J
	Sa9SKT5f4mhNzTIXdWdVqqTV9KL2b5sn+cIUbC8JFwfKo//iWveSiOaqiez/GwLkOL4da9VflK9
	ShsV
X-Received: by 2002:a05:7300:c696:b0:386:c4bd:7ff0 with SMTP id 5a478bee46e88-386c4bd8670mr18280603eec.13.1796028511385;
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122382600eec.11.2026.11.30.00.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:48:31 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/22] python3-platformdirs: upgrade 4.14.8 -> 4.14.9
Date: Mon, 30 Nov 2026 00:48:04 -0800
Message-ID: <20261130084821.1501209-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
References: <20261130084821.1501209-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 08:48:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133515
Content-Type: text/plain; charset="utf-8"

Bug fix release: detect an Android app whose sys.path points into
device-protected storage (/data/user_de/<user id>) and use that user ID
for shared storage paths.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...n3-platformdirs_4.14.8.bb =3D> python3-platformdirs_4.14.9.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-platformdirs_4.14.8.bb=
 =3D> python3-platformdirs_4.14.9.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.=
8.bb b/meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-platformdirs_4.14.8=
.bb
rename to meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb
index 4866770e1e..fed83e0dce 100644
--- a/meta-python/recipes-devtools/python/python3-platformdirs_4.14.8.bb
+++ b/meta-python/recipes-devtools/python/python3-platformdirs_4.14.9.bb
@@ -3,7 +3,7 @@ HOMEPAGE =3D "https://github.com/platformdirs/platformdirs"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Dea4f5a41454746a9ed111e3d8723d17=
a"
=20
-SRC_URI[sha256sum] =3D "96893d686e84e9e6f358a9ea41a8de544df66dbf2ba6cda250=
e7dc73acf85b9b"
+SRC_URI[sha256sum] =3D "c6b188e03ffd4dfe1bf8c4bcb47cd94711af244a9852dbff60=
297bd753684d5d"
=20
 inherit pypi python_hatchling ptest-python-pytest
=20
