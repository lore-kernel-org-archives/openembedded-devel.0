Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10292.1797657123215379350
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=LVBUYaY5;
 spf=pass (domain: gmail.com, ip: 74.125.82.46, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so4055060c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657123; x=1798261923; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QVqHfHUcxWvti+y69rTIH5PHHDnLDhUlbVOd2RAhpxo=;
        b=LVBUYaY5mKbE28V7zZvOMHd/ogYCRajFwNeQT5V6F+MX37vD2UaEuOZlWR6bNQBlyB
         KMmXpm9AyhseoaX4BhJIBxEoqpBJPAcrf/eCCw+s+7bZx3j409hZvjCVhKpjzYg5YtaE
         dYpg0KYVnTowlR9MCU65NC9X/8CmnVqkbiLkPHjKcp7gEiVu+yiqhUdjCelY8dBeTNLq
         ABzY8eCZJlgdaQ9nvrR7r7DC8v8p6x78cl0asc4/0WFqejd2ahy+Ki5FYCTkefBl4HGY
         twHKFJ/B3c4xQPbOfWS1hgTstE/RVQT54hBFjyWGay48mtFMPD6Xue2iVoHp6/azmC4h
         BeyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657123; x=1798261923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QVqHfHUcxWvti+y69rTIH5PHHDnLDhUlbVOd2RAhpxo=;
        b=daIKBSKs3+kBsqbPOR3/jl4NVMo1pTpfkDV5rVj0Qs43mwGwx2+oavpzG40bQjKLba
         fod2bq8+CIb8WFsms7SeBu2caHr6JOC2h1NSyAutgUCPMV+UrC7g+L66Pf29HKh9q08X
         QtPXisEQ50zE6TJ7bo8J6UCQZIDKPUCziZWDA4uJ2VC+kmxalykPqGg715PIz/w/fJBq
         1nq8KM5+/ljWsry5/iOjYkHy1s9O47D6uiQUyICYs4ZI3w+7YmINmmpwMpXMXMx/eMtc
         LI/IX1qaPWt3MllAm9OqQCHmOdXra6vE6WBuF6c6NVHloFavGM8L1vx196O5YNG2759E
         /ZLQ==
X-Gm-Message-State: AB4q+uFLwlMmm780JAC92M440jRYfYO4xQXZsSx/eNmoKL3cSHygZSWo
	zAcB+EbhoFqPt2QMka+t4hGMeRe+S4v2VK/Li39n7ICYbOCvI+dY1ync2yFU4e1z2LA=
X-Gm-Gg: AZFdTZeQ5UYPa+iz1sU4l/dvzlOLCOapvt17066Msassa+zLDA5a/9z8XT9sCO3BAbS
	IkPFmTzx1iUHey6k3ntu60kfrNCie9/4pct9TsbIkIo4PNk9diB178fSMnQ0oilGIMfXi5U/zra
	KAYgEvnnrU1WDZjPXiPz7yzHXT/az2q3ECDZaBA/5owJ+cuNADX+3+CuD1sBMOkJoSjx+MG6VX5
	467VK43htcSLa/sCgRm3mYpd1h7NWz/YphJu6ZOnIJPPenucYW6zG0JcXWoLanOQ4LFT+Or/C4N
	5ec0myntmg5jTdQWvzcMbha0L90sCv0Is6UqHrTpcIC+o3kBzTbtziiMiIFIcJTrQXr7BBCkV4i
	wfBRHxlVo51AR+Rr7hpHq/MKKM1xiJT/t0lOWYGLKo76/VPQ/dUUOo+4iIr/gAog7legpyKMuO5
	uCok/5TGfaBmF1h1VVy+FgVUGtqFkJlSMoYR3S7ETQIWx+cjKqrxqaG0iVvK3QNi2ET/5tcyyHq
	7rGeE1LjI/5lVNY56mBzGqYCoH25gi97Z3i/+x0jvduehIFSR7KQ7DifKCfRBXGZ9OZnVTGRSF+
	Dose1tD717XLn2EKQ84FcBwKsv8SOO9HDkC5O4hpBCPoMOQMuEI4niyh7+T6jKzNfZu4j7qUsKb
	vNXHeNlrjTur18c1J/Y5vwwOgtruIe9gN7v5baLVCIJ3pEOeYe2budGfjYr6hfR34tjz4TVYY+/
	SyauBSAnhJgvfZt8zfvWhVdnVhksFFhYpB9RPup5bXgFEQYje61Rsq4mOYv7DxPeh4FrgEtom3O
	7Cypd7XRDW7B8A9uGsrDBlSgcBLQ6pTY8LCloDttjMgRK6f8S/RhC+UjPhUxemgYjtiYRK6TbYz
	g0h0dwGkkTlndwKfBfmBG42xFQ==
X-Received: by 2002:a05:7300:5356:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-38a9a382eb9mr1079045eec.13.1797657122469;
        Fri, 18 Dec 2026 21:12:02 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:02 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 16/32] python3-types-python-dateutil: Upgrade 2.9.0.20261216 -> 2.9.0.20261217
Date: Fri, 18 Dec 2026 21:11:28 -0800
Message-ID: <20261219051144.75146-17-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134683
Content-Type: text/plain; charset="utf-8"

Typeshed stub update.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...61216.bb => python3-types-python-dateutil_2.9.0.20261217.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-types-python-dateutil_2.9.0.20261216.bb => python3-types-python-dateutil_2.9.0.20261217.bb} (74%)

diff --git a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb
similarity index 74%
rename from meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb
rename to meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb
index af6f470dd0..0648f069dc 100644
--- a/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261216.bb
+++ b/meta-python/recipes-devtools/python/python3-types-python-dateutil_2.9.0.20261217.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/python/typeshed"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://PKG-INFO;beginline=6;endline=6;md5=320eb2c24b8d2e890b6800000ce9352c"
 
-SRC_URI[sha256sum] = "6590549f295f8211ac2c0f81a71c803f4da28f3eba1a46e97b517d28305f9227"
+SRC_URI[sha256sum] = "43618d75843c6ef0fc49ff4456bcedec448f1ff8057bbf014faa5a39f965e5dd"
 
 inherit pypi python_setuptools_build_meta
 
