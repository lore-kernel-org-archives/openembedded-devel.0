Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17780.1797503786521633862
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 02:36:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LqlRZn1n;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386d1859e1cso419755eec.0
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503786; x=1798108586; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NawyxRMaFhCAHC4pTK+/apnw9TsOWo8nddinsXY3FI=;
        b=LqlRZn1n7V9w5sYUd+7nrLDh9rXlubO7KbkfYganF/lPun2Y22YEunqRQ2Mp0PMNwB
         TtcqgxNUjEx2vcKtOBowlAtlr9a5kjRGtJ1pq+89mCZs9aAGCDzooypuhy/4pKteXfgh
         5PRjkHnQSzi73m413ctliTQHmcd+gVxY+7bJGMEqID4XL1WDSEvwzOH0y7AMmazml4sK
         SKE8SmyMGJiod+Wyl0RIHI7N3KISow0swSMoqAH2ybA+sCRlGDPBsFicKyS8xf43qcjE
         7DoePVrCRSHIWuRffObBf3yL3JR0yjjpujT7GOMgfGLKB85d9FH5zz/nqz2YPNG0OksM
         kMqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503786; x=1798108586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NawyxRMaFhCAHC4pTK+/apnw9TsOWo8nddinsXY3FI=;
        b=YLlCawzsIsCYIYJA9+MKoZcNZeB/W2q5r6crWIKgqY4XBSurClX5uoo+EwQMCmCiL4
         QEFY+/XMYiKjyhG7UnITYhPlDapRmHDLW9ol0BJ7P6LXdlEKNHT3F+Otrr/H4Tx/NIvk
         VDGnJHH3Q/GB9V13sNT1K/HgFSFuFVe81wTOm5CUfpQoUNGBynnSlzKICz1NJLWtTZDG
         mqel+phvHznVNda9k5IRuc10LC3HDCD6dcAoCwtbLc4V+vjfyv5MiiHyarHagHYSeE3E
         Z5HW3OZPFQbcQ+a957j0/3YJevKH2BNUFCnLz6IOBwD6GfXq5EeJ4bPez6oupCwfCjnQ
         xmdw==
X-Gm-Message-State: AB4q+uGV0Gxco0UAoTHdymwzsmSXFa9syNQ6qlco4+mi3I2tslQrrGM+
	exiMlc9nWI/vPZoEyK1p4hwN/NztfNDj5vwfgBLL61W8ePNhs3Yq22Pi0cqXFRQqqRU=
X-Gm-Gg: AZFdTZcgwf8tiQdpZ3JypLamMjKE7v5Xl1x/9VHO5zOfPbnpXiO4BgbqPlbs+oLuqx5
	1qh2+iGSZcUEUkhOkeXQFAf4J0DPVyBz6cR430wUEK2cfT1hvofZ/JAHsBSf0W4nDryYeO9d4Mu
	BUcuzCWxPhRG9jpKb91kGBELZV+zjCRA4aQGwwDktt3N5B1HZz4DHHtYoPk7qFFtlL4FK5SNolk
	ejTq9j8Ow/TNu63MHFp24czuxlST7WdKTxJ0GIXPEqu8Swh/pKqj3M7xK/qcMzZnomq1PftfG10
	D6MmH3sZ6PzLidCIvqFZNLN7iI51TPR2i4cOnmrA2E7bdVFOtkzbzK+ogmwGHUktWuo/zJM1mdB
	w2nkXb92F0dFGBsfCQAE994kMgl+QydZN/MM6qjyi//taGXYbac+cpytaMn5UCIBeb2eZ6ek/Lp
	JEI+1XfP4XJtzgnSwv19HAt3VOPQnodVmPoJ4TqSm9jjtX3sMQCDAN+gwBNa0jkX2MWLCRHoJZ2
	yW8rUqAv9e2yx3MXsYzh3/pevWk0HRIrfiTBtzRuDSBLZA5dN41XtwC2lW5dCmlUPo5fFQfw4Rh
	7dxcxneKDcA9Aov7eXSkMz4VF2SLszqeWmmo/WtLNRtrylluqjXwcodjauk2+BLplDwTlLVvGlD
	/ParnyM6PEi4jDGxhozSTQecBpgmySimQWlGV0SspJkF49dNmBN4fUm1nSfG2se6cKEsuOtnVNi
	XOlQJ8v6Cs/rhLPZmY8EgsUk95JJ/Z6X9gSNjLOApt8adNVz3Y4mRnIDBR/680iFngv+ZXvCHRr
	oLeujAuIHrddLnzD2iMieL0iwyqoL+pT78n2Xxo5wIkQShQYTFTI+LBHZ0uBcrU4BMNNY59L8XA
	Fi3w3fcw3gsI5zqd7IS2WCYDXejf9Y7x54aDi5BDsVZbq9c=
X-Received: by 2002:a05:7301:1686:b0:386:9e9c:867 with SMTP id 5a478bee46e88-38a72603cadmr1887206eec.10.1797503785735;
        Thu, 17 Dec 2026 02:36:25 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm18801033eec.11.2026.12.17.02.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:36:25 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 12/30] python3-google-auth-oauthlib: Upgrade 1.5.0 -> 1.6.0
Date: Thu, 17 Dec 2026 02:35:52 -0800
Message-ID: <20261217103610.603544-13-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
References: <20261217103610.603544-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 10:36:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134578
Content-Type: text/plain; charset="utf-8"

Adds universe_domain and endpoint options to get_user_credentials, and
keeps universe_domain and third-party credential fields in the CLI tool,
credentials_from_session and Flow.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-oauthlib_1.5.0.bb => python3-google-auth-oauthlib_1.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-google-auth-oauthlib_1.5.0.bb => python3-google-auth-oauthlib_1.6.0.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.5.0.bb b/meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.6.0.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.5.0.bb
rename to meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.6.0.bb
index 384387e64b..af87368f55 100644
--- a/meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.5.0.bb
+++ b/meta-python/recipes-devtools/python/python3-google-auth-oauthlib_1.6.0.bb
@@ -5,7 +5,7 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
 
 SRC_URI += "file://0001-python3-google-auth-oauthlib-Skip-failing-3PI-creden.patch"
-SRC_URI[sha256sum] = "b351107c7dd9017f426cbb0272ea1bc04f469020fd18f4443c7d40362e0b1510"
+SRC_URI[sha256sum] = "654fa95d015fd3968167fcb10251759b2becf07afde10f4c5fd33f09661e66b3"
 
 inherit pypi setuptools3 ptest
 
