Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.49599.1797142130373716769
 for <openembedded-devel@lists.openembedded.org>;
 Sat, 12 Dec 2026 22:08:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=aq1BB062;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso4198353eec.0
        for <openembedded-devel@lists.openembedded.org>; Sat, 12 Dec 2026 22:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142130; x=1797746930; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Mdb4wE+kDXOgA76xGisXxPFaW7y0iC1PJ+e/d91bfo=;
        b=aq1BB062FJkjGjG0cd57bMt8AeFETPa/olBr2DWsWn2ChGkh/DpLZq6Cnqd6j4x28U
         bFucd9iyPuYSQ+CyTDKR5ZIGIxObN1gUUrwp1v9J+hJ+V2WO4p1Dbb50sl2AiZED2cYx
         KAMwjCDUkP+vYMtjMo0hlLjD2zNAU2ZIysNfeMJ/GB72XLA/H6RHLqxyZ4E8pruUNiTL
         IBd1UH4NRKfqKk0fK1latVKOfPsmGxFLplPWyP1hIJLoOw7RcViJn3qW6MdynrzKKWKr
         qWDwJK4OHjEjy5zI6qLLXSS8pFJ7E5MZMXwb/Ztfbrw3r6U/dlc30uIs4neviEnk1czN
         cImg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142130; x=1797746930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Mdb4wE+kDXOgA76xGisXxPFaW7y0iC1PJ+e/d91bfo=;
        b=n2x1U8FZvusNns3+VCLeeNgSpijBELrGDGZ8NyFoziuPLMChqzxDC0rEG4mTjF0VIa
         7StHpzgTocO1lV1EjYr+kfppT002iABVLf7cas10bTXeioGtycrW74uzQSlcHJlAwnjP
         Q+SZzEtA0kmFGvdOnzpyt7tNABFF21ZzSZESnN5hB+C6m+B8XTgUMJcFZJkbYk24ybpW
         rpTuVcHxltWC9BbHCadO2dQdU7VXEWGaLO2r0ts/0Kcru34pHdtwUcIHHDkyDuVBQ1zA
         9IkMWlX83mSWuyPLB56zqhDbpBYCevur7uTWKRahojFADKjMTlq5RmOQJ+7bnhseA1J8
         46kQ==
X-Gm-Message-State: AB4q+uEHeX0yEqvrQf10k8OFvJxcpdj3BTXPAN+D709HXOAoNnYZ3ffz
	2NTPsiURmlS6hR98S9ckEDps+MFcFTTFcWtfU3ivM6azZ+oXKS2mKfl97/rlvOXn2Lk=
X-Gm-Gg: AZFdTZcEhUi+iEojVAh1M/Mur7vVMavXUZARydQbP3zQsBkmjRvXApVNX+3kUn76IlH
	PI+jFbrfeUTLQ4D6txZQCm7PNh36mmiH7mjS5awKiLPEKZZdu0ZShAnTetIudyJnCqmshHpWwp4
	nmLu+w4h5f+o4pxjxS+62b4HYJ5WP1B0djoWMcg+J4XAInNKhQPbGbct2lrpC2g5jDM7HwYuYne
	PMAwanvH0hyG6R80SLge0boL8VHM6mxCiSwGBY63eYAiOvuNTM+kAJ5X+YxTQjOqtWLNkGl/hKf
	1z3hp1QEspY6OgIWn+a+Qu+B5TvZLWSfnmjjiDmmgqtB5ih3a4e5ij/L3d05SFcSugPeYelRdt8
	GwImoGQ3qeH4pq01Ah+MfTXAKx8OU5Fk+LhH2JhmNN/CfV0UPSAWGEAT14YmOhTr8VTBJ1vqvlU
	uOTWCb7qDN2XTOKcAkf4tFjLaKKrz13eZlAjECAiwNqWufmRvkYReawSWwjf3woUdxI0CrSfrwU
	u+S1L05jYnuYh/OXeUqqQvXWqyJdaFVNG2jikjMfZL5qc0ErOD8p3rqCMHTdZikVhPatiFnBdrg
	U56+5UfmFRNX4xzGLS9niRQTylQe64TWexvZm4W5G0DR8DcqH81dBnNu39EgZctui/7EHOCITL3
	ey2SHdH81mKiyJOrpraJ0Gy7b62i9GLjLBbjTivEhT4kYDm40ZJuKfrC26SAMP4ZgBxm1XT/0uv
	pksMz1Y57eya3+XHg6CdP+1Lc2Uh4kmwTYOGNKJJDj+w9vEXDF9IbR0yp1uFKXefbRTc6y6GvYc
	dy59uWvk2npAp1bPc935ve6NR72QjUrgUhOGpEVoWebvybUvr2h8NrWmn/00I0wz4NkdFqfWk6l
	kLyZ35aO1hxVFE4OC1glj3cndJMZiStmLlwaeytLc2XF+1D9
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4689594eec.26.1797142129602;
        Sat, 12 Dec 2026 22:08:49 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm15510674eec.1.2026.12.12.22.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:08:49 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [meta-multimedia][PATCH 0/3] meta-multimedia: Upgrade libupnp, mpc and ncmpc
Date: Sat, 12 Dec 2026 22:08:44 -0800
Message-ID: <20261213060847.1402888-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Sun, 13 Dec 2026 06:08:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134391
Content-Type: text/plain; charset="utf-8"

Point releases: libupnp 22.4.1 (SSDP, socket timeout and HTTP listener
fixes), mpc 0.36 (new tags/addid/addtagid commands and argument
handling fixes) and ncmpc 0.56 (crash and lyrics plugin fixes).

mpc and ncmpc now fetch by tag and get an upstream version check.

Khem Raj (3):
  libupnp: Upgrade 22.4.0 -> 22.4.1
  mpc: Upgrade 0.35 -> 0.36
  ncmpc: Upgrade 0.55 -> 0.56

 .../libupnp/{libupnp_22.4.0.bb => libupnp_22.4.1.bb}         | 2 +-
 .../recipes-multimedia/musicpd/{mpc_0.35.bb => mpc_0.36.bb}  | 5 +++--
 .../musicpd/{ncmpc_0.55.bb => ncmpc_0.56.bb}                 | 5 +++--
 3 files changed, 7 insertions(+), 5 deletions(-)
 rename meta-multimedia/recipes-connectivity/libupnp/{libupnp_22.4.0.bb => libupnp_22.4.1.bb} (98%)
 rename meta-multimedia/recipes-multimedia/musicpd/{mpc_0.35.bb => mpc_0.36.bb} (71%)
 rename meta-multimedia/recipes-multimedia/musicpd/{ncmpc_0.55.bb => ncmpc_0.56.bb} (91%)

