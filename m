Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9265.1796284313588756226
 for <openembedded-devel@lists.openembedded.org>;
 Wed, 02 Dec 2026 23:51:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YDPh5ISK;
 spf=pass (domain: gmail.com, ip: 209.85.216.54, mailfrom: raj.khem@gmail.com)
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so6714581a91.0
        for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 23:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796284313; x=1796889113; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NBU67bhcjjdZXwAUlTXSuLLtHBPKYCf6yQBpuX2Wgaw=;
        b=YDPh5ISKB16sTiGsmYqbaednINSB1iBDp07oNcezGKEELd2fb9d7B7Z/fGmLh6019Q
         YOClukN+ZEYK62tNG1rvNH8r2yWCG/8zcmEmC+WhhK9iDYK6b/l3pdCTZ1b+xPjlUDTt
         EcPdlbKuAj/wjBALN0ZNlNyaPn+E40vgPAXtOPppheoFoc6XC45CAo9/cdSCgIDIn7Ne
         5o4hRUBHY5AaUsllKhOhMgV0KtpVR40i1Z5v6iqMbBp12Ea4J+s3WFAN+FLHV87Of2l2
         K2QxVXwktzohtXPHHv8/QaWYUtg+2BkphdwD+PrNngi4BWkXLgOsYDwShh3/yOHXq287
         qd4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796284313; x=1796889113;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NBU67bhcjjdZXwAUlTXSuLLtHBPKYCf6yQBpuX2Wgaw=;
        b=Td6Q8cG+qUpTu251bORslqHWhGJ1Fg2B/Obknbt0k6ukuafbO/buwv2kUQmbhNNiO+
         cVuBBWXOgwOCyHSwtRrSEZI+83nugPjVlOg3p8opncLGJSAnVh8o501arg5ZFm67g53n
         Dh6UsAmzZ79aFiGdzTiR5m4MZjBlPkIUWA4SpeRuTj7X1f0wlgUqBQR650P2d9D7BxZ6
         riyiVYifpLJfmY/CSttfW79DITLuRCfrVfX5G8ji9SjcuxcDjg39xiKmKg91ddAx09FF
         VZvCsgn22J66gmHLmc6yN0cpasnJ4jO2pX0rptihe4I+gW98rCURvM1Q1FvpsIEMHz7g
         UBBg==
X-Gm-Message-State: APuU4Z8LPJubkcZK1DBd3h1bfnLSr65AeEcMIvHf3zkLfviNUPXjvEkF
	/GuuaU3EajU3K87KXY2APmGcMIzQ0IhcH/1mrQfYdFRSec3VUkONKqHaCsmNqGyJ
X-Gm-Gg: AZFdTZeX6lP8xVzdh6jNL08BBN9BSlb4nO2oXD/Pb3AymyaLvdLyH1ep831o7Jw/GJc
	8ou20vPfVkwUjY9i51AK5QzM1kYxF2V97gSFhRTOG88sS/HeCvAG7SoN0f0uccl/yx55BLPkzzu
	rEw7Hoaa+SNSDe1Is4PREkZdTWpzDTF84JXaLZ0V8iOHmhAm721km4AnDTyZygD2LOUR8W6/7Zh
	TVf/TglbZwM7GVIwo97bdurhqpur9VDaIc9k4GTUbWfVyNtHsbyedmxfdKgEs7rJgBiIaehtp6p
	XREAOvbbXa3a4ogPBsuWsDbFH6/4UU1EJUFWdRpXvCq2B3vAwTzO2b0uHmgyZsa6wJ3lVEk4z+n
	GFopA34WXnEu8I3HOmnI9GrqgfufL0/mzZi+ixZeYS9NpCVRP8EoZ62uXI9htm72Q0EZx/zSonU
	pSz2KIOKTAajdheIqiszRyN8yx4NgAmhKavkOcfkXVVyJk+0M2BzEoPr+M2WPqMFUgGjqPXPzRD
	dyx3Q/Mnwh/iFbqnyt/yU85gPz8mepmtHKPLFI+8JCfvDz8nNSojbPinEmNGrqXDJXljrrxXcXr
	LiuM1k4Y2gutmAJzl4Ym4C30WYnWllrALhUJHsSoRH9Vf1CrnRCfKGe+H4epQsftE0cafH46dZM
	+LbLLtQcKl1V0MF5a27aPRN+dHvtAk5pMSRULeNWT+zZXgFKqSySXeXLhAZHpNvHF04j3Rz5oQV
	VnfsuG2cGd1AhTZWby+esyz+9BTckQ5cFejJO/xSYQ7wG4gNe81Qrereh/U5xg5J4drBpge0Ycm
	z8IuyfbhJSQy3+JbpU8mXzwTppCu6XM5avp6zP799wBuzBRtVvAmxiT7U7NxHwDfrnOVxzs2okf
	1GfU
