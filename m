Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19562.1796658991332872803
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 07 Dec 2026 07:56:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=QpAU3cwi;
 spf=pass (domain: konsulko.com, ip: 209.85.221.42, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2331713f8f.0
        for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 07:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796658990; x=1797263790; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8d+Ri+7Rg6MR/NVHnVHfAEdD0QLsrVyvEKYHrBBThTY=;
        b=QpAU3cwi6x/HmnelCHSsDjfWCr0DS/AG7LVA/Zo5AHlAcGXfUqVcg2/jJ/U15u+Qgy
         elCMRMknF7zBVinsT7lrLQdWyj/ag40vAlptVBffInriA55CE9rsFhJ0I3co2r+qno1d
         CTT2o8hqhRZwGL03pncFm074+AEcvaFdvLWRU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658990; x=1797263790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8d+Ri+7Rg6MR/NVHnVHfAEdD0QLsrVyvEKYHrBBThTY=;
        b=MGbqEKTBs+9XuteMNhLCSmbXvB9A3u9k60zFQQEI+ow3BS1VlAFY33uKBM129XGBU2
         2gNHzdkskKuYFGZ7rtmHpqyDKxX7aLXGDoBZXOh3YBZy8JoWVSiNAmGtKXOYnvBxHvOq
         YZpoN8HLT0GxR0Hnlay1uohdiKAvItfV3UsDWdvBaPA5Z5Xi5s/CME2iG3UgREGkzVPX
         N/tGXYyVlSo+ZSl6sBEk46iH/hqzLxvdObfI8ohw3OQhHMQlah5zx0/etGSK2KiaPbTG
         UAELy8bsBbh9i166nd236wSqQ/xSM6X4jgLnEenqbr3+giD6fCkc8ykc6Az7MBA3NmCF
         gBZQ==
X-Gm-Message-State: AB4q+uELkRaAaimAiXgmyPFoG2MZFpK9tEoLiRbUjXK9tznG3mJruWs8
	IgCpYEexoq8z2zX7EfhBL8dbMfXMGWCAhpUiqiAOP6FmebxwZlIVP0zklBsZF4qu6XNaiSHFFha
	131hD
X-Gm-Gg: AZFdTZer3VbAmLY2TtmeiAE8zun/WPY64ryyMKSUzxmGt0xpQ10ygvO3YVAyXKP8LTr
	htbL4xD0YP042OSakQeRRHoaEimb05oMCsuGjKicXSnk0TqyiVa8NShwx0f9SsvWoXEySzh6g93
	Tu0zjcozSMkOy9vGS7Q8WbhocP9MJGiSMR/sw7Db5h9phQVGhX0HbDX4SZs1FYDsrQt0hPxK7Fx
	BD5vXzBQ60W0o4CWJCt30bpHboH6kYkXuIThosvZ1fcq1x+DkBMl7uNkANJ1Rk1TMTQtN1VPm3r
	kmGtk1pqkJhG28w2z41NrnTLWu8IqxZ+lQlCv9Z9XkBTdlnYKSwzZrn8yykUtkO8pgxgvoqTZqN
	jGR/tk4RyzQ6Ka4+dBfk0ekiABAyNJiwkatwnyco8Z57zcjfWOfpIFHDjRQCBlp+c6yscU5QOB1
	Sk0PmklkxHNQLWmtrNt37p+QfAvmpum1Wz717IW7m8etJKX8mN/79hScJ2Nolu5ir34oOIcecTY
	7bJzJP00fwxRpFzouEH3DEW7AGRoU/ruzS0Z24iQFkPpz9AIesfIdSelNl/nY3yNCIZEN1rEEK6
	rvwb8iOQmSTTcmpQbZG7IDX6Lxvgs0xgjyLTm8U7akiTs0BckYky6snKo1D5aKJQP+eQOgs+v8X
	IlLjUfMikario3qwp02pEronBLqA3L30UsTj6xaqyUcVltMbAbNkVv6ng0NI1bbjKWs3YS0jz5s
	o=
X-Received: by 2002:a05:6000:22c3:b0:4dd:66fb:a17f with SMTP id ffacd0b85a97d-4dd670ae4b0mr43255f8f.23.1796658989918;
        Mon, 07 Dec 2026 07:56:29 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm25641083f8f.35.2026.12.07.07.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:56:29 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-oe][PATCH 4/4] tclap: Upgrade 1.4.0 -> 1.6.0
