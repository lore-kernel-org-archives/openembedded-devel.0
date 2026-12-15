Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6894.1797372302801350870
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 15 Dec 2026 14:05:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=YIw2+Zm1;
 spf=pass (domain: konsulko.com, ip: 209.85.221.50, mailfrom: leon.anavi@konsulko.com)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1066357f8f.1
        for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 14:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1797372301; x=1797977101; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixG+CAz68+v/MNsx1ynzrAWrB8p3A3b0KNE+SjQOmpg=;
        b=YIw2+Zm1wF03xo8irxP1uDW+FYkouEWBqiLZnX/+lnf+VvyhiUzkSS/VlW41uZzM3K
         Jm0YJZrS/4U3Oro62w/oh/FozFu+z706cI11uK7wK9Cn6VXfI1QKyQFYWkU+5YAoOpFt
         j6sv8dV41MCNhQ7day8pK/96djvupQEdPwmGk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797372301; x=1797977101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixG+CAz68+v/MNsx1ynzrAWrB8p3A3b0KNE+SjQOmpg=;
        b=cfOk4DxUJ7XbKjdG00QfBKt5WWA1QmgKMrLwTtvhf2UvUmF6mx/qSHRYodv/eZq1PA
         7MteWd/y7xON+4+cSvnSejcY6nuS8PNA161pzS6urSE2vQNQ1YDnCAJ2PsfnMmE3EhtR
         /N7yePF4v7RGlpoNNVRQln2klVC1y4yryXSXb3NnjIdTM+b/YR+WswavBMAAWp2P9RP9
         BBs/MiNdWVAiEXXJJjUdcRsfFdnhilUzxZ0AHJdvMv14yL4NfMRljDwLSFlBo+d6/4tl
         zkCWxnYt72pvELiyumgpUznDnsUojLg87ogNDZksLv6ZzbYhBg1wlmx7fC0289FAkVvW
         ilXA==
X-Gm-Message-State: AB4q+uH4tT6JRvI0pHgsuJWjXtarizBIpDAZWT2avCxGOiJ4E2ORCX1I
	SYYHy6YsaaMqEFpGDrIj/01SDIoSojJcWoJkYusCk9A/MdAMRA++XOmUXFyRVYT9eiDO2fmh0D1
	zHgm5
X-Gm-Gg: AZFdTZdsR6q7SsrCMZHDcKNShbNpbR/5Pw0Vde8NWmclzR+x9BGDpR74pSyEcfZXoxY
	w2+K4RL3z0FyIJSQibSJCx7vPyU/dRy3C/w34NoZ5GwN6jJdpGh4P7uqAlMtmHEpaTKZuCZKK6k
	Bi0qC8t5N4x56UrVIxa5AEC5noXWOVBCFDGSnjlRt6EIeyTHFao2Zk7bmuWV2C7V0eq04WJo7Q/
	syJxy2umRNf6W1YDVF87QK0BEYl55yv9G5euu0eWPAg7+bRDScXQyxbNNGaU+aR1EvreeHEuNev
	w4si2braaDkFGkpHHLkHQnvfXZojQ2ySnnUNYKSYAhpEaPbfqQF5ncyhcOVmXkKupNmyOZKw0v0
	OnVRCTY/djMmO5NYxl/3Nzm2ZcITdZFEjlVEH+X0t5grT0x+jMMUEKI8bm0TaHIWCkH3dAfG7cx
	nydJ61bKJWE1P6laHX+pS/4k3cSOUg0TCTTdero+6u+y6vIMtM1svKzrV6DR49zjYEYZv/jWJk2
	NVlLgWvf826WcjDZ0cTzfvI+n5N+fDKCfGGjxJ0dNZT/AHVGWo5z7/VyOlQhJYeGY4TASdSJY2n
	0mTv12Fh9UFLuDhKPYpPwHVyeCOqpzIKr1rba3OoJ7VDMEWL6goYiMmIQ5wImgwWRgEtxbQIwEs
	c5V/o0cqcHyNzorS3YnrRAtnc3PfjIh+iBLIYCf8j1gaOIKFo6VHBY4evT5nBFcbrAoEBqNisYc
	E=
X-Received: by 2002:a5d:59c5:0:b0:4ce:2986:5442 with SMTP id ffacd0b85a97d-4ea7ecd232bmr377232f8f.16.1797372301397;
        Tue, 15 Dec 2026 14:05:01 -0800 (PST)
