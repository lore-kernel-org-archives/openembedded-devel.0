Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2988.1796092547884522452
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ZaFvuX8x;
 spf=pass (domain: konsulko.com, ip: 209.85.210.179, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5174807b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092547; x=1796697347; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMdbZjQXGYaiUm83YT9+cSm4SQcByxYWSOXZ4zfXZpI=;
        b=ZaFvuX8xeN7A7VCMexMrHoEpyEHL94zgCge4HMInmQ1euhWP1+ZClIgI7KRdGY1ukN
         vS58P3KeqyxtCodH/CGr0/CHZRXWYX/mhrVcyHSB5WckvA4gKhFoT9kHag7h55Abhdm8
         vk/qrlzN4JxWHQFJD2P+uZ19Tel0nxpFridwc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092547; x=1796697347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lMdbZjQXGYaiUm83YT9+cSm4SQcByxYWSOXZ4zfXZpI=;
        b=HCIqZG3QfVhrFwaW4PpvS1OM9fXAJHaH3cxJQbSMIPNq8gjZO/SmsuDgZdPwGyEzOl
         LWDPavHrJV217Sl7WD1QeJeU5X1Cwm1u1ATOY0/tQHtj3Lsi9gG0jpdCCQhNM+1ryk6G
         4pV1BHnksCQIXcT3eV3NTZrfU90MD3LKGm2YWyMRoKwJObfSY3IUHMt5FRVYJiun/JNm
         nF7DT17KDReHL15U9PGKLBzfnrLW31n8nLrRM2Inh4VK8GAaAhxqsHw8fRInIeEs6JOv
         j1fEhuwdwzIJOFIDG+U7jeovkYuQJ4gr6KiU4+JDkbnqkJ0Iv5AhyW94QcSQCZ4onFQU
         HGHw==
X-Gm-Message-State: APuU4Z+EX9dGb8m+GiI1VX33MEFJ7p2nKdNMSyxMVFJXQApewGecncIp
	LbgW62N5eY2KqzS/QylnH8SD5EK3+Gw6E/S7Xgfu4FyAq/jWY38MGRLpNMuufi0t7QcxKS+SFGl
	G9c/6
X-Gm-Gg: AZFdTZcSMW2Rz7y6LrIvDKVFtF0oOVJNgXc56e753jYjBhCJb6/KxsZSoxa1SHPjzy1
	8Vg6XJ1Fn9TG7qxU/jQm8//4FQtiNqD/oi4smu5GJqU15dU+fHgE6zMNRcshkWdQzeLagbPEtb/
	FCB9y3+WrUjyeyrnCeKcvcQkgjy5d5EiZM5zBwydh0iB+5DGoBtcw7AMcM3hZ8Ysf0cU0RTyixy
	yVmjNGNEChmthulJ/yS+dzzG/4Qs1sccL5h0wLAP8KACW1WzImyXZREihTQmiJzfE/pN7KB2U/H
	LxOU8ro4IhyYvds1iQjLI3SyRI0hYbRDHMUJFoZ9NNZaY8bRgbBr9hWHsel+ecyRGoYeaR/3xX8
	45fzIhPO5wcP+6/B+EcBMDttD9J0O9AFwsIdi3F/A9Z7BdPl634oGUcIr75fbFMbZDRh59ep5j6
	v1zqvzl65ryIoLr0lTylBZOlHcY8PqhlouROrJfKOoJG/fJibHXug90cnPqhLdBikkuaY+JyHPx
	MnXyNQqZfLPaQMVsbib/cJredX+SU3Y0HUqzSnjPQftIylqdGGUtkTOX+eS5ni5nVJX32Iy9vqs
	eH4qjtmSsiIK2fms7Q3MpwYqJWwo+zCRi+kMtAFp5PzfYXeElQH+SPL6D0j+xZDPX+shrq8sb4+
	FcnJ6iulB/oGlXu3yiC8If28juRo=
X-Received: by 2002:a05:6a00:2988:b0:888:cf3:e4b6 with SMTP id d2e1a72fcca58-8c87dcdf75bmr23129082b3a.30.1796092547252;
        Mon, 30 Nov 2026 18:35:47 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:46 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-perl][PATCH 05/31] libcgi-perl: add missing RDEPENDS
Date: Mon, 30 Nov 2026 18:34:05 -0800
Message-ID: <20261201023529.2821291-6-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133657
Content-Type: text/plain; charset="utf-8"

The modules in libcgi-perl need liburi-perl, perl-module-file-spec,
perl-module-overload, perl-module-parent and perl-module-file-temp, but
nothing in RDEPENDS pulls them in, so they fail to load unless something
else installs them. This was the case before "perl: generate
perl-rdepends.txt with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-perl/recipes-perl/libcgi/libcgi-perl_5.02.bb | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/meta-perl/recipes-perl/libcgi/libcgi-perl_5.02.bb b/meta-perl/recipes-perl/libcgi/libcgi-perl_5.02.bb
index 9b91da9a3f..0a3b0cc112 100644
--- a/meta-perl/recipes-perl/libcgi/libcgi-perl_5.02.bb
+++ b/meta-perl/recipes-perl/libcgi/libcgi-perl_5.02.bb
@@ -18,9 +18,14 @@ inherit cpan ptest-perl
 
 RDEPENDS:${PN} += "\
     libhtml-parser-perl \
+    liburi-perl \
     perl-module-base \
     perl-module-deprecate \
+    perl-module-file-spec \
+    perl-module-file-temp \
     perl-module-if \
+    perl-module-overload \
+    perl-module-parent \
 "
 
 do_install:prepend() {
-- 
2.47.3

