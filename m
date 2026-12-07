Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12578.1796634895500274315
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 01:14:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=m6OVIsld;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so4939025eec.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 01:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796634895; x=1797239695; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MhvkABiLYSACauD8vRGbTdNRNesMmlTnNW918mnep7Y=;
        b=m6OVIsldQ4WOeVCaHioSvDKXcWSF7HRPloHuzQwIP3lMEw7WXDQwBdS6OUM+5orrLZ
         423aJN868tBcML3ukiy8jKXc+RL3wvUQoE39jDo8i4WoUXPRN1eyYbaTrWBI0uLwDUeW
         RR0lNr5eUM3Rfc4+JjTPx0I16Zc35PCWFVanioQYfkNWbxyUPPd6i9b1uK2lglhFljTp
         yjgJbxB2RW9Zr/vUTN5+s57HJX/NrKRF9iBhjAt06EiwD2/4xOVSZNp9WDClVgDDSy9W
         lZULnLK+zdukkY0PpxVaatnxJZ+kSrv+qnLgQrY9615WLIslB6E7CWX3vClP86GBFyS0
         GbDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634895; x=1797239695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MhvkABiLYSACauD8vRGbTdNRNesMmlTnNW918mnep7Y=;
        b=Y19LunQfahKnPG8UkSvRNvchryN9l818XpIgvXs9rgmCbS3R1UsnopVfPy6R0sKvp8
         3Pt81S20gu1o4q5ENJJ9k4WlyNnyM1ZnxhAjEbuyS4b3fvtOSzpmxMtxujAtomD9rkGj
         UGU6YMX0PVtLApxd910I+MAHE6eIVER4N+/VhHZXQ0TJAJcUnoDGuzHKskpBDYPTa1gv
         Ium60HqDlqvYnmBy69OMSG+NYshe5N9DNCfKQRK8xlg4j3Kkk0T66grdhMlnpG/5rfyp
         5I+AdgZhqbyNyBrYG+11JvQr2VOEyZ9SoEj6rpjh4qczTXnD3uf3s40guwn74eZV3cMB
         f4aQ==
X-Gm-Message-State: APuU4Z8LzmmFB99Fq9QuwtsBO4KQDjBG7EoScMqCkOMg72kt2nduxGIt
	keMsYWZRWDwTtM+kQID16BQj6O+Yxx/x56B3xKGNdPYLUsamWxP4NR9kQVThnNLRy+0=
X-Gm-Gg: AZFdTZeQBMlD3et0l7nP/HEjGeJwhVR1eoSiOa1Bk8RVcEH+XpNv2TqYIFamFGrwBIf
	RhDpe2dtqFbhYBqaIoyXLU2JKILtjhioanpEf9BznOi7E1vniWl3eOMzqTlfyLxB1Wu27ALPXz7
	RYNBGUeUsVATRxaQdYpsafMhZNlztS1NPRCYjryPByoZND4J2BYYOoK1YXuM8LWfBWqsZ1olFUD
	Y5zoXHB6SkrF5hw32aNoNvEPBKyl9evFUIn0Rp8PLPBgbcKBTk5dVmO63d5H+pcwhrULwH3ZzTG
	yMWWoH//yGQqmGC67wjTuS5tLQ2S4GV3Nwr5jJ8YKI+84QdIyGDDgLH2ao1V1paghU+6Dhs1LXt
	J4pFkuKPehrWaorj6oiNjYD0NdmJeLF0JQOk3Tg5/KEQ1y0TSWZNRlDYYIs514kmGGkoQ2cN1JS
	ORhLy1N+ZF4W7mR8z70wSfDVjGdQ2vw7CrSXqgz//kuv53Lu89jH8Q0iM0VAvJz9qKJdKDBW7B6
	hwfkbR7TvcBs5lP2RfIFjypbBrQRtyGiUQxJoT4K+3utfUPLcC8YIz8FRRxgADz3ph/zOveJpJM
	czPGkNOHpox7OpugvVRNCBp9NZmdovuAdbwEtbtpBeBP3vJqjPxKSPITNmL4Fj3XhjHDg+W1ZXy
	GM/sjBY67syAMr1Q4u/xKlGj4F9Dco5OTRpbzAyyuk6Q+GdpyFdRJ4aB0MKo1QqBSbG6HesthGi
	A53m6X/EfQmHHxUBuHn+Ktu/NQfRSkbDr3M0Ow5v67iD6WTsdKQ+YADdqj9E9pf0wylkLNmYxg5
	rXUXu/TmJ/bf0C8GBLUrpni5/GsHVDaAEM9qEto6TlErV0+k6c0xCBgOzbn4DN/zwlLHcg6CocP
	08SI
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id 5a478bee46e88-387520dc6demr10760654eec.7.1796634894744;
        Mon, 07 Dec 2026 01:14:54 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39002663eec.15.2026.12.07.01.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:14:54 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/8] meta-python: Recipe upgrades
