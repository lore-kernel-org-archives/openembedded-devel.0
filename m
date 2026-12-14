Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.88527.1797289578536084079
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=KbBlhIE6;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so61988f8f.2
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289577; x=1797894377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HYw7wOnTolCvs2iDV3/1QwRV5+qlF/KzpVSqpcH7vrM=;
        b=KbBlhIE6YRvfIIYpp2wfExNTHPMX0MLKl0ieGGjnRDAHoZHvC6HwuBkPUrY7/pYnvY
         /4SCTYYbRzLLveWTnvS5w6d1iyxYxpuzdCHb1h4RAPJ1PNa/ge5j3Vst9YdsJztuV1D+
         AQUs6at9VQY/SCxsy7Qd3X7funATq0utQwmXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289577; x=1797894377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HYw7wOnTolCvs2iDV3/1QwRV5+qlF/KzpVSqpcH7vrM=;
        b=lI4ovTOhybKPTJkMx7LvUTAHL8YUTJ38+3GmMeSpb8FmyOerzQ5Bn0hg3BZEcQU6Rw
         Sgg8JeHiyJ6WLBEeADRhve/OxCcTGvrYAgDxoIgMjbxF4HEwSm9dKdvtw2sg0UxvaA2U
         pylPetCkhpSAOzAKr6axhL5NrRmncH3pTJCC5oGiKCv5J7imtoIdE/Ivaje3Rdu115S8
         B7jAUrzpesnKt3eRlTqizrUgWVIXLRrFGvyeNRee1BrTZwDS0OHaLUqbN0KVrzxQfe8t
         t6gSe2ycufIavrcoDi8SDfBIyiOQLoyYJKXn9HhiKW5fwNoiSrviwr0cXQSTfouoFSU1
         fOMQ==
X-Gm-Message-State: AB4q+uELrL+MWZJM+M2o3lOv8uFbhVKyUcuAS6HRjOu4+7RyJu0kx4Kh
	RHmj13bo4pqGfVmU0DG140LqSj0O5R3a9lU+ams9fA06X4G1gsh1KPBRs+LRwHDfNi4g99wtCOp
	IvFM0o28=
X-Gm-Gg: AZFdTZesLKy8XQiCIutIR0fn8YenjkEiG6V0r5gukNeAAeVhd9IAsYe7mIjf1Hhalln
	PPJV7voknh0VI7QgvEtztsZN6hM0juO2QlU59kL8I7RUJI8P4+PN6f4FhTkC1ghZB0hVUSnNaAb
	0Zf3M6RQ4FwsMvq2Im+vg0j1AvzFz3LoPl2p23N3QICJfRU09txlLDVZcjHI/Aw2hAjRuuXIk/R
	fRzzY2a1LitJe3/58Ltc4226Y9WsWG+WDFZj+3fZ1viFbg908+UxDKkgfmNtXYMfjR4zmIPdf+t
	Vc+hiyvlUGoaZA8OJ3S5nWLRH3tAHTzn7qa/nUcvoBlSNGIvh+g8i9Hltl2h6T7VIpcmZYb6JK3
	401rrNayT6eofhH/D2pR/gTw2R3KSPxIwTXvgmRcVl5XcTs5jHijtnSHbTzNLzE0e8tMiMEoQYr
	dgE0wiWroYkAWbOriVV9tcm6p5KDmOeBSJF42G8Iabhu/5EETIvdCvP3OSILMsD8O6p55g5gWec
	UzhGvDRkXwQtjQcULmyc63zUS3bASOF/ue2tsA7PRMjhxpNIAwKpvMxTNoy3TAIMRTUdU8TCHym
	UGfwhCG088vrTtgdiWtuUAdkkiS66wbo01Mh3qBfyUW3fWzSDYcwLTucyA==
X-Received: by 2002:a05:6000:1869:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4e557100690mr13717926f8f.6.1797289577097;
        Mon, 14 Dec 2026 15:06:17 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.16
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:16 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 20/21] meta-webserver: Use booleans for task and variable flags
Date: Mon, 14 Dec 2026 23:05:39 +0000
Message-ID: <20261214230540.44986-20-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134454
Content-Type: text/plain; charset="utf-8"

BitBake now reads the noexec, nostamp, network, fakeroot, export and
unexport flags with getBoolFlag() and fails to parse when they hold
anything other than True or False, so "1" is now an error:

  BoolValueError: Variable do_configure[noexec] should hold a boolean
  value and must be set to True or False, it is set to '1'

Set them to True instead.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb
index 3e5f4df6e9..913a9e6de8 100644
--- a/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb
+++ b/meta-webserver/recipes-webadmin/netdata/netdata_2.13.0.bb
@@ -67,7 +67,7 @@ CFLAGS += "${@bb.utils.contains('PACKAGECONFIG', 'go', \
 INSANE_SKIP:${PN} = "${@bb.utils.contains('PACKAGECONFIG', 'go', 'already-stripped buildpaths', '', d)}"
 
 # network is required by go to get dependent packages
-do_compile[network] = "${@bb.utils.contains('PACKAGECONFIG', 'go', '1', '0', d)}"
+do_compile[network] = "${@bb.utils.contains('PACKAGECONFIG', 'go', 'True', 'False', d)}"
 
 #systemd
 SYSTEMD_PACKAGES = "${PN}"
