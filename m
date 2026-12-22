Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.249.1797958864838163579
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 22 Dec 2026 09:01:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=lGf8E1KO;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+thomas.roosesweb.de@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0CBE36200C;
	Tue, 22 Dec 2026 16:54:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797958471;
	b=wk3V7SAtXZdVWIjW/HTl/RRZ/tDysmzghB5+vodRYL0pdkIkg0e2Kkxta/jSEiPrA1fW
	 L5T1H7z41Rsaeq4IZI1fpIpbm9uwUYbun1HjdTMX0uzEuWxwZ/wFOsgf7JAM3E8HXPaYb
	 JND/BkXgaU3JwpS/okK22ncuKQtoNTCreRZ/SwHbxkIVg/iK+vZfUgci8PDGg+GkelV8V
	 SX6o4Y4HDviqNOOCCX91mOkgJkJhZ9zXNa/tyiXIjdLuJkxbJh6uwFmRSnmLk0w26V3JR
	 eZPB/7c0cXgXWVnrM3VENH9D6bKmbx7c0q6ENbQIzaW5yvxg6ghtScGNtt0/bSAZXsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797958471;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=U82M6Ssy8VOZWwCxb4oTb3QOo8O7KgdvbRs9y9krLwg=;
	b=oLBZiyU+us3AfUFe+fyxMbSdBP25KgDHZ8v0mhkGKQH8/vVyogPqPlNnGPPh+isVewDS
	 FsEDfzCEwHCeBtsWrRcVOoKX8rqplpzTGTccxqlIioqeE3JZwu+8d5nFg0K3M7f7ju5Gh
	 bR2F/X5/L08s/8qrqZgicYki4dBLpf3RPOBWnVM+SFSUKliz9zltNoPg21h5l/g7fS6lo
	 6xZQu+MVtRGJFsgTKA5zRPnMu0ix0+jvgQ/RVUpLIGcg8DTTh55slVVKPc8vYvnywI9ri
	 CA1LZAtpsp1Lnr7tb6C+cUynjN61HEegCl0Z4VMOx1/DaSvVcHw79Z76mtnxNBnatOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3133E1F000D9;
	Tue, 22 Dec 2026 16:54:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958471;
	bh=U82M6Ssy8VOZWwCxb4oTb3QOo8O7KgdvbRs9y9krLwg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=lGf8E1KOck1Mm4NkaDJzW25sSXw1X7rZ2Ir2Vrzp47whKi6DkzYC9aLOeDpp2iUCJ
	 rT/iCjLFrYJA7EzFLQmno3y4/6ip2CzDQLhm/V6d8nxmLHf+osCBSKUsSkzeiRmAUm
	 dtj5tdo3icu00tnSx28eqmFsAFY1SRkDzKpkBDx0ZMq241WBnsZypbtjCHp5LSnHTY
	 WcTnOSZNaxy12OlYsMQn1ZtfZ0dR8B4p7R6iSWsnOXeWzkNcEn+F8o8xg10sR8uJjV
	 Ou2dVm/N7u0LYt1KIauUhGPW4HhW0MeR95NhfWGicYgIuEaGn+Xl+2D8lVmtpi138J
	 FkOcWyzWoFznQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 869FF5696B;
	Tue, 22 Dec 2026 16:54:30 +0000 (UTC)
From: Thomas Roos via B4 Relay <devnull+thomas.roosesweb.de@kernel.org>
Subject: [meta-python][PATCH 00/12] Recipes for Home Assistant 2026.12
Date: Tue, 22 Dec 2026 17:54:29 +0100
Message-Id: <20261222-to-meta-python-v1-0-c8dba9241292@roosesweb.de>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/03MQQrCMBBG4asM/7oDdmoTyFVKFzWONoJJSaJYS
 u8u6sblW7xvQ9EctMDRhqzPUEKKcNQ2BD9P8aocznAEOYhpRYRr4rvWiZe1zilybzsxYntr/BE
 NYcl6Ca8vOIy/Lo/TTX39KMPfOmLf38L2oZ5/AAAA