Return-Path: <leon.anavi@konsulko.com>
Received: from tone.k.g (lan.nucleusys.com. [92.247.61.126])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5cad0e11sm1224864f8f.56.2026.12.15.14.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:05:00 -0800 (PST)
From: Leon Anavi <leon.anavi@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Leon Anavi <leon.anavi@konsulko.com>
Subject: [meta-python][PATCH 18/21] python3-soupsieve: Upgrade 4.1.3 -> 4.1.5
Date: Wed, 16 Dec 2026 00:04:34 +0200
Message-ID: <20261215220437.827542-18-leon.anavi@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215220437.827542-1-leon.anavi@konsulko.com>
References: <20261215220437.827542-1-leon.anavi@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 15 Dec 2026 22:05:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134504
Content-Type: text/plain; charset="utf-8"

Upgrade to release 4.1.5:

- FIX: Quoted values in attribute selectors, :lang(), and
  :-soup-contains() now accept a hex escape followed by a new line,
  such as [id="\61\nb"], consuming the single trailing new line as
  CSS Syntax requires.
- FIX: Uppercase hex escapes followed by white space in unquoted
  :lang() and :-soup-contains() values, such as :lang(\4A a), are
  no longer split into separate values.
- FIX: :lang() now takes the language of a content-language meta as
  the HTML specification processes the pragma: the white space
  before the value is skipped and the first token of non-white
  space is the language, so content=" en-US " sets en-US instead of
  an ill-formed tag that matched nothing. A value with a comma, or
  with only white space, sets no language, so the document is
  untagged and matches :lang('') unless another content-language
  meta sets one. Browsers do not agree on these values, so the
  specification is followed.
- FIX: :lang() now takes the language from the last
  content-language meta in the head that sets one, as the HTML
  specification does, instead of the first.
- FIX: :lang() no longer takes the language from a content-language
  meta that is not an HTML element, such as one in another
  namespace in an XHTML document. The namespace of the meta's
  parent was checked instead of its own.
- FIX: :lang() now finds a content-language meta in the head of an
  html element below the top level element of a fragment. The
  search stopped at the html element and only looked at its own
  children.
- FIX: A quoted value that ends with an escaped new line, such as
  [attr="value\\\n"], now drops the line continuation, as CSS does.
  The \ was taken for an escaped EOF and became U+FFFD with the \n
  left in the value, so the selector matched nothing instead of the
  value value, and [attr!="value\\\n"] stopped excluding it.
  :lang() and :-soup-contains() read such a value the same way.
- FIX: A \ before the \n that ends the selector, such as
  .class\\\n, is a syntax error, as a \n can only be escaped in a
  quoted value. It was taken for an escaped EOF as well.
- FIX: A custom selector name that ends with a new line, escaped or
  not, such as :--name\\\n, is a syntax error. Before, the name was
  accepted with the new line in it and could never be used.
- FIX: In :nth-child(an+b of S) and :nth-last-child(an+b of S), a
  comment can now separate of from the an+b and from S, as white
  space can, so :nth-child(odd//of p) is accepted. S also no longer
  needs white space before it when it starts with a symbol, such as
  ., #, [, :, or *, so :nth-child(odd of.class) is accepted, as in
  browsers. Both raised a SelectorSyntaxError before.
- FIX: :checked and :indeterminate no longer count a button in a
  radio button group, which HTML only puts input elements in. A
  button with type="radio", a name, and a checked attribute took
  the place of the radio button left checked in the group of that
  name, so the input that is checked stopped matching :checked, and
  a group with no checked radio button stopped matching
  :indeterminate.

Signed-off-by: Leon Anavi <leon.anavi@konsulko.com>
---
 .../{python3-soupsieve_4.1.3.bb => python3-soupsieve_4.1.5.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta-python/recipes-devtools/python/{python3-soupsieve_4.1.3.bb => python3-soupsieve_4.1.5.bb} (85%)

diff --git a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb
similarity index 85%
rename from meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb
rename to meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb
index ad230bc948..2a26d80725 100644
--- a/meta-python/recipes-devtools/python/python3-soupsieve_4.1.3.bb
+++ b/meta-python/recipes-devtools/python/python3-soupsieve_4.1.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/facelessuser/soupsieve"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=74851a2f1e5c07496dcb452af6a6bf54"
 
-SRC_URI[sha256sum] = "13f70186c8f40bf8d0ff7bbab09a18fb149600b465269207b5e5b588f55fda08"
+SRC_URI[sha256sum] = "ecf116ecab8a6e45683751760e7b0808a830695ee0323ccb297bb25cb2f40646"
 
 inherit pypi python_hatchling ptest-python-pytest
 
-- 
2.47.3