Date: Mon,  7 Dec 2026 17:56:25 +0200
Message-ID: <20261207155625.3885710-4-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207155625.3885710-1-leon.anavi@konsulko.com>
References: <20261207155625.3885710-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 07 Dec 2026 15:56:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134200
Content-Type: text/plain; charset="utf-8"

Upgrade to release 1.6.0:

C++20 modernization:

- Internals use concepts, range algorithms, move semantics and
  smart-pointer ownership. Standard output formatting uses
  std::format. Constructors take selected string parameters by
  value and move them into owned storage.
- Query functions gain [[nodiscard]], and applicable accessors gain
  noexcept or constexpr. Copy prevention uses deleted operations,
  virtual overrides are explicit, and trivial special members use
  their default definitions.
- CMake's TCLAP::TCLAP target propagates cxx_std_20 to both
  build-tree and installed consumers. Direct compiler and
  pkg-config users must select C++20 themselves. CMake still
  requires version 3.13 or later.

Constraints and custom types:

- PredicateConstraint<T> now defaults to
  std::function<bool(const T&)> instead of a function pointer.
  MakeConstraint and MakeRuleConstraint deduce and own callable
  types, copying lvalues and moving rvalues, including lambdas with
  move-only captures. Bind the result to a named local that
  outlives arguments borrowing it; moving it does not retarget
  those arguments.
- Predicate invocation uses std::invoke. Null member pointers and
  empty std::function objects are rejected with
  std::invalid_argument, in addition to null function pointers.
  Predicates must satisfy std::predicate when invoked through a
  const callable with const T&; text policies must return
  descriptions and short IDs convertible to std::string.
- Comparison constraints copy lvalue bounds and move rvalue bounds,
  including move-only state. RangeConstraint takes its bounds by
  value and moves them into storage. These constraints require
  totally ordered value types with ostream insertion; custom types
  with only a subset of comparison operators need adapting to
  satisfy std::totally_ordered.
- ValueArg and MultiArg extraction is constrained to
  stream-extractable types or types explicitly using the StringLike
  trait. ValuesConstraint requires ostream insertion for its help
  text and uses std::ranges::find for lookup; custom equality must
  meet that algorithm's C++20 requirements.

Compatibility and packaging:

- Ordinary 1.4-style argument construction, registration,
  getValue(), visitors and parse() calls remain available.
- Custom overrides of functions now declared noexcept must preserve
  that exception guarantee. Code relying on exact
  constructor/function-pointer signatures or the
  PredicateConstraint default callable type may need adapting;
  ignored query results can produce new compiler warnings.
- Generated configuration headers expose TCLAP_VERSION_PATCH
  alongside the major and minor macros. Installed CMake version
  checks accept compatible requests within the same major version
  and reject other major versions.
- Documentation, examples and CI select the 1.6 API and C++20
  requirements. Two additional unit-test executables cover modern
  callable and ordered constraint behavior beyond the suite shipped
  with 1.4.0.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../recipes-devtools/tclap/{tclap_1.4.0.bb => tclap_1.6.0.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-oe/recipes-devtools/tclap/{tclap_1.4.0.bb => tclap_1.6.0.bb} (92%)

diff --git a/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb b/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
similarity index 92%
rename from meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb
rename to meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
index 1031220c45..44ff41357f 100644
--- a/meta-oe/recipes-devtools/tclap/tclap_1.4.0.bb
+++ b/meta-oe/recipes-devtools/tclap/tclap_1.6.0.bb
@@ -11,7 +11,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://COPYING;md5=79e4a7d0162e3a5de4c399b35829ca01"
 
 SRC_URI = "${SOURCEFORGE_MIRROR}/tclap/v${PV}/tclap-${PV}.tar.gz"
-SRC_URI[sha256sum] = "413014a7e68740d9aa972a058532e3e9959b4af7509d6ae7b11a8c1828378567"
+SRC_URI[sha256sum] = "2ed4bb7655cb4feb7a0432311f1194875bf2d61d6624bf3e513fa101cb0bcb10"
 
 # Releases are published as tarballs only; the git repository has no tags for them
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/tclap/files/"
-- 
2.47.3

