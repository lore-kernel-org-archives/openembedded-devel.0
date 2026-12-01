Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3071.1796092571028041443
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=uE5jGTuH;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so4308637b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092570; x=1796697370; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8eFe8vvKUsa307i5u1h6zacnesmIkfYk7szZ28n8IDE=;
        b=uE5jGTuH/fpZnQDvDcyQWOtcLGV6qJyjhiLfD+uK5IzXjd0a9xATV1kpiajGMlOnsJ
         IxZ5CIjSX8b6QRd3d+pehDE+zyZ70YWipyFumKlpBT8UAMyrDNgV0Qrvh7/ldyAyIOwJ
         is8couZAbnih1kY/n2z3otY2euut8iJuPR+9k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092570; x=1796697370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8eFe8vvKUsa307i5u1h6zacnesmIkfYk7szZ28n8IDE=;
        b=tosrOaxV7yIEm+0Br/i/lUR0n3Ug6vdgR7ZDeqJfOQxCPI7bdC9m3zfJQjw/BNkC8N
         jxTcn6OcjmugzehcmiX/FzUB0mLBco/VvWcyBQHtjg0WwYq2GGpNJhPiC4FYQof58Gfv
         ZD2HLBHNwL7OV/0aFlZM2b94BVgZdpOgerUhI5psvGrGw3HlD9QjjM7HRPuT+3TvIi/v
         GT0AT4RdnGPl5rOn8NulPFOQrpNNfDSffRoZ24CKvCj+FmchiZ1aTne8KvMEf+1Puajf
         I2SQmmYIaYLykJdTUhJbIPdXf+6DuGmUSm3Yfas49/9cecd/zRJNUIB6/xeGPEJeHyi5
         UeyQ==
X-Gm-Message-State: APuU4Z+p1ihhs0czeGkVHzgWsnrB+0sSLXb4Zy++duRc60Bh9VcxCs5Y
	83abJ1YsNFRQm9pW5ESf6HW5O5TrRz6IDGN76NxG7bQ5VRosDlIeEGGZYnvMK6uSWE0xwzKddtV
	IlEJm
X-Gm-Gg: AZFdTZeqp+hf8H/kmckTzS0A0W1DsBgsgpvFXenw9w5+/JxOvrsYaeyDgU3+y0a/oY1
	0gHSh6aptlqtpJl5XiAyaDsvPGniKJf6rfcjCzwcIZ0vGzJuWeZBLTSZQ+BlnAh1AH4z49FMJQR
	wL8o/hqfBXdU9xiEYy46cWvqLO9aB2kvinZGIL3kwvUFipN7qRvYiPgjw0Qp2/2FQ6DFmFuiQI5
	GjqGUntbkwBPlyOgQlgmuFpbWQtzOJUiTnzz9aAeu0nJW38YUWskZbjcPA1cUcv/lfqZCUGUH5h
	4ArP9V5zG2EuQpkl2YOxZ05Z1C54mM4KtdvByu6PXvyoKgUU6+zHWgn026EjpcLPVZqXyGq9dAZ
	oPmcCAQhWZI8xKKJnZgxqf0iZ/sXCsCWtFVlCTJ24VzcJjEhSHqRuUsxbXb56XWSyZpgznyEC7z
	edleuhF82C0SJhQ6rxlIR0bGygKkacbVYe/R8qhBHzhn1Z1sezMqaJZ64E4ehwu0Nf2mIIiAY9L
	y+NjlnxGWJWvWwqtB8DMYkIWP6iitMma1IkasrhDQ4QiA2qvsNmTyf1cXuhaS3yCOOTZkc+hbcP
	NqkbbXqgMLydjpCCr4ngJt2z5tcBJnzopkhauwWEWp44CCblkFs+BA0ZKxeXWzZ01N3oPN7A18b
	i3p4lj7AvmTYjIH2UEoUV1vb4isw=
X-Received: by 2002:a05:6a00:3c90:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8c87c09dea6mr31182185b3a.21.1796092570412;
        Mon, 30 Nov 2026 18:36:10 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:10 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 21/31] libmozilla-ca-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:21 -0800
Message-ID: <20261201023529.2821291-22-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133673
Content-Type: text/plain; charset="utf-8"

The modules in libmozilla-ca-perl need perl-module-file-basename and
perl-module-file-spec, but nothing in RDEPENDS pulls them in, so they
fail to load unless something else installs them. This was the case
before "perl: generate perl-rdepends.txt with perl.req" in oe-core as
well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
index 186ae18a9c..21952be77c 100644
--- a/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
+++ b/meta-perl/recipes-perl/libmozilla/libmozilla-ca-perl_20261105.bb
@@ -19,4 +19,7 @@ inherit cpan ptest-perl
 RDEPENDS:${PN}-ptest += "\
     perl-module-test-more \
 "
+
+RDEPENDS:${PN} += "perl-module-file-basename perl-module-file-spec"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

