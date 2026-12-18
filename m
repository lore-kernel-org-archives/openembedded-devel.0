Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3998.1797567182524387162
 for <openembedded-devel@lists.openembedded.org>;
 Thu, 17 Dec 2026 20:13:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=c5Df2Tv/;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=UWwNaEzn;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b0vh938057
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:13:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IN61XAqO/pus5AKsKm+lft1QH96cjlAwkixCY4ceXFM=; b=c5Df2Tv/dCq5QcdJ
	/MM+gcHWAQHc6QGeid6xpCPWs4nE/S2ow2tDxxHra1Kcvlx/Xs6vSuVi6YPyBlu2
	Z1BXnlCDjhDkihaNkiPFzq4sV0/Oz9wt7KbcZZ1d8zgypLLv5J/bK5P4ljBN16bN
	9bUPHw1raCqVXPzEPsMSWhTFk4i5WVQXi5hHHvwx8hHDcf5oPI6CfgI9ohTLHJlp
	ydqVzQ02LEUtLa39CraXWnLEjiaCbfX65YAtu+O6D2NBBBSipjicMZYEPu6sZ+7p
	bhLk2V9o8IE5qToh6oBG2OcpS+KCpMQf3luYrAAXx07XA2hmpypzoYspSYttqY8o
	SoHY7g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58ck6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:13:01 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74e885da7so26718327b3.1
        for <openembedded-devel@lists.openembedded.org>; Thu, 17 Dec 2026 20:13:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797567181; cv=none;
        d=google.com; s=arc-20260327;
        b=Nm2osFo+QP7UDRDv7NYEs4TovyTii/t9VEi2ofGOkKiafquOqheQyrGkircnZFlr96
         UZBHuRzQYg4/GRM6Jsvrm+xq0D8J+APtCVTNiozkpq4YNikDkuyRbsdbM06WAx3hlZb+
         N+Gy+NilnFvOMw2TsPBk0pATkMsp0QXvG59Img3SkmaxCKN/6qhg+7o8rp5pBjqVtyiv
         F8SVM1Bq5JQ7w3vlGX5rPFY3GkuO9kz93/zgBrv4QR2N5UxkNI3jnkgAKAtHNrTlFpsD
         A87m18j1KO9f2SJaYM2CNqyl+4qEelmF5Y/40Yg9gxIynZTrEEd+2puPzV0NgjuCEEHn
         l9vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IN61XAqO/pus5AKsKm+lft1QH96cjlAwkixCY4ceXFM=;
        fh=N3H+ws6gupY3nESZFJT+UZTvc/8nVpLwCxPcZ/GIbDg=;
        b=WsP+grX11DB5USPSguMziLMpvY/TcfNe0ohM1KgJrq4eOY8wr9CNhP4vbYAcOrgMRv
         Kh4VPKmdT/DbFfPnOMwqkjl2PKsjQJbi7Z9ZGMBdVForSmwxo6wO8smu87aoJfJIeuVu
         RwAtQ8lypo3w0OTdG0YzheBUwQCQYjJO7vokSZ+N3ZhxsAYoOGEg1Pxr8QODHGxYOCP3
         xPgLQX1xVrRGm1trSWWv9nbIUd2Vkmi4mO/Fawkpg0uoeaaKPCyQBieCXfbEUtAAZUPQ
         fxVQnrIwXNmIZav9/Rbw15BP6nGsIwQuAvcpvme/RyLMQtWqK+gCwF33kiBcDnlcs9ca
         ONqg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567181; x=1798171981; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IN61XAqO/pus5AKsKm+lft1QH96cjlAwkixCY4ceXFM=;
        b=UWwNaEznp+s5y8g/kANBU48CBnvD/4GVFwlY9H3eSJFUsZ/2EnBX8TVZQ0q5Pv9BYq
         MHzFKCVMO9eEikw2xDOHGMC/4aJU2Z2AD6YWWstLdPzXSx0cmSF0Qww7X2pIkA8rRTyy
         pu4OElPlCXB+cdytnnvH/nZrnrcS1Vb0Ubb1veB2sR/+9f0w6ztReDa1xf7kgiiH8/xa
         BjfCvn3O5p9Fc0P5q2QSbBu+FQ0PPGwsj4kXCmxKOv1qfEf18N0yMpF3aIVWjAJw/Fvw
         9vWBZgHKeXDUUxHjO1bBIEaONvlW6HELhIIY0k5MYY9vS153TFFDsBqE/bkzN6bPvnud
         eIpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567181; x=1798171981;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IN61XAqO/pus5AKsKm+lft1QH96cjlAwkixCY4ceXFM=;
        b=SwyF6yJ6yF8mrff0N94Q5JcBsKlhTVmzpVLvj36Xj0daZOoziFnJyIdCtFNzRLQfcC
         MzpLLgABrVLPzplANZzpdmb0J7fslVyvThtXzcRmXCGOHyyY1Ydh9wOPkhMcAchPCgHJ
         6CSbEAV44+rVlm3BrApeXy/2g79Cy9XjPt0/Sc+q9dp2Ipid0ISsznvDqmscOhpQCYJB
         G1ExXSqzg4ApQthWfEqgKNNYukjl5b+Ny4AMrl2pJO1Mvknv/GKM/vRfd6bWVY3a//vJ
         KmuIM4zcT09u1uVc7ZtHPfvXmNvY8OaB0dRBBOBeeQQNcc+DjSjzLXUkVHja+tO1h39Y
         lNWw==
