Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2609.1796458375904037251
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 00:12:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ns7QMg+D;
 spf=pass (domain: gmail.com, ip: 209.85.214.180, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f04e3bf46dso16119545ad.2
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 00:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458375; x=1797063175; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIijDFha4b+4LsXZ8z84MR/2KpIbxQJ+bOEoniuoLsQ=;
        b=Ns7QMg+DqfZnpRHqoEVpdvnoL2XHmdWoou/X/lewqW1Ig5o3fVT+lQomWgnQccbDSA
         +4o2m1Noc4lAhOSEgjTabokraZktuabtz+RoVNgyL++ddZ6XlxXqD2nj/cmDskRraOAf
         F5opjPlsO2O1RDspfk2SiESJ2kK6wzQdkn2BFOxtvYj6/G4zZMERYRGx+4vv+O9Ozswd
         Uwj1u/yE6XKIhXpAGbq7UAtSQhTjUElQ51NPdQLFHA2pWTPZFLbd2ux/SnFjfg9Wi1Fb
         BP4fSHkNYXfo66aMKotRv569hPtVjyJq0Ize9K/e0FvOYCCYW0YtZT7qEE5upw134x+Q
         8Gfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458375; x=1797063175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIijDFha4b+4LsXZ8z84MR/2KpIbxQJ+bOEoniuoLsQ=;
        b=FQztOxbEDh0Dyb7f0ihjqBrTRAJzGQHcYvf54VK5emIUAtZpLe6dTTOqI8MhtTGQZx
         PVRCjiCimsPpJ2EX4rEKiJ8gJuC0UQAheaTLDg1sXlqsrFQc9098UqwpESGNlfVuvTE6
         weZceyq71CjPAb5KAXu4sEhh8bvydG0Yp7rrQEbcxhA1puo7eeZQuhFEswm7R8DrjKwi
         Q8O4c4dLR6PHHUEnxmeEld2fA+f1UwDgXU3I+spDyfQvzL8o8L+kF2gS9XtHgSSQWZH/
         StUyn3aYAXmo92Y6wfackGpj+jQ6SkdWPzvyRONQ6Hn+uhigUCBuN2v/rRtoibe7dwuf
         ApOg==
X-Gm-Message-State: AB4q+uFYTfiBB0Mt8YWL7XB/BUTDqQ+xlPxpJ5wxNYRZueaYwwxeYjOs
	Xc28AA6nwX7wt+lblRiHWGEU4eIBhjWpYHx9tOTkmEc1SwPmNkE2g2A+KfElPKie
X-Gm-Gg: AZFdTZdx8udOQhqQ4dc9ZVyBdWEScS4cU5/g6DABsBus9prev2CxtX2CMbfoDn3W65z
	9yKrTLZuXmRprtYCaJfptVw3PvY7sU2e2/GFk7XwIig3Oobw7Ii9GpxhtUJyzNC/At18STOMLis
	qsqeyRmZgWRUIfgKe1vQdmz+rzk4lEIVu+R+KjXGc6MPe5Nf0Y1t0GEcA5Vbb21UM9qsgzXY/vR
	oO+bi64ramWMYCzHjj7iJH4+dfshiufK8S9fRtUuMHRP4U0TxoOaZ3rlt399OaXukTikBxEnADN
	rT6MqC6LTSfXMiXOD7rjQDV8oMr+/8d7OpBykJh24IL9rS3Rwpj6K4st839tMBTwQW9e2Xd61x/
	0gjnY8gzsxxOqz/5oY9eTmBt2/Ob6dezxCVF1oLZPaQpI6UTFL0iw52mYo4gTWLdvYiirel+NCa
	nGVfOdMkPgBXSAv4CNNx7IwGKO9YO7F565U3XvhC71AM+mKya8wU7C4INYTb4YFJi64r2nOk4i0
	uJVXPVS7VDFMmu6PO9xwPhPkjiB3T0aplEq6iJlycE05uY7S3AwEMi9gWY/I0xS9ciaYYkPTA32
	EACmF7ayuE6+LYU8PDltc8KULdQHxYQb+TS7bvGmrECfbbhT4sRTGioedrmjeH4jYEbGqbQJxB9
	a+d9+9uzO51PMWBLL6Ja+zg==
X-Received: by 2002:a17:902:e88d:b0:2e2:da4f:b2bf with SMTP id d9443c01a7336-2f1ba1dcf5fmr44760005ad.44.1796458375180;
        Sat, 05 Dec 2026 00:12:55 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.219.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm24187445ad.28.2026.12.05.00.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:12:54 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>,
	Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [oe][meta-oe][blacksail][PATCH 1/3] liboauth2: Upgrade 2.4.0 -> 2.4.1
Date: Sat,  5 Dec 2026 21:12:34 +1300
Message-ID: <20261205081236.3691247-1-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 08:12:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134111
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <khem.raj@oss.qualcomm.com>

Security release:

- Bind a cached token verification result to the verifier that produced
  it. The cache was keyed on the token alone, so a token accepted once by
  one verifier was accepted from the shared cache by every other
  verifier regardless of its keys, issuer or audience
  (GHSA-7x8v-4x57-72gj, no CVE assigned)
- API documentation for all remaining public members

Add UPSTREAM_CHECK_GITTAGREGEX matching the vX.Y.Z release tags.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
(cherry picked from commit 4cda3f39342dae94fe2436cfa663362025806573)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb}      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)
 rename meta-oe/recipes-support/liboauth2/{liboauth2_2.4.0.bb => liboauth2_2.4.1.bb} (87%)

diff --git a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
similarity index 87%
rename from meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb
rename to meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
index b189be45e4..1a27f65a32 100644
--- a/meta-oe/recipes-support/liboauth2/liboauth2_2.4.0.bb
+++ b/meta-oe/recipes-support/liboauth2/liboauth2_2.4.1.bb
@@ -6,7 +6,9 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=2ee41112a44fe7014dce33e26468ba93"
 SRC_URI = " \
     git://github.com/OpenIDC/liboauth2;protocol=https;branch=master;tag=v${PV}"
 
-SRCREV = "85da4346435aec77f2ff11b529f2c1e8e5033c44"
+SRCREV = "0357b81c69e4b564a27db7b92f86408cb7a50afc"
+
+UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 DEPENDS = "libpcre2 jansson curl openssl cjose"
 
