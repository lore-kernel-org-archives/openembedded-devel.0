Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37451.1796059002983571775
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 09:16:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=HObkkv4W;
 spf=pass (domain: konsulko.com, ip: 209.85.215.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cded697ba49so1345093a12.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 09:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796059002; x=1796663802; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUvSv+p0ilpNsFH5RLD3Z0N6N3bw36XSZipFBZyvKVA=;
        b=HObkkv4Wj7T87sawiLFBjqy+wYD9IFPltW/56aO61+dAbBOGgb9AQZr5NzfTzZjSDe
         oaQ1Z++vDzuQ9O91hsnTrcapaspN3thi0UK7rlM1CHQ1qMcq+97GFfAVpzMJMKYobtHl
         63i4T8ytO3+ircnxFKKlmtw2kvG+QcQrmPFVc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059002; x=1796663802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kUvSv+p0ilpNsFH5RLD3Z0N6N3bw36XSZipFBZyvKVA=;
        b=D+mgbR7OfjEbQgguzhhY8sYWMSymoVn9LCEJTX57stQxQ6hg5ZQeBsU0OCU5FVtssz
         E4XYNj4dKxfREej9fACr13+zP6bqudjpHm/kedia/v6FOU772hfOQ92DvYoBfBS/Q+TI
         ce7FlI1uq53i+1G4vU5p9A5XwL1t8t+oKQ84Mk7KzPv5uhW827QFbe/Lyh40IFRhF0c3
         210U0/Iumtt5fGCSaXt6YUKq1uUC/ZS8VK62tJXyszoi6CL4JjxM93qMn4fmmPf0B0Ad
         +h4F60ND76hE+ImVPf1td5V4SMXwint9Sq4vh0Mgl4K/Rp1JtJ8bQ6REcWhGAGBC+o7B
         4UQQ==
X-Gm-Message-State: APuU4Z93L/L5soc25EFhWUDES9FTskKiZ5iJn1PJ4HoWkjRmicRsGxoE
	kCfMIzKCcIzNQV3MQdsFHIIuWRShjXPo9MD7xC3l+/U9RXSq3y47nNzXmf2Yomek4OjTBr/ztOM
	dzA1M
X-Gm-Gg: AZFdTZcWRMqDFSzD17KtyNgThuqF4VZzHwNbZGaCCOsWFHR2FPI4hYrbSJ9ySGxhGRA
	73fOCmLpGplKXn9oYYshAdVFQxpsKe7ocAT46FG44pjU1Iwu5foU5z4vlTC7u2x5wEOOwHPRfIM
	XnDRDTuEoRdi04PQ7ogdYpjQsPp8302zbRbYCbbK6yjLFWLz7aC6PF/qB7EEgOiQgmOePdzutx9
	W3vGBCaAUVHWHexjMfLPSPHAc+2lJx3ol6dFo7sWWau/auXiW5Y/Trfo85OKGcnEoy5GXJuPi46
	cZdLkfC+ezRp1GCuLq2qpt7S/TgSCP3zO9ozpP2LE917QsDHXrdHUPSe+cCY/HB5WL6+ON+Gcie
	870OhVmaKdOK7uxUGDp6ZqH6tM1FBQ9AZa0cVECFzqYTN+RQ6zWi673s7eF9yoersF14SWeihoE
	/3bz7N/FQQ8VgmWkS7WFqKnX5S41PbcUmDH/+mrahOTzFldrw3PUwuqXyDatd68cbmwlZKTCHOB
	9EF/cAu5dIc7L4AFlGYn7b2x8a3ICgJnVKCwXynq/kn+oWpNR2S+HskF4ptsvTcM6RH2BkjiMsK
	Fu+gehZGNA1968mAgexI7vmkDAyVo4svbbbcuAyZvTQm3C1QJQCkSW1aK58OMlpxClPjZ3iraQQ
	9miiwIPhztKYOngT8VuX3umr7dRI=
X-Received: by 2002:a17:90b:17cd:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b41c95f65fmr33245935a91.56.1796059002189;
        Mon, 30 Nov 2026 09:16:42 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm56414452a91.7.2026.11.30.09.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:16:41 -0800 (PST)
From: tim.orling@konsulko.com
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 05/10] libdigest-sha1-perl: move perl-module-dynaloader to RDEPENDS
Date: Mon, 30 Nov 2026 09:15:33 -0800
Message-ID: <20261130171625.722642-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130171625.722642-1-tim.orling@konsulko.com>
References: <20261130171625.722642-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 17:16:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133580
Content-Type: text/plain; charset="utf-8"

From: Tim Orling <tim.orling@konsulko.com>

Digest::SHA1 inherits from DynaLoader, but only the ptest package listed
perl-module-dynaloader. Other packages got it indirectly through the
perl-module RDEPENDS that "perl: generate perl-rdepends.txt with
perl.req" in oe-core regenerates, so without it the
libauthen-sasl-perl, libdigest-hmac-perl and libnet-ldap-perl ptests
fail. Move it to RDEPENDS:${PN}, which the ptest package depends on.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb b/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
index 7ef855e7f9..27ee58f821 100644
--- a/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
+++ b/meta-perl/recipes-perl/libdigest/libdigest-sha1-perl_2.13.bb
@@ -19,7 +19,8 @@ do_install_ptest () {
     cp -r ${B}/t ${D}${PTEST_PATH}
 }
 
-RDEPENDS:${PN}-ptest += "perl-module-dynaloader perl-module-exporter perl-module-test"
+RDEPENDS:${PN} += "perl-module-dynaloader"
+RDEPENDS:${PN}-ptest += "perl-module-exporter perl-module-test"
 BBCLASSEXTEND = "native"
 
 FILES:${PN}-dbg =+ "${libdir}/perl/vendor_perl/*/auto/Digest/SHA1/.debug/"
-- 
2.47.3

