Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.493.1796519037341443937
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 05 Dec 2026 17:03:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hmBEqIlB;
 spf=pass (domain: gmail.com, ip: 74.125.82.41, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso922380c88.1
        for <openembedded-devel@lists.openembedded.org>; Sat, 05 Dec 2026 17:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796519037; x=1797123837; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M5m4JgXv0BOs1zw4+z4DsOSN3BVUCtckXHorRLW9gQ8=;
        b=hmBEqIlB+9gT/JXuwx+iU/Kx3QNNBLeeKz+/v1JPMBRzvrKhLyqltiV0DER5vITQUt
         JYBmLf7mx8ZwC383EHthI+cr39JwbUPpLSDprZXDGMMuUUMaa5ULoVN9Eq1tlrUnutTC
         WEc4IUnShkshyaOstJAIKBXmpRqlx2RKNFzKhZfv3j5icVoHpD3uEL6quUqIQJALJSmd
         NwQfvf7CrujES7SpOTRGxLlLL+Qn65bXHgYMSKSDI+gkoPvBkQvpzevC6ugXb777rixG
         lKbXON+MFzmVX4zTpdZStok1hSSwd2BPzMjMvvTYf8xdV8k59rZqsJ+Hu2kKyD5Scgko
         AkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519037; x=1797123837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M5m4JgXv0BOs1zw4+z4DsOSN3BVUCtckXHorRLW9gQ8=;
        b=EMZGOw8g4QiLemAt9J48+jsoX3w0tzzihgXqGk5B3HuSjeAmyWOLPuheZB/dy2A9An
         iSchcrK/xZWwT6HDug9StWqi9lkdPCfgYtXGQz0DxmLI2CgVxq7qg4nlEUPh+5PJvGD6
         YNc9LumjV5GEhYdrK5CcVHR2iDDI3awIVwH4AGTQJGzJqmn8QZA3i+wp0c0c+1Z8p6sd
         pNI7yvCedkerct5eycQAA0NhOBAsBM0ra4bpnzbuE2QJdJB0WDfq80qqWwlljMbdzmcI
         fGR0RIeYFtwFEOn6CrJtPBw8QAyJwfZAN3l+whJg1zEVywYT7YYKGKvk2/6d5icw9H+Q
         lRcg==
X-Gm-Message-State: APuU4Z9hnGwfBfTlskJfkEMpo9y44AHJopJsjbDKXoWLiSiC1JuQV+4E
	vsU8A6rgDruKli21m1DRORE+rEXhXUtvF03ohjsKumUa4XR0dfZvtfU1VSRNl88AO05r3g==
X-Gm-Gg: AZFdTZeD7e48bpXgbHQ4YI6CTAw0CMKMtaMJevf4SHwNnycm+kC/I2KAEQYAo8bZZve
	9yl6CFbzP6uqwmIGOQsGNpEZqYKG5HLKh95ySNf9xa9RZvVNb2j2QmRqGV4gssZt9/zBSf2SKYe
	wtds8e0EMFeXf6SAIV5IfrKEgylKA8umczs4L5xvk8QzS/Sm56Uiw1s4N+l3+Z9Wg/W2wnRNIvq
	JSvkLQ0IgSHbPiYrpos3021My56rfsclk5TgUmAp7gEPcduNBjNRvfLPoIZYhgIvyJNsw8wtiXg
	ZwdsRw/6l/iSobDiAfHI1hKVnml0ZJsRh09J6iS876AoOZX65EGwzkQAZovgApyaXNRr5fbcUCc
	N6CuHmcaba2FulkjJbQ0plIlyST2lbOSM6AQ1ZjrwXr54OK9PFIZmLxZvlQwHNSmLgvXhI8zvZ3
	dP0lWtxKYmYCi/q1LRVSPWmclcbPRCvQUA5JUzCnjUVlt87aQfiFhSkslBQRmo0aQ90CnJZ1ODm
	UELuIxOTWj1JMt9gUmCfFXdQH9pW3IKx7rUV1i5+vBJGMYl5sEE0/4Bmn7Q4BftWKbzJKSv3z6E
	qxYe1ZIs33/MmdshkE8Q4c8+OTrLxBGLV9GNQPS15O8Nm8vFUcHt7WBYyC6soFEp5oSD+bM7ERH
	tTeejw11F/DtaLHxbCwl0hfxzb6Au5+UxIvYR3kqHafAQ64YZ2V+RY9cQRAfEaQaw1h8TfJ2NNS
	j/PnGn+hjx9Mv7qYPmZDgdgwqp8CMfhBNYjXJ5vXfAdRAu5uJ08SnonZ47vms5WInVph+MKvLzB
	xgRsmi5W/YKXHdKgXkJRQwEskWCa+OgT91B+DEI1Lcq9L/XfEUs+xwdGjKLAFYAGBz7XxdN4RVO
	BDHD
X-Received: by 2002:a05:701b:458e:20b0:1b2:649d:dc23 with SMTP id a92af1059eb24-1b5d712d05amr6261478c88.35.1796519036456;
        Sat, 05 Dec 2026 17:03:56 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm27247724eec.11.2026.12.05.17.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:03:56 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 9/9] python3-zstandard: Upgrade 0.25.0 -> 0.26.0
Date: Sat,  5 Dec 2026 17:03:45 -0800
Message-ID: <20261206010345.1254213-10-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
References: <20261206010345.1254213-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 06 Dec 2026 01:03:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134126
Content-Type: text/plain; charset="utf-8"

- Update the vendored zstd from 1.5.7 to 1.6.0
- Requires Python 3.11 or newer; Python 3.15 support
- C extension: fix the BufferWithSegmentsCollection init signature and
  reject empty inputs before multi-frame decompression
- CFFI backend interpolates compression reader error messages
- Requires cffi >= 2.1.0

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...{python3-zstandard_0.25.0.bb => python3-zstandard_0.26.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python3-zstandard/{python3-zstandard_0.25.0.bb => python3-zstandard_0.26.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb b/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.26.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb
rename to meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.26.0.bb
index 5a3c7bcb91..036580ff82 100644
--- a/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.25.0.bb
+++ b/meta-python/recipes-devtools/python3-zstandard/python3-zstandard_0.26.0.bb
@@ -16,7 +16,7 @@ RDEPENDS:${PN} = "\
 
 inherit setuptools3 pypi
 
-SRC_URI[sha256sum] = "7713e1179d162cf5c7906da876ec2ccb9c3a9dcbdffef0cc7f70c3667a205f0b"
+SRC_URI[sha256sum] = "f8512a3ab00919f3a0352a02478b342bf33f6e71909a07e68a30a87b16c96471"
 
 # Because the pyproject.toml is still in development and it contains invalid
 # requirements.
