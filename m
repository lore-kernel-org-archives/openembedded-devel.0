Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10300.1797657133896683218
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=B8Z3NZzx;
 spf=pass (domain: gmail.com, ip: 74.125.82.170, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4566566eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657133; x=1798261933; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+AiRA0RAntrzKe/mbARBI1KojMrrZHZ4fADJvW6GeQA=;
        b=B8Z3NZzxAI27WB653zYFPIo5Ktb865Hp7b3mwx6fm8JSHGSKzAq0FICNO9hjMQ6ulq
         6f5dl69BZ5ePbUeTUp0Q/f900yNKhQchWJ0ypELOybBnaPw80dnMQzsoj0CJcF4dwA2L
         FLbXhWWGc1vIrApvTxDWcTHZPqvMnBErWWxAE0Wvcdyb+Q4gpIYdVvYVZZfilN8KTaEF
         6wMj3lwJxqHBioGuWla09Qu93Cwo/NEsOE9Ism1YA6ul9oTwefnjGOE/ekYVwq8kWcZ/
         KchgOjZ7ya86CAXzzuHoTNrF13FhlSRbpFTHwfJYmIVHHQhK2QPWv13IV5Ysys3d4ng+
         qv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657133; x=1798261933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+AiRA0RAntrzKe/mbARBI1KojMrrZHZ4fADJvW6GeQA=;
        b=A7Vos9PDfx8r0iuCbENaEwYY0NhMFjJgSFOczO1jWOpeDpw6O1z5vk3VnbyAvHc9y+
         YNPk9hmajsltiizo5WrHi+6ofLoKAfMyv8e+/62W8gV67A1aqaK44eVYLNe/9Yu2tOfU
         i5DpmbqG9X3XSKyndFGTXAdRIN0B1MkTF7vIWd2Wb94ocqKI5HKVvAtC6PSxdrcZ78x+
         /DKj7CxxSBkn7vvJRChiIjts/nLsRr0GB2Oxj+rxJATaRJRf5P1PLARWYF8HbDEjQn0w
         OsgR12sm/tIXKCWrISwSqHm5SjX9EIiSccGDP50Wdf+71HZ0l7G19WDLnYWMGsm7aotS
         S97Q==
X-Gm-Message-State: AB4q+uFtKBWtHemBP9ztEItv/YmGz2R9kfnm0SRNzCEV6NKmHJWw/hZl
	fyc3hEvofa7kAHykDSg9/I94EoQpoO+XAwTtpItYGdUF1aROHq3V+A7Zr+g8X+1gMX4=
X-Gm-Gg: AZFdTZeJgcIkZ/2MWZ1lp2dMgJmmz1SxhtSHGVtnF0k0BonlJo//s9Z4VrKELoDw2ef
	qXkYiLlF+s/s45FEbZV/vzCVErE7OhwCwdsJzwBE6M9cXH70ZsF9Ccz1rTLImHTz7xJvw8ODHoS
	DeiooGpe4/9WNMSxbklYchMgawEbk5HK2JNjUyaxuMZjLN5hD2rYw5krYxCVQ3GXH2B7EV1Co/H
	agRIv1QExIrSegSGaSpCTlkZc4HnOyttpTErxEdh6ZFDKGTKHwMFf4XwklouovBSJaRvJLSnqWq
	tpoy4aRotKjcImC4xbCHxQ+3VhtuuGrk/SngXwYLAIu3mk9v56Lz8bxU6JB+KbP2ExLVGYTNj7Z
	S1K/UNvdFprIZczkhvu3fIWBfcOgxq9OnzeT/cXx8Q3ESpXZGq8/ZLQEJuSUrRIXcQkQAbitpye
	DKkCCFLQlsh2HTGOeQmjH2RzMEJRrcMyvHAc3gIKObEtWvyyCfQO6N1COMbTJ2zlbX37VDKmmpK
	ecQTkX117MtjrQqSUoy1SRVBxp6Oot2XuorQAL1fRT8KRfTPFzVj/slo9k1kO6qOXVPNEcAFGnO
	fK0FL2IK7iumCDcROXMPqwbUVdYkZ4z6hwaJ8IkMUBHgeV/WMnZQFVd24LYXjrMThQg9XufG0gC
	j4/KqKJ7SAJ2WE3isqNw+C6lgcZl+JyyIgmsMXZw3AsaX4UAZqhD59ANezx81bCBpQI+VCE9RQC
	dtgC2kRwwSIQP9rJL9pkZdYE43YEDdIHufTWsazrTF03cQ/DKYAJudU+lreK+swNh3UPfDWwWjY
	U7JbdblscmhYcE2Y6UFXiGY4Ycl8HD3P6WKwMN9EwrDOwqhIzhMx1WGw1WYbfLw/H0hHC7qzO4+
	yssf3KGzneUj6OxW7hN8J3uMlIA=
X-Received: by 2002:a05:7300:6da5:b0:38a:7c15:6207 with SMTP id 5a478bee46e88-38a9cf8fc55mr762797eec.14.1797657133323;
        Fri, 18 Dec 2026 21:12:13 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:12 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 27/32] python3-python-sbom: Upgrade 0.6.0 -> 0.7.0
Date: Fri, 18 Dec 2026 21:11:39 -0800
Message-ID: <20261219051144.75146-28-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134694
Content-Type: text/plain; charset="utf-8"

- Projects with an in-tree build backend can use
  python_sbom_backend.Backend(__name__) (python-sbom-backend 0.1.1) to
  add an SBOM after their own wheel hook.
- python-sbom-backend no longer needs Rust to build from source.

Dependencies are unchanged.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...ython3-python-sbom_0.6.0.bb => python3-python-sbom_0.7.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-python-sbom_0.6.0.bb => python3-python-sbom_0.7.0.bb} (91%)

diff --git a/meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb b/meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb
similarity index 91%
rename from meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb
rename to meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb
index 2f36560681..87d462dc06 100644
--- a/meta-python/recipes-devtools/python/python3-python-sbom_0.6.0.bb
+++ b/meta-python/recipes-devtools/python/python3-python-sbom_0.7.0.bb
@@ -6,7 +6,7 @@ LIC_FILES_CHKSUM = " \
     file://src/python_sbom/_validate/schemas/LICENSE;md5=68aefe2439be54463bf213af4ca4d678 \
 "
 
-SRC_URI[sha256sum] = "421c17401046b3eeafb5b46cdac1ff3b5d56664ea63fb2b0155977fe11c54898"
+SRC_URI[sha256sum] = "fdafa03cb556cf8132b78acbe9a033c56055d3a79e062d7666a5c37da502c4ff"
 
 PYPI_PACKAGE = "python-sbom"
 
