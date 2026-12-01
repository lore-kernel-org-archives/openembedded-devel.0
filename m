Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3043.1796092537927087940
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=fC52O2s8;
 spf=pass (domain: konsulko.com, ip: 209.85.210.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so7977231b3a.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092537; x=1796697337; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VClKvR2RF6IgPnvyeynpRe/wH3zOtlHHkKCJETnlkCQ=;
        b=fC52O2s8dMV6FZZsFK8fu2+ub4taFHf0cCoW3TmZEzXf3KbbFp+zuLO+6A6XAVNvTq
         mKRLZmQoJemH0gefD7znyDCgJczFgJAZ/y5ZinsIzG9fjKESg+EnReEnX1+IfJ/4QjyD
         iIZMXmtO4o4Ac+W32zQu03DKIj5DHIAR/SbrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092537; x=1796697337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VClKvR2RF6IgPnvyeynpRe/wH3zOtlHHkKCJETnlkCQ=;
        b=0PTRVZJ6Kj/p2O9d8IW4EaZgmXem0RcmHin8DxJwnEZOtZeXHcXxq2ZsT5EKGuwNs6
         R9qafzorI0lLxGmyC8c+zNE/whPdGC8qYjNLTJItHBc4ECT36nCAnHjJxnZN2tVsmlPI
         Ct6P4rwhHGLQPx2LZuW+/sRX3/8NGhMtfdF3Y5TpS20jbRFSMDrn4NI0kPqJL+N+fKdE
         pknC9wgli7gKeCZ0FfgtFkWMJKXXgj+9KM+K6Djp3/vo++AxoM33yjbaYUjyfK05lk59
         PQrZIf0oACe5/c8Shw2BTK4206TD6U9sRQLp3BCdncrvVOlTuXv5l831c/JFzXdw0/DW
         TiqQ==
X-Gm-Message-State: APuU4Z859fNmGhjNP6WF/m5f4/NUm4jljJlvgHD0buQzDVBbLURYuqom
	JBIKeH3FsARO+rRsnaZLK5D74ic1I2Yh71ytITTOA17wD5gETRMedbeZdTPDj01N08ah5SGTxk1
	G7uLg
X-Gm-Gg: AZFdTZeBT797MDIz+oRaqWyvDgj1QzRuBEeLOcKNqL9MgUK9kU22BrIt4KGpz0h66CF
	OZS6e0GWLB2nO2j8r7laezjAGskKg6iF+/9jfhDTz1kotA2NFg2MWuCmvL0FqypILN/hCzfg7VN
	zFoTBiREgW74uds5NLXK7EkgqrVINcLoWerkiQTR+f46occKfkPmIbqf1/ts0BjxUUTEOGpCICs
	Lwf0vksMxvVe/ghpBWovsbR+d7iUg5mvOmiTzK/sEoPfXBjmR8ni06DlFUGTNmvJXCh2lzhByyV
	d6mUklrnucMKa75BQoCjahsj8wQBpZApm9egyKKaAUhNLAzS2+2RddYvfE9h/SB3d47M3Zn3APa
	wLlQIg71cCpNtEkGRBEaEvYJh+cJzZUfg2em5oFriUy3XLFOTIU702xGFF19pWhfFLx9kGA7rt6
	YFAHL/39y1cUkLkIhzNNw5bnB79ORDY312BrvkAINgW3KhQTI/v1R9CtwgAyVZjFw2WkFRRAB7O
	A3ojyzg6MOqrKeadUGNA8ysi5JZO8joPXC0u+Cxvgwau844yiaCWvspBNMXTjQ+Nmf4NetQvCQZ
	4lL8UJZDskTjgK8VeBhiskiyyvq10n3UcEfh9we7UCQyW7lffKYR67hKXYyn5CLAIe8jDuGbGi/
	B6pHy53zGqr6LhInbPdKr+mC4ZJLcbIDIMwqwrvlnP96atp8n
X-Received: by 2002:a05:6a00:1708:b0:874:706d:856a with SMTP id d2e1a72fcca58-8c87c388460mr32401270b3a.27.1796092537293;
        Mon, 30 Nov 2026 18:35:37 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:37 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][PATCH 02/31] exiftool: add perl-module-integer to RDEPENDS
Date: Mon, 30 Nov 2026 18:34:02 -0800
Message-ID: <20261201023529.2821291-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201023529.2821291-1-tim.orling@konsulko.com>
References: <20261201023529.2821291-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133654
Content-Type: text/plain; charset="utf-8"

The modules in exiftool need perl-module-integer, but nothing in
RDEPENDS pulls it in, so they fail to load unless something else
installs it. This was the case before "perl: generate perl-rdepends.txt
with perl.req" in oe-core as well.

Found by the perl-rdeps QA check and by loading each module on
qemux86-64 with only the package and its RDEPENDS installed.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta-oe/recipes-devtools/perl/exiftool_13.64.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta-oe/recipes-devtools/perl/exiftool_13.64.bb b/meta-oe/recipes-devtools/perl/exiftool_13.64.bb
index c2096075c9..b6d42f8b25 100644
--- a/meta-oe/recipes-devtools/perl/exiftool_13.64.bb
+++ b/meta-oe/recipes-devtools/perl/exiftool_13.64.bb
@@ -17,6 +17,7 @@ RDEPENDS:${PN} = " \
     perl-module-file-glob \
     perl-module-scalar-util \
     perl-module-compress-zlib \
+    perl-module-integer \
 "
 
 do_install:append() {
-- 
2.47.3