X-Received: by 2002:a17:90b:3912:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b41c9b2be0mr46773744a91.12.1796284312740;
        Wed, 02 Dec 2026 23:51:52 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7996864sm3055198a91.14.2026.12.02.23.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:51:52 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-python][PATCH 0/9] Recipe upgrades and dependency fixes for meta-python
Date: Wed,  2 Dec 2026 23:51:41 -0800
Message-ID: <20261203075150.3403376-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Thu, 03 Dec 2026 07:51:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133854
Content-Type: text/plain; charset="utf-8"

Version upgrades plus missing runtime dependencies found while
checking them.

Notable:
- python3-tox 4.67.19: 4.67.18 fixes 38 security advisories, mostly in
  config substitution and credential masking (GHSA IDs in the commit).
- python3-marshmallow 4.4.0 asks for flit_core>=4; a patch lets it build
  with the flit_core 3.12 in oe-core.
- python3-msm 0.9.0 moves skills from /opt/mycroft/skills to the XDG
  data directory, and its sdist needs a patch to build.
- python3-pystemd 0.16.0 has behaviour changes (missing header fields
  return None, a closed DBus raises DBusError) and adds python3-psutil to
  RDEPENDS.
- python3-imgtool and python3-qface gain missing RDEPENDS (pyyaml,
  coloredlogs).
- python3-cmake carries a License-Update: the BSD-3-Clause text moved to
  cmake-licenses/LICENSE.rst; the license is unchanged.

Khem Raj (9):
  python3-cachetools: Upgrade 8.0.4 -> 8.0.5
  python3-cmake: Upgrade 4.4.5 -> 4.5.1
  python3-gcovr: Upgrade 8.8 -> 8.9
  python3-imgtool: Upgrade 2.5.1 -> 2.5.2
  python3-marshmallow: Upgrade 4.3.1 -> 4.4.0
  python3-msm: Upgrade 0.8.8 -> 0.9.0
  python3-pystemd: Upgrade 0.15.3 -> 0.16.0
  python3-qface: Add missing python3-coloredlogs dependency
  python3-tox: Upgrade 4.67.17 -> 4.67.19

 ...s_8.0.4.bb => python3-cachetools_8.0.5.bb} |  2 +-
 ...-cmake_4.4.5.bb => python3-cmake_4.5.1.bb} |  4 +--
 ...hon3-gcovr_8.8.bb => python3-gcovr_8.9.bb} |  6 ++--
 ...tool_2.5.1.bb => python3-imgtool_2.5.2.bb} |  4 +--
 ...l-Allow-building-with-flit_core-3.12.patch | 25 ++++++++++++++++
 ..._4.3.1.bb => python3-marshmallow_4.4.0.bb} |  3 +-
 ...read-requirements-files-missing-from.patch | 30 +++++++++++++++++++
 ...hon3-msm_0.8.8.bb => python3-msm_0.9.0.bb} |  4 ++-
 ...md_0.15.3.bb => python3-pystemd_0.16.0.bb} |  5 ++--
 .../python/python3-qface_2.0.14.bb            |  1 +
 ...-tox_4.67.17.bb => python3-tox_4.67.19.bb} |  2 +-
 11 files changed, 74 insertions(+), 12 deletions(-)
 rename meta-python/recipes-devtools/python/{python3-cachetools_8.0.4.bb => python3-cachetools_8.0.5.bb} (86%)
 rename meta-python/recipes-devtools/python/{python3-cmake_4.4.5.bb => python3-cmake_4.5.1.bb} (83%)
 rename meta-python/recipes-devtools/python/{python3-gcovr_8.8.bb => python3-gcovr_8.9.bb} (77%)
 rename meta-python/recipes-devtools/python/{python3-imgtool_2.5.1.bb => python3-imgtool_2.5.2.bb} (71%)
 create mode 100644 meta-python/recipes-devtools/python/python3-marshmallow/0001-pyproject.toml-Allow-building-with-flit_core-3.12.patch
 rename meta-python/recipes-devtools/python/{python3-marshmallow_4.3.1.bb => python3-marshmallow_4.4.0.bb} (85%)
 create mode 100644 meta-python/recipes-devtools/python/python3-msm/0001-setup.py-Do-not-read-requirements-files-missing-from.patch
 rename meta-python/recipes-devtools/python/{python3-msm_0.8.8.bb => python3-msm_0.9.0.bb} (76%)
 rename meta-python/recipes-devtools/python/{python3-pystemd_0.15.3.bb => python3-pystemd_0.16.0.bb} (79%)
 rename meta-python/recipes-devtools/python/{python3-tox_4.67.17.bb => python3-tox_4.67.19.bb} (93%)

