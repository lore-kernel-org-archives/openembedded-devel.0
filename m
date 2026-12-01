Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3016.1796092585943944294
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:36:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ayNduTSM;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so4308702b3a.1
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092585; x=1796697385; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vJRGzSXgHQxNnpT3p5AsJjQEvfZlIB0Bm70k21Qqsg=;
        b=ayNduTSMXdllqRLJsGYSINJPqDGQAIEYGK9wulM6p6d6NWrYcTf9hQtyNn7/SiTML2
         iqG/ebwzTI9ph++qpoCH6mOkLNXCSGMacuhQ5AMlnGe16AHwx631/x5a7JoIBgSMYCH2
         wIiIFDViQ1RykBzobY0lSCwRb9M/juqXpfHSk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092585; x=1796697385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vJRGzSXgHQxNnpT3p5AsJjQEvfZlIB0Bm70k21Qqsg=;
        b=GkcB8fNi20A7pFzLSFm5bFyruDrALhWle87ZLIHn/1JiyRsuSlOlJDsxwTNCilt7mr
         /C8lqYBD8Fku2aafugZQR2SyIgwbf2fWEuXRSSurbLnsp5TU+71TmIJ6CVt0uPGqyHKE
         C3PyefibnhBqY+rObjiocaGth/z5It9lysL7YT8JYSSGcCvFYujFgSXxWhKMh9s5G7Fz
         3axJoOW51pvKfYf6IU5SyYx+3/n5GHX0fPpbzGBi5UvorSAuRDz5nYzNg6QmkVa6vSu3
         rWrP6sgGAPLQY/iZ2fjCamt4gkeuHpnhRdwzhqmM5hXQBZcUiJ0i/51zdlwuzNlyf9mK
         Wlrg==
X-Gm-Message-State: APuU4Z/SMnPzj7YA3xdr4El8lSxPg5LneIGpcDU5gZ90iUqrgd2/VodC
	efChGMOrntR1Qd72e1gsKefNGdbiLMILx6gNvLrAi2WvljVcor4kDpVRiDfDPboLfPLVqueT16x
	KUhxo
X-Gm-Gg: AZFdTZfDz/hqsYxzXe9IBp7rQ7VjbPtbMNNcPyp76VLA80AJ7LsnQAAZoqzV4av8/6S
	BNUNFuZerKs/+lHGWZ6fGZpvzXbtclPPozp86KGOGzBePqmdyc8DU3slPMOVnHJepzs5ONlIz6z
	moXsVj+VpfaVjsf8126swzrlwq2OU8oDcYUd7Ul+SITZyoN6tpd3+diatrAI9C4BHsYfgy3HS3E
	OVYmU8X1VTON+hrBFkimmdc5iundg3KkcNI2Abinl5trTjLCyXpYO6PkMaTb6AJyDyQ3Rt2pesh
	SUc9CmbeU7ceRxVMWumDEx04IVQDJbqsnORMoWveDV1oUk6PLtxmB6o2tNwnoZeUlHbk25TfpEe
	mJuGtL3YJr5uEmqTmlTtX+2X6MSwOh620bi27JXvMeevFVno8XPwQRaNqKKKVOZVFYoHvsORxNo
	4a3sOq10jLLhJsMAjXHQmIaDlVgOiNafAHNvD1IF9vrHkSES0mnmBOzsP4iJzGBNAZinVKogUAX
	kQSt0kD0aCCbr9ilvEzDpe8k8uIB6bQE107Wh+J5ERZJsOsmFgEMtW39KOGAMWJjaIyhfsqBC0a
	VaWjZ+cPfZmbVOKDx9oGVVbdXR5wwDgogleJ5trKNl5AqVjUYUNQNqH2nA2GcaC363AB/PD6uIq
	Js0egLVlqV3/vAhzgVzDC469O2R8=
X-Received: by 2002:a05:6a00:2451:b0:899:27b5:214e with SMTP id d2e1a72fcca58-8c87c38b7c8mr33740338b3a.30.1796092585351;
        Mon, 30 Nov 2026 18:36:25 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:36:25 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 29/31] libtext-charwidth-perl: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:29 -0800
Message-ID: <20261201023529.2821291-30-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:36:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133681
Content-Type: text/plain; charset="utf-8"

The modules in libtext-charwidth-perl need perl-module-exporter and
perl-module-xsloader, but nothing in RDEPENDS pulls them in, so they
fail to load unless something else installs them. This was the case
before "perl: generate perl-rdepends.txt with perl.req" in oe-core as
well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libtext/libtext-charwidth-perl_0.04.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta-perl/recipes-perl/libtext/libtext-charwidth-perl_0.04.bb b/meta-perl/recipes-perl/libtext/libtext-charwidth-perl_0.04.bb
index c54507b984..df612d0300 100644
--- a/meta-perl/recipes-perl/libtext/libtext-charwidth-perl_0.04.bb
+++ b/meta-perl/recipes-perl/libtext/libtext-charwidth-perl_0.04.bb
@@ -23,4 +23,6 @@ S = "${UNPACKDIR}/Text-CharWidth-${PV}"
 
 inherit cpan
 
+RDEPENDS:${PN} += "perl-module-exporter perl-module-xsloader"
+
 BBCLASSEXTEND = "native"
-- 
2.47.3

