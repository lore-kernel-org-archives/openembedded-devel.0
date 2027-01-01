Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1618.1798796670710888740
 for <openembedded-devel@lists.openembedded.org>;
 Fri, 01 Jan 2027 01:44:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Em/e5JJ8;
 spf=pass (domain: gmail.com, ip: 209.85.160.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-490d838b425so5000059fac.3
        for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 01:44:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798796670; cv=none;
        d=google.com; s=arc-20260327;
        b=rBvMYY1O3wDsaQ+RNedFx0QQEIwT7lSgMCpfX8K4gbbZsj0LzHUorn0ownJD7GyxAR
         1hEJvN+6aB5CH0mFss4ATO8FCckVSYkAhl5vFtDJdaNCsY3m/Vxo7SRoXZvR6fKF3d5y
         TASzNbQ0d1y6+2/N19jsUegODt5MneiAQANHF/lGQ+p9sluP4mRRJ13EQd4iP8cDXgA3
         YmFCQ1LTFVPk+fcbeluQsRj0GOo7nqaPWqGZDFHaqtyt+fhJxHcKwKFgFecF+/BUALKx
         zMSnREOenITztx0KYiBNZliAjvCaC3dm9dJWnNDkVsHgYb5SPq/bBgIiwD2s++Zc+0Mz
         8YmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BXqTlqZ2WHGRlFj30kZ2GgQRvOwL4U966H0Mm5cyuxc=;
        fh=SwHKH4zkm4nfR3ysZj+DM5VHUrQ+yxpMEY670ytMpxA=;
        b=CxA4E/mOs82k0znOKV+aiJbT8Yl6xgx/1qmoexuTisH0R9QiH4fHgP0Ij8H7ncumET
         FzvQgfAIpuz0ApPmtrF0EvFKTZyndxMHpAwhm2GJgcq6nTS/PnaCbBt71QKbp73hhYmz
         326jshF7v0MjhLAf+Uw2uQL9Vixhw5qFVmwdPsCDWzHENRyXZeVJeV5bzoJzHg9TZDo2
         jTbc7gTZvA0GRVJj/Dlh8HJmF/2Yt5lO3zDE4pUsM+YzdvZDwV4pFA9nxO50poO67E8s
         ucEU7Dme+JkADCpVWO8JKb1RUWxWiPSPr39AKt/0XGFexEJP/4hDft/4O2mOUsQBnoFp
         atTQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796670; x=1799401470; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BXqTlqZ2WHGRlFj30kZ2GgQRvOwL4U966H0Mm5cyuxc=;
        b=Em/e5JJ89HjcV/VLunOkCJ0pBuGgRCJDcxmeFc3tTra1E9p4Wt6SEcGkrRdfkeA7KP
         NXEDMWW76k6jgZZqSrB6Xdhe1RMhuWVyMCqFXCCTa1Cu5NnXZQTql1+idfhDCQ8Nn8jI
         hn7GoZrsP+B/1BofakZyGt4NB/iby1JiFnP8ADHCGSfJdAejwBrH8k9zLs+yIDg+ChF9
         PyLYRj/7RzO2YwgDXeAjcRUbPlm9Yg8vR9O54EMtFh3bTcsp5yPQXCEtKf13KpIBWRir
         dTt2CM6flC5PD8Up91n2k03XTRv7j0mb4Z/dcGrhq+BkoxQyP4ezQoFCCL6zvv52ltsz
         LIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796670; x=1799401470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BXqTlqZ2WHGRlFj30kZ2GgQRvOwL4U966H0Mm5cyuxc=;
        b=m4oCxgyuoSQiFkcDwXiM5r1gv5w1/0K8eYWuGeeZbkncHQVWdbaGfRlvVxTDtClIC+
         rwJ75Uesw3NTB1pgNeQxktvAI0vzvUucNhXidE7yHfsGAFI3M+INBk4SeT0eNbuMSrkB
         +PaBps747GQheW0lhQzgGW6+Wf9uosHYcYVWrCZArTdlz+myOsL8NjIEG9nYAXirIRUV
         59uNdmi8zQ5Moj02XSyicqreIEATCAVDd4pknnDgWzdRliwkOIYNgM0AOCPAc1swzHSa
         ZWtmD/OrmB7v2KhO7JJOOXbK3isHVf7hnwXP/O7VW7xKflycQDNMST9aWIBHD/pWAW9A
         HAUw==
X-Gm-Message-State: AB4q+uH6MC0N5pyogKk60Jd78p5zf88LH916Nu8jjh/Ui7snWJ3U1yB0
	zTlzKuqkR+R/rFN1skiK7plj3BSNhLTs9EPkzkU3NXfl5sayhHFdqo6puYrPUwXR6Ey+vg0iYIk
	aKQiLSa2SI43BEP1K3qZoh0Qv3YM8F/c=
X-Gm-Gg: AZFdTZd1ObvThJl19hol48Qt3KIygcy3M/lpdQaTjN1HfvXkcSoTt3NZdBH4gtro0RL
	qkVvCkeXNnJP3F9xQt03BY/kxcg/zEylpADKl0bWNR0Ye5/KfJrRQFlJtpOMCBlPrZJ3X/3zSmi
	E8OTRU0vPqeYdzpjm35nva+j5k2HV0X6PXG/lzhvcCAGzACmRPe+5CqhIiwN/PDLcor+iFHMle+
	mInJfWYIzqABsJNRj0lgnItRS8q1+Mpzv9pvaB3WtlF8byOezQInpnfc2bbbO5w/yzhwhGBGRGh
	aVS/Hu9Avot08zMfaBdKa083a1xKNRChSh5u/CWzk7Gl0p8Gqd7C0FEKfvaKnR1nEQjcRRs+5Xt
	PryS4vDOzdtDsZkihxtVS8pTzrku1Jl229rPncvzFlvFlGi2y5Fy4LZUUfQA2FgUNw7IF1qZWZ4
	G6WjR4inRH5dazUx/kh8fdB/MBgSgqPZVwocsprPe6qJA=
X-Received: by 2002:a05:6871:531b:b0:4a6:f6e2:690 with SMTP id
 586e51a60fabf-51a77bfb84amr24264123fac.22.1798796669861; Fri, 01 Jan 2027
 01:44:29 -0800 (PST)
MIME-Version: 1.0
References: <PH0PR11MB59529C3A254DB87F111E78F3AD2FA@PH0PR11MB5952.namprd11.prod.outlook.com>
In-Reply-To: <PH0PR11MB59529C3A254DB87F111E78F3AD2FA@PH0PR11MB5952.namprd11.prod.outlook.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Fri, 1 Jan 2027 22:44:18 +1300
X-Gm-Features: Aa3M54q93AjYLNneOub_QFsznr9_VM3jB1eO98hWKTl00vhywpAgvpcQVpvtGzQ
Message-ID: <CADySD0EZF_joNmYunkM5UftFfBAkgvp4KnohFnLerqXG9vfh-Q@mail.gmail.com>
Subject: Re: [oe] [meta-oe][blacksail][RFC] TSC exception request for Nmap 7.993
To: hthakar@cisco.com
Cc: "openembedded-devel@lists.openembedded.org" <openembedded-devel@lists.openembedded.org>, 
	"Deepak Rathore -X (deeratho - E INFOCHIPS PRIVATE LIMITED at Cisco)" <deeratho@cisco.com>, "Viral Chavda (vchavda)" <vchavda@cisco.com>, Khem Raj <raj.khem@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 01 Jan 2027 09:44:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/135250

Hi Hetvi,

Thanks for your email and analysis of the recipe changes.

Considering the changelog between 7.99 and 7.993, it doesn't qualify
stable branch policy for the upgrade.

I do appreciate your arguments for the exception but that would open
gates for similar exceptions for various other recipes as well.
That is why policy exists :-)