X-Change-ID: 20261222-to-meta-python-5732627576c4
To: openembedded-devel@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797958469; l=2892;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=im+wgAe9MO91seQqsB6ELoNFdDkVFo4jpucMNESIsxk=;
 b=ySKKN2rwcgt7rwT+sMKNxmpx2IIku6486kmzzDW52GQOS3GVPiR55wEhptzrunfb4fifpSpym
 SqkM2E5QxdYApSXLRNoKP3FeDSRlDkg9NixMc4TZrEqPM3ERByGLWLf
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
X-Endpoint-Received: by B4 Relay for thomas@roosesweb.de/20261222 with
 auth_id=1967
X-Original-From: Thomas Roos <thomas@roosesweb.de>
Reply-To: thomas@roosesweb.de
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 22 Dec 2026 17:12:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134873

These recipes are needed for Home Assistant 2026.12.3 in meta-homeassistant
(https://github.com/meta-homeassistant/meta-homeassistant/pull/217), but they
are not specific to it.

- tinycss2 imports webencodings, but did not depend on it.
- pycryptodomex was dropped from openembedded-core with pycryptodome 4. Several
  packages, for example reolink-aio, still import the Cryptodome namespace. The
  3.x branch still gets security fixes.
- meteorjson is a fork of orjson, which several packages switched to.
  meteorjson-orjson provides the orjson module on top of it.
- sqlalchemy 2.1 needs a small patch until openembedded-core has Cython 3.3.
- pillow gets WebP support.
- The other recipes are new dependencies.

Tested on qemux86-64: the Home Assistant ptests pass with these recipes, and so
do the ptests of aiortsp, pyrate-limiter and meteorjson. All but asyncpg and
the pillow change also run on a Raspberry Pi 4.

Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
Thomas Roos (12):
      python3-tinycss2: add missing runtime dependency
      python3-pycryptodomex: add recipe
      python3-meteorjson: add recipe
      python3-meteorjson-orjson: add recipe
      python3-sqlalchemy: upgrade 2.0.54 -> 2.1.10
      python3-dpkt: add recipe
      python3-aiortsp: add recipe
      python3-pyrate-limiter: add recipe
      python3-pyzipper: add recipe
      python3-striprtf: add recipe
      python3-pillow: enable WebP support
      python3-asyncpg: add recipe

 .../include/ptest-packagelists-meta-python.inc     |   3 +
 .../python/python3-aiortsp_1.4.0.bb                |  19 +++
 .../python/python3-asyncpg_0.32.0.bb               |  18 +++
 .../recipes-devtools/python/python3-dpkt_1.9.8.bb  |  14 ++
 .../python/python3-meteorjson-crates.inc           |  62 ++++++++
 .../python/python3-meteorjson-orjson_0.1.0.bb      |  17 +++
 ...1-Guard-avx512-module-with-x86-target-cfg.patch |  37 +++++
 ...eature-detection-macro-in-pystrref-object.patch |  34 +++++
 ...ep-loads-in-a-64-KiB-worker-thread-after-.patch | 159 +++++++++++++++++++++
 .../python/python3-meteorjson_3.13.0.bb            |  58 ++++++++
 .../python/python3-pillow_13.0.0.bb                |   4 +-
 .../python/python3-pycryptodomex_3.24.2.bb         |  32 +++++
 .../python/python3-pyrate-limiter_4.5.1.bb         |  34 +++++
 .../python/python3-pyzipper_0.3.6.bb               |  14 ++
 .../0001-pyproject.toml-accept-Cython-3.2.patch    |  32 +++++
 ...hemy_2.0.54.bb => python3-sqlalchemy_2.1.10.bb} |   6 +-
 .../python/python3-striprtf_0.0.29.bb              |  11 ++
 .../python/python3-tinycss2_1.5.1.bb               |   2 +
 18 files changed, 553 insertions(+), 3 deletions(-)
---
base-commit: 27c62307166e9d74a45f23c1191cc5757fccee18
change-id: 20261222-to-meta-python-5732627576c4

Best regards,
--  
Thomas Roos <thomas@roosesweb.de>


