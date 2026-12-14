Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.70379.1797233323859728928
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 13 Dec 2026 23:28:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=D6h1nUFp;
 spf=pass (domain: gmail.com, ip: 74.125.82.52, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b62e916f9dso2547117c88.1
        for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 23:28:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797233323; x=1797838123; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TgRN/vo+WwIwC1Uxjj0X2XnA/W7gU1LQoML8fBuSrKs=;
        b=D6h1nUFpVQAgRZCY5eOznysSObg96jhLpKvNm7VRmopl68PoIkrfx0jhrnDp+qwcaz
         rCSdg0dcjtYUl02xbNwfc2oqLp1KbjtIYgY3Cv9GnySQXJfzZB+UyPdv42U9w/LoX5xq
         XrOvcYNOqQc7FSBHLz2IZsSl+1nfIL68mwVq83m+JbKHPpwv78Lw6min2XtPjW9+2GqV
         caYs9IggfnZ6mDcsQLnrxV5z5aNxLXVfJbeERnA1lA+bHfabCP/124K3FWDHg7nHQVdv
         6d1UBjx8nqG4cVNtQVV8e3ZZU7j+Bp4c0psMnko+cUr1Zl/8Y1Bw+ZF/OVHboezoaRsX
         UdtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233323; x=1797838123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TgRN/vo+WwIwC1Uxjj0X2XnA/W7gU1LQoML8fBuSrKs=;
        b=1Ar9uEpDqrhVlIFrKWWrN2FdjbAK+eOg/Ha1YLeTRER9RNbO5xIH6vyVNIMNgJq9CS
         yH6m1uqIClsOS02huko9q8JNN876Ggeso9bYkMlpicBRDzd5xuTISQE7lFhVOjCPKDAx
         pB/g6hOvl8YR4fkfUPHqF/fazTLMObfizJsYqTCUgPRokjqopmRWf8COWqxAB9gHTZrE
         4dciARrpNPhXTGwODSbwsDCJ4YczcWevLCLPRXT4orW52ResxLWRLPygDYWlLO+3OR16
         aCkb+5Ovr60yljScA4MQOFeuTib9AEpgqj+cNxUkXzkf5jptLLuQc7iM4m2XNPEv+vEw
         VLgg==
X-Gm-Message-State: APuU4Z+PBGdt4wg5cd4bT/A1LKP7/KJmkL2T5nsJGzyo2tpzMchq6lZx
	HuSQ7y5dsFRv21L7exvUsVlimsE/hxmD29vv4pGe85eEG+qUrptxgIBK2EmppwG624Rn02bU
X-Gm-Gg: AZFdTZcBX4jg6rPkTYxUwAO9/QScK9KJfOamBHxfwntUNqwWzI2/rlx+ICDBFrq5a4L
	JgTe62z9MlYXoSfZmbFrwWwvzpBtfMzA1qRe6exMzaEHERbwTb3OE7CSh0qO+yDoaqGP2lEfXiT
	cvFLPtN7JOsf8ieulgQguxHKXGXYp3PsJ2FAMfy+QD3t8q9s8LlgflOJr/G3wXLAjqUqTaEgY6Y
	ylFfVQg4OpKSh3Vm85Ui7sHj+yexUgEXKsm1525ntSEhCkQbCV9ilwSSHENnmhb1B4zPVBH3nlc
	XTxUFUOFZ7R7lXTGg0wSVTPgDM5atMqRMluc8Nd2cN6zG8+m1YXS4kQqu74ECE8qU5i9ZiZkd1f
	0pLihFXu8C9mb6S5yhUPnQXtpMAmbn1zTnrJQW/KJatx9pma2kKEbP9CL/J+isijN7T4JSPXRg4
	xc20ZfydAGCNAzasAZvLl7csHp3NAk1eOgEXl0fUmzUzIO89mDNVrLocCfDg+dnixIytjz2wgXw
	tzRNoBvwukq+IAwhQA/fGVQ0Ei35NbAI3K+An3P7cDGsWf/thhjRM3bgL2Oum6G/ZsvWefOyT4e
	2J78nx8uui20I83v+8uusnPO3x+92Y+49ad+FplKaQx0ANgXJgKo3gbZFu7MT7lD4Bt8PMX9sQZ
	odndKYCm8ojT2mR9BGLg+JTujHSrXh4C4sDB+EFp+5KKyLehXtaBjPuOeKtGQrsQYukl3BE2fLi
	wZlUSPmj0XEqu9TkK8/MaWJDVcxUkJ+qDlxLMV6JrbpsF43XFnFQvRlbRjtQzWlAwgaH1OS1/kd
	7o/6SLV4N9EyGj1F5gVf7lYPUQuPDflAfCDVswmKrdmZNgR7k88BniocP6hnQ9saTWhJ3N5v82/
	PMVBL2FFX0Y3W+EUqFcIQTCOwQ==
X-Received: by 2002:a05:7301:d86:b0:386:b4a1:d92a with SMTP id 5a478bee46e88-389fc7ffa47mr7025435eec.1.1797233323091;
        Sun, 13 Dec 2026 23:28:43 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm23687889eec.5.2026.12.13.23.28.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:28:42 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 04/10] python3-pyproject-api: Upgrade 1.13.0 -> 1.14.0
Date: Sun, 13 Dec 2026 23:28:31 -0800
Message-ID: <20261214072837.1844204-5-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
References: <20261214072837.1844204-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 14 Dec 2026 07:28:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134420
Content-Type: text/plain; charset="utf-8"

Pass backend configuration with -C/--config-setting on the CLI, reject
malformed build-backend values, and SubprocessFrontend raises the
original exception instead of waiting forever when talking to the
backend fails.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...-pyproject-api_1.13.0.bb => python3-pyproject-api_1.14.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-pyproject-api_1.13.0.bb => python3-pyproject-api_1.14.0.bb} (87%)

diff --git a/meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb
similarity index 87%
rename from meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb
rename to meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb
index 64221415d3..68503d7017 100644
--- a/meta-python/recipes-devtools/python/python3-pyproject-api_1.13.0.bb
+++ b/meta-python/recipes-devtools/python/python3-pyproject-api_1.14.0.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://pyproject-api.readthedocs.io"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=11610a9d8fd95649cf8159be12b98cb7"
 
-SRC_URI[sha256sum] = "8e6b10ef8cd3282528e72a43174b28058e5a2e518021590e8efd37c14880c5e4"
+SRC_URI[sha256sum] = "0e7e323dcb69cb06550bc67345deb4ff4fab7f044919cf57d116bd56e5bc2102"
 
 BBCLASSEXTEND = "native nativesdk"
 inherit pypi python_hatchling
