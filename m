Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3454.1796371596729704298
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 04 Dec 2026 00:06:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VManfL2G;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so486249f8f.1
        for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 00:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796371595; x=1796976395; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H0pqW586kF8S8GJL01/i92qDrgy4M2PppujC2yMu0Rs=;
        b=VManfL2GbO3XVzIHwhdWspxbvngaUf6jawNF1LelgNWY1TR8b+mj5WICECdprzKU5k
         ggx6QlW0P3sV9AZB0jlyYdA+bmWvglI/hIY/jkLiFV2blWbCUoQV5gnoAOGbSQP6KzMT
         CGsXnc7c2k62oq8IN/ci3rT0oMPjMj0JqbrpyaePw3mLFzU5FMV8AIehJFnt7F0aTI41
         HKlArYA/cvRZUQ6foB4pVp9ppR8EH3+xT1Z8fIFSBZiRWglO6iXFqCnlVN4iieM8by8t
         l1nZSZ524G/JxQevHZuoJoI9ua9RDuyl6qlPS3pES3Yq5eXw30ZJX674lXPpF92QWmEA
         f7sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371595; x=1796976395;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H0pqW586kF8S8GJL01/i92qDrgy4M2PppujC2yMu0Rs=;
        b=aKu9/JUn0T/RNRfjvavNT9Jueuvd4S4Q4REZ1oY4MuAGCdepsX9fb2CaXQjWoeIqII
         ijxCAXMdaQ9OSpl8Li6CoEDSwmC1Yqnp59nNhGpCcVGJocbNcvQ8wHsLD/Lke+3RPzpN
         lmlTgr0leJkeELmxJgsOdkQafDbCKZ3WSJCcLZk6b9GB49qjaMUruZtczJD5RY0dKWim
         87GrEnLPqMwvJIR683ZSdVaJ2vlfwnOekM4crx924m0gYuTILvd0zT/Mr+UmLk4d0maK
         yki7AhTjXuCdCNmYy0LtdXDih1U7+SRT4031LW49S0LGp83DtvVRbaQQse/PNXOJqSEi
         zITQ==
X-Forwarded-Encrypted: i=1; AL+hErGrA+GDBUH8nFwYJtGK0qrb2AXa8YU+3SsF4eBVTId/vyl7PVMJB3EXVHi+TKcrQ5JZe52Hwl8PyAZUSHMwUtDVVc8=@lists.openembedded.org
X-Gm-Message-State: APuU4Z+BQau1oridEJD7ykCiiVONQhilgFUu0w9R0LvqCHC31wngPCf6
	Kzp/0C6sOBHKVhVprSKlqSUQpsDtblTHnT/lVBgmqKk36w8IZzHhsZKH2fYt+xb4iJg=
X-Gm-Gg: AZFdTZf0z6Q2Eik4wDQOfjXSq8UKNsK9dOizXGzs4rjYjevdZwB/p+5f2hncvsAxCOE
	pS/PeXFbRA6K3PPbz1fV5b/VWLjOUuk4bhIJ68olkBJelpcwuZLNTDvtuX+IkwvlIBIbuR8Rf2a
	IsmzwmlGBz/mQP8T+/Tx1i8VqqpAxQ5ZzC2EG9YSJMRIcVL6bjw1TwCteujRRX9hHJayH2/Jx7o
	qVxFBnulqVmv0MgMBvgMjVAgDgdBUaghbcumkILGme7wbGeWUM0YIwvf/4yGHRN2BQa0IVBCNC1
	qzeXBQUN16jLLCqeP0uoIj858ZagvEujbNjJZ1O7F0Kb8yu7ECkknr2CGm/uBOxY/Zqa/MCqQyR
	t6xs8+KoG1S3y2VOCgGsW0celEA+hw+yEXyhQCm3nANFqqhfY6tAfkg+ssNTvtcOfIvPyqyiDNE
	6qADxkkVLlU99x+3PTQdTdaw2H8AgqTlkAth7M1Dx7B0nQkh5fQzJjPAC8G+tXs74qM4Z36ZhpF
	QEZQ7COEIcClduGH3uJHKuMGK4AQHwqMzK6cM/P8IjnybZHn2XRWnMGkMk1Db7KLYwHy+T7MSDl
	wLFY+gqMnXGyEfsq+kBD55LbSJtdsB8r/v8l7ae83l0Wy4bPbCiucV3M3f2/Jn3Y34o261iY4SW
	byKAhX/Pliv8=
X-Received: by 2002:a05:600c:3544:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bbeb8bf627mr18749195e9.28.1796371595061;
        Fri, 04 Dec 2026 00:06:35 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-csd-042180.business.bouyguestelecom.com. [176.162.42.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm21324225e9.4.2026.12.04.00.06.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:06:34 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 09:06:32 +0100
Message-Id: <DNBSL0ZV0SJ0.3OZE4ELD8E24H@smile.fr>
Subject: Re: [oe] [poky][scarthgap][PATCH] curl: mark CVE-2026-80231 as not
 applicable
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <UpStream_IP-SH@bmwtechworks.in>,
 <openembedded-devel@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261204060133.42098-1-UpStream_IP-SH@bmwtechworks.in>
In-Reply-To: <20261204060133.42098-1-UpStream_IP-SH@bmwtechworks.in>
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 04 Dec 2026 08:06:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134015

On Fri Dec 4, 2026 at 7:01 AM CET, Suresh H A via openembedded-devel wrote:
> CVE-2026-80231 describes an issue in libcurl where HTTPS
> connections may be incorrectly reused when different Native CA
> Store settings (CURLSSLOPT_NATIVE_CA) are used.
>
> The vulnerability is specific to Windows and macOS platforms that
> utilize the native certificate store. Linux-based Yocto targets use
> OpenSSL/GnuTLS certificate stores and do not exercise the affected
> code path.
>
> Signed-off-by: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
> ---
>  meta/recipes-support/curl/curl_8.7.1.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-suppo=
rt/curl/curl_8.7.1.bb
> index 4f6ffbbed5..945588c25f 100644
> --- a/meta/recipes-support/curl/curl_8.7.1.bb
> +++ b/meta/recipes-support/curl/curl_8.7.1.bb
> @@ -72,6 +72,7 @@ CVE_STATUS[CVE-2026-9547] =3D "not-applicable-config: v=
ulnerable libssh backend is
>  CVE_STATUS[CVE-2026-82209] =3D "not-applicable-config: public suffix lis=
t support is disabled by the recipe with --without-libpsl"
>  CVE_STATUS[CVE-2026-12064] =3D "${@bb.utils.contains('PACKAGECONFIG', 'l=
ibssh2', 'unpatched', 'not-applicable-config: SCP/SFTP support is not enabl=
ed in PACKAGECONFIG', d)}"
>  CVE_STATUS[CVE-2026-19931] =3D "${@bb.utils.contains('PACKAGECONFIG', 'k=
rb5 negotiate-auth', 'unpatched', 'not-applicable-config: GSS-API Negotiate=
 is disabled', d)}"
> +CVE_STATUS[CVE-2026-80231] =3D "not-applicable-platform: Affects only Wi=
ndows and macOS systems using libcurl Native CA Store (CURLSSLOPT_NATIVE_CA=
). Linux/Yocto targets use OpenSSL/GnuTLS certificate stores and do not exe=
rcise the vulnerable code path"
> =20
>  inherit autotools pkgconfig binconfig multilib_header ptest
> =20

Hello,

The right mailing list for this patch is openembedded-core@lists.openembedd=
ed.org.

Regards,
--=20
Yoann Congal
Smile ECS

