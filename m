Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37447.1796058997963595292
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ZT3DMIhk;
 spf=pass (domain: konsulko.com, ip: 209.85.216.45, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so3548953a91.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796058997; x=1796663797; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fdht0umZcRnbujES2bFyGlQO09Q49UGiU54hlsASZwI=;
        b=ZT3DMIhk8rlNSFcTnpa5AKIzB7nNtlN2WH3kJOLkbzxqruR860jKFXoSbULWgUC6q4
         jkwyY/Fex9L0yBzjz63DZsFRP8pARd2FMbQjjTPvXuEZ+x9eecwWRqpLEOfq7u5cAMbx
         iQdUlfhe+y8dsIfUxucvtaxz5psUKB3Xys/HE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058997; x=1796663797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fdht0umZcRnbujES2bFyGlQO09Q49UGiU54hlsASZwI=;
        b=VGnmo0ahX7r/LoBUTAEUJAV055nHqnDh5IZD0Q6Iz6UrekFels7DlFwR0c/Z5OhEk3
         AFJtBR4IigBsjo+84KWgWdjNGcX0osmdFC6QWo3F4gvx8ixUaKfRb9NcWNBbMrBxbdRU
         A2IGQtNkRaSAB8NCKpBwVwatx86YpsMw8FIUBBL0L8JKQciFzOuBidwsC0q46A81HXT3
         xHSiWZmljMwEHKu4MHr9xf2hYIhCoar+MDmpmZ0MyQp+qFhJXprP/G43QFL6udL7qThU
         E1CS2D3PebVXEcAItdHliHRsZ4u/S4sccyE/UKAKaPW8kUE8yUQyfw9etAxYQGJeIF2i
         ZMww==
X-Gm-Message-State: APuU4Z8HMSn/e1V2xzFs9+LE2EVLG2WSBVS7Dti+HMeWrcfcnmAFAg43
	8PS32jhoxt1r3hDLM4/4plkKVzCF5cyirRHG/UTjg8SutAe3S5elw/5hIpCZqlconVR1PW2N5hs
	/AK++
X-Gm-Gg: AZFdTZcHQ5WRmIIbyWfAfdRtrLpuu492HqT6pZcH1+kVMYPal1jhxuusIM0vq0mIsbi
	sP1cMka0t5WCCxdalokmxnii7X9bvmuBA1fBWmtZoqKwDBunJ9NYjJt8mzyUmHgTh2JzEcxYzjB
	HfuYjm6Z5g8dsBak2Vyy/KEwEPznpu+7//RxUdJKPlajMNm0+n4omhL1wfPfZ7neZ4WX3AmHa9W
	3FGAG2vu04K6QQnjrcncbjNF1AJxsDYUii/t39Wanyb7EJo3L9MARkvpuWBFUlCnzP/PtRdVVvM
	LQ4JCs4/QQ8q/GM3tMlAutGGnKmDLQucIBOKJ42ibyxKCTKG3HIgVypD5iUNAiPODwfCktFPPcR
	D3p8s+7CbtM4dZjdV44QGHlwPNe+oAIVtV7ein2JAF1+S7THEL7mG2rH+txkZxHZckccQqQfUHi
	PpwvS7iA5lPAwQ3qIf9vmExO5DxZTXRBXJFSXGUBL0e+bYWwdgRg8ZJBLDs5stRo1dHSbI8vysh
	g6WAwD5JNMtdaqlzbDmk8QQe0TyHZ8EGggG0hP70tpUl/G8EqawRNZhHM/fiz16bymkd4/Cioqz
	91cRLX8PIVLrGmsx6chaUzJLgR8qaU7f1pUtlF3FnHhJgTuRa4wIqGC5jBvQ5gNL9c7UHi5JBXP
	+xBHF08lZKxmJtbuvPFhhXr31+/g=
X-Received: by 2002:a17:90a:d44c:b0:3b5:48a4:de0c with SMTP id 98e67ed59e1d1-3b548a4de26mr9926271a91.51.1796058996970;
        Mon, 30 Nov 2026 09:16:36 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:36 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 02/10] libdbd-sqlite-perl: add perl-module-base to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:30 -0800
Message-ID: <20261130171625.722642-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133577
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

DBD::SQLite::Constants and the VirtualTable modules use "use base", and
so do the virtual_table ptests. perl-module-base only came in indirectly
through the perl-module RDEPENDS, which "perl: generate perl-rdepends.txt
with perl.req" in oe-core regenerates.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
index 77b8352dae..cbd51a8ea8 100644
--- a/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
+++ b/meta-perl/recipes-perl/libdb/libdbd-sqlite-perl_1.78.bb
@@ -26,6 +26,7 @@ inherit cpan ptest-perl
 
 RDEPENDS:${PN} += "libdbi-perl \
 		   sqlite3 \
+		   perl-module-base \
 		   perl-module-constant \
 		   perl-module-locale \
 		   perl-module-tie-hash \
-- 
2.47.3

