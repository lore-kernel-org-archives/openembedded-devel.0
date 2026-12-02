Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.26865.1796175468616286602
 for <openembedded-devel@lists.openembedded.org>;
 Tue, 01 Dec 2026 17:37:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Nq4Gt6OU;
 spf=pass (domain: gmail.com, ip: 74.125.82.182, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3866a784546so17385845eec.0
        for <openembedded-devel@lists.openembedded.org>; Tue, 01 Dec 2026 17:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175468; x=1796780268; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R2fmQmH9VYM+H223zb9pcVo8o6mFW9hLpxIspKpT2P4=;
        b=Nq4Gt6OUgkveDfXw5MODMybPGW0BB+hOd4mRRbOEYiBPcVAIPvQObFv6HZCZkiTynS
         TD9ABV/o072pM0hUpo5P5L8/SDnhJlCLWwqbn5ZK7vayvMmAWqU0a7fRYuAVzVcm3WcF
         fh+Pzf+etcsFE6KIWWBySjpWYbtNbLyRGODC1OJdOeGYDdvJzJmG+zTR7AEn9H0h1dAB
         9bZ/oGcdazTtvnJGQ4mSJImDba/kPmI4gn8E9CUdbNbB0XjksEhdyolKswuKHVslyql8
         FVujRI/1jIWeLAKV1ibE/G515zWJ9mxX8Zh0W94bGVkhi7HK5ipigaZl7iSvVP05eFhL
         3vew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175468; x=1796780268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=R2fmQmH9VYM+H223zb9pcVo8o6mFW9hLpxIspKpT2P4=;
        b=VUr8tAsG0BZqXjjtW6cPHrPd9vugLk//D1YMkKdNS/QXZF3STDSIb+qgg2UgPuSICF
         I7f5j6yUSLcOZAWUo1V77ct52edKpsbyOBZ3VtLrTJuWP2Ki1UftrQeudWYB85rxYRSU
         N54va1OmiTIeiGoKDOBwEqzAVMq18S0NmGMxJv4DzuHfaqc/SZI9abyT0ETw3dOPmU2o
         aNr7G2chu/wYLa3oFChAsfiXl9nVCjs+e2pzHSUzKzNz497l7bz6jHTCWhnRf3zTK7Jo
         f+rtMiAxiqHaGpC3D9W8jxGHDsQb7yq3pLadqeJn5HStyTKoqHRIuR71odfQySe9Iqxk
         eqsw==
X-Gm-Message-State: APuU4Z/qdKfAm7T5ompMJQorR+gbfzY33Rtc25jvVlYCZ0j01NVH3B9i
	JnWoGn1ueokRhBvIvGjnzDfEv8GvpJf6H65EIHJUqxansmVeVVFtZaoQCcI3FQYg
X-Gm-Gg: AZFdTZd1gGE5+3ExfS1tYf4fV0udYKEzBTaupgnDv28Mi5hOdkbX2m59SgYtuwJ3QdM
	8R2g55lx3skp2HmX/VRWFO39NY6Vq0GmTSy0NOMN9HKudpips96oJpkrsmaGdq+Nxqxqkq1DuEi
	5GYmNVVy8eiUUUSa7ZdteWppp6yQJhTJUVnQUChr4giVPrrdQ4ZVyf5Uu5Bu4eSf3Mk9/z8krni
	MROt2nBtKc0UiTTzuglxOqo9O7TA8Ri/xqeqbvgt/LRHcU8YmZgtLgJRMw+UsNFFTH6N+c+Phpu
	3PM4ylpE5xuEcAwH1D6h3BCeCmlgOjyqYpQ5ql5GdbLtaDnbRIBtqzLeahDbsfSVt9ryGNRWnuX
	EKs0aYXV7JWCmzHy0X4m7mHEOZDQ3uwF8K+zC7j/uN8ObGG5iXD5Tgftnv0rSi8l53rpOCHykmz
	7k190VBNACILJdwgUfu1ZGPqTjez1aW/tvNPz/YGlP/dPpx9rmqdrTVjmPmmV6w7DQMyguP1FWF
	6UvOQ+efKBlMd99KmY3MkXktOtgwoQhXSwMCUbWBoSDZAQpceNQa2gc9lFDNTS0dLg5Xpe1yVyU
	DlG1lhXw+AzbJJ4Bwljnxh97QaPSekbs/RgX83iJbh/H/1OGgF89ekZ6ulINdOw5dg3iywp9lXC
	Zv19tpk5NaPEs/Q5//HA2aKEo3VqLFAk/KoUkDqB2AMWPrDYyZeF8nwZLso9UYmZeHIm+aVAuuI
	1m+EDsCPbfXwWIcICQei4cWtciKaFpHGBo0SN4pJutS9sLcyYiFnKQNblfC3q+JJFqvPyhxEGSI
	xQCfMHhsU3ymEK7/3iC5N8MK3+OS5D5aSOjITLVKIQYEkSjg4/nmmUPDCnr85ffvWLUVWRoY+DZ
	W7nR
X-Received: by 2002:a05:7301:d809:20b0:386:b070:6f1c with SMTP id 5a478bee46e88-386b0707151mr29832392eec.21.1796175467883;
        Tue, 01 Dec 2026 17:37:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm74504074eec.17.2026.12.01.17.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:37:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-devel@lists.openembedded.org,
	Tim Orling <tim.orling@konsulko.com>
Subject: Re: [meta-networking][PATCH v2 10/26] geoip-perl: add perl-module-base to RDEPENDS
Date: Tue,  1 Dec 2026 17:37:45 -0800
Message-ID: <20261202013745.1713411-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015526.1956497-11-tim.orling@konsulko.com>
References: <20261201015526.1956497-1-tim.orling@konsulko.com> <20261201015526.1956497-11-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Wed, 02 Dec 2026 01:37:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133795
Content-Type: text/plain; charset="utf-8"

On Mon, Nov 30, 2026 at 5:55 PM Tim Orling <tim.orling@konsulko.com> wrote:
> geoip-perl: add perl-module-base to RDEPENDS

lib/Geo/IP.pm:5 is

  use base qw(Exporter);

and perl-module-base only RDEPENDS on perl-module-strict, so this still
needs perl-module-exporter.

It also needs perl-module-dynaloader: IP.pm:38 does "require DynaLoader"
inside an eval, so without it the XS load fails silently and Geo::IP
falls back to the pure-perl code (IP.pm:122), which in turn wants
FileHandle, File::Spec, bytes, Encode and constant. That error is
swallowed too, and Geo::IP->new ends up undefined.

Please add perl-module-exporter and perl-module-dynaloader.
