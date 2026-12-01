Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20841.1796157137707928213
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 12:32:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=ClDLnxrG;
 spf=pass (domain: konsulko.com, ip: 209.85.128.48, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so84331535e9.2
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 12:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796157136; x=1796761936; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=InajcP2T/L7Nl1DTEYiF6FoCsExv1254YJ7YtjUUG34=;
        b=ClDLnxrGlUQAdmU0yiQKSEwo2Tgne50bYZgeBu6uw+p/hn1XTo10bje2WL7TTqUHv6
         GGKO+iDXnIkbHdW077BI+IV6lop0H36VhQjuVGRTZwNSXjTgm885RgXZSWkFp5/fg5+S
         XJs4GZzbYi0T9hxejuk2MgcmEW6tukFMPM8cs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157136; x=1796761936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=InajcP2T/L7Nl1DTEYiF6FoCsExv1254YJ7YtjUUG34=;
        b=tJsQhT5XyW2OIg1z6kTalLi2yGjEoF/JsmqfQEzHWLxHe1oDxJoccD+RLDCkn6wPYu
         ZpRRhQ94huMjF3b1NAjsVWz8YHyW0pv8oNNV+AYKuFKtUjg36l57ADQ/YeqG9Wiw6SuX
         ONJcOET4bUWUC80lU4+ZjZNg055pRRtl7euP4HTrQ2mshm/UlW5pVPcgwfEzRIAqs65s
         VzTVIatvmEPHk9fRBcb959Z+pshIRzPehKJVWA0JpuyBlWj/J+O6qSHABTSSbbaF0Soq
         Rz1W2RxafTRmtSY5IjSwNa4EzMmb6cllXz8KVN2E3V+Kg3ZUtklW58slLLSTxIVBExS9
         hm5w==
X-Gm-Message-State: APuU4Z9zv+3VBn8ZgZ/f2B+anTBg2+2lUarlkn6A9LAyH4oGhGztExfi
	KPOy3K5S99J90nBY0mKYg3F4OvAHuuk/zEfkrn1JZqXZ+UvvCt213I+OEamlsDL1n8UC0cL6o4v
	T8vcB
X-Gm-Gg: AZFdTZejsmEX7T5vcWHqjWco/Vs95e7sSwiCN4NDR2kNmqeKKfutSPo9ehcF4d6SQzr
	SPDHqa5bcnnA0yIxGaEXxlNGcfVlcWgWdB/1bMQP4wdB8Gw62D57ejnjeTQhd1rMtRwrhdC+xUw
	0L4xQyHMQguLaFFQT/Rf2X7VsQsccsdE0ifR0irWy65bTuBoOAEBx2aKq56UnUKHgujXyXcMXR1
	GFB+PU76+Qt0R3pFd40YbVYIoA6WxohWAMS9VNGJtJIL24/k2UE6DdzTULiWlCaKmB0XrYOCDOj
	TUZtWeakY/EoOfetRMr+Zpz9OlyEKGu6a4umNHI78yJMtkXK+oKR+HQzAc2su31H4ZCbbejK3M2
	GrH6usTsze6D0WeRD57xFM6gm+4P8Nrt7233jf+zff9tuWzFmxa2vIALNg1igFvVzovj/jVsSH8
	odCxGZFvUQ/BxsPHzq09hmgAISyGKCUxhWEBgIfDXUEKWv/NJTuifjLyZxbN8Vjml9sTzAM7Iuv
	f6GKPa2tcbykev89ib5uBpEhFr2qS3OL0C1jw0V5P92M4ek1IKbDlvBCwluqvV6BkJSIt9zM+CX
	8P4hiRmcjatX28zLD6+COQpFf0GW+JU5DRZtmoKFLTRqcqk2quJe6Lb33hICvEkbs11QCgvdY97
	AuWZ+uCLLdEp36bFlBq/eqqC/bL9wSROfwmRkoLYK+Oz9ACLOJLm9qA==
X-Received: by 2002:a05:600c:4e0c:b0:4bb:875b:f23f with SMTP id 5b1f17b1804b1-4bb88827f0bmr732636685e9.33.1796157136011;
        Tue, 01 Dec 2026 12:32:16 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110d56sm73312377f8f.40.2026.12.01.12.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:32:14 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 17/18] python3-txaio: Upgrade 26.6.1 -> 26.11.1