Moreover, nmap upgrade in blacksail is a straight cherry-pick from
master (after reverting commits[1][2]), it further dilutes the
justification for exception.
Users who will benefit from nmap upgrade can easily do that in their
respective projects.

But I am still going to seek guidance from Khem to make sure we
considered the case well.

Regarding backports, I'd be very careful with manual adaptations
because nothing worse than claiming a CVE patch while vulnerability
still exists.

cheers
Ankur

[1]https://github.com/openembedded/meta-openembedded/commit/406da4cb702d021=
602a2088b8259bf68870691c6
[2]https://github.com/openembedded/meta-openembedded/commit/e3266bede8539bf=
66e3d3464c98e7b367592cb56

On Fri, Jan 1, 2027 at 1:37=E2=80=AFAM Hetvi Thakar -X (hthakar - E INFOCHI=
PS
PRIVATE LIMITED at Cisco) via openembedded-devel
<hthakar=3Dcisco.com@lists.openembedded.org> wrote:
>
> Hi all,
>
> I=E2=80=99d like to ask whether we can upgrade Nmap from 7.99 to 7.993 on=
 Blacksail as a one-time stable exception.
>
> The reason for the upgrade is the amount of security-sensitive code we wo=
uld otherwise maintain on 7.99. We prepared a 15-commit backport series for=
 18 CVEs. Several fixes needed manual adaptation because the upstream chang=
es build on a newer parallel DNS resolver and newer NSE code. During review=
, we had to add resolver and question validation to the DNS lifetime backpo=
rt and bring in AFP encoding changes alongside the exponent fix. Those adap=
tations leave Blacksail responsible for maintaining and validating its own =
versions of those paths.
>
> Nmap 7.993 brings in the integrated upstream fixes for all 18 CVEs. It al=
so corrects the 7.992 regression that stopped most NSE version scripts from=
 running. I reproduced six Lua errors on stock 7.992 and verified that the =
same version-detection test passed on 7.993. The proposed series is a direc=
t upgrade based on master commit e0bad6201345, followed by one DNS follow-u=
p for deferred queue cleanup and a hang reproduced when all resolvers disco=
nnect. CVE coverage =C2=B7 Nmap issue #3557
>
> The upgrade also brings in new NSE scripts, including DICOM scripts, and =
the recipe has no approved stable-release version pattern. That is why I=E2=
=80=99m requesting a TSC exception for this specific upgrade. Yocto stable =
branch policy
>
> On Blacksail qemux86-64, the patch task, full package build, and all five=
 DNS regressions passed in both default and SSL-enabled configurations. The=
 SSL package passed NSE version detection and authenticated to a DHX2-only =
Netatalk server in six of six trials using the OpenSSL 4.0.4 legacy provide=
r. The additional DHCAST128 check listed shares in five of six trials.
>
> Ankur, would you be willing to sponsor this exception for TSC considerati=
on? I=E2=80=99d welcome feedback on whether reducing the downstream securit=
y backport burden justifies the wider release change.
>
> Thanks,
> Hetvi
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#135206): https://lists.openembedded.org/g/openembedde=
d-devel/message/135206
> Mute This Topic: https://lists.openembedded.org/mt/123006293/3619737
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nkur.tyagi85@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
