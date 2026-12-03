Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5474.1796265612876290084
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 18:40:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CvSmcH7S;
 spf=pass (domain: gmail.com, ip: 74.125.82.172, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386d1859e1cso457202eec.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 18:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265612; x=1796870412; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wxkzoUdDqR+Uuf+y0PO8ZMjCfOExOvrHHX+mHL8f154=;
        b=CvSmcH7S/CTIYjdVigSAZyEdZDof6OyjVgrs74Eyuhx3uucbGrTRIjNkVvWBxcL1G4
         JNzdVNTmc7F+Nh7wCxfIhP3SlBVwJxukvok2Q+G17ClvwfTTbKPC9a/D2pS8LhT81lFH
         BVP3SCzIwuHuGEg9+EXkk0pvgFMXuh6u8RjmYH6WCksaxC3bDUDGCNrkY0BB2K5BzhNW
         jGmCHjhvo5iYpWLHCqdRbLyxx08Ncd3Ryw+zaM3M/7T4PoVJmmz4fWfBtzDjP4heNL5u
         szxqYitc+LCk7W+bN5W2xFV4Y9I43az1MQa1ZrwDB59zYmzLpavsfyKzh05VopA05Hau
         aiRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265612; x=1796870412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxkzoUdDqR+Uuf+y0PO8ZMjCfOExOvrHHX+mHL8f154=;
        b=szDu0PMDvh+uP2QN6YsIyqn7w3P9S31p0EPXLkxI3y1fTs/m2qNSCWuzT7M4m24JmT
         5R87NUt8tinUHp+w3iausGKIVRHLocdYIiZ0et2+KR5F9Pjmsaqli/JVjPiwmo00b3OL
         ahmtKcENwgLDqIKxXlkcZwmBrR+Lu5is59hC7p0Y5fQyvRtgIUPxs/nuPLonR+EcFH9A
         B43y19mLpFwH+CqCrRTJc3VdV1BzXdQt2otadbAte5zv+CW1Yqs+2RXSS2wXl33Dmxgn
         7d0qyR8mPxFAT1HENdLwGSg8dFCR51td7gcsIJ/o9Cb+cCkqcMvugDGabi0EDZdJ8v26
         Yh1A==
X-Gm-Message-State: APuU4Z+aTJQI/8/HlZzb3i3IrzvNFvBFBMyWVFeV+klenp9Y+uUKnxLt
	e9Es9IV4ij16r58aAPRal3qghnqT/U4mOHnOd5uwj3KG15jZ3kCcylsTDgl+9+/Q
X-Gm-Gg: AZFdTZerP7rZxjQ1uINE42HVv9VPn9zJdfTIBO0b6nZ1YUOyFqeL0bCFXUxtqmIrQOE
	38mbgBznQvV05mxy+T4NCbDlsabp/6IoewNqoE0aXZk8xEdDIES6WeNTSzZB3dMnEsxlifYOdPs
	VH837ASoMgahP82G+sEiQf3qYQirDRLHO4FVfG6ECyXZ/6W2FQkB8Q9hldCqGlMqhUo1mSes+aE
	BNOnOJzDk09vj18TGsqd/XgzmRw2kSQKdl7JMFS8NJn4ow9QulPs+88l+jqGtMs1QOGGn3+V9Zf
	hghltmLINiNhvPmwVDm3VWTktzd3NQomhPcyOg5FwbHOt2+kz8N+cqLMKMfStLXObpFQnKWZpky
	psChTIRGhu1rlv7ED5k2JHo5OUTt3qh/IR5s4HDwmtccECsOPYzhoCUM+tipFE7v6rGeKHtvg/u
	U+hIqb2W6KBX1OuZQFnzBTXxGNg4RMIXZYJTd8yVRJSwO/EsYfxvmZAzcHExFhKO7Z9UCvG9jPX
	BVKyE6arAYANFTz11OqHsPRbLRwFh881fL/UrJYrqGS0KVneISCqjJ4mOYgfusxnJiSu79YjWtc
	6AYEFOJVkT/RRFvbOHRi98qL+rMajtHzIDr5n7mpY6uKsNG+MXElz89iof0OjsfIOwcOcBz1r08
	kmyCzPWOW65gqXcTP/zRPkOMHhEPvPn68+ExtZ4XETXmiYXa7fykJq1f5NxHhSHRgSPzK+4llwQ
	G3JeiKHNoQH/jyiyb0LSU+5kyRZFBQNKM6Xr5D/hmZrmHNxYoLDUZp2fqov7u2Ta+M2PsQ0qqFn
	ZJad4V+mNy/P60UOD6LtNbBgA/qaYMoTTkvmIqIQGOISUzWU/1E88JWMURbViBmwybB/EXjSeOZ
	cEzv6w==
X-Received: by 2002:a05:7300:828d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38742c249c5mr675367eec.11.1796265611854;
        Wed, 02 Dec 2026 18:40:11 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm105731715eec.1.2026.12.02.18.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:40:11 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH] meta-initramfs, meta-python: Align layer.conf with the other layers
Date: Wed,  2 Dec 2026 18:40:08 -0800
Message-ID: <20261203024008.2741996-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 02:40:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133851
Content-Type: text/plain; charset="utf-8"

Give meta-oe-initramfs a LAYERVERSION like the other sub-layers, and drop
the stale "(>= 12)" version requirement on oe-core from meta-oe-python:
oe-core is at LAYERVERSION 15 and LAYERSERIES_COMPAT already ties the
layer to garburn, as for the other sub-layers.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta-initramfs/conf/layer.conf | 5 +++++
 meta-python/conf/layer.conf    | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-initramfs/conf/layer.conf b/meta-initramfs/conf/layer.conf
index fca26b2000..d8c7f64acd 100644
--- a/meta-initramfs/conf/layer.conf
+++ b/meta-initramfs/conf/layer.conf
@@ -1,4 +1,9 @@
 LAYERNAME = "meta-oe-initramfs"
+
+# This should only be incremented on significant changes that will
+# cause compatibility issues with other layers
+LAYERVERSION = "1"
+
 LAYERSERIES_COMPAT = "garburn"
 LAYERDEPENDS = "oe-core"

diff --git a/meta-python/conf/layer.conf b/meta-python/conf/layer.conf
index 55e1238449..c12c67bc8f 100644
--- a/meta-python/conf/layer.conf
+++ b/meta-python/conf/layer.conf
@@ -5,4 +5,4 @@ LAYERNAME = "meta-oe-python"
 LAYERVERSION = "1"

 LAYERSERIES_COMPAT = "garburn"
-LAYERDEPENDS = "oe-core (>= 12) meta-oe"
+LAYERDEPENDS = "oe-core meta-oe"
