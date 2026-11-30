Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37457.1796059009605823461
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=g4y2/A1X;
 spf=pass (domain: konsulko.com, ip: 209.85.216.51, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so4097279a91.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059009; x=1796663809; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5183I9amIU7omqbh4Thf+swLAYcp/y7ZCbn/Zx4eEVM=;
        b=g4y2/A1Xi5Ujkpwvmdi1DYm8yijemPRmNJBcpY4vuA/CG4BRxf1ue33PAtgLPlBWEw
         HwievQOKN8T+z0ffrfChqbpH/TGMC/Qr2aFCV+fGs1d6I1T92Yv90WHlVgLhixK9f9Pq
         /tezoBzxT8RDniWxX38T7r9y0W/VNnS+KuqK4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059009; x=1796663809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5183I9amIU7omqbh4Thf+swLAYcp/y7ZCbn/Zx4eEVM=;
        b=S7ZXj08184egxiGvr9OMXPckp5hsDFpAUai69bolzPi10xCsaSq6XNj8gf3KHemsYx
         YwvFyBb7V5bY4xLe8fyts5LFPqThmsGPk4Unm2Q7gV3VMStcK9VQRV0IV+RmJYPmF22g
         k4vZfJSo5vosuceDCVDbKUkEb4HyZKntJM/AZCnh0hvH9mvc0VAgF8QOqU9bDtpspsAW
         QNKPnyIEtdYl3UNEPYoVg3mF0hfFZGC5QQSWAk0dtRIXygi5zrxOGmC3D1eyoW/zQHIe
         HpRu0N5pSM15PCDYzwuePALCQUqXlw7RroDJJzKUWUo2Mf95+zIq8fCTpYUaxqOVtUvV
         VBWg==
X-Gm-Message-State: APuU4Z/6jEhIKeaFwX4EeuWcQk9h7IiEoyJ/+AjzSW98BCd6C1X0o+te
	QSOdM5ZNJG5NwdKS3f4dJiSN7szYIRa8ghQuxMec06WtQnwIc84UoFF+oO0mz0YFPPSU229OvsO
	knKNJ
X-Gm-Gg: AZFdTZfrjcs2v/LMZnp7RdnHAsBSWPdthVcaDqsb8sK2GoAHKOV6/BKFTF1k82xSugP
	k9WhBlErDu8A6z+0mWX/Cp2qF7e6xJqaOi91W6fGh0Fva8My5HAZK7BoT5T4ep4ICxOrB9zTs30
	rN3q4IE5KoZRqziW3tEnT7/GXHtoX/uRKwQ7n3DEBXrqS+j5EhbCu3b8j2syUHErjt7RuZ6oLWp
	uzO9e44gnnN+ZmtYKO3fqPaiMDsBIkuI5+VH/Ra8ZOZuTcpImu4OQwgPp4Tw4Ivi6ZtvP09Opgj
	EnHYRGZqzMPlANwKSG+L2dDbOpNZz9k6a3hrRYkLnrVaS2Zrx04AuUDYOkEJ1fqcJ3OCgo2JUCs
	3Mj/FVA0zPLgZJ1koFgMK3LiX6JSrtfdPdC552XhnBA20K8QHQamiUfQMPea/Jdx09IjNfpBA9e
	da3aOmkYQFZ0iPNB7KqwuB29TxmpC26/wlSUx4H3rJ3tUuUMwdF7QrnQxwrxOkdqGbR9MSaSy5h
	c+4vmZYtJlo1OAjmM3utepuV9GLCdnKa2byOGdtEeVIiYZFiQ7lPN7Ba7W2O3WkySKhekrEJKPg
	9xp9wl6eC9335YcE77mdOmh+HitjUMJQtJVVel7ApLPlfzz8vftUfRzDBk8JYWl7sHEOCfPiTyn
	ulqW26OkDFlybBjhSqIcbwfYqA4s=
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr31449671a91.47.1796059008809;
        Mon, 30 Nov 2026 09:16:48 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:48 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 09/10] libxml-libxml-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:37 -0800
Message-ID: <20261130171625.722642-10-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133584
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

XML::LibXML::Reader uses "use base". perl-module-base so far only came
in indirectly through the perl-module RDEPENDS that "perl: generate
perl-rdepends.txt with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb b/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
index 91bfaafb07..e8b6e8d2a8 100644
--- a/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
+++ b/meta-perl/recipes-perl/libxml/libxml-libxml-perl_2.0213.bb
@@ -17,6 +17,7 @@ RDEPENDS:${PN} += "\
     libxml2 \
     libxml-sax-perl \
     libxml-sax-base-perl \
+    perl-module-base \
     perl-module-encode \
     perl-module-data-dumper \
     zlib \
-- 
2.47.3

