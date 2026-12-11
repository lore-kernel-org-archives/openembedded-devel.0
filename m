Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6987.1796974404632094422
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 10 Dec 2026 23:33:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zPOMRvln;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38431138772so591596eec.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 10 Dec 2026 23:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974404; x=1797579204; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MGm4zMqHds9W/0Y2R68VNxut+TEWUDhiRBvT9CkWiFE=;
        b=zPOMRvln00MtAx01hE/bLu5o0m/DEjlDykUHHgsFruVsdOj2WyorBMujKHtknHVJzr
         8XonFSFrhWgG08oUKVAXyqSXFDQkvrwsUYGClJFtKpnbO+WDvKbzqBkGa/PmXW+TcdUA
         vaJOeNh4abiV7pazJaMh/Epki1weur6LU6w03Wwc/4BzYl5VagYNamu6NiiB9cggM0dH
         jlSpOIbbHW5BrKfS1A+YbPwVAOn+oEyS8YCfbw/bz78vFlmDfkf6aGpDH1rpJv4W+IFu
         DoTDt54Izw0iOyaESTN3jHunRNrnkrv2ggto/iRlhXnr9kvlxKujlIGdECqEZRd3juxF
         XCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974404; x=1797579204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MGm4zMqHds9W/0Y2R68VNxut+TEWUDhiRBvT9CkWiFE=;
        b=tWaKZ1uAD/TPa8OuySXxTDB4kbEWnHdOC3CqwHhXGVxDQsLOqbvqFK4HRX4OqF/Oes
         Hui1FZ746RMBqnr9MdT5ti1soz2TT5OGhzTdWL1WX8A4uo1Edie6JqZrB6mlNbvYau7Q
         8e+2IizIYZtkpWcm52g5sgChmE4qNptpqjntfjH7lBI1ip6XcsjHMhDU58HZJ3QzaOAO
         XezfACZYhvFj90cxMLjOKlJ6oknz8cMZkXkAenxxSQpjhAEsLlDGKCOuwiDbgHQAj7OW
         IUmem6O/J229fIAHphyXF3nl9xfWEjm1cKTVuQ1n0Jl8o0Y9VuiL/DTZgcWxX0oXvnBp
         Mkgw==
X-Gm-Message-State: AB4q+uFtQT9A0fHvbepk7HM/TfIBRkgyx5roBGqr1FfBnHFBx94gzDXe
	CcxRWmsCBOU0qsMZ6ZsthpWZ1APRF5g0eLvIT+pvjdn/fTgbv8dxGZVr7mlqGnCYFmmwyQ==
X-Gm-Gg: AZFdTZfm6ngoyGHpXmdCP33QbCRDX9tPBXncFcWEY8n7lj8sNyWZhjMK1hvF0Fk1OeG
	eiK+HBZUScQuVdJoi0cOIHCjprPM8x6/6zNqvOFmY1112aRMYHI5Rpecn8+nio5XFAs1jWWjdI5
	rZ38tfAhFRcJYVoKsDAohYWbyqaMPk4H1ndNT/2J069trF5hnhE1Na7M7h+L51tPbTOSz47HpJ+
	BiscJ56/rwhrbI2LZnGiAvCwJVh7bDnlwAODwJeQHFAgcIBXhIJQiSrbKOFURH2SfPFw4b7WFZm
	nNXQZ9XvDioDU7vC17huHEUKJmM1NxQi3Rr1+JxG0rAkmzZUMuuxNKhzxaG+Nh75Pp4L6IplW3R
	ng+qYSfHLEESC7873vt8y0hcyaMaCKvOcxVgB6CBEDFJneRx7XhMonR/RbN1oYB2e7mn0z4gGJk
	qJ7TgviIm88l34RVFTzQD11evFrrcrTf3ziH6T3pWuBYpwnXtvFoLaPErl53p2cQMCRzRRC1K7p
	SJkLU65ll/J4GJ13JePAVHBDBM6/FfVTH+sQ/949B6bKFKBdxznQsWNpscPmI6FVWK27eiRkl88
	dEDuPI28myhDydFRGouxjHZFBk54DAjqlK8FsVp0IsIv3LslU9/n3XcNEszh6gksXQjfP7I0Auy
	zYGZw1qK/em8oP21tEvGcEo0GMx3biSFcB0KWN4aRUSPh62mF05g9TfOHxG5oXhB6rBAdv82+1c
	7ATPz/4oiqYa+B05IpvoZWsNDnLN0Via0sJTmtunr0eHN1HeDFwU+qaQ8RJWTBPEzenxr8FunBY
	kV1jNgINlK6HEoVTmaNraSX5l8k0TzpvY8t32+AYzatvIQoXb+tRTBBjnPTyAuZHsZaz2fQgSZ0
	bRlnb3ckDretY+sLHcPJso9fCg==
X-Received: by 2002:a05:693c:2d81:b0:386:9b9c:ef1b with SMTP id 5a478bee46e88-389e34ddb72mr1723038eec.3.1796974403808;
        Thu, 10 Dec 2026 23:33:23 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77f1be4sm2933267eec.27.2026.12.10.23.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:33:23 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-networking][PATCH 0/3] meta-networking: Recipe upgrades
Date: Thu, 10 Dec 2026 23:33:18 -0800
Message-ID: <20261211073321.2955987-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 11 Dec 2026 07:33:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134318
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- samba 4.25.3 is a security release (seven CVEs) and removes
  AES-128-GMAC SMB3 signing, which reuses nonces with multichannel.
- pgpool2 4.7.4 fixes a heap overflow and out-of-bounds reads in the
  extended-protocol handlers.
- miniupnpd 2.3.12 is fetched over https, drops the CVE-2026-107159
  backport (now upstream) and adds a patch for musl, which lacks the
  arc4random_uniform() used by the new NAT-PMP port allocation.

Khem Raj (3):
  miniupnpd: Upgrade 2.3.11 -> 2.3.12
  pgpool2: Upgrade 4.7.3 -> 4.7.4
  samba: Upgrade 4.25.2 -> 4.25.3

 ...-to-random-where-arc4random_uniform-.patch | 40 ++++++++++
 .../miniupnpd/files/CVE-2026-107159.patch     | 78 -------------------
 ...iniupnpd_2.3.11.bb => miniupnpd_2.3.12.bb} |  6 +-
 .../{samba_4.25.2.bb => samba_4.25.3.bb}      |  2 +-
 .../{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb}    |  2 +-
 5 files changed, 45 insertions(+), 83 deletions(-)
 create mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/0001-natpmp-Fall-back-to-random-where-arc4random_uniform-.patch
 delete mode 100644 meta-networking/recipes-connectivity/miniupnpd/files/CVE-2026-107159.patch
 rename meta-networking/recipes-connectivity/miniupnpd/{miniupnpd_2.3.11.bb => miniupnpd_2.3.12.bb} (86%)
 rename meta-networking/recipes-connectivity/samba/{samba_4.25.2.bb => samba_4.25.3.bb} (99%)
 rename meta-networking/recipes-support/pgpool2/{pgpool2_4.7.3.bb => pgpool2_4.7.4.bb} (96%)

