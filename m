Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37453.1796059006357844616
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=rHAYjbVx;
 spf=pass (domain: konsulko.com, ip: 209.85.216.44, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so896019a91.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059006; x=1796663806; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pWqX6rT5YTvpN8CPcfaO7Qg5FvHeeT7q1TbcPAf1JXg=;
        b=rHAYjbVxc4z+kb7shaIKVc64l/9sKLUXC41mc33i+m3omFveX0GbevnCWh0g/fMFKR
         UgmZvtVdNWOaSb2w6c/1/9z6Gu0NGkJsZnXHp5qeSyljW1tEFV+CiurJwsTKO9edE+1I
         PbczgkvT7bbG8AbHfZBSx5IG2qM4J3UVtnDtM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059006; x=1796663806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pWqX6rT5YTvpN8CPcfaO7Qg5FvHeeT7q1TbcPAf1JXg=;
        b=AzP7a6mcosBTotqN9RSrnOFV4OpxH0S4G5CwQ9b4VrAmRvRucvZYY+liDS66U99xFb
         wo9+/d/53v+a8P2zoTbU0D4zeAltmNCFuSQV6cMgZCuUUM6btGlHrYUKdbEdFlevXUWZ
         ICWMDQUtYqHcOBTn31VJabvZcx2T68IqTzVklzdMqDPhi4HypHQRM1d3uGnoEjFPUzzd
         KNU94p40MGu7hQT6mtcvq1+OrSLOiP88QLSMCMZbv76/Ip8Xhyo17UonD9Ae28zhvHE9
         Uhws4fGaD08mLSxem9zXo2IyWcwGM2T+TKPkS/UYVEY9VY+wlkw7lxH0Z4vS3EXEB/lb
         sGjA==
X-Gm-Message-State: APuU4Z+w055KX8rCzmTcTHPBa1AkIob3dZujW0B2ZTI2mXGGz6b5tnpW
	Eb8LmjpC7VLm9EwWKxbY7Rn78qlRFt11CwZ1u3VcT/qA5LnmnYgFhthCzJ1bh7Xpr9oK0HRSGB6
	tnVIb
X-Gm-Gg: AZFdTZfgF/TBZIz+kHvMjA95ucVKPoFYqOCwA7VA5jkoENRixOxh9O4Te/wZDN9zQAI
	ZqFShyPLXXYoXVMKjajCFoVQyPq5tubTlJxrw+MEEzK1mD8OD3fvbFdInqqNRLJoSPjVSfMvTwT
	uxKnYXUKy4MlxXmZTq1WFfwgA/VnMfJRjXy0MPkK4HyeHyqWgJB17Xi+6Ak5nAI8TaGBRr7ntZ3
	8Q6NaJvKSgFxy+1eW9NUDUs5xUAMeiozWI8uny41dR1IORcI1AlmQr/5T/ZaLXVGL5E/meAT/OP
	8y5D37vfN8heqNYaPrPLzZcviwS289f7n/r9+qKZTdrFEY6g6rYbg3aILw8Rpjahhi+r22DKA4j
	tx75f0rJIXoxOiMJ4eENRBmD/IpocR5tLEzZTO5rK4WzbYYOMp4lIb6mYPrAYtUA4DKnK2R2MAo
	4GkMXVgNJAqauwKi2YJX4/d0F09hzG+WSl9lWgjj7koq4CsJH9KPL9sEuUsRA7T69qJ0JPMQ/Gr
	0kNTp5Gd0TpwpHnys3PuFEOrhAT8pk8WdoxIsp4Wy+CgykPApwgVtOJfG1GTjS9KumbnSn14Eel
	+Ptnk93QPbRfoDGP5U7iaZY2xhUcM/T1cChm7uKic1nH2AEeIF0TPyvm0yci/Jwcc1tf95ohUtr
	4YRfqdLSRLbvkeRE1BDmp/7CyuCM=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr33755514a91.2.1796059005538;
        Mon, 30 Nov 2026 09:16:45 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:45 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 07/10] libtest-deep-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:35 -0800
Message-ID: <20261130171625.722642-8-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133582
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

Test::Deep::Hash and others use "use base". perl-module-base so far
only came in indirectly through the perl-module RDEPENDS that "perl:
generate perl-rdepends.txt with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb b/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
index ff0f696177..47ada02b34 100644
--- a/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
+++ b/meta-perl/recipes-perl/libtest/libtest-deep-perl_1.205.bb
@@ -35,6 +35,7 @@ S = "${UNPACKDIR}/Test-Deep-${PV}"
 inherit cpan ptest-perl
 
 RDEPENDS:${PN} += " \
+    perl-module-base \
     perl-module-dynaloader \
     perl-module-exporter \
     perl-module-fcntl \
-- 
2.47.3

