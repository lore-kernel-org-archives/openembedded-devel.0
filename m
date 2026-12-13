Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49705.1797142133364017253
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Yq5iZa5a;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so3635914eec.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142133; x=1797746933; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4paJ/JInHf7uyOjaCs4xc2earXMqjHXh/PrMEZJ0NbI=;
        b=Yq5iZa5aXF/i37+nD+ceDPke5Twgczc6eVe8h2ck3ayQx9V9QMb6lr0ZOci9xjyga5
         +Pxrv9zQLM2Hnu7ts3SCdQkV5JNJBr4BJnm7fVB7Sz2nPYaNqgQ5VPk4fwyR78fOSftC
         PU0x/Kb+T8oGcIiiELRBI89HJ0iXrduUvZEa3MmxyWRLaiZNJVR5qdBVi4jdrwjEQDdq
         CYoxYzhe6MXtSZXCB0W5k4zZSYDnXSV+g0sKu8HU6wFUI1VNnK+EsrOmKmCFuTTk+6l+
         iaNTGJXPywEKmBqL2AZxFifFxO/m/Vo6sF+Hg5NsUsNQHqojbUIZR6KIJx8N8gV4dA/W
         daVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142133; x=1797746933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4paJ/JInHf7uyOjaCs4xc2earXMqjHXh/PrMEZJ0NbI=;
        b=pTpSEcvVNxHqYMkrb7oqBqJpebxjgBbFzKc7uKFXlwYBccpHtRAHb2HZc6Niq77ibU
         lHYl74RzVdxiryoLSpw4wPPNoFcjofLExmsJ8j5T9kkwze6cLglnVtZroZZjwTHuZHGi
         fCoWWnTK6QbaIMoozIyazdhLs7/dofXDa8qQigBgmh0pq2y/KObGLUvX9jz9pG/KyimE
         9vflY0tCU/d9C/I5LC4EuZ060MxWeWzznJ4MLaORfDFbfGgaREspnJAbIfwNoMBw768N
         d592ZMpnA4SwFdqVRY2615wbskhHYCig70YpRNOozW/qMDvv59af1Ik+8ALWW++gKYyI
         w+mg==
X-Gm-Message-State: AB4q+uHdi5XhmwfRBiBCYFVMq/QAUGm4T4XiwwfCQ0Sa4ee1XQmUthdc
	6XqzK3GpCgw3zyWHat6QS4mfpQCUZvWzxkqrDiqBBV+RiK2XUxc45FPxX3gaj9S3lGQ=
X-Gm-Gg: AZFdTZcZiRBjLCNMbKgV/1qRLMm9z5J08LgJhqFqE083BvVgUUHJE7QDAGq6aN2qaqn
	DtW4Ns4ngVltMNn6i6TgUfRJQ/AihNdO5/YXgrtppJZfLt6O1H9LS7uuq2oLqaZteCgUGbmB5sm
	biZ3EteQlUAO4sWBv7CHXwYV+p1A4JldG6F0WT9OC4/JqgCMGVXO1MR/l8cRNJeDJDubagmN+Sr
	TCcGrbNV2pYAHnCxRNEvLUKjtAuPUogkikeqNcFmxnM5aBBlrCiVMixqtp79acQGz9GOI8FN8Zg
	nSEdVqAA318Y8zVNERaErA4+sWsCEeJu2VLHcvGsaKndhrPa8bji6K60VYCiVq/bLEfO5RnBuwT
	sMMv6X+1d0Qh/ZRzaUWGW5vv0hM9YmBTO+6huIjJoSMgoaVxZvY6y4Y4NXQUze/FQ7pQMLKYbPp
	uhxs7Um+PJrs/SYT2+YCRDPWKbyqjQDoILZg/JuUnFDcPWNJXTvZ+t8OaCZj6AOYBXWPBDwW4yd
	4m2J0xsgI4hNjrGAIOmzFjkKr+UDVn9Cm3KVJZHCylRBX1Vy/RA8SW1jFdIwEumXPEAnV8UvuJ7
	1M42PBdFTKC54NoQ9tEBxPRJ0N8jGOKSEIiRa4r8QZk8ZdpN4+RXRoSnmldgv8zYNNZE55uaQc5
	8oqo7Na3/H1fy+804M6idHnUeUS9XjSW5hun/6qG2MFxqxzm2qXqrPae3Q0nibs2vlpcXSmIYd8
	DbbMGVUR7o4azdCPJbsmBIlSkyaWlIJ357zdCxBLiJkXF9x+tsH12s+oOz+7774a8nkelpeHGm1
	aZ+t49EPIO5j2LdsxdNv6I4GcBRYdLdfNxPxQ/gZM7+UyNJACh9D1f1Zu2FEFCQPIlDaH9G4Lzt
	/LHfe9UUbPbE/3YhP4L8bzAi0A==
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr3879407eec.10.1797142132713;
        Sat, 12 Dec 2026 22:08:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm15510674eec.1.2026.12.12.22.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 3/3] ncmpc: Upgrade 0.55 -> 0.56
Date: Sat, 12 Dec 2026 22:08:47 -0800
Message-ID: <20261213060847.1402888-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
References: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:09:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134394
Content-Type: text/plain; charset="utf-8"

Don't send the password twice, fix a crash when MPD supports no tags,
missing updates after unknown idle events and searching in an empty list.
Many lyrics plugin fixes: skip plugins that can't be launched, don't
save error messages as lyrics, handle songs with multiple artists, and
azlyrics no longer requires python3-requests.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../musicpd/{ncmpc_0.55.bb => ncmpc_0.56.bb}                 | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{ncmpc_0.55.bb => ncmpc_0.56.bb} (91%)

diff --git a/meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.55.bb b/meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.56.bb
similarity index 91%
rename from meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.55.bb
rename to meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.56.bb
index 82065a14da..023673390f 100644
--- a/meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.55.bb
+++ b/meta-multimedia/recipes-multimedia/musicpd/ncmpc_0.56.bb
@@ -33,5 +33,6 @@ PACKAGECONFIG[lyrics_screen] = "-Dlyrics_screen=true,-Dlyrics_screen=false"
 PACKAGECONFIG[outputs_screen] = "-Doutputs_screen=true,-Doutputs_screen=false"
 PACKAGECONFIG[chat_screen] = "-Dchat_screen=true,-Dchat_screen=false"
 
-SRC_URI = "git://github.com/MusicPlayerDaemon/ncmpc;branch=master;protocol=https"
-SRCREV = "92fcda4b392364b6efc1c07b29f60d59ce9408f2"
+SRC_URI = "git://github.com/MusicPlayerDaemon/ncmpc;branch=master;protocol=https;tag=v${PV}"
+SRCREV = "17e55212d49ce2dd3d7ef8df8ed092c0d755e08c"
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
