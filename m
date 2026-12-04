Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4233.1796376401948284746
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 01:26:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Jr+LuH8m;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b520f1604fso400567a91.2
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 01:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376401; x=1796981201; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r721/T2ik68xKfuAkc5C0EXR6+zVfDTlJSFWOQePBgY=;
        b=Jr+LuH8mVXUqGB0EOMh2dAvOC8U6VqZ/2zdSdoTlOX/iAD4x8S5DNthlJdSvWESOWH
         5eZ+zJ8LNkWa9gdF+13A8hzc9tT3ylICmohoXPt2oUuaPd8ixQ23sHhblh4ldUIaDrrn
         oApUtnY023nDJaUxbh/kSBsxAbZ2Vhej13aBkInmXn6NJ48UdGsrM5cwiphthsKjyoQ8
         Fg4gzRh8QnwjfLNo/SQLHPiUnTRu6N8z0oc6sWdUOmE2paXAZFxEMnVJhqYsT4a0v7FU
         r8rMykRMH4Gdix9kslMfmfkOYYYcmCq58saNxfr9EadmX7YujtvaHyH/n4oK46NyvjMV
         VtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376401; x=1796981201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r721/T2ik68xKfuAkc5C0EXR6+zVfDTlJSFWOQePBgY=;
        b=QVP8A2Rdfd9l1WZ36UeUQ109IrHnOtUlVbaAM4WX/54DGZEYj98yMmea/j0qRjZ50k
         q8ti9gK+TSFPbDQkBFHzkC06IMuSIWADr5JT68Pcs7VgBd4bYronq6sR3LzIlb9k7H29
         wDo9IZIZ3JFPSwhHSvGkXNlmLCVYnbZ66dZWnkWazKIHnpJ6AxMVvQhJJlIR6BfzyuoA
         Sbzw0zTU4At2JNM4Ylqpnluf+j/865OMHsH77tY0IKjItNQTmfnlvqLqZTRMzOfszFAZ
         ExN9u9Jvh6opOj2XQmIl6RMWEFrTjp5tN46o7TSHmBpSSph98oSKHGaCKRJqLh5T+BlP
         0TnQ==
X-Gm-Message-State: APuU4Z8lrJbFOwQIIiQyMCiwekZv6QCNh6Sp7o/QhZTRip4iigIzNZeO
	1rsGpnNzEBQYnRUXLhfQiXvsWf0uvHj/ccMQE/UWoeDkMj8xVDAZTKlM4BVqnZbS
X-Gm-Gg: AZFdTZf+U+Jvm0RYC31zTnfAh1KRsMxPURoL+saCwKJ4yDDwYA6UUDqEohnauRYtXdZ
	vmbdZSDlK73zztThzhAvdy9IHO6WUPe3Q2ClpAKdLGUvY4MVEaSBcVvDW4SjTlWBcOMKwFbY6aM
	IsmrMU18padRGqkJHcKj4rlJz2QtwRpSiqDcZGFWbS1uVeMwjuNebIe+YF3/Q5hkJk9mvuObAKk
	7CHGaCN1canNLBp1+BeS0cKW59muVegiWNiJndjjR5lmY5bdA+TflP9Oobee0hROjDGWnu1Fa9F
	rzIO2Hlr8isp5RSrr+zwj8ap+vqG9c9C+8gi6TFHpMapcNmbPnwaDgxL/T+VCYG5ISOGsPqovyC
	/El/PYExmqbVoWx5Yp8eFpC2TQOzXF7mAjZyRJfWW3YJRxn4o9P0FyEwMRtNhrzUDw6d1OrbYEz
	DIdM0kt9FtPKcYN2sPUwxCi7M6begwAbXkdmZZBfjd+aJG0LN00j3TCX5nXdL6FpM8Qm175kN/h
	hrznjBGuMgFxQ/Hq80+jd6BN5+gsX+C9/9YAVXJNmLJbpV1eFeWI4P7CLipgH+Af4rs9BA0r55B
	EGm6C2xWCZ8n8Is6AOYR+jYrgphmFwqaIkb2UKB33C00/W/r3aZswaC6nX66gSsEs+/6u1Usqyi
	feXJNwts20oTaOn+faPH7ow==
X-Received: by 2002:a17:90b:3f0b:b0:3b4:574:3bd6 with SMTP id 98e67ed59e1d1-3b5e06fcc00mr1160362a91.66.1796376401336;
        Fri, 04 Dec 2026 01:26:41 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm8472029a91.12.2026.12.04.01.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:26:41 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [oe][meta-multimedia][blacksail][PATCH 10/10] libheif: upgrade 1.23.6 -> 1.23.7
Date: Fri,  4 Dec 2026 22:26:09 +1300
Message-ID: <20261204092609.2479561-10-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
References: <20261204092609.2479561-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 09:26:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134026
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Refer to changelog for behaviour changes.

Changelog:
https://github.com/strukturag/libheif/releases/tag/v1.23.7

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 25d5d0d4cfa5d1c5bcfd6b9a3fb79dcedce94ae8)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libheif/{libheif_1.23.6.bb => libheif_1.23.7.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-multimedia/recipes-multimedia/libheif/{libheif_1.23.6.bb => libheif_1.23.7.bb} (96%)

diff --git a/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb b/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.7.bb
similarity index 96%
rename from meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb
rename to meta-multimedia/recipes-multimedia/libheif/libheif_1.23.7.bb
index 1bffe00fbc..df1aaaff72 100644
--- a/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.6.bb
+++ b/meta-multimedia/recipes-multimedia/libheif/libheif_1.23.7.bb
@@ -8,7 +8,7 @@ COMPATIBLE_MACHINE:powerpc64le = "null"
 
 SRC_URI = "git://github.com/strukturag/libheif.git;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "f81f28ac014b1c28dee483ac45b72c6b05bc421a"
+SRCREV = "12a259a5882dd99d45ec5fc77e296a3b620d1e2e"
 
 inherit cmake pkgconfig
 
