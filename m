Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8645.1798599040309874854
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 29 Dec 2026 18:50:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pSdA9TSE;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16096823eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 29 Dec 2026 18:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599040; x=1799203840; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V459E1EK9mDBDjbtzJE3GkB1XSciSsGwD+8nqeCBs/k=;
        b=pSdA9TSEiZouNYE96/IuTbW6csQt25GNvb+8bGYC49Fe8lpySZ0jFCQMmZAHx19SkX
         N47JxzVI60+9rQ/BqsgoOV1ABhmzn6DCOqhHYG5LGczm8sAWabu1iFmLVQ5hWzFx4ozX
         o2NiEM61ht74abqiKeXAWvUpeAvamVNfBFx0wENcAHhLUxZFrnFgWaNFPRQpPEv0p2GU
         pC6bUYJ2vt+LAdN/eqlTDMb/IL9VBrVq8OkzstS9mGMegleWk3hqj4tqKCnUH4QsaBJn
         /xLNBceCwy2Ol5N0P8Sjc8B6f+3zbk1JV6L4z6nyYgaTOj1YgC2AzfD9uI28LkCzotd2
         aJsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599040; x=1799203840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V459E1EK9mDBDjbtzJE3GkB1XSciSsGwD+8nqeCBs/k=;
        b=CJpqfcw8smGn2fSi4snn+uL5khJlz7dy06tJi13NmXPnSQ+qArxEggHc1Nl/JZvO7E
         iCsq4XMRBJhUpuMM8RwEMMliJhlicQOPGXvj4WxIfEd0Oj1NzfuX04sC9wB41MBxxN9k
         xf+li52T7R+o5NENmTlFqsE2Ns2uXdPjZGhC9FdkwdZ1xAQbTlEhsYJuPsqVieXrg7P/
         wtCxpAEpxFwSiqZoDp4l5fi5oWRkkrnmAo24oEonrUU8Jh7HqZOhipk0HknMgnRkN4gN
         b1o7R2uyqqgl3zOuN3JFK4olRrq0oGFojzG2cYwYETuPBZCo2BTOdISSm1kYX/5LJG/4
         Ztwg==
X-Gm-Message-State: AB4q+uFVEeB68Ztsc5CGGEmvjotM1BOslLp7aTLADDqLbDQJKgTPAwnk
	G7eAes9dalJv0R0eVIZsrcWRJVERMVU8c3PNhUOvsmnOyvVGzOxoLX4bBrWzMXbmcQE=
X-Gm-Gg: AZFdTZcd6SFzCvQ5njLd43HsX+zO1lC+cS7SpLY4Y13OvQ+ukg0b9WEN+nc7VtdiJEs
	BL0YDNRmK9TirPeycPVN4qE71uJuYcc1EElqYO9h2TL9opP4bdjoU3ND87Fk88phZ2SkqktKbom
	Ch9ylJnqEIXNhI7Kf46/jdaohNIfxb8giyHFl+9og+EB5D1/e7DzYziqGgAUiQOPgHNVq/WVSy4
	hr2WxeM2t8SsEhJ3HYN2dfYzzlWxHpIO2mrffhu6p+mqcvRDZg7E2xpWOWysHWQ24lzwjWewa3X
	QBPSOj+TKlnXnNM53WkYe0+fXvNmn6NJ4sn0VsKt3cyjEpUkgTjV81nu9j7IVogDEcKABpEZA5G
	OLzqfTisagqRLtYTRakDsA+Gw42ODUlVM53HVNMOdd/wNE2UAU4hfX4cHbCYIntU1qA/E0/f4gv
	rSw2nbew1mf9zoWjGukrLso/r3WtVb1NJ0uK0i7XVBaW9D3NOTz6WRbWiW6i5eQolzurOfp0D9O
	G/lYOi191KwjI/f3mhZc4v3QZVeW3S5SHOEkG41mXFl+XaSVinORq9fTwzu5bUaLktAZg6Q9yDQ
	E/LKXaIW52ZDJmz/j1Dn7ddTmJbdCoYOyGF4CLVr3qCVEbcy0LDCJIUGIsk2l4q2kIuc+bdTtUR
	Oyhd2HjSaoB4tixoqLrVBZcLZC6jU9vhZhrEHgaNG17bkkSFIooS/Gf727cEoxjpOk0mJNjwpn+
	MX51333oOD4xczFm3r30th9yM1oTBOUrMvRPnSMvD0nMA8kCtCMBRKcB87JVPubrkA4F/1HkhzQ
	4BBZJBgj6ozYdPdyNyAGqwGNoY0cGmEosB6gj6u+8HgCEgNxDOu/reg5SIWvXefpoPzz4F4ZijF
	eD8YdVNmCIJvO/xy0g==
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-38b181e8086mr39639680eec.3.1798599039686;
        Tue, 29 Dec 2026 18:50:39 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm101795977eec.4.2026.12.29.18.50.38
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:50:39 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-python][PATCH 3/5] python3-flask-cors: Upgrade 6.0.5 -> 6.1.0
Date: Tue, 29 Dec 2026 18:50:33 -0800
Message-ID: <20261230025035.67221-4-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
References: <20261230025035.67221-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 30 Dec 2026 02:50:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135164
Content-Type: text/plain; charset="utf-8"

Fixes CVE-2026-160572: regular expressions in origins matched only the
start of the Origin header, so https://example.com.evil.test could pass
for https://example.com. They have to match all of it now, and patterns
like http://localhost:* must be changed to http://localhost:.*

Paths are normalized before they are matched, more specific patterns win
over broad compiled ones, and invalid regular expressions are an error.

AI-Generated: Claude Code, Opus 5.6
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-flask-cors_6.0.5.bb => python3-flask-cors_6.1.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-flask-cors_6.0.5.bb => python3-flask-cors_6.1.0.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-flask-cors_6.0.5.bb b/meta-python/recipes-devtools/python/python3-flask-cors_6.1.0.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-flask-cors_6.0.5.bb
rename to meta-python/recipes-devtools/python/python3-flask-cors_6.1.0.bb
index 4a1dac242b..f4b6b35090 100644
--- a/meta-python/recipes-devtools/python/python3-flask-cors_6.0.5.bb
+++ b/meta-python/recipes-devtools/python/python3-flask-cors_6.1.0.bb
@@ -12,6 +12,6 @@ CVE_PRODUCT = "flask-cors"
 inherit pypi python_setuptools_build_meta
 
 DEPENDS += "python3-setuptools-scm-native"
-SRC_URI[sha256sum] = "30c5031552cd59f620ac0c8211dac45b345d3b2df310e7721879e4f46ef9c601"
+SRC_URI[sha256sum] = "ee82b4c1578274ab82f63c26dbf0235165514128f8a61bd4da79ecf79c618e06"
 
 RDEPENDS:${PN} += "python3-flask"