Date: Tue,  1 Dec 2026 22:31:44 +0200
Message-ID: <20261201203145.3954930-17-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201203145.3954930-1-leon.anavi@konsulko.com>
References: <20261201203145.3954930-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 20:32:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133780
Content-Type: text/plain; charset="utf-8"

Upgrade to release python3-txaio:

- Adopt the contribution workflow shared by all WAMP projects:
  CONTRIBUTING.md, the pull request template and .audit/README.md
  are deployed byte-identically from wamp-cicd (GitHub issue first,
  red - green tests, AI-assistance disclosure) and kept in sync by a
  CI drift check; project-specific notes moved to a new
  DEVELOPMENT.md. .cicd and .ai are pinned to the same commits across
  the WAMP fleet, and the shared workflow recipes (just where,
  new-branch, publish, land) are imported; the release meta-recipe
  publish is renamed publish-release
- Add ruff check --select ANN,UP,TCH (annotation presence,
  pyupgrade modern syntax, TYPE_CHECKING imports) to the just
  check-typing recipe, matching autobahn-python's setup, so
  annotation/style regressions are caught in the quality-checks CI
  job. The ANN/TC ignores track the existing typing gaps in
  src/txaio/ to be removed as typing coverage improves; all other
  UP/TC rules are enforced immediately, and the fixes this surfaced
  in src/txaio/ - modernizing str.format() calls to f-strings,
  dropping explicit object base classes and super() arguments,
  removing an outdated Python-version check, and quoting a
  typing.cast() forward reference - are applied. The annotation rules
  are scoped to this recipe via the command line rather than the
  global [tool.ruff.lint] select, so the repo-wide check-format gate
  is unaffected
- Type-checking: fixed the 14 missing-union-attribute sites in
  src/txaio/ and now enforce that ty rule in just check-typing
  instead of ignoring it
- just check-typing follows ty's renamed diagnostic rule names so
  the typing gate keeps passing as the checker evolves - 0.0.100's
  renames and, as surfaced by the release CI, 0.0.111's
  call-non-callable - not-callable
- Fleet and CI maintenance for the coordinated release: materialize
  python-package aspect membership and apply the shared WAMP fleet
  aspect rollouts - python-package, Way-A and gh-actions - and bump
  the .cicd submodule to wamp-cicd 4c2f9ac, keeping .cicd / .ai
  pinned across the WAMP group

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-txaio_26.6.1.bb => python3-txaio_26.11.1.bb}       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-txaio_26.6.1.bb => python3-txaio_26.11.1.bb} (75%)

diff --git a/meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb b/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
similarity index 75%
rename from meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb
rename to meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
index 68d660577f..af2f377e76 100644
--- a/meta-python/recipes-devtools/python/python3-txaio_26.6.1.bb
+++ b/meta-python/recipes-devtools/python/python3-txaio_26.11.1.bb
@@ -3,7 +3,7 @@ DESCRIPTION = "Compatibility API between asyncio/Twisted/Trollius"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=f3b6f0e9bfce02a086e4ddfbc8504e33"
 
-SRC_URI[sha256sum] = "3ee900b2331c93457530fddbccc1a320c4e2d7ac8f9073d01c3fbe87762ccb35"
+SRC_URI[sha256sum] = "036e11153f7cf73351ad4d001dbda3b139941cac0708a39b8fb663482383d3d9"
 
 inherit pypi python_setuptools_build_meta python_hatchling
 
-- 
2.47.3

