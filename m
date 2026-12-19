Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10303.1797657141065785551
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 18 Dec 2026 21:12:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=y+BtiNmK;
 spf=pass (domain: gmail.com, ip: 74.125.82.169, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a43c0b706so4204141eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 21:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797657140; x=1798261940; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAy3QQAwXEm+qMu0MOIYDUTZ/fNbnWGZyyTJj6cwKGM=;
        b=y+BtiNmK00XPOOIkj38pOeQ7sasc8gOjVSdZJwdw7AElun41e0Rb7tftoMG9jMl0hL
         A+kEt+khVUmXN2Tk6S1dy+nWDxudGq23wkBIPWB9uwwBzOxLiStn4TffgK4qQ8wUTGsx
         7UVlMcnQoF4lLoYjySD43y1PLmsdN7cjwWIicI4GmpwQ8byA990pG5p24ZmoMRo3CIbn
         NmszzjSYAv2bkA4FinPRKA3awSngZNC6xZix5aGJ5gYJeFMyg8wIso77O1yoprsPu8sm
         dDzuGJZ2zY5nG0OyjasJGIbjjA0fV40e7fyixa0uGSNcs/14swOsaB1J9+ltswV2M/jd
         FWbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797657140; x=1798261940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAy3QQAwXEm+qMu0MOIYDUTZ/fNbnWGZyyTJj6cwKGM=;
        b=F0O3U75DR9H+NMoRkWNT0FhQYu0A4pGlw1cL0yo4KjNtSmlqvze9/vC9g36ajwuuZB
         jqdluqsKd3w+CvBxpRQrdl+rC8mFys52gAqhwIiAeKkjz/cnE/DoVRJfaU0OQgleFNoP
         4y9DpqYazNZj9gzFuBpSpi4bOoIn85vLyyDy4GhTNh6LZHICpA5sLL2DyC29WRa7qAOj
         wV30B9UeXb1E/hH7Kjk0wE8Yl4MRUMPN+oDUPLBcHJTWBlpWbTv1rpEm4d5/aZE8PySa
         P0P3IVsO3Nrj+Q2pRxNAjdE25dzSeQbFLEEDnaBHwbwEyeHsGBtqc9mEWiRU25EAcAgh
         EZyQ==
X-Gm-Message-State: AB4q+uH9OmeMaogGOYtPk3tSmRT6gLD4EZH6lyh9lEqudNtx08tf4QFu
	a/qvO5myWwd6gKmvPpHcpAkOaSC0GrUW50QInyi6zn2Rn/ttvbzjv1kZvU8aXgZYfbg=
X-Gm-Gg: AZFdTZd7yjCrNSP83iwpmT94eCmq0FpMkOn1iuWA/iDoqWVlfzpIPRKtd4zX4ZaERni
	YtDoYU38aZl/UPGKmeAnkUwtFWzC88DkXxaavOwk/n1mPzhxOJHM9HZC7sa97kKWjv95pV/xR6Y
	NkfnTdyI0885jT4s6mPjtsFT7kVwvsOc0kEaE9av9Bh/cnB7hoiy6jMqYB7d42W9Ju0Ju5GbibH
	IvQroqH8Trh672t62A9O7DLrgfg9D6+f3eiTRFWApkPEDysiL+K3gzmpYSXS2wc5F4WhDMXIIui
	vgtVLZk4AAvV6fN2o6zdGFeh2JxXIhOH/NhrAo2/0U95Hmy1N5M6YD/sQqKqa29yhs0Cb9NcOnb
	LuRaFXIGTC3hCGJ/xUbRyEmIO3O9bJnzusMY3yLMPqjX8lpoSQp+JvElJUad1VgPcx30wvEW7Pd
	1dN2T2RABW2wfQy4FoEu6o2H1FsofjpIe2JkhwdRxavwACbYOPwPTkfvgxPftvB1dZZHEq+g1dM
	FmcJdn3LU8ugrl8VjMcAHQwiD0uNe8xWvAQ/4d9BAMoT0dthpR5GASE8q4wXgDBhkimehxmibo6
	bRFvhcKoy/5uGrPn7pBAWo8w0hgFmZfhIA1ufJ/GGmlVk6cCTfLsVopSE9m5PWlb1a6gZbTNYn/
	t1O9ATSoWaEBekxZQ8dmgsAItp/KGwcWj/jmDAWWt+3obu4lTLa1L44bbsKV3uQzow8HeOZ7aIR
	4W4+W/JUO/RUkiJeH21n0dkvXGdgAb0F3oOIA8gCRWRB8sFb3oUi4OXlZprhrFphQs5VmFUkqZX
	TIDJEartB0MNoslpojUSs8VxF8WqghcODs+PQvdDIDk88388oGCWAq7WFI2n2TQ6fuGxf7NoDb3
	QV9eziP6F06UnvUpbJEqDyeIfg==
X-Received: by 2002:a05:7022:ea24:b0:1bb:de30:194b with SMTP id a92af1059eb24-1c14ff01c7cmr1128559c88.13.1797657140432;
        Fri, 18 Dec 2026 21:12:20 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm3252244c88.11.2026.12.18.21.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:12:19 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Derek Straka <derek@asterius.io>,
	Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-webserver][PATCH 0/2] meta-webserver: fcgi and netdata upgrades
Date: Fri, 18 Dec 2026 21:12:16 -0800
Message-ID: <20261219051218.75248-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sat, 19 Dec 2026 05:12:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134700
Content-Type: text/plain; charset="utf-8"

fcgi 2.4.11 (FCGX_VFPrintF one byte overflow fix, abstract socket
addresses; LICENSE renamed to LICENSE.md, content unchanged) and the
netdata 2.13.1 patch release (crash and deadlock fixes,
CVE-2026-146587).

Built in Yoe CI on stage dacc3405: qemux86-64, qemuarm64 and
qemuriscv64 world builds with musl, and qemux86-64 ptest images with
glibc and musl.

Khem Raj (2):
  fcgi: Upgrade 2.4.7 -> 2.4.11
  netdata: Upgrade 2.13.0 -> 2.13.1

 .../recipes-support/fcgi/{fcgi_2.4.7.bb => fcgi_2.4.11.bb}   | 5 +++--
 .../netdata/{netdata_2.13.0.bb => netdata_2.13.1.bb}         | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)
 rename meta-webserver/recipes-support/fcgi/{fcgi_2.4.7.bb => fcgi_2.4.11.bb} (61%)
 rename meta-webserver/recipes-webadmin/netdata/{netdata_2.13.0.bb => netdata_2.13.1.bb} (98%)

