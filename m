Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.88556.1797289572100652664
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 14 Dec 2026 15:06:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=CLT/AuNU;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a357b1c649so72331f8f.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 15:06:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797289571; x=1797894371; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ELY1csvoB/lHnLluIZ6WbFdDB6ETCLB052FFt/geUHA=;
        b=CLT/AuNUaDYUJ+n2d1faLfW0sjdvutI3dRsNymryUdj+DWCtPYZSV/oSN8f/9Sysow
         gEqL/DBtT9bEPPCind1qF6zCLb4E9OyBKPKXX8YrPvDWFp08+NxoxIfBfDDzKFpOpuS4
         41jiJYx4YvY/CR8m/G6OjgWz+y+EOAF0voSzc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289571; x=1797894371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ELY1csvoB/lHnLluIZ6WbFdDB6ETCLB052FFt/geUHA=;
        b=Cokspg97he9+32WCEF5zn6dyrNXlZUZYvuLcv3ITSHVBpXc5J8ZE6mZCdcnAR4AL2D
         Tc36OOHXVg78apNEQBK/Rd9p5iw0BR97ERk7c4PS+ZzOI2ci2yKrQZS9GY580WbHtdxH
         IHiTx2wbZWYgOJ6t1f/Sed1QJ9AaxyRR9xsyF7YYOq6/gbigy3e2hFrEv0UA4vCHa7wP
         BfVTg9C07YuARwnk20LNsK1H5LL9ksXYNe3Gu4TumG3+3aqRIzO2kcywi1grD10JtIbA
         l/R9ojhX3BnQL2SZzCcbD6pZERDR7EXXMJqlGfh4dGA6xpfkD6Cl88oLiH0kV02NXRwS
         O+Vw==
X-Gm-Message-State: AB4q+uEHeRu7UCbvVQGPUV/CAfGrHBEhwJfZ4PlwGdEBI0twIDoxVFc0
	9UsZeBoeiLvlbGOnmG7w56CUKzxAOSmlAXiIhGQOqoM0s9uIVjH2GAQZ9FV/sltP6AcmK21Xlpd
	GeYDWUo4=
X-Gm-Gg: AZFdTZdGI8KJqd6koTYX1pP33ifMUsrCbf91244sZKsxZyCNW7wDfCszQr7y/uwM9vd
	LicuLlYktygoWi7wEGvCTKG1PrHDy35oVQalD9dPzg0AFCmLAFJqqGb/ix8mCUnDDPX9nBEEQ1D
	uPcnASAsaRBM/7pY/eU30Bek5bcKbBsg5RxTe2VuPeiePghS9GdDUohWxvu6DjyPEbXkblTuMJU
	wvvJUNUx0S+AsFBwLn9MH1Q9HPwnlstuUDBY92Pgd/WyUoNZ5rz2bqPyLeusr1vLo0uXh03F/W4
	iUkTFM2zMrWdMfood7X5do6lRAiL3x0WDphIUxnb1wc6DwU/menPGcK7GCFqTCXCPUmjrJVcehz
	pfeMvFJXBMMOlIH29jThhwR1TzfM1q7JfS+E+6WSpi7bOXeaZ2SMy/Em4sz/Ae3TedoEm8D8w7n
	eqfKiEcAqXQLpVnRr88/cG7+X870Dnc3Pa5ck4rYA12/hIgUZ30DSvCjvbZyyYzfIP2BU6T5cNS
	6Lj2NSrVeGRc6P1439bMDkj2RgHlUmF4wJ71fAv+pFHxacYuh5anZuRP56pltq7hjVQVO4Zul7E
	BljnbhjbcEpnyu0vffi875rYieWl8NJDF5s5UXTfjc0Eo2vBemSrCesxLQ==
X-Received: by 2002:a05:6000:240b:b0:4a6:bc53:246c with SMTP id ffacd0b85a97d-4e9257de8b7mr257534f8f.42.1797289570734;
        Mon, 14 Dec 2026 15:06:10 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:4c66:753b:a5ff:9b11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903dea31asm1187277f8f.27.2026.12.14.15.06.08
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:06:09 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-openembedded] [PATCH 16/21] meta-perl: Use booleans for boolean variables
Date: Mon, 14 Dec 2026 23:05:35 +0000
Message-ID: <20261214230540.44986-16-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
References: <20261214230540.44986-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 23:06:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134450
Content-Type: text/plain; charset="utf-8"

Set PTEST_EXPECT_FAILURE with an unquoted boolean to match how OE-Core
now handles it. The old forms still work.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta-perl/recipes-core/images/meta-perl-image-ptest.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta-perl/recipes-core/images/meta-perl-image-ptest.bb b/meta-perl/recipes-core/images/meta-perl-image-ptest.bb
index 94d77b97f0..8459ec59ca 100644
--- a/meta-perl/recipes-core/images/meta-perl-image-ptest.bb
+++ b/meta-perl/recipes-core/images/meta-perl-image-ptest.bb
@@ -31,7 +31,7 @@ QB_MEM = "-m 1024"
 TEST_SUITES = "ping ssh parselogs ptest"
 
 # Sadly at the moment the full set of ptests is not robust enough and sporadically fails in random places
-PTEST_EXPECT_FAILURE = "1"
+PTEST_EXPECT_FAILURE = True
 
 python () {
     if not d.getVar("MCNAME"):
