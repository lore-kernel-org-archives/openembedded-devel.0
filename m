Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98923.1797338456226961156
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:40:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=PmRD/Spo;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so4560955e9.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 04:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797338455; x=1797943255; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=j7Xri1973j8/cQx35Kv62rlnFdgvsBDWiNQ4JTiOFzg=;
        b=PmRD/SpojJpjvycFWpioFBsk4XX2mkTkOhqmU5LJyPEyBDqO+u83+QN2hesuLib35+
         wEJ+APqnUJS++J25PXj1uNXaHFrnBskyCKfMRUvOOWdvlI6OQ9oxDbsMmxXwy5Mzm8US
         1YgwWXzVSkqiQ63KdrlgloYTjN1snqE+l/4YQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338455; x=1797943255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=j7Xri1973j8/cQx35Kv62rlnFdgvsBDWiNQ4JTiOFzg=;
        b=kAXgoD+/ll6XdYceR2EWqNnhT0KTW4jDCgPlLv+W6MPa6g6UoYUMoZcZfIYOEe7ww5
         AohL5CGNtpKHA5D1iasVGjJyr27wzZah9wLtTmTHVGerT4TcjbLEv7SM4yRPnrM1cRG7
         0VA70P2Obk0vsSs/yvK87HKHnFkXRU7jgW5SNymPpCVnHbqBalT2ajBSSMukeNl6uVbC
         rUeU7f/D/DVCk/XjJAFmFvoyyoFs7+3tnKizfXjuQIUdA28n167e/QQA0CVCUILMcHNb
         6sULNRCGCIhpTD8py5cEXyzbaOMTAqz2s87dk0cgCy1R5fnWBAcLEiobgdJJ2ApxBNyM
         KyJQ==
X-Gm-Message-State: AB4q+uENSKiIAfHCewLPjDr1dmV6teMpkLLREJkuEDwzxPXrqm0d2LhU
	DfItd3e8CASTp6ibQjmuBB7eq+uXEm7EPTrUIhkbB6nz2fhB5rW+Rn8v/2d1GIITCmrQX5wpDuH
	s40RTyJQ=
X-Gm-Gg: AZFdTZcLOcGHxleDgQUXe9qnoanHqov7xPiTzrHGTzV1a5WmeNkPueOg7EsSQ+gcTPh
	3KguS3cB20ye9z9LNONs5LYkFrv2vtKU10ZwUomcT3Vuj6pyLU/AiU7MrpnI1i7naidHb7BnzNC
	tAQ+QLP4/EPJIf47kbb8inbgdSXjJRXJbkk/jhf++g1UOCbLazXTnf+uG0vIRXpZ1OdpShbYHpa
	7fyoHbSWTjpp9LxKRD22m3pCEAB03AyNQo2cWRqt/wEjFrfdMXZZg54FTy6Y65I3Y4KoctN6Iex
	LzMtvOhV5CnRvpiCf6v1HVb8aap/PM8CzWR5PMNPxCvB+2ciJznKfMRtLb+w3dsWXIAwQcB/s1k
	pNVDgzaZfXRH9mXKdWP2EQA7CLNzeOU6W8MQunaBF5mfMoAWnOrN83wWXAMHYPXl7iZ30xMX2YK
	y13hrYhD+AIJsHupKJrfhQQx7OqjVTVzvyISBjP2UgaLYwXqzx51t0qdq/l4y5DD2Q3TFCwYL5X
	5qtAw9lh7UoXsrliIaUWvl03dcEG0HVt5HYSgWVAdSoW5Hu3bhp1eLwNOFOUeepYVhi3DAeyGNZ
	jIeervgcW+L/Fz/ag+HmhJLRwZi1QcMydbeb46a8Fx2k8sh/18mdtrvM
X-Received: by 2002:a05:600c:1d0d:b0:4bc:1bdd:f603 with SMTP id 5b1f17b1804b1-4bc3688e275mr176799435e9.11.1797338454730;
        Tue, 15 Dec 2026 04:40:54 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm75898515e9.0.2026.12.15.04.40.53
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:40:54 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 2/9] meta-gnome: Use booleans for UPSTREAM_VERSION_UNKNOWN
Date: Tue, 15 Dec 2026 12:40:43 +0000
Message-ID: <20261215124050.260560-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
References: <20261215124050.260560-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 12:40:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134459
Content-Type: text/plain; charset="utf-8"

Convert UPSTREAM_VERSION_UNKNOWN to boolean values to match OE-Core/Bitbake changes.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 .../recipes-gnome/faenza-icon-theme/faenza-icon-theme_1.3.bb    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-gnome/recipes-gnome/faenza-icon-theme/faenza-icon-theme_1.3.bb b/meta-gnome/recipes-gnome/faenza-icon-theme/faenza-icon-theme_1.3.bb
index a889ef5f14..8bbc476307 100644
--- a/meta-gnome/recipes-gnome/faenza-icon-theme/faenza-icon-theme_1.3.bb
+++ b/meta-gnome/recipes-gnome/faenza-icon-theme/faenza-icon-theme_1.3.bb
@@ -12,7 +12,7 @@ SRC_URI = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.
 SRC_URI[sha256sum] = "d4486fda0413f8a81a87e0dd2329f50f2a8a7cb4147b48cf147f0160add8174a"
 
 # Google Code is shut down; the read-only archive has no listing to check
-UPSTREAM_VERSION_UNKNOWN = "1"
+UPSTREAM_VERSION_UNKNOWN = True
 
 do_install() {
     install -d ${D}${datadir}/icons
