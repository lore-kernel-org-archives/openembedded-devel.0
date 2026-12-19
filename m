Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10340.1797657111918288277
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:11:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kwp3ixp7;
 spf=pass (domain: gmail.com, ip: 74.125.82.50, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3472376c88.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657111; x=1798261911; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PhVFIXDjqqMssHGa7L2yuV/VPPJ91FvTS5X1wLoBlg=;
        b=kwp3ixp7b2hI6weWAMcQt9McNlQrfukoMAgEiGnGIlOfGik+iAZcau3lvEO8r/GYFd
         C3lBLe5fJOnO0uzuPH2MiqSwkA6zP9UFZUBzJFfcBkkHaS254iKJVMdgKEE2wJAEe7BJ
         KjTHV8mqiBPJeBYVyfxrd6gfegIcd8MVnbpvSkAqpzCjhGPZceETQrkloIeYVmQk1Hnb
         mvPLTJ7bekvLZwS+wQmT27xYKYsjIv+jgZseXgQMSyfbIRbtjXsH1W6e776Kex+u46j5
         pyUinhIEnk0y3fGXzh2Dj7dtoQMssh8txxNd00M7FWOLmHpF3PYnZp/GEWFkq4seZCOx
         itew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657111; x=1798261911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7PhVFIXDjqqMssHGa7L2yuV/VPPJ91FvTS5X1wLoBlg=;
        b=Kop9AN5hpfQQSWxDvaQKk55ofK6FJCTF0JiVAei3PzSEV/o7CWqr4Jcz1oB29fIDKp
         x4qpDBkOKb4snCehjci8uS8CS55CPz2IzCE7xf5CFMfmqARLbNq5+gbE4qM1oUFldbvP
         8kKZdycf82EnF3S2YuTeyQ1SJIQdrxq7VHYXB98e9+g7eodBeEIil1C/EKeNwjufAB8c
         LWEn68COjeZPzzUq6e7GD2it+VQLGQNUt8Ll5YuFY64uj7bHL2Kg0+iOxZGC6V5mHrx4
         ka5FWVt5weHGiNhUUvDarlfTUcwh+uzdVsp5ukAdAG/22TY/8N8KCXz0P3gVK+y8+iSE
         VtnA==
X-Gm-Message-State: AB4q+uGNqtA0L09nybgScLjaHWYQsLN+A1jaxHSZQp2FWc0pmjrEk9bv
	Ysz7pPbksgZO45yKb5hU0hn7CvhAzmsojC+8rdjTUTK/tV8Bpc0doqv7PkZ68cfb6ak=
X-Gm-Gg: AZFdTZfMaCk8VxSHsArVWFP6MZwUGkm8Auul+nRsRtPqSxtVne+HGH5EFL+dBQk+d2l
	u5DkuD5PSFOvedXVzyTBrNQDd4PAqnSs6o6FPDzCOIrkOA8yIJEBCu5yewqYMtAOxpQajQXufOR
	rIA+plYbFcKqYyLe2lbbM0ukIFGrYXv78w0N5dTvCTxRaC1Hc5ERGNo7d58UeJkh3ZQT6EfpyW6
	5lLWNKrFCwmrrE5k0zfFTWP5gJ7bbrV9o0vrHx2hzIO3zIxu5zsCFmFKpQmrrMrq6JMQAAzkMXu
	EWay2jidAPbqdmb+qSYr9XKZZaWUojaOyg3nJ6SVPdBwMPna/bTqcxW8mkH6V7S/K96ClJnDeno
	QQylq//T4GFml5c01v4NjhqPkx3Y5OvwpGOmrWRGSEpwYlkWkgx61OnSF+zLHJurPkEM9dbcQPP
	XfHuITA7BtdBvz5zyAqSWsIdOCkTrCuIb4BE45QD9rb/wqU1hOdJGE94sB9LVt13xvA+eA3fjBs
	yupVAmh7CslqroMAgIBj1eVO51yt+aYyHmaai1ohaQGBOmTK9tHkYMhO7vl0VprdnzByTtLE0ww
	bJYBvQxtW8aZHzFJg40HqdWC+rkAsgEcNzoZMSJBF0bUt3bLEShBo0bRZLu2rRO6anzubi5mLRh
	71lkka7IilhJQ68FHesMvfkmcyxPeLnW0xnA2TX6IEzQ8XMl35TpNwcRTUFl/ocUnpd1pZwV1FZ
	0UK19gn+X6CqYApwZX9kxxmkOzLXJbZzkeF49D42Y298h+SrCv51MUhyBCjVA2nObZwsvkEOCeL
	bZImEicFBhQfWai4zgyOR/93x1OiQTJLpUlTxTmbI31XWY9hxlNizvm5wQWLdtAU6mZ5y1hw9hK
	43+jlDKtVaylNv1QsV31ZJW99w==
X-Received: by 2002:a05:7300:6d08:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a99cd7206mr1239375eec.0.1797657111302;
        Fri, 18 Dec 2026 21:11:51 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm2282861eec.16.2026.12.18.21.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:11:50 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 05/32] python3-mypy: Upgrade 2.4.1 -> 2.5.0
Date: Fri, 18 Dec 2026 21:11:17 -0800
Message-ID: <20261219051144.75146-6-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
References: <20261219051144.75146-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:11:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134672
Content-Type: text/plain; charset="utf-8"

- Better generic type inference using argument types and the expected
  result type.
- Mypy-specific error codes in '# type: ignore' and '# mypy: ignore'
  comments.
- Overload, protocol, narrowing and dataclass fixes; many crash fixes.
- The legacy JSON cache format is going to be removed.
- Requires ast-serialize >= 0.13.1, librt >= 0.17.0 and
  mypy_extensions >= 1.2.0 (all already in meta-python); the
  faster-cache extra now uses meteorjson instead of orjson.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../python/{python3-mypy_2.4.1.bb => python3-mypy_2.5.0.bb}     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-mypy_2.4.1.bb => python3-mypy_2.5.0.bb} (89%)

diff --git a/meta-python/recipes-devtools/python/python3-mypy_2.4.1.bb b/meta-python/recipes-devtools/python/python3-mypy_2.5.0.bb
similarity index 89%
rename from meta-python/recipes-devtools/python/python3-mypy_2.4.1.bb
rename to meta-python/recipes-devtools/python/python3-mypy_2.5.0.bb
index f7d182fd6a..190fc243ba 100644
--- a/meta-python/recipes-devtools/python/python3-mypy_2.4.1.bb
+++ b/meta-python/recipes-devtools/python/python3-mypy_2.5.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=572a4af76db6990f02b2d82f387ea10f"
 
 inherit pypi python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "63b590965691e540a335fa74dadf31a7069142f6b72e234689bbd244edf55623"
+SRC_URI[sha256sum] = "98b7f06ae06aa27862e051eb6ac72292f23f6dc2db0a38086febec62d4256ad6"
 
 BBCLASSEXTEND = "native nativesdk"
 
