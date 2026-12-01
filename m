Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3064.1796092559931913970
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Aow0nmX7;
 spf=pass (domain: konsulko.com, ip: 209.85.210.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a9f9473029so8410184b3a.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092559; x=1796697359; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTHzg8OwTu8+UW4c03IYNr+KCB4Gl9MQYY17ZVo9Fcs=;
        b=Aow0nmX7gbKLgTlEHKX1oFC6VdkrpQlAnPq1jUPclgZG7SwmWBITrEMMEaNpq/Rwn0
         bpHRKofNRnd482j2+q4YhfLPMJY2FQ3uGJoAAb2NnMsCeHK2isDDKRnSCfiJ3wjzazP3
         HxdM9DYhBHxdjv2w9q6yJB7Ro0/0YLoidbXos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092559; x=1796697359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTHzg8OwTu8+UW4c03IYNr+KCB4Gl9MQYY17ZVo9Fcs=;
        b=QpgcEu5yva9ZGTld14i1YZKQQhZ0nVXE7O9Nx3UFcAF1RNZa2p4tCgu63FP9YUkWj/
         GxO2qdKYF0KTiJYa3Ea6sg5dp3nNCea191ybYQJKBW4pH88zUwn5be7VRsoICD178mAG
         Ze+Ou4Rky9yisN2B+W0PuWbqm/RU/115xx0+ur9RKHE7zeDe8XP4mh4S/Z/TP+Va2bP9
         3ZKDFXqfM3Ou8sn9VOrEoiQxtFC65V3nprI5BCZr98AEysV7WA0GyITVDuKD1oNIQ9K5
         ODD9Tu7yIoPx1TNGiY33QahFoCBkh9QMKGP+nIrFwGQRIHwITf+QgBUj6iLm5SxAxv+R
         6VUg==
X-Gm-Message-State: APuU4Z9+eePnXCaS4AEhsHNrEKVVErDx8LIsE+fs5VpKFeyz6U4QhqdX
	PZYvTgj/bAbNliwHCdap3adzbbPOKzodHDdC/I7SJMUUlMcBVYTUS5EXZvFlDYvYPzki6YdB4mq
	CEhdx
X-Gm-Gg: AZFdTZfJ+m0cY4dlghwbu3kvnswswXK8uWfi5qVDET8Ox9Bunmtx7KtHJOI3s1bGC16
	NwmW9pQ0oN5dkndOl4aMQJqWVZRLs0FlEQhTXW784mVCXiwjCJBG+DZIqjYQmQI9v0dv3tqXpHf
	Uj257maA3k67IlYVpGHdikylg/4F6g63JsO5hlHI88ShGCN2QFUQi1HWroPjVAz0P4Mb2hZ9KW4
	aeL0OC5nigegd8AogthpJkgX7UmkZQEseD+rGb215bbHhJFl/2P3+JMv5LKwvNyNV9lGIJTTTSk
	i/jAcQKx0FLvw19GZK2X8tUSrdKvqK6tldCmQLDGehnrxjb6JK4L981KBJfFlSYbjOeRfUWSjUT
	1N0s06KIirI40i+O9vVbZxRwDXvXXYxl1kjCrE4cH0HL2YWRuDheC0Z4UnPsrUNsFynBXniwrVR
	kO01f7Jb9fT4HPtM8TacFGRCQDr3DYrdHihNdAvyHhRudj9zcY8BvbfIoHDZEnIK5euUqGv0lTj
	2lTDypusXSt5qCtFZUbGK8nA+xNeFyIH/kEDd6SO5Ti5TYDDQgswCwIwD9Bj+xJ1Q2x8pRqzzT8
	A90iw2l4VSUv2L9VaH1rHX7tSRtcZveM2KdkM7eiNeN9SQpZiOrehJjObx446dpDzKce9vynf4i
	yniiubRdX3AvxNg8tredm1d1yI5c=
X-Received: by 2002:a05:6a00:9084:b0:89e:37b1:b81e with SMTP id d2e1a72fcca58-8c87c769d26mr35019405b3a.31.1796092559306;
        Mon, 30 Nov 2026 18:35:59 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:59 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 13/31] libdigest-hmac-perl: add perl-module-digest-sha to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:13 -0800
Message-ID: <20261201023529.2821291-14-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133665
Content-Type: text/plain; charset="utf-8"

The modules in libdigest-hmac-perl need perl-module-digest-sha, but
nothing in RDEPENDS pulls it in, so they fail to load unless something
else installs it. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libdigest/libdigest-hmac-perl_1.05.bb     | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libdigest/libdigest-hmac-perl_1.05.bb b/meta-perl/recipes-perl/libdigest/libdigest-hmac-perl_1.05.bb
index a269a335c8..3fe840d6e6 100644
--- a/meta-perl/recipes-perl/libdigest/libdigest-hmac-perl_1.05.bb
+++ b/meta-perl/recipes-perl/libdigest/libdigest-hmac-perl_1.05.bb
@@ -6,7 +6,12 @@ SECTION = "libs"
 LICENSE = "Artistic-1.0 OR GPL-1.0-or-later"
 LIC_FILES_CHKSUM = "file://README;beginline=6;endline=9;md5=6321739e9ccbf74ee5dd2eb82c42d609"
 
-RDEPENDS:${PN} = "libdigest-sha1-perl perl-module-extutils-makemaker perl-module-digest-md5"
+RDEPENDS:${PN} = "\
+    libdigest-sha1-perl \
+    perl-module-extutils-makemaker \
+    perl-module-digest-md5 \
+    perl-module-digest-sha \
+"
 
 SRC_URI = "${CPAN_MIRROR}/authors/id/A/AR/ARODLAND/Digest-HMAC-${PV}.tar.gz \
            file://run-ptest \
-- 
2.47.3

