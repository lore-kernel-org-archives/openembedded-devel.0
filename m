Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.30589.1796191568068036092
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 22:06:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=dIp+7TiE;
 spf=pass (domain: gmail.com, ip: 74.125.82.44, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so19525217c88.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 22:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796191567; x=1796796367; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QC/Gb95WtdlAD/rzX7wKeJg0Kd8bU4hU1CmZJ+aWTRs=;
        b=dIp+7TiEpqsVmDigBu+CSjJy9bOPDS/gEhwwcs//RPgfS10DgPoVGDwJDETC35NISo
         DZ6MIA2km0zpUoSRd1jxSceBnBnWQjU4kS+YuH4jgz3m385qbG3SgVEyzy6rNXCpdQJI
         FXzfxeso5D93ZuVtrY9VIU/fJLWbarzWosP2VeX+ko8IfKrz0zefHb+brGDYgxElGSEe
         EHQxi0gDnAo25EqWLFd/hWY1uWZRkAUh2y6j1R9LpK6DEXTHaMecCSsvvBBa4Vpzw60y
         pmb4Wr2ycvtKYQEPFUXp0OsCvMJQHkBtRcGwggQx2b5yPDTST5g8Vd420am16RQmCNYu
         SRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191567; x=1796796367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QC/Gb95WtdlAD/rzX7wKeJg0Kd8bU4hU1CmZJ+aWTRs=;
        b=epqvm0T6T7t98n8yoIMlA04SuCX7gR37szu+WCFfEcV0YMlkpsNM+oUR6GcD0pSG3t
         53X6mKxjumJe5bdrT9qDnLfyPSKIOf5ksgScMr+y6RoSWyDbi5rK1ZhpyOTUp1t6lPyV
         mlo+pmYRo9y/hhjIDpEubPo5Nc0NMMtBVa2O0dMJLTFNnmWQt8fUDWxosoGznEZOFVML
         dpgLffmFyb9SkwIlc9KcJBVCdFd3pELss+FNR60BTC42L8cBX8kzsgrQSO49YVCqXYb4
         pcYKJQ7gMacKGGG2FpBTrOllk01IcAir03642PwAmZBRW8U0jFiS7+Y59hp3u88X78Fr
         BcAA==
X-Gm-Message-State: APuU4Z/2Jv6N+ZEeIZBICklKWpaeMl+QVD9nStOYT2d9aHqQWnKS3pE6
	l9oLbdYlc/lm1lB1IsxQADaburQsJ3PDNxEF7tVu9H4VFPmuBAnmHDE60MnTa1um
X-Gm-Gg: AZFdTZdml9yLKCZ2haUdEPmU9CnJSGRVaWFbeBdk9MzQeetZDxULvqmaw4zrOI6aC04
	tbiJtD+a7zowgP6xBkNuBs/gHiXkyhPmw+LA2chswt9Yk2OpGdFfyqAORbr6GHyIyP2TEwBjawo
	pu2whdt1SOrNoC9Qd9hU66m6/RpNb0L9VindtEZ2M6YIhtgJZpU9dTA4mAEM37Kg39rjeYKRmRG
	Ww9WDQtbOqS7gQNNXYxZIQtpMjR9lAi8u2jgUcwtyluLI/6CabXBDgVdA6sd4L7KfMMEzJnGNyg
	d1Znvlj9Owb6jzGabPPSrdn5vjlceKo8DezyFKghLe7N31iMXqbL/xZs0t+Z5gTs2OS4GyL7LK4
	OHE0Bl+NrF0b8ebUj+c285Sijuua44SlyKy+yo9yJ8B+gu99mjWUUwMJyVGhJUoSmXStBnZEwVt
	3NXfC0QysDJkUv9BqgmWbPCsn/BV4gsaGDPg62YJjdiudXmVRQUq0IAuh2RNjHxsUpO0Fc/5JOJ
	D4C2xL2qhs6LRUGOI4E2NkTR1p2JWlWAua7Yo6pzEuXy93eygydSbBfSKpu6PDhZ1lX53OjQWL/
	fmPxGGXGWD4CO+K+JQUxqu3sPdP3CSdmhqgtIIzv7BsUzWm4CGEQ2MU95oBrGkB0yNUXlsScwo4
	NrgPhPsNIVPU4exTvLaoeloBXSNOgTVOy0hy2CsVmyf5mjDSDQNw335pIX7iVrT1Q67CWL/8O6F
	IWkTqviuHQX/YV3ADHlIoeSJ5AcR66i6t2OLNqn7Z3DSNiU8UQXUaZx73+TLvfGU8MfZZ09GJNO
	mM7CKWUsmB+1AYhEtCy9FJDuIn6jPlT2CeraTWBJJOIljGmgFeh46A4X5xyanalSk7b15w8Y7le
	3HI9
X-Received: by 2002:a05:701b:418d:20b0:1b5:ba87:526c with SMTP id a92af1059eb24-1b5ba875365mr5599537c88.26.1796191567268;
        Tue, 01 Dec 2026 22:06:07 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55681301asm90497683c88.8.2026.12.01.22.06.06
        for <openembedded-devel@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:06:06 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Subject: [meta-networking][PATCH 0/5] Fix broken upstream version checks in meta-networking
Date: Tue,  1 Dec 2026 22:06:00 -0800
Message-ID: <20261202060605.3378483-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 06:06:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133804
Content-Type: text/plain; charset="utf-8"

devtool check-upgrade-status reported these recipes as UNKNOWN or
UNKNOWN_BROKEN. Each check was tested against the live upstream listing
or tags with devtool in a build tree.

- libnetfilter-log, ulogd2: match only the release tags (their failures
  were mostly git.netfilter.org timeouts)
- radiusclient-ng: check the SourceForge archive; archive.ubuntu.com now
  returns 403 for pool listings
- dhcp-relay: drop a check that can never match (ISC DHCP is EOL and
  "4.4.3-P1" never compares equal to PV 4.4.3p1)
- cim-schema: upgrade to 2.56.0; dmtf.org only links releases as
  cim_schema_vNNNN, so these stay UPSTREAM_VERSION_UNKNOWN

Based on master-next.

Khem Raj (5):
  libnetfilter-log: Match only release tags in the upstream check
  ulogd2: Match only release tags in the upstream check
  radiusclient-ng: Fix the upstream version check
  dhcp-relay: Drop the unusable upstream check
  cim-schema: Upgrade docs/final 2.40.0 and exper 2.50.0 -> 2.56.0

 .../recipes-connectivity/dhcp/dhcp-relay_4.4.3p1.bb          | 5 ++---
 .../recipes-filter/libnetfilter/libnetfilter-log_1.0.2.bb    | 2 ++
 meta-networking/recipes-filter/ulogd2/ulogd2_2.0.9.bb        | 2 ++
 .../radiusclient-ng/radiusclient-ng_0.5.6.bb                 | 4 ++++
 .../{cim-schema-docs_2.40.0.bb => cim-schema-docs_2.56.0.bb} | 5 ++---
 ...cim-schema-exper_2.50.0.bb => cim-schema-exper_2.56.0.bb} | 5 ++---
 ...cim-schema-final_2.40.0.bb => cim-schema-final_2.56.0.bb} | 5 ++---
 7 files changed, 16 insertions(+), 12 deletions(-)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-docs_2.40.0.bb => cim-schema-docs_2.56.0.bb} (63%)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-exper_2.50.0.bb => cim-schema-exper_2.56.0.bb} (76%)
 rename meta-networking/recipes-support/cim-schema/{cim-schema-final_2.40.0.bb => cim-schema-final_2.56.0.bb} (77%)