Date: Mon,  7 Dec 2026 01:14:45 -0800
Message-ID: <20261207091453.3768259-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 09:14:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134183
Content-Type: text/plain; charset="utf-8"

Point release upgrades. Notable:
- python3-black 26.12.0 and python3-termcolor 3.4.0 drop Python 3.10.
- python3-cramjam 2.15.0 regenerates its crates; only libcramjam 0.9.4
  is left.
- python3-inflection 0.6.1 changes some singular/plural results (see the
  commit message).

python3-inflection applies on top of my earlier 0.5.1 -> 0.6.0 upgrade,
which is still under review.

Khem Raj (8):
  python3-black: Upgrade 26.10.1 -> 26.12.0
  python3-cramjam: Upgrade 2.14.0 -> 2.15.0
  python3-inflection: Upgrade 0.6.0 -> 0.6.1
  python3-pypdf: Upgrade 7.2.0 -> 7.3.0
  python3-semver: Upgrade 3.2.0 -> 3.2.1
  python3-termcolor: Upgrade 3.3.0 -> 3.4.0
  python3-tox: Upgrade 4.67.20 -> 4.67.21
  python3-types-psutil: Upgrade 7.2.2.20261122 -> 7.2.2.20261206

 ...ck_26.10.1.bb => python3-black_26.12.0.bb} |   2 +-
 .../python/python3-cramjam-crates.inc         | 110 +++---------------
 ...am_2.14.0.bb => python3-cramjam_2.15.0.bb} |   2 +-
 ...n_0.6.0.bb => python3-inflection_0.6.1.bb} |   2 +-
 ...-pypdf_7.2.0.bb => python3-pypdf_7.3.0.bb} |   2 +-
 ...emver_3.2.0.bb => python3-semver_3.2.1.bb} |   2 +-
 ...or_3.3.0.bb => python3-termcolor_3.4.0.bb} |   2 +-
 ...-tox_4.67.20.bb => python3-tox_4.67.21.bb} |   2 +-
 ...=> python3-types-psutil_7.2.2.20261206.bb} |   2 +-
 9 files changed, 24 insertions(+), 102 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-black_26.10.1.bb => python3-black_26.12.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-cramjam_2.14.0.bb => python3-cramjam_2.15.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-inflection_0.6.0.bb => python3-inflection_0.6.1.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-pypdf_7.2.0.bb => python3-pypdf_7.3.0.bb} (89%)
 rename meta-python/recipes-devtools/python/{python3-semver_3.2.0.bb => python3-semver_3.2.1.bb} (82%)
 rename meta-python/recipes-devtools/python/{python3-termcolor_3.3.0.bb => python3-termcolor_3.4.0.bb} (80%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.20.bb => python3-tox_4.67.21.bb} (93%)
 rename meta-python/recipes-devtools/python/{python3-types-psutil_7.2.2.20261122.bb => python3-types-psutil_7.2.2.20261206.bb} (76%)

