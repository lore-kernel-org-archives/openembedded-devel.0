Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.638.1798569905346145324
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 10:45:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Vxue9NsZ;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1c00498b978so3646367c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 10:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569905; x=1799174705; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EM8dvLmZzo/cOIlfUhVPbAbMDVyPQZIDiw2swSON2cY=;
        b=Vxue9NsZKmwNX6RvFTUaxRC5Z/5cRdkkkUmGZE410eC5+wEs+DMKkS/uV4nhBXtPUl
         DLP2hJ/yb7cdrI7SaVNcoJ36iahtzFB+nu3MPBGQLCN7iMKJnNEZjCDI3QKBmasMrXh+
         7JOGrpPO+yph+GQvnFc+jqA6CRqaSxhNyfHp+dhNuMYb5JVCzcOrhda/Btp8vUe/pPzD
         Yr4lFuneJzobrRZdEjb82YmyKpQLnCFPBf2L1kL8U3LjepEWCo65bOwNHlNjMO8jUWKz
         O4UMZBZ2f4vknsniMbrVZ5PdFQ642SpuJNvB2LHZ2YsApKZNtlSNxsx5uFNCnnKvqQnj
         4sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569905; x=1799174705;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EM8dvLmZzo/cOIlfUhVPbAbMDVyPQZIDiw2swSON2cY=;
        b=pQkQasrv5lWQM9Q7pNycqUU8hJrx+fhMaNPfxg86RuA37gllvj07TAHHRz7vv/DTcI
         7FyLmso2lCvonwVpZVyAMtTkczmzRHpir6s37YcPFLxUlg14h0rrb0XqbYzX88LYT4jE
         LpU0a6TskfXcd23zHctn/F6/E9WeF14p6zOXF1Qlb8AvAHJvidhyDEV0QBbmooj9ka9M
         zMy50HFq+g3x46kQ2aEBr5lb/0MZToI8F6IxhE7HSZuBcNGtn4DjIvOUCDFqrZ3uKToI
         VTRR3O9/+r0mYF0LdL9I8IuGyPWOAxfQBlUhUuxu9WjqYCtIBci9Y/9OIjN9u8fGPpp7
         EI5Q==
X-Gm-Message-State: AB4q+uHUdwCsyc7dQyr+HKgws5LnP9txv0ReCaweD6w6pdN5OJL2NMMe
	JEE4N4XSv1WMnqBGKmZ/TsT+xKme3nqMd/IG1apOXzx3mQDEqd9/JI4Yyd8e3lI9elk=
X-Gm-Gg: AZFdTZct+uw9SOmLIr1JurLsO+mEgU4u86vRUppQqUPawboZCZT2xkGhF3rfpDQhLzp
	6qJQkIkCdwA5UNjfzOVd4m8E6rFAgDB67IycOrHPmcU6OAGT/kkqkfNgTuUmm9THcDU1fiD34p8
	KVDl+7jGrsmm5EBvJVXJ3N17anxqhOA94Bw6pkK9ynflKO06AJO40FWmOBY+agCSi2VJ1E6JsP4
	YWm9Pj7E+ULrs2IoIFJCAHuzktzjKEjJmnCPmqiUlYuxIW045tyqqkdwAMeYHG9giBcdEh05zu9
	cA8k8CwR4Km/x1eFAKB5L5n5wH9dmLD9+J/UlFPOLzXevQyJIwL7kF4hyu807gCyZheYleS+dNd
	SHGHx198qDXESFi0yuWvT6z6wOZ2VP0Molgp3JU8NWkgse1GsOWll90o+zZYWJ4gK2mZG9wcJeL
	IwN9mJKA0rJ9ORNApi1/W/P+3dw3k85ksgqUCM4tAIVg0Bcj+sF3NPqY659Z/GdeWzh9KkF66Z0
	2wkVV7vjBiYpA5z0TZ2yP2bknsFFv26HE8tjqTem9zzegR0S0B1KxXjzZ/gqX5TqgVxxuWrLllK
	R35YH45047wAcbwB9J6VfYuueR584PD8tcGuLHy0mIUOn4e1rJQvdB7PMwQBd6HjZBt8xtippQ7
	CGM/0LUMGg8GkifgYOMLYIBOigeBfJTCJ8NZgLU3H2IRnUrpl2AXhmIZFfGyEvkP0yIM20rqAMF
	UMgRIutb9Y+lMglwrnUYLagnGrO9mfipKW0bl+yRZPEj629P79w0y7yEIvyX7E+NBSk2lVwXUy3
	LKv5txWL6vN6IuW8luzVZAFr3N6J6nbSxl86sqy5Usm1HKJDbHokrlzRaf7aGM+guP+xYwMrjsP
	EWPCDJz82XH5npzT3XI3QNPH1f5NAkdk+BBOerY=
X-Received: by 2002:a05:693c:2253:20b0:38a:c691:1a37 with SMTP id 5a478bee46e88-38ad4ac9421mr26250050eec.11.1798569904689;
        Tue, 29 Dec 2026 10:45:04 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm60529011eec.11.2026.12.29.10.45.04
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:45:04 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-oe][PATCH 07/11] libimobiledevice-glue: Upgrade 1.3.3 -> 1.4.0
Date: Tue, 29 Dec 2026 10:44:52 -0800
Message-ID: <20261229184456.3644234-8-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
References: <20261229184456.3644234-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:45:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135136
Content-Type: text/plain; charset="utf-8"

Adds collection_new(), collection_free_all() and
collection_ensure_capacity(), and generates UUIDs with the random number
generator of the OS instead of rand(). The soname does not change.

Add the release tag to SRC_URI and a tag regex for the upstream version
check.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...edevice-glue_1.3.3.bb => libimobiledevice-glue_1.4.0.bb} | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)
 rename meta-oe/recipes-connectivity/libimobiledevice-glue/{libimobiledevice-glue_1.3.3.bb => libimobiledevice-glue_1.4.0.bb} (71%)

diff --git a/meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.3.3.bb b/meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.4.0.bb
similarity index 71%
rename from meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.3.3.bb
rename to meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.4.0.bb
index 8c23b22201..40d05e95be 100644
--- a/meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.3.3.bb
+++ b/meta-oe/recipes-connectivity/libimobiledevice-glue/libimobiledevice-glue_1.4.0.bb
@@ -8,7 +8,9 @@ HOMEPAGE = "http://www.libimobiledevice.org/"
 
 DEPENDS = "libplist"
 
-SRCREV = "ecc0f1ba4fca96f3d7ef060b6c53f2e0bcfe829f"
-SRC_URI = "git://github.com/libimobiledevice/libimobiledevice-glue;protocol=https;branch=master"
+SRCREV = "7d99a4d752caa6e3554d8337b010ca959256dce1"
+SRC_URI = "git://github.com/libimobiledevice/libimobiledevice-glue;protocol=https;branch=master;tag=${PV}"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
 
 inherit autotools pkgconfig