X-Gm-Message-State: AB4q+uHIfLJ0b+4mp11UujYzuJx79roZa4MMbafS55DBfxK3XQIc75Jy
	86DoWSd4iUMCWSzkvxinMG8GH2jYiRqK1tZBUzYJHtF2BD2fTDGABNodsxYRDrBe36S8/nuoZvT
	F4T8bJOJ3Bipiv+hkCTGVPsALXbr6WV2Nboy2Sk9N60gVHtm1GPspg5DsY0aYniGFBwORSKawdf
	3qZ2ocxEVMKQxijLJKMBFO+WsCEv4OfiyDkmioPeBRFsn4Jg+xtmpBNy944dk=
X-Gm-Gg: AZFdTZcPFcbT0PrlA+GYyd+F+LLMcV82DFAD8y0RXQBxiwBvX3gNXYaHYuFRNgHugp9
	5/lOTLuTbQe4sNPchsDdhWC42bcr6cunzkKrP6c8zjUeoNyvEyx8n6RcZRo3d566jR9b/nDutBu
	hDY22ByhDjjxECYGTwoArEwEQVKbz3Sx+R4w9G37wUlMixaixZ+hrclVJxIdiZYmsb5miQ
X-Received: by 2002:a05:690c:c602:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b7d89b18a2mr13698657b3.17.1797567180815;
        Thu, 17 Dec 2026 20:13:00 -0800 (PST)
X-Received: by 2002:a05:690c:c602:b0:8b4:d6de:975a with SMTP id
 00721157ae682-8b7d89b18a2mr13698557b3.17.1797567180342; Thu, 17 Dec 2026
 20:13:00 -0800 (PST)
MIME-Version: 1.0
References: <20261111052938.3691463-1-dkelaiya@cisco.com> <CA+s=J=wgvEwwA9LFdkNsYAkJDzXsmOgRHQCF3LSLZNDwTKULeg@mail.gmail.com>
 <1457096.1796126405891301219@lists.openembedded.org> <CA+s=J=ys1pt3CQpLgNL0yT5VOat_sniWQfY0kkwp+EyrxSGeAg@mail.gmail.com>
 <1457096.1796203202822489770@lists.openembedded.org>
