Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3042.1796092532101051325
 for <openembedded-devel@lists.openembedded.org>;
 Mon, 30 Nov 2026 18:35:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=jQ6TqYVD;
 spf=pass (domain: konsulko.com, ip: 209.85.210.170, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so8884919b3a.3
        for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 18:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796092531; x=1796697331; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlL2u/YYu9B0U64aDi+3gZp33o8stZ/DFOc5NqTeL9s=;
        b=jQ6TqYVD7QVLymTGHEXCglNPGWiOAbEMGiioCJ+7iM0CD1JEosX0CbR1G40ff5Xd27
         Ni8hi9370KgMenCcZGnIKeCkwy4W6eDghHAuoFfnczSopWxJzdtfhSv3xZn0DHHw9p2E
         n8TT/+uGApc672OLuuO92Bz95qhQGKgyKZlg4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092531; x=1796697331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlL2u/YYu9B0U64aDi+3gZp33o8stZ/DFOc5NqTeL9s=;
        b=ng12IO/DdqkAKTswG+mKHcrivgNnaZYbUgpGTkQujlqPqD2WzyRLWNDCnioQu9Yyyr
         ykLtPVxA5hwpQLjpE9YFETjf49KNaKMxQtIDQfxiROU0+cRHNxOuHDR97AhSl0aen3F3
         amqvZhbgcpiWB0MRg3sDdueQPYvteMrz18kyEDUF9M9gn36ggHYYyWl9+/Nj816Mz/qM
         drMBySbtyXGHgunpyOK03lBUCc7525Vn2w8+DSM2clBJ5763kxDjiJuB+xK3liKofCZq
         lcSzXVNFGuIepVGlfyk77xIYgux1Owlq34oHjq9Wa7P92eHRNrSVKp34nxuNESMaOhh9
         cvVw==
X-Gm-Message-State: APuU4Z/IfeB4q25lAeLA9gHzDiKn8V39/pi5MbwWCRv7Mp3hqOS3g5EG
	aMzXXlTIrjCaLqk9VUc3phpZoEKzEPqyRNSOtWsg1weALfEFAbIGt5pfyTiaNwWXFuGV9stMdsA
	Mx8X1
X-Gm-Gg: AZFdTZeEozvxZOQ9IfWUqGoSiNWUoWwFvrpE6fb6sIGPIEvY391CXjDLxFhNoEfGF46
	1TXVL7H+sUokq6yqm8H0zHSPL6+2Teh3YYWh68TmDMaraPEBqYfIm5kwFI7ZvcYEm/eoXxMsKBs
	Sl2Yfz6GqljuTHr2PtudvuXzz4LxEVLTXncw01cdfQbphlVZ1THXrVYKBb4HIT2yKozx5tCgFQg
	Y7ALa/+y5qlKcuBncRcIBi8bGpp0UW3vQbxlDj/gN7BHqhoZwYmJdh0kKxUoB9UzRXJZ83+Tn12
	uWwIa+W1PjNCsXwh6P6kgSGxlNJxf5/CgPOxXRtyIyGjPa2aMLGZqYRDVUpK+YwAPVHkYZU9w5r
	r+0N6TVLgL9Mat1HnWvE848AtLA7z0WFT9pwrjEGHAxkzUupcjBINEjUDzXtkd/1Tr5hpDcVMGW
	wNudb2xHokhrb44O+nkj0eCBBEMoK9Hbe9C16A3JtdJRAJLPnACiNqaeHe3RkhdxiQC1x/IAd6c
	lbZAD6cPZjoAWZoP/GbMB22nckZwp0IkFQQ1m5VRbAsg5+Ros5WlMFbfsHwg7kjZ8f/0fYN7Q0V
	3Zz6LABIKOfZGeVQl9spt4piKs3CRmv+zS3KFm8PXQv2LtGfOstUJc+fxIsGzPGtscSFNjazvwu
	Q8Sm1G3SMOXB3Ro/O6oCIrFh9jAc=
X-Received: by 2002:a05:6a00:1483:b0:89d:7d72:3433 with SMTP id d2e1a72fcca58-8c87c388447mr35634899b3a.21.1796092531439;
        Mon, 30 Nov 2026 18:35:31 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from thetis.home.local ([2606:c800:6024:2000:862d:8947:aa7d:fb9c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077bff6sm18660513b3a.3.2026.11.30.18.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:35:31 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-devel@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [meta-oe][meta-perl][meta-webserver][PATCH 00/31] perl recipes: add missing perl-module RDEPENDS
Date: Mon, 30 Nov 2026 18:34:00 -0800
Message-ID: <20261201023529.2821291-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 02:35:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133652
Content-Type: text/plain; charset="utf-8"

Many Perl recipes miss perl-module packages their modules use, mostly
Carp, Exporter, constant and overload. They usually come in through
another package or perl-modules, but a package installed on its own
fails to load. The old perl-rdepends.txt did not provide them either.
webmin also needs FindBin and lib, or miniserv.pl does not start.

Found by loading every module on qemux86-64 with only its package and
RDEPENDS installed; all perl ptests give the same results as before.

Applies on top of "perl recipes: fix modules that fail to load", which
applies on top of v2 of "perl recipes: add missing base, DynaLoader and
other perl-module RDEPENDS".

AI-Generated: Uses Claude Code (Claude Opus 5.5)

Tim Orling (31):
  cpan-requirements-dynamic: add missing perl-module RDEPENDS
  exiftool: add perl-module-integer to RDEPENDS
  libalgorithm-diff-perl: add missing perl-module RDEPENDS
  libauthen-radius-perl: add missing perl-module RDEPENDS
  libcgi-perl: add missing RDEPENDS
  libcompress-raw-bzip2-perl: add missing perl-module RDEPENDS
  libcompress-raw-lzma-perl: add missing perl-module RDEPENDS
  libcompress-raw-zlib-perl: add missing perl-module RDEPENDS
  libcrypt-openssl-guess-perl: add perl-module-english to RDEPENDS
  libcrypt-urandom-perl: add perl-module-errno to RDEPENDS
  libdata-hexdump-perl: add missing perl-module RDEPENDS
  libdev-checklib-perl: add missing perl-module RDEPENDS
  libdigest-hmac-perl: add perl-module-digest-sha to RDEPENDS
  libfile-slurp-perl: add missing perl-module RDEPENDS
  libhtml-tree-perl: add missing RDEPENDS
  libio-stringy-perl: add missing perl-module RDEPENDS
  libipc-signal-perl: add perl-module-exporter to RDEPENDS
  libjson-perl: add missing perl-module RDEPENDS
  libmime-base32-perl: add perl-module-exporter to RDEPENDS
  libmime-charset-perl: add missing perl-module RDEPENDS
  libmozilla-ca-perl: add missing perl-module RDEPENDS
  libnet-dns-perl: add perl-module-perlio to RDEPENDS
  libnet-dns-sec-perl: add perl-module-perlio to RDEPENDS
  libnet-idn-encode: add missing perl-module RDEPENDS
  libnet-telnet-perl: add missing perl-module RDEPENDS
  libparse-yapp-perl: add missing perl-module RDEPENDS
  libperlio-gzip-perl: add perl-module-xsloader to RDEPENDS
  libproc-waitstat-perl: add missing perl-module RDEPENDS
  libtext-charwidth-perl: add missing perl-module RDEPENDS
  libtext-wrapi18n-perl: add perl-module-exporter to RDEPENDS
  webmin: add missing perl-module RDEPENDS

 .../recipes-devtools/perl/exiftool_13.64.bb   |  1 +
 .../perl/libdev-checklib-perl_1.16.bb         |  7 ++++++
 .../perl/libjson-perl_4.05000.bb              |  9 ++++++-
 .../perl/libparse-yapp-perl_1.21.bb           |  6 +++++
 .../perl/libperlio-gzip-perl_0.20.bb          |  2 +-
 .../cpan-requirements-dynamic_0.003.bb        |  2 ++
 .../libalgorithm-diff-perl_1.201.bb           |  2 ++
 .../libauthen/libauthen-radius-perl_0.22.bb   |  2 ++
 .../recipes-perl/libcgi/libcgi-perl_5.02.bb   |  5 ++++
 .../libcompress-raw-bzip2-perl_2.225.bb       |  8 +++++++
 .../libcompress-raw-lzma-perl_2.225.bb        |  6 +++++
 .../libcompress-raw-zlib-perl_2.226.bb        |  8 +++++++
 .../libcrypt-openssl-guess-perl_0.15.bb       |  1 +
 .../libcrypt/libcrypt-urandom-perl_0.55.bb    |  1 +
 .../libdata/libdata-hexdump-perl_0.04.bb      |  9 +++++--
 .../libdigest/libdigest-hmac-perl_1.05.bb     |  7 +++++-
 .../libfile/libfile-slurp-perl_9999.32.bb     | 13 ++++++++++
 .../libhtml/libhtml-tree-perl_5.07.bb         | 11 ++++++---
 .../libio/libio-stringy-perl_2.113.bb         | 11 +++++++++
 .../libipc/libipc-signal-perl_1.00.bb         |  2 ++
 .../libmime/libmime-base32-perl_1.303.bb      |  2 ++
 .../libmime/libmime-charset-perl_1.013.1.bb   |  7 ++++++
 .../libmozilla/libmozilla-ca-perl_20261105.bb |  3 +++
 .../libnet/libnet-dns-perl_1.58.bb            |  3 ++-
 .../libnet/libnet-dns-sec-perl_1.28.bb        |  1 +
 .../libnet/libnet-idn-encode_2.500.bb         |  7 +++++-
 .../libnet/libnet-telnet-perl_3.05.bb         |  7 +++++-
 .../libproc/libproc-waitstat-perl_1.00.bb     |  7 +++++-
 .../libtext/libtext-charwidth-perl_0.04.bb    |  2 ++
 .../libtext/libtext-wrapi18n-perl_0.06.bb     |  2 +-
 .../recipes-webadmin/webmin/webmin_2.670.bb   | 24 +++++++++++++++++++
 31 files changed, 165 insertions(+), 13 deletions(-)

-- 
2.47.3

