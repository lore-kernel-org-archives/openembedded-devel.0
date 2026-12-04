Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3757.1796409181354010564
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:33:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vbIdTZhg;
 spf=pass (domain: gmail.com, ip: 74.125.82.51, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso2973451c88.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409181; x=1797013981; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4DAaZVNSvk8hrhOjm2mA0cGA0hpnRBZK0Xsq9x48Ho=;
        b=vbIdTZhg21E4flV7/U7AuGGess1z0A4LHXrs7SOHGzEuGY3YiDNF7k4bgabDJufFDc
         ByHHraWVmNmM6DZKKGa0VIVWHhENTDYl6CTeia5ij0sb7eRU4qAlkJ3FUZrwPuht31g6
         bGbP+VSUz0ZV5V3lXZRBhn8bT5b1/fwuJU/spc1oTCE3AU61iYryfYoRYtWeowBMQx/U
         Mggf2fKcA1GCRgzqFgzdVAirSOeKvjGMqbGEhbv/0eEnZHAjeLKiJqKxeB4Hm4UZ7COw
         T9vSfJesY9QZn0IO2KZCFhs2q4cmP/JRVrwN9QaAftT7i1k8eZ4TXgfIvkRvgaSs/bhr
         HnFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409181; x=1797013981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O4DAaZVNSvk8hrhOjm2mA0cGA0hpnRBZK0Xsq9x48Ho=;
        b=rM3OyPlpMjx6RAISayav/aK6TyPDPWb1PXQtVhaWVOglSEY926XSXQNcURMY4y76H4
         +uazbaCikeQRMqulMWlUpCL+hXj85CVaWaxfa5Klc++GprTfhcDUanhf8MGlSkJUFToD
         14YuM1hHuXKifItGOXKUkmV2xg8xfpAZrWqKgOc581hQTAmm+pPr7GdcmEi0BJlCHwMA
         /OWcSlkGvW738NRagXDalhCdfT0zE6GjZl4T/vJiWLvSfjNpi8VetSebsJ/oLfH3iNLZ
         XUFAZZk4s2mUkowPaEjEDA+CpN6leyKA7ZlpvbgcpPGXYLeYUL0E5Oh9W+DyxH2cIKiE
         Zg6w==
X-Gm-Message-State: APuU4Z8nyGkMaNNuy9fbQV3jF/5gZQ2Bqus3szcjNKdkXncjcSYuJ4Ot
	KUy9t+rx/kzK5tBIakuNTJs79L0HhifuxmNAaVX97Q7v3Jg1ADze88OGK4TV1M9T
X-Gm-Gg: AZFdTZdemqM0pxGrPwH5NtAGih+/WKS3WFa+HY0jS8uMoNeJykozvd1jhn8mfwNGRuh
	iuPqv732VVbMflwTz028rrCr9BIsuQwvhL+9iVzHknxEDmBQ/rzYzZeOE+D7KfdZ4nXSU01cVqL
	KAVsY5/f3Ub7BNAW1mTFUUvBV6LsnYPyJvAyfuUHxyeBSDY5OLIcXuxoe7JtTab74ovIaqEQyvy
	MdqS6OkzWCvZshzDGHanwu9YvmPhS5/4EU5/dToLwyIR6VdowfmqU2UNHUM7SfVXVkaDNkQpFJ1
	WHw50U736GdmH88YOqjb30UsXGEkBV5UmD7292Kq/IQKzhJqharSpOeAsGOF4M5fjkUhvRmNJqZ
	Ofz4gP46M2wjZklgH0a43sPsIHU2J49zO3ldpPjM0C25F0SiKX7JuJexUv+klevGw4IZZX8UYqz
	6gNYO2BQBEUchkGc2Ftl81kNKk3ay9wjXvCPc3qydrAAD9EHDnBVEyijDs7ITIbl6xABZHLsBP4
	EU+htD0g7hJ++vvh0YxPZEQBGj5YqSzne9aMtTsEcHOlbQ8Ga6Ccc4X1qlKCbKh/Xb5O/ROAbJu
	xL7EZE89JR8Lr09ca5A9xHNwni0aB+EDvhACh/+hEkgI/bt9i8tgKlE0Tg8vrVhVQKvqa9zbD7O
	M/nS9kfENSi2hz/UKsDTE3HQNoRCmQlxvNodYEfkBPTDgLQcKA8eSYBRASXRZsWGWW+Tu4JM6K8
	AOo0w/Yg+6CKp1myiwmsf+pgWtwZ7zC5xyE3rfFtXqhs38Ia3JW1lr+jrQ9cdlVONmwqM29Ev66
	hY+3Tevy3zPAwu4oFUhbalpB9LsdPv9MiVRm4UkiWgnORtBnS1NCMLNcml3rbIy79jmZ01yOR1u
	8YyO
X-Received: by 2002:a05:7022:b19c:10b0:1b3:ba92:145a with SMTP id a92af1059eb24-1b5d70e3880mr2813010c88.19.1796409180533;
        Fri, 04 Dec 2026 10:33:00 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm8999768c88.2.2026.12.04.10.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:33:00 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 15/18] python3-snagboot: Upgrade 3.0.1 -> 3.1.0
Date: Fri,  4 Dec 2026 10:32:43 -0800
Message-ID: <20261204183246.546189-16-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
References: <20261204183246.546189-1-khem.raj@oss.qualcomm.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:33:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134081
Content-Type: text/plain; charset="utf-8"

snagrecover supports T-Head TH1520, Xilinx Zynq7000 JTAG recovery and
an SPL first stage for STM32MP1. snagflash converts large fastboot
images to Android sparse format, can target DFU partitions by name,
and fixes bzip2+bmap flashing. The new libusb requirement is for
Windows only.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 .../{python3-snagboot_3.0.1.bb => python3-snagboot_3.1.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-snagboot_3.0.1.bb => python3-snagboot_3.1.0.bb} (86%)

diff --git a/meta-python/recipes-devtools/python/python3-snagboot_3.0.1.bb b/meta-python/recipes-devtools/python/python3-snagboot_3.1.0.bb
similarity index 86%
rename from meta-python/recipes-devtools/python/python3-snagboot_3.0.1.bb
rename to meta-python/recipes-devtools/python/python3-snagboot_3.1.0.bb
index 2e86094d4e..e05c4eae37 100644
--- a/meta-python/recipes-devtools/python/python3-snagboot_3.0.1.bb
+++ b/meta-python/recipes-devtools/python/python3-snagboot_3.1.0.bb
@@ -3,7 +3,7 @@ SUMMARY = "Snagboot intends to be an open-source replacement vendor-specific too
 LICENSE = "GPL-2.0-only"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
-SRC_URI[sha256sum] = "280003da631bb47434d1d5428e713524d6cf8a5ee049ebc5990363af3721dd05"
+SRC_URI[sha256sum] = "0652acefc85546e169793cca2b7fe7c2ff876be6662d173fbbdcc4f66af26454"
 
 inherit pypi python_setuptools_build_meta
 