In-Reply-To: <1457096.1796203202822489770@lists.openembedded.org>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:12:49 +0800
X-Gm-Features: Aa3M54qP28Io-TZsxRa61982vlZM9Eb3gL2YG6r8J28WwvznKB8-bIe69Gpf3d4
Message-ID: <CA+s=J=xJy+2UMHx0iGGCnj8npmkWhDv-xWR6JKBXqPOzihqFTg@mail.gmail.com>
Subject: Re: [oe] [meta-python][wrynose][PATCH 0/9] python3-filelock: Security fixes
To: dkelaiya@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX5YBTVq4WLIVA
 DFb7HcV51xkx/Q64vVhz9NMHMJu0S89yFLgM2VZUAjknb2FYBuxvAciiYFzf7jJ7+pWgyBeQR81
 ZqTvjnfmI42LY5XeSlmLKXTmrvVov6/4gNEZjMnUoW9ueK+Q7SORpw/Leh1Hf3FQQ0iqFsctWh7
 KdCTulSpCXE/7do3tJTRlM9aRVCTKiMGAXClfPkl3avhDedCBGiclIVpHN7NjLa9rNlN83jnW/d
 dWyxxVwcoEVDlmb33z/Nxm+fb6kbbG2SCmCMEqPjUlzC0r9JG4EOljQ8Mo3gcDPiIbMBGyFDTEI
 ytaIaFuDHdgEqBffXTqpUbp8GEHu6ElQwGFrqhcebjistYKXbSKPwV4Lgru+tyifaIpqtFUtuFU
 nWJdeb2dxfCQ0ukhqG80ny/PtBpiZtsYMijiLeA56MBkcDX9oyktjHOmWZ3ifSKHaCXOVJWqcLY
 9exY0rNJupjDQ0QU+vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX36nQfC2fPYN9
 qNoajsLWmVW80KsP7Xy+MNlerEu5cXa8H8qNsRaSrucEJS9Ln9SlUPApjLZCbSZBpHtZpWaasHM
 fMTFSz7MM4NEVaDCVajbSa1+SCURox0=
X-Proofpoint-ORIG-GUID: 6duOwhH1GLRvfE8ezkhkx1KwF7DUioum
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24b2cd cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=iox4zFpeAAAA:8 a=xNf9USuDAAAA:8 a=PYnjg3YJAAAA:8
 a=Q4-j1AaZAAAA:8 a=AUd_NHdVAAAA:8 a=EUspDBNiAAAA:8 a=VUJCH2vfmuLT5__qaTEA:9
 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22 a=WzC6qhA0u3u7Ye7llzcV:22
 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-GUID: 6duOwhH1GLRvfE8ezkhkx1KwF7DUioum
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Fri, 18 Dec 2026 04:13:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/134630

On Wed, Dec 2, 2026 at 5:20=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
<dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
> Hi Anuj,
>
> I cannot claim that testing proves it has no regression risk. The decisio=
n to submit it rests on verifiable evidence. Filelock 3.25.2 is within the =
affected ranges of the six upstream advisories. These include CVE-2026-1129=
40 rated High (7.1) as per CVSS 3.1 [3].
>
> My earlier CVE-2026-1129014 was a typo for CVE-2026-112914.
>
> There is a distribution backport example [1] which fixes CVE-2026-112909 =
in its maintained 3.0.12 package. I have not found another distribution car=
rying this entire six-CVE backport. Debian testing and unstable took newer =
releases, while Debian stable still tracks CVE-2026-112940 as vulnerable [2=
].
>
> The backport is substantial, but its fixes, dependencies and regressions =
are identified in the individual patches. Given the upstream provenance and=
 completed validation, I request that the series be considered as submitted=
.

I am not sure if we can claim upstream provenance here considering in
some of these patches, the code is less than <40% as per the fix we
are citing.In case of 112936, it's 11%.

The fix for CVE-2026-112935 brings in CVEs and design issues that that
design had introduced (which are not being fixed here). Also, there's
a risk of introducing this fix specific issues. Considering this has a
CVSS score of 4.7, that's too much code that is specific to OE. I
don't think having custom code that we don't validate enough is the
right thing to do. At least, we right now know what are the issues.


