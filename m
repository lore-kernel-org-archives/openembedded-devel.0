Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3882.1796409156695224997
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:32:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=PpqKLFPF;
 spf=pass (domain: gmail.com, ip: 74.125.82.181, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so2053842eec.0
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 10:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409156; x=1797013956; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gC0yhRwT35HGGtW5Vsmv+F2ojeolDUguC3jgHLrLztQ=;
        b=PpqKLFPFHqy1KuWlQV99IsYZhEQu10MGxn1HdH5EgbVOaCaKz+AKl0aAe7f+Hk6nYS
         hNxqCvOhwJ/PCo0js4LyfRSRmzMGMLBH4kJQTiKeDFMsLWUQf2053r4ogpJaOa+JPfF+
         GpmywPp3tBAWwZwZSsnete/99Mdes1Q6ExC8UkXn4HCIaC5noak3GODkG/O/JwhCvQ73
         jZZIlSbvpBFb+0MSDZ9I65fzuLx6UvPQuOuGxScel7ZqUqb9bm93/Z/Q4NbjNfKEgRIR
         cDqfAJl03oAV6wXFGDFmTr2PjD5y0s+a3ulf1EqkAs89MayYimKPGpEt1puI+4yT3mg1
         JplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409156; x=1797013956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gC0yhRwT35HGGtW5Vsmv+F2ojeolDUguC3jgHLrLztQ=;
        b=NJKkBOxzl7VjcNiJE+Pb4ZiFF+tQw+iFCTNZVQ9TZpgk+giEHmkqjr3kc+GY/IcvDe
         Di1yDbgVVOZv1zgUwtX4duea03DmpxNoFrTLfp03lzeXQ92Aqb/RX8T02RRMpjAIgJzA
         hqUQOY3NoEGdSlpx0R/IJduEzAo/FWL1/56nlln6ebmV6zdojPjkmAfeqBkyUPDDHx6a
         PekHEUdwGulbrpsvbv7CcuaN3lICDwfknWNprLg9GVPQyApLpGm8fXtik9xeHPK2WZ8Y
         PLKWS2WiOLhNLoB0KJV83C6pStA++iWLz24pPsMbci0Hsp1STpqcIq2380STksrqx+mn
         p0GA==
X-Gm-Message-State: AB4q+uHweGq4hmvyYcEQhqaJI6Rzuj2JsoVr0plHAMIYhtAftky+XBeo
	GNdOLv9zOEa46uB62Sa/f6HC/iiY/Z+S9st9uoz/rEteWtDfAqRZywghoiEBVnix
X-Gm-Gg: AZFdTZebR6RABRMVq6POiUP9HIdt54eU5VYa8UYtdUHwYQuSQrVzlbpilwopiJvtLlh
	s18umettaWph+BRq5nG+QbZSxvWYzT8V77s5tz1YnqZF8LARw7AlIoU4ik0MZVGIhUIZHXCTmkD
	rYLDEplT2URNwE9KkzdUkaTouL+NeqL3+GyeIl26Tgjsig6dIVzq2MgT3uFT5VHvtmt0BmI+63W
	jMpSynrb2le1DBd01A1KraTP5G3VHHgdvzZ1PuBUSVkQvFvj0F/J6PK60gxlu1b0TZ41igltjfQ
	MfSOkM5bmWNo6z+8zQRfTv4pB8YTLsD3SGnonrmR9rioU9XLnHTuR/P/CJPyS57o0rvkI8Vj8Bq
	fsDLomi2o5onp8AM5eIKaysE5ggHx6XE+cdFxWjlyRiqqnjviYxig8gV5sv9nxsMuBIptGZADin
	61eUBU32UIRlQ5DDCNQdiDh+R/WiIbhU6K3Kly+8jIEQWVrhmtnBv39p+cE95neCWzH1zIwB+2b
	3wjDAQxUJaRz33xnC8YzTLrP7ZGB89wmtlajtGhRmEZG7/3of+Erb/Qnp5ywYVjos8asJZSj/cI
	JiIYIaIsO6PFUe8+AvxQd+5C4e4QEsXQq4SM62BbpORvLVFa3XKujw7z0ooRPLch10lSEuv113t
	z5Ktrxck6MLt9CKiK+nXD4HMMVM/b1NpJRBJl+F3Tl52J4YvGV5hDJU/gtsqmEf5UX+ObZdm0DA
	jdGqupVgJvSVpapErJ+mmzXyR53syqkdnIJfUsvYiLA41rZaK2xhoz8+s5FuGomW+BRgyqONZ2s
	QGGRXCEnhvGfdUg4HsnSIwwtZLo9c89hePysNW+df+XOoRCYLAr/SU3VFHJUGmIowJCeIMfIyE4
	bBP7
X-Received: by 2002:a05:7300:d406:b0:387:481e:77c3 with SMTP id 5a478bee46e88-38752194178mr2571550eec.23.1796409155916;
        Fri, 04 Dec 2026 10:32:35 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm10064456eec.26.2026.12.04.10.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:32:35 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 0/2] meta-multimedia: Recipe upgrades
Date: Fri,  4 Dec 2026 10:32:32 -0800
Message-ID: <20261204183234.546122-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 18:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134057
Content-Type: text/plain; charset="utf-8"

Bug-fix releases of mpd and spandsp. mpd gets a tag regex for the
upstream version check.

Built for qemux86-64 with clang.

Khem Raj (2):
  mpd: Upgrade 0.25 -> 0.25.1
  spandsp: Upgrade 3.1.1 -> 3.1.2

 .../recipes-multimedia/musicpd/{mpd_0.25.bb => mpd_0.25.1.bb}  | 3 ++-
 .../spandsp/{spandsp_3.1.1.bb => spandsp_3.1.2.bb}             | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpd_0.25.bb => mpd_0.25.1.bb} (97%)
 rename meta-multimedia/recipes-multimedia/spandsp/{spandsp_3.1.1.bb => spandsp_3.1.2.bb} (96%)