>
> [1] https://www.suse.com/support/update/announcement/2026/suse-su-2026546=
1-1/
> [2] https://security-tracker.debian.org/tracker/CVE-2026-112940
> [3] https://nvd.nist.gov/vuln/detail/cve-2026-112940
>
> Regards,
> Darsh
>
> On Tue, Dec 1, 2026 at 08:31 PM, Anuj Mittal wrote:
>
> On Tue, Dec 1, 2026 at 8:00=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
> <dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
>
> Hi Anuj,
>
> I checked the later vulnerabilities against the code actually imported. T=
he backport avoids the arbitrary malformed-marker aging involved in CVE-202=
6-112906 and the symlink-following restoration involved in CVE-2026-1129014=
. For CVE-2026-112937, the imported SQLite link-directory cleanup checks th=
e directory inode and uses descriptor-relative os.rmdir, it does not use th=
e vulnerable recursive deletion.
>
> It's really hard for me to verify this without completely relying on
> Claude. My point was that by doing this, how do we ensure that we are
> not introducing more issues than we are solving, especially for non
> critical CVEs?
>
> I don't see any distro picking this up. Are there any examples?
>
> For testing, I applied all ten current source patches to the recipe=E2=80=
=99s checksum-matched tarball in SRC_URI order without fuzz or rejects. On =
native Python 3.14 with SQLite 3.51, 314 synchronous tests passed, 20 Windo=
ws-only tests were skipped, and two async-marked tests were deselected. The=
 async modules were excluded because the available older async test harness=
 also times out on unpatched 3.25.2.
>
> Please identify any additional CVE or affected function you believe this =
series introduces. I can then check that claim against the 3.25.2 baseline =
and the submitted patches.
>
> Regards,
> Darsh
>
>
> On Mon, Nov 30, 2026 at 09:04 AM, Anuj Mittal wrote:
>
> This is a pretty complex backport, changes internal design and from
> what I can see, introduces CVEs from the version we're backporting
> from.
>
> Please share more about how all the backports here were tested.
>
> On Wed, Nov 11, 2026 at 1:29=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
> <dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
>
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport six filelock security fixes to the 3.25.2 recipe on Wrynose.
> Record three Windows-only CVEs as not applicable to the Linux target.
>
> The fixes cover soft-lock marker permissions, atomic stale-marker
> takeover, UnixFileLock integrity, ReadWriteLock symlink handling,
> bounded SQLite schema work, and private SQLite database and side-file
> names in shared directories.
>
> Include the upstream recovery-PID, raced-restoration, ENOSYS ownership,
> descriptor-test, WAL-header and inherited-ACL corrections with their
> corresponding fixes. Retain the 3.25.2 public API and persistent
> ReadWriteLock connections.
>
> The final three patches set CVE_STATUS for CVE-2026-112907,
> CVE-2026-112910 and CVE-2026-112913, which affect Windows oplock,
> permission and SQLite side-file handling.
>
> Darsh Kelaiya (9):
> python3-filelock: fix CVE-2026-112939
> python3-filelock: fix CVE-2026-112935
> python3-filelock: fix CVE-2026-112909
> python3-filelock: fix CVE-2026-112936
> python3-filelock: fix CVE-2026-112915
> python3-filelock: fix CVE-2026-112940
> python3-filelock: ignore CVE-2026-112907
> python3-filelock: ignore CVE-2026-112910
> python3-filelock: ignore CVE-2026-112913
>
> .../python3-filelock/CVE-2026-112909_p1.patch | 312 +++++++
> .../python3-filelock/CVE-2026-112909_p2.patch | 53 ++
> .../python/python3-filelock/CVE-2026-112915.patch | 280 ++++++
> .../python3-filelock/CVE-2026-112935_p1.patch | 945 +++++++++++++++++++++
> .../python3-filelock/CVE-2026-112935_p2.patch | 90 ++
> .../python3-filelock/CVE-2026-112935_p3.patch | 425 +++++++++
> .../python/python3-filelock/CVE-2026-112936.patch | 382 +++++++++
> .../python/python3-filelock/CVE-2026-112939.patch | 107 +++
> .../python3-filelock/CVE-2026-112940_p1.patch | 699 +++++++++++++++
> .../python3-filelock/CVE-2026-112940_p2.patch | 104 +++
> .../python/python3-filelock_3.25.2.bb | 20 +-
> 11 files changed, 3416 insertions(+), 1 deletion(-)
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112909_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112909_p2.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112915.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p2.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112935_p3.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112936.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112939.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112940_p1.patch
> create mode 100644 meta-python/recipes-devtools/python/python3-filelock/C=
VE-2026-112940_p2.patch
>
> --
> 2.35.6
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#133825): https://lists.openembedded.org/g/openembedde=
d-devel/message/133825
> Mute This Topic: https://lists.openembedded.org/mt/122207627/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
