Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25217.1796009309939824570
 for <openembedded-devel@lists.openembedded.org>;
 Sun, 29 Nov 2026 19:28:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@qualcomm.com header.s=qcppdkim1 header.b=hxFNbsek;
 dkim=pass header.i=@oss.qualcomm.com header.s=google header.b=FogCX3fJ;
 spf=permerror, err=parse error for token &{10 18 %{ir}.%{v}.%{d}.spf.has.pphosted.com}: invalid domain name (domain: oss.qualcomm.com, ip: 205.220.168.131, mailfrom: anuj.mittal@oss.qualcomm.com)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0k4Mg1464475
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:28:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lufYmhLI+bA60hlI4Zj0xLhKirqJ0pzFMjnDURWENDk=; b=hxFNbsekgC8MD8kC
	uFUjWWiRumYwN1tNBnY6FdVATJtMLYAlCLxqZCZSupSR5+RY7Dj5y7S3Z3T3uMgR
	SXdj0vGom+yDGBKcC4bEqMw15KdiHJHGGKyhnTirFP5nTF/1bn3A6dNaTRcPj5pl
	QJSP7c/58ExRIMeOVErHvECW2cYI+o7ss9osqA+W9+0n1Jfj7bgqR74oPTy/BElN
	3EfY2SzoIk7IW6gaFgU4SBfn88yAscUZVqC4Ti5CFcO3b2xMu/fxV2Q/RTHeJjT4
	XPdgmi3oAWh2p8tRV4H7VBNVaiEkD9Z6cjxTT/9Yxvugoxlev3Z0WO+tfeaHWkkt
	cSvwhQ==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsvq02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:28:29 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67db8cd0925so14973974d50.2
        for <openembedded-devel@lists.openembedded.org>; Sun, 29 Nov 2026 19:28:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796009308; cv=none;
        d=google.com; s=arc-20260327;
        b=OSYGrV+cdFreds+aW8JSws1/Br1Yl+YXUpeKTBsGyDGaN7lm74lflXQSY1Bre7eLql
         Kd3iZCKdEYll0bKpKITojOlCdsvGb+1EExXQZsxcHNDtbA4LTpYSmiECHqeDHW+bQJZS
         O4HCtxh9olSDzcoMqK5DOpPYtRTPag/U3rx8BtVv1G89LY3ViKIdsdEq8+uLCiOtgOef
         LuY+MEPz3EVZSUTd/RMdna9+4A7A4Q5D5To8TmqZer+JRJjhKwlCDuHy0jbYDpIat4v8
         0UMcS3ViOFi/H18RMGdy7l0WNKHfd7IQrgjniCsmMFZB2fTlfIe+59MnSFCS+/URJFaN
         +O4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lufYmhLI+bA60hlI4Zj0xLhKirqJ0pzFMjnDURWENDk=;
        fh=N3H+ws6gupY3nESZFJT+UZTvc/8nVpLwCxPcZ/GIbDg=;
        b=a1CZJaxOM1QkSCLeGPIWvYpz98scnEmFSI6kzbkrn0mS0XoJbb+2I7he09Bpj2FeDl
         Zs3Qq7wzMlLvoiJAXUQjucJXW2Pi4y0Z7uHlr7DicQZO9XL4zufPYHArgOxxFoj1KTne
         5SVe/k+8gwVYJJ2tz7g9gWqjaMYhMNJBaWfdUvsZ73AA8Ako6r3iSj5CVC5/HA4B3xY9
         ftQjQsvVRmeeBvQyPRwGEebWheiDO6Nmoh+GXhpd9/GZ01qleemByWvQ5WguEpku4Gv+
         2zYFubG7QW5CGVA1IyM6/vPqUO4Dt2HjPVjIxZnGv3RPLs7wipUrd6Noi4oszSfgljIA
         a6bw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796009308; x=1796614108; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lufYmhLI+bA60hlI4Zj0xLhKirqJ0pzFMjnDURWENDk=;
        b=FogCX3fJrteVlY4bFnlHbEIL8qhe8J7Ja8ZRqCBVgtbCIusCznQE2op5jv94rvlLKF
         O8THuiHQJko9R5grRKsaDCyhla3SCxbT/AhKc/CeqLruiE6qKmR3fbsJEyJTBQ10RbWF
         UodaLBxOaNAM0gZbGtQHHacm2/c0dbaMi2NNRMXGhpV3rsHCfkudayAnYo5rzCbwvdwg
         8ydAIQTiC756/r2Fk8HlZOtR0MvDhQKISqSjl4Yu/9oUg+lqK0kTzRr0Y/2XlJaRgXdq
         qnMpKNj6/3Oyq2+sSjx95JLyTJ6U+AjKuCJGNR4rknRRvO0pVp/dhTxdWRDHCn90rtfO
         /IxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009308; x=1796614108;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lufYmhLI+bA60hlI4Zj0xLhKirqJ0pzFMjnDURWENDk=;
        b=KkurLbt4XTUK/AVipgXZcBVRNNaMthnPc+3NmdH67F2axqVNDeoAvtpEfHmOk9KTTG
         TpK3Q9NWCFEah2iXXr6+LSJiTiNICeOJRV5ycQLocMAT25eXdVSmj/geyeHcyTgXFaRi
         BlK8HvDIx0hiC9mxYuwaN2cgGLcq0M6MrWdMFDBnSJXupcNtPm7HbU4z6iw5OWUkEHQA
         IkBYwLmq83yIrD70U32wbCh7RglGN52ls0AJ5k2j/1BF6/0pvh2sQlRGmMzBA2DeoCH2
         XaBuTMAnVXwjKp1fOPwaOyEpZY8jalOSwd9FsFBE6BJ75paa/wS1hMwT1rrv2o7duZPy
         obyQ==
X-Gm-Message-State: APuU4Z98XFR01wOyOzBXeC/ov+tFtP1RuctFidJS7Mk+89Xx6yCjkoov
	RL89mtj8etzAtzHpkU15SW1J9Gr7vggdLr+A2GN3zjM2dCZDmJi22v9LOXHNrqqEqLEZnzWlFre
	y/ITlEjZQFFUvj94NeEXMlw1BT9zHkdOmNs9u8TRRV3MzxQIiYB2gDzcbbaHHU9qOJn3N4GWNmu
	0h+Df5zcxzKuNz+aKJ/Ef+Wbi7MdfjDXDxUyIdWHBeTcW9canQ0Qu8h8jeB0c=
X-Gm-Gg: AZFdTZdFi5yJmUxokUPHbnrsjL1YBxuEcqtbgG+PlQwJOC+97wiOhy1UIcJbVUs+5xo
	rprbcBMhc4uLO8H9rHhvAcj/mil6W+BH5s0k6pcV0H2vT+nC0jMqnYRLhppSjgEqbPLyiyn9xWk
	csvEYCkMGPZlIBsiEFEw7fo+dkuSNQxO+BToxyhsbG3qxQOnv8YjzJO4Liag==
X-Received: by 2002:a05:690e:16a1:b0:67c:f0d:82cc with SMTP id 956f58d0204a3-67df43d08c6mr17365962d50.25.1796009307433;
        Sun, 29 Nov 2026 19:28:27 -0800 (PST)
X-Received: by 2002:a05:690e:16a1:b0:67c:f0d:82cc with SMTP id
 956f58d0204a3-67df43d08c6mr17365946d50.25.1796009306263; Sun, 29 Nov 2026
 19:28:26 -0800 (PST)
MIME-Version: 1.0
References: <20261111052938.3691463-1-dkelaiya@cisco.com> <20261111052938.3691463-3-dkelaiya@cisco.com>
In-Reply-To: <20261111052938.3691463-3-dkelaiya@cisco.com>
From: Anuj Mittal <anuj.mittal@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:28:14 +0800
X-Gm-Features: Aa3M54rnsGkdFXwoe6fXqFDJDBxMf7sKRhHU0wLQxrBqv9aGc9HPbpUKerhDyUk
Message-ID: <CA+s=J=wqRpKWOhWz7D4vyy06vMYJ-MjF3z0hhXFHcCXM9+BC5g@mail.gmail.com>
Subject: Re: [oe][meta-python][wrynose][PATCH 2/9] python3-filelock: fix CVE-2026-112935
To: dkelaiya@cisco.com
Cc: openembedded-devel@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMyBTYWx0ZWRfX1QcLmVyp9QwX
 9LfnY/JFoOHwY662BnKSOsrzQpZdbye6LTh0jpcz5cJde/0A+lDouU9hHLmLnFjwppTURVKkF9m
 F9lIeBk/+IAafxB+xUYiCSu0jltpk8L6X08eU0c/pu9TEJCWMMKxqQPC34UnONUzGQvfgWsSmxx
 PoWLjLEN9nuEEguzsRxfL5uSpyUPSlPOkguYVrL+9p2DEMF0IOgaVesWgJwOrR8jOy5MgWLg5MO
 Ccz8HPntRmCsOWFR4Op2Subjer3rW/CRpQS6eK/bdFVrwkJUaXzLrTfq48LrdpvWu4W475RozAO
 JW4cC+dgJZZ3j5qFAep9oRHt3VahHzXApIRoOvWw22CP6hZNAVopM/q1yvG3fDYn/JMZzALNQ2+
 Y1VKYm5zXvXvNTvm0lfNHAINjZgoZHJ0eyctK+XuHvCf/TI5VX40l1tQwjMSVyrJwHy9+kA3U/Q
 02znv7SOKH9OqvthdGw==
X-Proofpoint-GUID: k-pV84QMcSxlZbiXlsdlf-pTtL79VYHl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMyBTYWx0ZWRfX4bmtVQattx9d
 sDFoX4aj81Qab2tpHW/2FttomrOcAXCMV4Y9AQ5DnCD/xLPbAU5fDg9PoPjOZeQlG2TzoEv/8UT
 Ef9qU+o+313MkiJBF5PW8YeH3fckt60=
X-Proofpoint-ORIG-GUID: k-pV84QMcSxlZbiXlsdlf-pTtL79VYHl
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0ced5d cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=NEAV23lmAAAA:8 a=Q4-j1AaZAAAA:8 a=AUd_NHdVAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YQ4Bexfx4c2AEP__jowA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=9H3Qd4_ONW2Ztcrla5EB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300013
List-Id: <openembedded-devel.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-devel@lists.openembedded.org>; Mon, 30 Nov 2026 03:28:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-devel/message/133431

How was this tested? This is pulling in a new design which in turn
introduced new CVEs.

Thanks,

Anuj

On Wed, Nov 11, 2026 at 1:30=E2=80=AFPM Darsh Kelaiya -X (dkelaiya - E
INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-devel
<dkelaiya=3Dcisco.com@lists.openembedded.org> wrote:
>
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport atomic stale-marker takeover [1] and its recovery-PID [2]
> and raced-restoration [3] corrections, following advisory [4]. Pin
> observed inodes and exchange markers atomically so a stale observation
> cannot remove a successor's live lock. Route lifetime expiry through
> the same takeover path and retain the 3.25.2 public API and records.
>
> Add ctypes for the native atomic-exchange helpers and retain the
> applicable upstream recovery regressions.
>
> [1] https://github.com/tox-dev/filelock/commit/740ff666b62a88496c8d7394e4=
e6230605e4d62b
> [2] https://github.com/tox-dev/filelock/commit/5bfde2890ff907a5318c1b7f81=
5fcd52a887f127
> [3] https://github.com/tox-dev/filelock/commit/77eb01a21ce842659e7beb9fd5=
0a3dc935647416
> [4] https://github.com/tox-dev/filelock/security/advisories/GHSA-fq56-3cx=
3-fjxp
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../python3-filelock/CVE-2026-112935_p1.patch | 945 ++++++++++++++++++
>  .../python3-filelock/CVE-2026-112935_p2.patch |  90 ++
>  .../python3-filelock/CVE-2026-112935_p3.patch | 425 ++++++++
>  .../python/python3-filelock_3.25.2.bb         |   4 +
>  4 files changed, 1464 insertions(+)
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p1.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p2.patch
>  create mode 100644 meta-python/recipes-devtools/python/python3-filelock/=
CVE-2026-112935_p3.patch
>
> diff --git a/meta-python/recipes-devtools/python/python3-filelock/CVE-202=
6-112935_p1.patch b/meta-python/recipes-devtools/python/python3-filelock/CV=
E-2026-112935_p1.patch
> new file mode 100644
> index 0000000000..d7a4bd5944
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-11293=
5_p1.patch
> @@ -0,0 +1,945 @@
> +From 740ff666b62a88496c8d7394e4e6230605e4d62b Mon Sep 17 00:00:00 2001
> +From: =3D?UTF-8?q?Bern=3DC3=3DA1t=3D20G=3DC3=3DA1bor?=3D <gaborjbernat@g=
mail.com>
> +Date: Sat, 17 Oct 2026 02:53:44 -0700
> +Subject: [PATCH] =3D?UTF-8?q?=3DF0=3D9F=3D90=3D9B=3D20fix(soft):=3D20bre=
ak=3D20stale=3D20mar?=3D
> + =3D?UTF-8?q?kers=3D20without=3D20emptying=3D20the=3D20lock=3D20path=3D2=
0(#843)?=3D
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +CVE: CVE-2026-112935
> +Upstream-Status: Backport [https://github.com/tox-dev/filelock/commit/74=
0ff666b62a88496c8d7394e4e6230605e4d62b]
> +
> +Backport Changes:
> +- Port inode pinning, atomic exchanges and stranded-marker recovery
> +  to SoftFileLock; retain two-line PID/hostname owner records.
> +- Use existing lock_file/context fields in place of 4.x descriptor
> +  state, paths and identity helpers; keep the existing public API.
> +- Override lifetime expiry through the secure takeover path and
> +  adapt the existing tests for secure marker reads and write rollback.
> +- Inject expiry-race failures through the atomic-exchange helpers
> +  in the existing regression instead of the former Path.rename path.
> +- Omit new marker/lease/strict-lock APIs and their version-specific
> +  tests and docs; retain focused SoftFileLock regressions.
> +
> +Co-authored-by: pre-commit-ci[bot] <66853113+pre-commit-ci[bot]@users.no=
reply.github.com>
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + src/filelock/_soft.py       | 362 +++++++++++++++++++++++++++++++++++++=
+------
> + src/filelock/_util.py       | 267 +++++++++++++++++++++++++++++++-
> + tests/test_lock_expiry.py   |   3 +-
> + tests/test_soft_security.py | 129 ++++++++++++++++
> + tests/test_soft_stale.py    |  13 +-
> + 5 files changed, 719 insertions(+), 55 deletions(-)
> + create mode 100644 tests/test_soft_security.py
> +
> +diff --git a/src/filelock/_soft.py b/src/filelock/_soft.py
> +index 3a535ea..852ac71 100644
> +--- a/src/filelock/_soft.py
> ++++ b/src/filelock/_soft.py
> +@@ -1,9 +1,12 @@
> + from __future__ import annotations
> +
> + import os
> ++import re
> ++import secrets
> + import socket
> + import stat
> + import sys
> ++import threading
> + import time
> + from contextlib import suppress
> + from errno import EACCES, EEXIST, EPERM, ESRCH
> +@@ -11,68 +14,240 @@ from pathlib import Path
> + from typing import Final
> +
> + from ._api import BaseFileLock
> +-from ._util import ensure_directory_exists, raise_on_not_writable_file
> +-
> +-#: Contenders act on the record in the marker, so no other account may =
write it, whatever the mode or umask.
> +-_OTHERS_WRITE: Final[int] =3D stat.S_IWGRP | stat.S_IWOTH
> ++from ._util import (
> ++    break_lock_file,
> ++    ensure_directory_exists,
> ++    exchange_names,
> ++    exchange_supported,
> ++    pin_inode,
> ++    raise_on_not_writable_file,
> ++    remove_own_file,
> ++    write_all,
> ++)
> +
> + _WIN_SYNCHRONIZE =3D 0x100000
> + _WIN_ERROR_INVALID_PARAMETER =3D 87
> ++_MAX_LOCK_FILE_SIZE: Final[int] =3D 1024
> ++#: Contenders act on the record in the marker, so no other account may =
write it, whatever the mode or umask.
> ++_OTHERS_WRITE: Final[int] =3D stat.S_IWGRP | stat.S_IWOTH
> ++_CLAIMS_IN_PROGRESS: Final[set[str]] =3D set()
> ++_CLAIMS_LOCK: Final[threading.Lock] =3D threading.Lock()
> ++_RELEASED_RECORD: Final[str] =3D "filelock/released\n"
> +
> +
> + class SoftFileLock(BaseFileLock):
> +     """
> +     Portable file lock based on file existence.
> +
> +-    Unlike :class:`UnixFileLock <filelock.UnixFileLock>` and :class:`Wi=
ndowsFileLock <filelock.WindowsFileLock>`, this
> +-    lock does not use OS-level locking primitives. Instead, it creates =
the lock file with ``O_CREAT | O_EXCL`` and
> +-    treats its existence as the lock indicator. This makes it work on a=
ny filesystem but leaves stale lock files behind
> +-    if the process crashes without releasing the lock.
> +-
> +-    To mitigate stale locks, the lock file contains the PID and hostnam=
e of the holding process. On contention, if the
> +-    holder is on the same host and its PID no longer exists, the stale =
lock is broken automatically.
> ++    The two-line PID/hostname record remains compatible with filelock 3=
.25.
> ++    A stale marker is pinned and exchanged atomically so reclaiming it =
cannot
> ++    remove a successor's live lock. Filesystems without an atomic excha=
nge
> ++    keep the marker rather than leave the lock path temporarily empty.
> +
> +     """
> +
> +     def _acquire(self) -> None:
> +         raise_on_not_writable_file(self.lock_file)
> +         ensure_directory_exists(self.lock_file)
> +-        flags =3D (
> +-            os.O_WRONLY  # open for writing only
> +-            | os.O_CREAT
> +-            | os.O_EXCL  # together with above raise EEXIST if the file=
 specified by filename exists
> +-            | os.O_TRUNC  # truncate the file to zero byte
> +-        )
> ++        flags =3D os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_TRUNC
> +         if (o_nofollow :=3D getattr(os, "O_NOFOLLOW", None)) is not Non=
e:
> +             flags |=3D o_nofollow
> +         try:
> +-            file_handler =3D os.open(self.lock_file, flags, self._open_=
mode() & ~_OTHERS_WRITE)
> ++            fd =3D os.open(self.lock_file, flags, self._open_mode() & ~=
_OTHERS_WRITE)
> +         except OSError as exception:
> +-            if not (
> +-                exception.errno =3D=3D EEXIST or (exception.errno =3D=
=3D EACCES and sys.platform =3D=3D "win32")
> +-            ):  # pragma: win32 no cover
> ++            if not (exception.errno =3D=3D EEXIST or (exception.errno =
=3D=3D EACCES and sys.platform =3D=3D "win32")):
> +                 raise
> +-            if exception.errno =3D=3D EEXIST and sys.platform !=3D "win=
32":  # pragma: win32 no cover
> ++            if exception.errno =3D=3D EEXIST and sys.platform !=3D "win=
32":
> +                 self._try_break_stale_lock()
> +         else:
> +-            self._write_lock_info(file_handler)
> +-            self._context.lock_file_fd =3D file_handler
> ++            # Publish held state only once the record is on disk. On fa=
ilure,
> ++            # close the descriptor and remove only the marker it create=
d.
> ++            try:
> ++                self._write_lock_info(fd)
> ++            except BaseException:
> ++                try:
> ++                    with suppress(OSError):
> ++                        remove_own_file(self.lock_file, fd)
> ++                finally:
> ++                    os.close(fd)
> ++                raise
> ++            self._context.lock_file_fd =3D fd
> +
> +     def _try_break_stale_lock(self) -> None:
> +-        with suppress(OSError, ValueError):
> +-            content =3D Path(self.lock_file).read_text(encoding=3D"utf-=
8")
> +-            lines =3D content.strip().splitlines()
> +-            if len(lines) !=3D 2:  # noqa: PLR2004
> ++        with suppress(OSError, ValueError), pin_inode(self.lock_file) a=
s pinned:
> ++            content, marker =3D _read_lock_file(self.lock_file)
> ++            if pinned not in {None, marker.st_ino}:
> +                 return
> +-            pid_str, hostname =3D lines
> +-            if hostname !=3D socket.gethostname():
> ++            if content =3D=3D _RELEASED_RECORD:
> ++                self._take_over(marker, None)
> +                 return
> +-            pid =3D int(pid_str)
> +-            if self._is_process_alive(pid):
> ++            holder =3D _parse_lock_holder(content)
> ++            if holder is None:
> ++                # 3.25 does not age out malformed or half-written marke=
rs.
> +                 return
> +-            break_path =3D f"{self.lock_file}.break.{os.getpid()}"
> +-            Path(self.lock_file).rename(break_path)
> +-            Path(break_path).unlink()
> ++            pid, hostname =3D holder
> ++            if hostname =3D=3D socket.gethostname() and not self._is_pr=
ocess_alive(pid):
> ++                self._take_over(marker, pid)
> ++
> ++    def _try_break_expired_lock(self) -> None:
> ++        if (lifetime :=3D self._context.lifetime) is None:
> ++            return
> ++        with suppress(OSError), pin_inode(self.lock_file) as pinned:
> ++            content, marker =3D _read_lock_file(self.lock_file)
> ++            if pinned not in {None, marker.st_ino} or time.time() - mar=
ker.st_mtime < lifetime:
> ++                return
> ++            holder =3D _parse_lock_holder(content)
> ++            self._take_over(marker, None if holder is None else holder[=
0])
> ++
> ++    def _take_over(self, marker: os.stat_result, breaker_pid: int | Non=
e) -> None:
> ++        # Swap the judged marker for a complete marker of ours in one e=
xchange, so the lock path never stands empty.
> ++        # Once the file swapped out proves to be the one judged, this l=
ock holds the path; the caller's pin keeps that
> ++        # file's inode number from naming anything else. Only a peer's =
exchange can move our marker after that, and
> ++        # the peer puts it back because what it took is not the file it=
 judged. Every failure before the handoff takes
> ++        # our marker off the path and puts back what the exchange took.=
 Without an exchange, the portable break decides.
> ++        if exchange_supported():  # pragma: win32 no cover
> ++            self._take_over_by_exchange(marker, breaker_pid)
> ++        else:
> ++            break_lock_file(self.lock_file, marker.st_mtime, marker.st_=
ino)
> ++
> ++
> ++    def _take_over_by_exchange(self, marker: os.stat_result, breaker_pi=
d: int | None) -> None:  # pragma: win32 no cover
> ++        if (current :=3D os.lstat(self.lock_file)).st_mtime !=3D marker=
.st_mtime or current.st_ino !=3D marker.st_ino:
> ++            return
> ++        if breaker_pid is not None and self._restore_stranded_marker(br=
eaker_pid, marker):
> ++            return
> ++        aside: Final =3D f"{self.lock_file}.break.{os.getpid()}.{secret=
s.token_hex(16)}"
> ++        flags: Final =3D os.O_WRONLY | os.O_CREAT | os.O_EXCL | getattr=
(os, "O_NOFOLLOW", 0)
> ++        fd: Final =3D os.open(aside, flags, self._open_mode() & ~_OTHER=
S_WRITE)
> ++        exchanged =3D held =3D False
> ++        try:
> ++            self._write_lock_info(fd)
> ++            if not exchange_names(aside, self.lock_file):
> ++                return  # NFS, SMB and the like refuse it; renaming the=
 marker aside would empty the path
> ++            exchanged =3D True
> ++            if (taken :=3D os.lstat(aside)).st_mtime !=3D marker.st_mti=
me or taken.st_ino !=3D marker.st_ino:
> ++                return  # a peer recreated the marker, which the cleanu=
p below swaps back
> ++            Path(aside).unlink()
> ++            exchanged =3D False
> ++            self._context.lock_file_fd =3D fd
> ++            held =3D True
> ++        finally:
> ++            if not held:
> ++                self._abandon_take_over(fd, aside, put_back=3Dexchanged=
)
> ++
> ++
> ++    def _restore_stranded_marker(self, breaker_pid: int, marker: os.sta=
t_result) -> bool:  # pragma: win32 no cover
> ++        # A breaker killed between its exchange and the put-back leaves=
 its own marker at the path and the live
> ++        # holder's marker under its break name. A recoverer first renam=
es that record to a name of its own. Only one
> ++        # contender wins the rename, so two of them never exchange the =
same record and reverse each other. A record
> ++        # a dead recoverer holds is claimable again. A claim of this pr=
ocess that no thread is working on was
> ++        # abandoned by a failed put-back, and the next poll takes it up=
 again. Where the marker cannot be put back
> ++        # the lock counts as held, as it does wherever no exchange is p=
ossible.
> ++        if (candidates :=3D self._stranded_candidates(breaker_pid)) is =
None:
> ++            return True
> ++        return any(self._recover_claimed(path, breaker_pid, marker, ado=
pt=3Dabandoned) for path, abandoned in candidates)
> ++
> ++
> ++    def _stranded_candidates(self, breaker_pid: int) -> list[tuple[str,=
 bool]] | None:  # pragma: win32 no cover
> ++        directory, name =3D os.path.split(self.lock_file)
> ++        stranded: Final =3D re.compile(rf"{re.escape(name)}\.break\.{br=
eaker_pid}\.[0-9a-f]{{32}}")
> ++        claimed: Final =3D re.compile(rf"{re.escape(name)}\.restore\.(\=
d+)\.[0-9a-f]{{32}}")
> ++        candidates: list[tuple[str, bool]] =3D []
> ++        with os.scandir(directory or os.curdir) as entries:
> ++            for entry in entries:
> ++                if not entry.is_file(follow_symlinks=3DFalse):
> ++                    continue
> ++                path =3D str(Path(directory) / entry.name)
> ++                if stranded.fullmatch(entry.name):
> ++                    candidates.append((path, False))
> ++                elif found :=3D claimed.fullmatch(entry.name):
> ++                    ours =3D int(found[1]) =3D=3D os.getpid()
> ++                    if not (ours or not self._is_process_alive(int(foun=
d[1]))):
> ++                        return None
> ++                    candidates.append((path, ours))
> ++        return sorted(candidates)
> ++
> ++
> ++    def _recover_claimed(
> ++        self, path: str, breaker_pid: int, marker: os.stat_result, *, a=
dopt: bool
> ++    ) -> bool:  # pragma: win32 no cover
> ++        # One try/finally owns the registration from the first step to =
the last, so no interruption can leave it set.
> ++        # Registered before the rename publishes the name, so a thread =
that scans meanwhile sees a claim in progress.
> ++        own: Final =3D path if adopt else f"{self.lock_file}.restore.{o=
s.getpid()}.{secrets.token_hex(16)}"
> ++        if not _begin_claim(own):
> ++            return True
> ++        try:
> ++            if not adopt:
> ++                try:
> ++                    Path(path).rename(own)
> ++                except OSError:  # a peer that won the rename now holds=
 the record, so the lock counts as held
> ++                    return True
> ++            return self._restore_claimed(own, breaker_pid, marker)
> ++        finally:
> ++            _end_claim(own)
> ++
> ++
> ++    def _restore_claimed(self, own: str, breaker_pid: int, marker: os.s=
tat_result) -> bool:  # pragma: win32 no cover
> ++        try:
> ++            content, _ =3D _read_lock_file(own)
> ++        except OSError:
> ++            self._return_claim(own, breaker_pid)
> ++            return True
> ++        if not self._marker_is_live(content, breaker_pid):
> ++            with suppress(OSError):
> ++                Path(own).unlink()
> ++            return False
> ++        # The inode of the marker judged dead must still be at the path=
, or a peer has acted since.
> ++        with suppress(OSError):
> ++            current =3D os.lstat(self.lock_file)
> ++            if (current.st_ino, current.st_mtime) =3D=3D (marker.st_ino=
, marker.st_mtime) and exchange_names(
> ++                own, self.lock_file
> ++            ):
> ++                if os.lstat(own).st_ino =3D=3D marker.st_ino:
> ++                    Path(own).unlink()
> ++                    return True
> ++                # A peer replaced the path after the check, so the exch=
ange took its marker: swap it straight back.
> ++                exchange_names(own, self.lock_file)
> ++        self._return_claim(own, breaker_pid)
> ++        return True
> ++
> ++
> ++    def _return_claim(self, own: str, breaker_pid: int) -> None:  # pra=
gma: win32 no cover
> ++        # A refused rename leaves the claim under this process's PID, a=
nd the next poll retries it.
> ++        with suppress(OSError):
> ++            Path(own).rename(f"{self.lock_file}.break.{breaker_pid}.{se=
crets.token_hex(16)}")
> ++
> ++
> ++    def _abandon_take_over(self, fd: int, aside: str, *, put_back: bool=
) -> None:  # pragma: win32 no cover
> ++        self._context.lock_file_fd =3D None
> ++        try:
> ++            if put_back:
> ++                exchange_names(aside, self.lock_file)
> ++        finally:
> ++            try:
> ++                # Whichever name still holds our marker loses it: the d=
escriptor keeps its inode number ours.
> ++                own: Final =3D os.fstat(fd)
> ++                for name in (self.lock_file, aside):
> ++                    with suppress(FileNotFoundError):
> ++                        if os.path.samestat(os.lstat(name), own):
> ++                            Path(name).unlink()
> ++            finally:
> ++                os.close(fd)
> ++
> ++
> ++    @classmethod
> ++    def _marker_is_live(cls, content: str | None, breaker_pid: int) -> =
bool:
> ++        if content =3D=3D _RELEASED_RECORD:
> ++            return False
> ++        holder =3D _parse_lock_holder(content)
> ++        if holder is None:
> ++            # Empty, malformed and newer protocols remain held as in 3.=
25.
> ++            return True
> ++        pid, hostname =3D holder
> ++        if pid =3D=3D breaker_pid and hostname =3D=3D socket.gethostnam=
e():
> ++            return False
> ++        return hostname !=3D socket.gethostname() or cls._is_process_al=
ive(pid)
> ++
> +
> +     @staticmethod
> +     def _is_process_alive(pid: int) -> bool:
> +@@ -95,27 +270,58 @@ class SoftFileLock(BaseFileLock):
> +             raise
> +         return True
> +
> ++
> +     @staticmethod
> +     def _write_lock_info(fd: int) -> None:
> +-        with suppress(OSError):
> +-            os.write(fd, f"{os.getpid()}\n{socket.gethostname()}\n".enc=
ode())
> ++        write_all(fd, f"{os.getpid()}\n{socket.gethostname()}\n".encode=
())
> +
> +     def _release(self) -> None:
> +-        assert self._context.lock_file_fd is not None  # noqa: S101
> +-        os.close(self._context.lock_file_fd)
> +-        self._context.lock_file_fd =3D None
> ++        fd =3D self._context.lock_file_fd
> ++        assert fd is not None  # noqa: S101
> ++        identity: tuple[int, int] | None =3D None
> ++        with suppress(OSError):
> ++            identity =3D _file_identity(os.fstat(fd))
> +         if sys.platform =3D=3D "win32":
> +-            self._windows_unlink_with_retry()
> +-        else:
> +-            with suppress(OSError):
> ++            self._context.lock_file_fd =3D None
> ++            try:
> ++                os.close(fd)
> ++            finally:
> ++                if identity is not None:
> ++                    self._windows_unlink_with_retry(identity)
> ++            return
> ++        unlinked =3D self._unlink_open_marker(fd, identity)
> ++        self._context.lock_file_fd =3D None
> ++        try:
> ++            os.close(fd)
> ++        finally:
> ++            if not unlinked and identity is not None:
> ++                with suppress(OSError):
> ++                    if _file_identity(os.lstat(self.lock_file)) =3D=3D =
identity:
> ++                        Path(self.lock_file).unlink()
> ++
> ++    def _unlink_open_marker(self, fd: int, identity: tuple[int, int] | =
None) -> bool:
> ++        if identity is None:
> ++            return True
> ++        try:
> ++            if _file_identity(os.lstat(self.lock_file)) =3D=3D identity=
:
> +                 Path(self.lock_file).unlink()
> ++                return True
> ++            _leave_released_record(fd)
> ++        except FileNotFoundError:
> ++            return True
> ++        except OSError:
> ++            return False
> ++        return True
> ++
> +
> +-    def _windows_unlink_with_retry(self) -> None:
> ++    def _windows_unlink_with_retry(self, identity: tuple[int, int] | No=
ne =3D None) -> None:
> +         max_retries =3D 10
> +         retry_delay =3D 0.001
> +         for attempt in range(max_retries):
> +             # Windows doesn't immediately release file handles after cl=
ose, causing EACCES/EPERM on unlink
> +             try:
> ++                if identity is not None and _file_identity(os.lstat(sel=
f.lock_file)) !=3D identity:
> ++                    return
> +                 Path(self.lock_file).unlink()
> +             except OSError as exc:  # noqa: PERF203
> +                 if exc.errno not in {EACCES, EPERM}:
> +@@ -127,6 +333,68 @@ class SoftFileLock(BaseFileLock):
> +                 return
> +
> +
> +-__all__ =3D [
> +-    "SoftFileLock",
> +-]
> ++def _file_identity(st: os.stat_result) -> tuple[int, int]:
> ++    # (st_dev, st_ino) names the concrete inode behind a path, so a mar=
ker recreated at the same pathname after an
> ++    # expired lease reads as a different file. CPython populates both o=
n Windows from the volume serial and file index.
> ++    return st.st_dev, st.st_ino
> ++
> ++
> ++def _begin_claim(name: str | Path) -> bool:  # pragma: win32 no cover
> ++    # Keyed by the file name alone: its random token identifies the cla=
im, and the spelling of the directory varies.
> ++    with _CLAIMS_LOCK:
> ++        if (key :=3D Path(name).name) in _CLAIMS_IN_PROGRESS:
> ++            return False
> ++        _CLAIMS_IN_PROGRESS.add(key)
> ++        return True
> ++
> ++
> ++def _end_claim(name: str | Path) -> None:  # pragma: win32 no cover
> ++    with _CLAIMS_LOCK:
> ++        _CLAIMS_IN_PROGRESS.discard(Path(name).name)
> ++
> ++
> ++def _leave_released_record(fd: int) -> None:
> ++    # A peer's exchange holds our marker under its break name and will =
put it back. Overwriting the record lets
> ++    # contenders age it out instead of waiting on this live PID. The wr=
ite comes before the truncate so the file is
> ++    # never empty.
> ++    if sys.platform !=3D "win32":  # pragma: win32 no cover
> ++        os.pwrite(fd, released :=3D b"filelock/released\n", 0)
> ++        os.ftruncate(fd, len(released))
> ++
> ++
> ++def _read_lock_file(path: str) -> tuple[str | None, os.stat_result]:
> ++    # A legitimate lock file is always a regular file. Classify the pat=
h with lstat first, so any other node (symlink,
> ++    # FIFO, socket, device) is reported as a malformed lock the caller =
can evict, without an os.open that would follow
> ++    # a symlink, stall on a FIFO, or fail on a socket and leave acquisi=
tion wedged. The stat result still flows back
> ++    # for the identity-checked stale break. lstat, not stat, so a hosti=
le symlink is never followed onto its target.
> ++    st =3D os.lstat(path)
> ++    if not stat.S_ISREG(st.st_mode):  # pragma: needs fifo
> ++        return None, st
> ++    # Re-check on the opened handle: O_NOFOLLOW refuses a symlink swapp=
ed in after the lstat, O_NONBLOCK stops a FIFO
> ++    # swapped in from stalling the open, and the fstat catches any othe=
r non-regular replacement race before we read.
> ++    # The capped read stops a huge regular file (e.g. one filled from /=
dev/zero) from exhausting memory.
> ++    fd =3D os.open(path, os.O_RDONLY | getattr(os, "O_NOFOLLOW", 0) | g=
etattr(os, "O_NONBLOCK", 0))
> ++    try:
> ++        st =3D os.fstat(fd)
> ++        if not stat.S_ISREG(st.st_mode):  # pragma: no cover  # only a =
non-regular node swapped in after the lstat
> ++            return None, st
> ++        data =3D os.read(fd, _MAX_LOCK_FILE_SIZE + 1)
> ++    finally:
> ++        os.close(fd)
> ++    if len(data) <=3D _MAX_LOCK_FILE_SIZE:
> ++        with suppress(UnicodeDecodeError):
> ++            return data.decode("utf-8"), st
> ++    return None, st
> ++
> ++
> ++def _parse_lock_holder(content: str | None) -> tuple[int, str] | None:
> ++    if content is None or len(lines :=3D content.strip().splitlines()) =
!=3D 2:
> ++        return None
> ++    pid_text, hostname =3D lines
> ++    if not (pid_text.isascii() and pid_text.isdigit()):
> ++        return None
> ++    pid =3D int(pid_text)
> ++    return (pid, hostname) if 1 <=3D pid <=3D 2**31 - 1 else None
> ++
> ++
> ++__all__ =3D ["SoftFileLock"]
> +diff --git a/src/filelock/_util.py b/src/filelock/_util.py
> +index 6701523..98d4f6f 100644
> +--- a/src/filelock/_util.py
> ++++ b/src/filelock/_util.py
> +@@ -1,10 +1,20 @@
> + from __future__ import annotations
> +
> ++import errno
> + import os
> ++import platform
> ++import secrets
> + import stat
> + import sys
> +-from errno import EACCES, EISDIR
> ++from contextlib import contextmanager, suppress
> ++from errno import EACCES, EINVAL, EIO, EISDIR, ENOSYS, EXDEV
> ++from functools import cache
> + from pathlib import Path
> ++from typing import TYPE_CHECKING, Final, cast
> ++
> ++if TYPE_CHECKING:
> ++    import ctypes
> ++    from collections.abc import Callable, Generator
> +
> +
> + def raise_on_not_writable_file(filename: str) -> None:
> +@@ -47,7 +57,262 @@ def ensure_directory_exists(filename: Path | str) ->=
 None:
> +     Path(filename).parent.mkdir(parents=3DTrue, exist_ok=3DTrue)
> +
> +
> ++def write_all(fd: int, data: bytes) -> None:
> ++    """
> ++    Write the whole buffer to *fd*, looping over the short writes POSIX=
 lets ``os.write`` make.
> ++
> ++    A caller that stopped after one short write would leave a truncated=
 marker behind. A peer that reads between two
> ++    writes sees a prefix of the record; each caller has to tolerate tha=
t. Lock records need not survive a power loss, so
> ++    we skip ``fsync``.
> ++
> ++    :param fd: file descriptor open for writing.
> ++    :param data: bytes to write in full.
> ++
> ++    :raises OSError: if a write reports zero progress before the record=
 is complete.
> ++
> ++    """
> ++    remaining =3D memoryview(data)
> ++    while remaining:
> ++        if (written :=3D os.write(fd, remaining)) =3D=3D 0:
> ++            raise OSError(EIO, "os.write wrote 0 bytes before the recor=
d was complete")
> ++        remaining =3D remaining[written:]
> ++
> ++
> ++@contextmanager
> ++def pin_inode(lock_file: str) -> Generator[int | None, None, None]:
> ++    """
> ++    Keep the file at *lock_file* allocated for the length of the block =
and yield its inode number.
> ++
> ++    An inode is the kernel's identity for a file, independent of its na=
me, and its number names a file only while the
> ++    inode stays allocated. ext4 hands a freed number to the next file c=
reated. Once a stale marker is unlinked, the next
> ++    holder's marker can therefore carry the number a contender read a m=
oment ago. A caller that reads the marker inside
> ++    the block, gives up unless it read the yielded inode, and breaks th=
e marker before leaving can rely on the number.
> ++
> ++    :param lock_file: path to the lock file about to be read and perhap=
s broken.
> ++
> ++    :returns: the pinned inode number, or ``None`` where nothing can be=
 pinned. Windows cannot rename a file this
> ++        process holds open, so it needs no pin. Without ``O_PATH`` a sy=
mlink or a socket cannot be opened.
> ++
> ++    :raises FileNotFoundError: if the path is gone.
> ++
> ++    """
> ++    if sys.platform =3D=3D "win32":  # pragma: win32 cover
> ++        yield None
> ++    else:  # pragma: win32 no cover
> ++        # O_PATH pins any node, a symlink or socket included, without r=
ead permission and without the filesystem seeing
> ++        # an open; elsewhere a nonblocking read-only open pins what it =
can.
> ++        flags: Final =3D getattr(os, "O_PATH", os.O_RDONLY | getattr(os=
, "O_NONBLOCK", 0)) | getattr(os, "O_NOFOLLOW", 0)
> ++        try:
> ++            fd =3D os.open(lock_file, flags)
> ++        except FileNotFoundError:
> ++            raise
> ++        except OSError:
> ++            yield None
> ++            return
> ++        try:
> ++            yield os.fstat(fd).st_ino
> ++        finally:
> ++            os.close(fd)
> ++
> ++
> ++def remove_own_file(lock_file: str, fd: int) -> None:  # pragma: win32 =
no cover
> ++    """
> ++    Remove *lock_file* while it still names the file open as *fd*; the =
caller closes the descriptor afterwards.
> ++
> ++    Where the platform has an atomic exchange, a stale break takes the =
file through it, so a peer's marker found at the
> ++    path goes back. Otherwise the path is unlinked by name if it still =
names this file. The open descriptor keeps the
> ++    inode allocated, so a matching number cannot belong to a successor'=
s marker.
> ++
> ++    :raises OSError: if the descriptor cannot be read or the unlink fai=
ls.
> ++
> ++    """
> ++    own: Final =3D os.fstat(fd)
> ++    with suppress(FileNotFoundError):
> ++        break_lock_file(lock_file, own.st_mtime, own.st_ino)
> ++        if os.path.samestat(os.lstat(lock_file), own):
> ++            Path(lock_file).unlink()
> ++
> ++
> ++def break_lock_file(lock_file: str, mtime_before: float, ino_before: in=
t) -> None:
> ++    """
> ++    Remove the lock file a caller found stale with modification time *m=
time_before* and inode *ino_before*.
> ++
> ++    The caller keeps the judged file open until we return, through :fun=
c:`pin_inode` or its own descriptor, so no
> ++    other file can carry *ino_before* meanwhile. Right before breaking =
we ``lstat`` the lock again and leave it alone
> ++    if a peer recreated it since the caller judged it stale, as Mercuri=
al re-reads a lock under its break lock.
> ++
> ++    On Linux (``renameat2``) and macOS (``renamex_np``) the platform ca=
n exchange two names in one step. There we swap
> ++    the marker with a placeholder of our own, so the lock path never st=
ands empty, and a contender that polls meanwhile
> ++    finds a file it cannot parse and waits. If the file we took is not =
the one judged stale, a peer recreated the lock,
> ++    and a second exchange puts it back. Otherwise we remove it and then=
 our placeholder. Of several processes racing to
> ++    break the same lock, only one takes the stale file.
> ++
> ++    Windows cannot exchange names, but it refuses to rename a marker it=
s live holder keeps open. There we rename the
> ++    marker aside and, if it was recreated after all, link it back. ``li=
nk`` never replaces a name, so a marker a third
> ++    process created meanwhile keeps the path. Elsewhere without an exch=
ange (NFS, SMB and other filesystems that refuse
> ++    it, platforms without the call) a rename would leave the path empty=
 beside a possibly live holder. We then do not
> ++    move the marker, and the caller waits for ``timeout`` or ``break_lo=
ck()``.
> ++
> ++    We compare inodes as well as modification times, because NFS and FA=
T store coarse modification times. The times are
> ++    compared for equality, since a file's owner can set any time. We ``=
lstat`` so a symlink a peer swaps in is never
> ++    followed. The break name carries a random token so no other process=
 can guess it.
> ++
> ++    :param lock_file: path to the lock file to break.
> ++    :param mtime_before: modification time the caller saw when it judge=
d the lock stale.
> ++    :param ino_before: inode number the caller saw when it judged the l=
ock stale.
> ++
> ++    :raises OSError: if taking the marker fails, for example because th=
e file vanished, another user owns it in a
> ++        sticky directory, or on Windows its holder keeps it open.
> ++
> ++    """
> ++    if (current :=3D os.lstat(lock_file)).st_mtime !=3D mtime_before or=
 current.st_ino !=3D ino_before:
> ++        return
> ++    break_path: Final[str] =3D f"{lock_file}.break.{os.getpid()}.{secre=
ts.token_hex(16)}"
> ++    if exchange_supported():  # pragma: win32 no cover
> ++        _swap_out(lock_file, break_path, mtime_before, ino_before)
> ++    elif _MOVES_WITHOUT_EXCHANGE:  # pragma: win32 cover
> ++        _break_by_rename(lock_file, break_path, mtime_before, ino_befor=
e)
> ++
> ++
> ++def _swap_out(lock_file: str, break_path: str, mtime_before: float, ino=
_before: int) -> None:  # pragma: win32 no cover
> ++    # An atomic exchange with a placeholder takes the marker without th=
e lock path ever being empty. No contender can
> ++    # then create a marker while this one is judged, and a live marker =
goes back the same way.
> ++    fd: Final =3D os.open(break_path, os.O_WRONLY | os.O_CREAT | os.O_E=
XCL | getattr(os, "O_NOFOLLOW", 0), 0o600)
> ++    try:
> ++        try:
> ++            # Not a record any lock writes, so a contender that reads i=
t waits, and one left by a crash ages out. The
> ++            # PID tells the contender that evicts it whose break names =
to search for a marker this process left.
> ++            write_all(fd, f"filelock/break\n{os.getpid()}\n".encode())
> ++            exchanged =3D exchange_names(break_path, lock_file)
> ++        except OSError:
> ++            exchanged =3D False
> ++        if not exchanged:
> ++            Path(break_path).unlink()
> ++            return
> ++        if (grabbed :=3D os.lstat(break_path)).st_mtime =3D=3D mtime_be=
fore and grabbed.st_ino =3D=3D ino_before:
> ++            Path(break_path).unlink()
> ++            # Our descriptor keeps the placeholder's inode allocated, s=
o a matching number at the path is still ours.
> ++            if os.path.samestat(os.lstat(lock_file), os.fstat(fd)):
> ++                Path(lock_file).unlink()
> ++        else:
> ++            exchange_names(break_path, lock_file)
> ++            Path(break_path).unlink()
> ++    finally:
> ++        os.close(fd)
> ++
> ++
> ++def _break_by_rename(
> ++    lock_file: str, break_path: str, mtime_before: float, ino_before: i=
nt
> ++) -> None:  # pragma: win32 cover
> ++    # Renaming the marker aside empties the path until a recreated live=
 marker is put back. link never replaces a name,
> ++    # so a marker a third process created meanwhile keeps the path, and=
 the live one waits under the break name.
> ++    # Without os.link, or where the filesystem refuses hard links, the =
live one waits there too.
> ++    Path(lock_file).rename(break_path)
> ++    if (st_after :=3D os.lstat(break_path)).st_mtime =3D=3D mtime_befor=
e and st_after.st_ino =3D=3D ino_before:
> ++        Path(break_path).unlink()
> ++    elif stat.S_ISREG(st_after.st_mode) and hasattr(os, "link"):  # pra=
gma: needs hard-link
> ++        with suppress(OSError):
> ++            os.link(break_path, lock_file, follow_symlinks=3DFalse)
> ++            Path(break_path).unlink()
> ++
> ++
> ++def exchange_supported() -> bool:
> ++    """Whether this platform has a call that swaps two names in one ste=
p; a filesystem may still refuse it."""
> ++    return _rename_call() is not None
> ++
> ++
> ++def exchange_names(source: str, target: str) -> bool:  # pragma: win32 =
no cover
> ++    """
> ++    Swap the names *source* and *target* in one step, so neither ever s=
tands empty, where :func:`exchange_supported`.
> ++
> ++    :returns: ``False`` where the filesystem cannot, so the caller fall=
s back
> ++
> ++    :raises OSError: for any other failure, such as a missing name or a=
 denied rename
> ++
> ++    """
> ++    renamer, exchange_flag =3D cast("tuple[Callable[[bytes, bytes, int]=
, int], int]", _rename_call())
> ++    if not (error :=3D renamer(os.fsencode(source), os.fsencode(target)=
, exchange_flag)):
> ++        return True
> ++    # EXDEV: overlayfs and some FUSE filesystems refuse an exchange bet=
ween layers.
> ++    if error in {EINVAL, ENOSYS, EXDEV, getattr(errno, "ENOTSUP", EINVA=
L), getattr(errno, "EOPNOTSUPP", EINVAL)}:
> ++        return False
> ++    raise OSError(error, os.strerror(error), source, None, target)
> ++
> ++
> ++@cache
> ++def _rename_call() -> tuple[Callable[[bytes, bytes, int], int], int] | =
None:
> ++    # The call returns 0 or the errno. Looked up on first use, since mo=
st processes never break a lock and ctypes is
> ++    # slow to import. None where ctypes is missing (GraalPy) or the pla=
tform has no exchange.
> ++    try:
> ++        import ctypes  # ruff:ignore[import-outside-top-level]  # only =
a stale break needs it
> ++    except ImportError:  # pragma: no cover  # GraalPy ships without ct=
ypes
> ++        return None
> ++    if sys.platform in {"linux", "android"}:  # pragma: linux cover
> ++        if (renameat2 :=3D _renameat2(ctypes.CDLL(None, use_errno=3DTru=
e))) is None:
> ++            return None  # pragma: no cover  # an architecture the CI m=
atrix does not run
> ++        return renameat2, 2  # RENAME_EXCHANGE in linux/fs.h
> ++    if sys.platform =3D=3D "darwin":  # pragma: darwin cover
> ++        renamex_np: Final =3D ctypes.CDLL(None, use_errno=3DTrue).renam=
ex_np
> ++        renamex_np.argtypes =3D [ctypes.c_char_p, ctypes.c_char_p, ctyp=
es.c_uint]
> ++        renamex_np.restype =3D ctypes.c_int
> ++
> ++        def call_renamex_np(source: bytes, target: bytes, flags: int) -=
> int:
> ++            return 0 if renamex_np(source, target, flags) =3D=3D 0 else=
 ctypes.get_errno()
> ++
> ++        return call_renamex_np, 0x2  # RENAME_SWAP in sys/stdio.h
> ++    return None  # pragma: linux no cover  # pragma: android no cover  =
# pragma: darwin no cover
> ++
> ++
> ++def _renameat2(libc: ctypes.CDLL) -> Callable[[bytes, bytes, int], int]=
 | None:  # pragma: linux cover
> ++    # Reached through syscall(2) rather than the C library's wrapper. g=
libc 2.28, musl 1.2.2 and bionic API 30 added
> ++    # the wrapper, and Termux ships an older bionic; the kernel has had=
 the call since 3.15. The number is the
> ++    # architecture's own, so an architecture outside the table gets no =
exchange rather than another call.
> ++    import ctypes  # ruff:ignore[import-outside-top-level]  # only a st=
ale break needs it
> ++
> ++    numbers: Final =3D {
> ++        "x86_64": 316,
> ++        "i386": 353,
> ++        "i686": 353,
> ++        "armv7l": 382,
> ++        "armv8l": 382,
> ++        "aarch64": 276,
> ++        "riscv64": 276,
> ++        "loongarch64": 276,
> ++        "ppc64le": 357,
> ++        "s390x": 347,
> ++    }
> ++    if (number :=3D numbers.get(platform.machine())) is None:
> ++        return None  # pragma: no cover  # an architecture the CI matri=
x does not run
> ++    syscall: Final =3D libc.syscall
> ++    syscall.restype =3D ctypes.c_long
> ++    at_fdcwd: Final =3D -100
> ++
> ++    def call_renameat2(source: bytes, target: bytes, flags: int) -> int=
:
> ++        arguments: Final =3D (
> ++            ctypes.c_long(number),
> ++            ctypes.c_int(at_fdcwd),
> ++            ctypes.c_char_p(source),
> ++            ctypes.c_int(at_fdcwd),
> ++            ctypes.c_char_p(target),
> ++            ctypes.c_uint(flags),
> ++        )
> ++        return 0 if syscall(*arguments) =3D=3D 0 else ctypes.get_errno(=
)
> ++
> ++    return call_renameat2
> ++
> ++
> ++# Windows refuses to rename a marker its live holder keeps open, so ren=
aming aside only moves a marker nobody holds.
> ++# Elsewhere without an exchange a contender could take the emptied path=
 beside a live holder, so the marker stays and
> ++# the lock counts as held.
> ++_MOVES_WITHOUT_EXCHANGE: Final[bool] =3D sys.platform =3D=3D "win32"
> ++
> + __all__ =3D [
> ++    "break_lock_file",
> ++    "exchange_names",
> ++    "exchange_supported",
> ++    "pin_inode",
> ++    "remove_own_file",
> ++    "write_all",
> +     "ensure_directory_exists",
> +     "raise_on_not_writable_file",
> + ]
> +diff --git a/tests/test_lock_expiry.py b/tests/test_lock_expiry.py
> +index c4481ca..14042a7 100644
> +--- a/tests/test_lock_expiry.py
> ++++ b/tests/test_lock_expiry.py
> +@@ -49,7 +49,8 @@ def test_expired_lock_race_rename_fails(tmp_path: Path=
, mocker: MockerFixture) -
> +     lock_path.touch()
> +     os.utime(lock_path, (0, 0))
> +
> +-    mocker.patch("filelock._api.pathlib.Path.rename", side_effect=3DFil=
eNotFoundError)
> ++    mocker.patch("filelock._soft.exchange_supported", return_value=3DTr=
ue)
> ++    mocker.patch("filelock._soft.exchange_names", side_effect=3DFileNot=
FoundError)
> +
> +     lock =3D SoftFileLock(lock_path, lifetime=3D0.1, timeout=3D0.5)
> +     with pytest.raises(TimeoutError):
> +diff --git a/tests/test_soft_security.py b/tests/test_soft_security.py
> +new file mode 100644
> +index 0000000..2a49e1f
> +--- /dev/null
> ++++ b/tests/test_soft_security.py
> +@@ -0,0 +1,129 @@
> ++from __future__ import annotations
> ++
> ++import os
> ++import socket
> ++import sys
> ++import time
> ++from pathlib import Path
> ++from typing import TYPE_CHECKING, Final
> ++
> ++import pytest
> ++
> ++from filelock import SoftFileLock, Timeout
> ++from filelock._util import exchange_names, exchange_supported
> ++
> ++if TYPE_CHECKING:
> ++    from collections.abc import Callable
> ++    from pytest_mock import MockerFixture
> ++
> ++pytestmark =3D pytest.mark.skipif(sys.platform =3D=3D "win32" or not ex=
change_supported(), reason=3D"needs atomic exchange")
> ++_DEAD_PID =3D 2**22 + 1
> ++_HOST =3D socket.gethostname()
> ++
> ++@pytest.fixture
> ++def lock_path(tmp_path: Path) -> Path:
> ++    return tmp_path / "test.lock"
> ++
> ++@pytest.fixture
> ++def lock_type() -> type[SoftFileLock]:
> ++    return SoftFileLock
> ++
> ++@pytest.fixture
> ++def record() -> str:
> ++    return _holder(_DEAD_PID)
> ++
> ++@pytest.fixture
> ++def on_break_recheck(mocker: MockerFixture) -> Callable[[Path, Callable=
[[], None]], None]:
> ++    """Schedule an action for right after the stale break re-reads the =
lock file and before it takes the marker."""
> ++
> ++    def schedule(lock: Path, action: Callable[[], None]) -> None:
> ++        alive: Final =3D SoftFileLock._is_process_alive
> ++        lstat: Final =3D os.lstat
> ++        state: list[str] =3D []
> ++
> ++        def judged(pid: int) -> bool:
> ++            # The owner check comes right before the break, whose first=
 look at the path is the recheck.
> ++            state.append("judged")
> ++            return alive(pid)
> ++
> ++        def lstat_then_act(path: str | os.PathLike[str], *, dir_fd: int=
 | None =3D None) -> os.stat_result:
> ++            found: Final =3D lstat(path, dir_fd=3Ddir_fd)
> ++            if state =3D=3D ["judged"] and os.fspath(path) =3D=3D os.fs=
path(lock):
> ++                state.append("acted")
> ++                action()
> ++            return found
> ++
> ++        mocker.patch.object(SoftFileLock, "_is_process_alive", side_eff=
ect=3Djudged)
> ++        mocker.patch.object(os, "lstat", new=3Dlstat_then_act)
> ++
> ++    return schedule
> ++
> ++
> ++def _holder(pid: int, *, host: str =3D _HOST, start: int | None =3D Non=
e) -> str:
> ++    return "\n".join([str(pid), host, *([] if start is None else [str(s=
tart)])]) + "\n"
> ++
> ++
> ++def test_stale_break_racing_a_successor_admits_no_third_holder(
> ++    lock_path: Path, mocker: MockerFixture, on_break_recheck: Callable[=
[Path, Callable[[], None]], None]
> ++) -> None:
> ++    lock_path.write_text(_holder(_DEAD_PID), encoding=3D"utf-8")
> ++    successor: Final[SoftFileLock] =3D SoftFileLock(lock_path, timeout=
=3D0)
> ++
> ++    def successor_breaks_and_acquires_first() -> None:
> ++        lock_path.unlink()
> ++        successor.acquire()
> ++
> ++    on_break_recheck(lock_path, successor_breaks_and_acquires_first)
> ++    _assert_times_out(lock_path)
> ++    mocker.stopall()
> ++
> ++    _assert_times_out(lock_path)
> ++    successor.release()
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_keeps_the_lock_when_a_peer_swaps_its_marker_aside(=
  # pragma: win32 no cover
> ++    lock_path: Path, mocker: MockerFixture
> ++) -> None:
> ++    lock_path.write_text(_holder(_DEAD_PID), encoding=3D"utf-8")
> ++    (peer :=3D lock_path.with_name("peer")).write_text(_holder(os.getpi=
d()), encoding=3D"utf-8")
> ++    unlink: Final =3D Path.unlink
> ++
> ++    def peer_exchanges_then_unlink(path: Path, *, missing_ok: bool =3D =
False) -> None:
> ++        exchange_names(str(lock_path), str(peer))
> ++        unlink(path, missing_ok=3Dmissing_ok)
> ++
> ++    mocker.patch.object(Path, "unlink", new=3Dpeer_exchanges_then_unlin=
k)
> ++    lock: Final =3D SoftFileLock(lock_path)
> ++    lock.acquire(blocking=3DFalse)
> ++    mocker.stopall()
> ++    exchange_names(str(lock_path), str(peer))
> ++
> ++    assert (lock.is_locked, lock_path.read_text(encoding=3D"utf-8")) =
=3D=3D (True, _holder(os.getpid()))
> ++    lock.release()
> ++    assert list(lock_path.parent.glob("test.lock*")) =3D=3D []
> ++
> ++
> ++def _break_name(lock: Path, pid: int =3D _DEAD_PID) -> Path:  # pragma:=
 win32 no cover
> ++    return lock.with_name(f"test.lock.break.{pid}.{'0' * 32}")
> ++
> ++
> ++def _live(record: str) -> str:  # pragma: win32 no cover
> ++    return record.replace(str(_DEAD_PID), str(os.getpid()))
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_restores_a_live_marker_a_dead_breaker_left_under_i=
ts_break_name(  # pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    _break_name(lock).write_text(_live(record), encoding=3D"utf-8")
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert (lock.read_text(encoding=3D"utf-8"), list(tmp_path.glob("tes=
t.lock.break.*"))) =3D=3D (_live(record), [])
> ++
> ++
> ++def _assert_times_out(lock_path: Path, *, timeout: float =3D 0.1) -> No=
ne:
> ++    with pytest.raises(TimeoutError):
> ++        SoftFileLock(lock_path, timeout=3Dtimeout).acquire()
> +diff --git a/tests/test_soft_stale.py b/tests/test_soft_stale.py
> +index ab1ef4f..fcd76e4 100644
> +--- a/tests/test_soft_stale.py
> ++++ b/tests/test_soft_stale.py
> +@@ -100,7 +100,7 @@ def test_stale_lock_rename_race(tmp_path: Path, mock=
er: MockerFixture) -> None:
> +     lock_path.write_text(f"{dead_pid}\n{socket.gethostname()}\n", encod=
ing=3D"utf-8")
> +
> +     mocker.patch("filelock._soft.os.kill", side_effect=3DOSError(ESRCH,=
 "No such process"))
> +-    mocker.patch.object(Path, "rename", side_effect=3DFileNotFoundError=
("already gone"))
> ++    mocker.patch("filelock._soft.exchange_names", side_effect=3DFileNot=
FoundError("already gone"))
> +
> +     lock =3D SoftFileLock(lock_path, timeout=3D0.1)
> +     with pytest.raises(TimeoutError):
> +@@ -124,7 +124,7 @@ def test_stale_detection_errors_suppressed(tmp_path:=
 Path, mocker: MockerFixture
> +     lock_path =3D tmp_path / "test.lock"
> +     lock_path.write_text(f"{os.getpid()}\n{socket.gethostname()}\n", en=
coding=3D"utf-8")
> +
> +-    mock_read: MagicMock =3D mocker.patch.object(Path, "read_text", sid=
e_effect=3DOSError("read failed"))
> ++    mock_read: MagicMock =3D mocker.patch("filelock._soft._read_lock_fi=
le", side_effect=3DOSError("read failed"))
> +
> +     lock =3D SoftFileLock(lock_path, timeout=3D0.1)
> +     with pytest.raises(TimeoutError):
> +@@ -132,11 +132,12 @@ def test_stale_detection_errors_suppressed(tmp_pat=
h: Path, mocker: MockerFixture
> +     mock_read.assert_called()
> +
> +
> +-def test_write_lock_info_errors_suppressed(tmp_path: Path, mocker: Mock=
erFixture) -> None:
> ++def test_write_lock_info_errors_roll_back(tmp_path: Path, mocker: Mocke=
rFixture) -> None:
> +     lock_path =3D tmp_path / "test.lock"
> +     mocker.patch("filelock._soft.os.write", side_effect=3DOSError("writ=
e failed"))
> +
> +     lock =3D SoftFileLock(lock_path)
> +-    with lock:
> +-        assert lock.is_locked
> +-        assert not lock_path.read_text(encoding=3D"utf-8")
> ++    with pytest.raises(OSError, match=3D"write failed"):
> ++        lock.acquire()
> ++    assert not lock.is_locked
> ++    assert not lock_path.exists()
> diff --git a/meta-python/recipes-devtools/python/python3-filelock/CVE-202=
6-112935_p2.patch b/meta-python/recipes-devtools/python/python3-filelock/CV=
E-2026-112935_p2.patch
> new file mode 100644
> index 0000000000..6b9c14ebdc
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-11293=
5_p2.patch
> @@ -0,0 +1,90 @@
> +From 5bfde2890ff907a5318c1b7f815fcd52a887f127 Mon Sep 17 00:00:00 2001
> +From: Javid Khan <dxbjavid@gmail.com>
> +Date: Wed, 28 Oct 2026 11:55:11 +0530
> +Subject: [PATCH] =3D?UTF-8?q?=3DF0=3D9F=3D90=3D9B=3D20fix(soft):=3D20ign=
ore=3D20a=3D20restor?=3D
> + =3D?UTF-8?q?e=3D20claim=3D20with=3D20an=3D20invalid=3D20pid=3D20(#871)?=
=3D
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +CVE: CVE-2026-112935
> +Upstream-Status: Backport [https://github.com/tox-dev/filelock/commit/5b=
fde2890ff907a5318c1b7f815fcd52a887f127]
> +
> +Backport Changes:
> +- Apply recovery-claim PID validation to the older SoftFileLock and
> +  its existing PID liveness probe.
> +- Restrict the upstream regression to SoftFileLock and the existing
> +  two-line owner record.
> +- Omit the standalone changelog fragment, which is absent from the
> +  3.25.2 source archive.
> +
> +Co-authored-by: Bern=C3=A1t G=C3=A1bor <gaborjbernat@gmail.com>
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + src/filelock/_soft.py       | 10 ++++++----
> + tests/test_soft_security.py | 27 +++++++++++++++++++++++++++
> + 2 files changed, 33 insertions(+), 4 deletions(-)
> +
> +diff --git a/src/filelock/_soft.py b/src/filelock/_soft.py
> +index 852ac71..1681b79 100644
> +--- a/src/filelock/_soft.py
> ++++ b/src/filelock/_soft.py
> +@@ -151,7 +151,8 @@ class SoftFileLock(BaseFileLock):
> +     def _stranded_candidates(self, breaker_pid: int) -> list[tuple[str,=
 bool]] | None:  # pragma: win32 no cover
> +         directory, name =3D os.path.split(self.lock_file)
> +         stranded: Final =3D re.compile(rf"{re.escape(name)}\.break\.{br=
eaker_pid}\.[0-9a-f]{{32}}")
> +-        claimed: Final =3D re.compile(rf"{re.escape(name)}\.restore\.(\=
d+)\.[0-9a-f]{{32}}")
> ++        # [0-9], not \d: a str pattern's \d takes any Unicode digit, an=
d int() reads fullwidth ones as another number.
> ++        claimed: Final =3D re.compile(rf"{re.escape(name)}\.restore\.([=
0-9]+)\.[0-9a-f]{{32}}")
> +         candidates: list[tuple[str, bool]] =3D []
> +         with os.scandir(directory or os.curdir) as entries:
> +             for entry in entries:
> +@@ -160,9 +161,10 @@ class SoftFileLock(BaseFileLock):
> +                 path =3D str(Path(directory) / entry.name)
> +                 if stranded.fullmatch(entry.name):
> +                     candidates.append((path, False))
> +-                elif found :=3D claimed.fullmatch(entry.name):
> +-                    ours =3D int(found[1]) =3D=3D os.getpid()
> +-                    if not (ours or not self._is_process_alive(int(foun=
d[1]))):
> ++                elif (found :=3D claimed.fullmatch(entry.name)) and 1 <=
=3D (recoverer :=3D int(found[1])) <=3D 2**31 - 1:
> ++                    # No filelock writes a claim outside the pid range;=
 os.kill would raise OverflowError on one.
> ++                    ours =3D recoverer =3D=3D os.getpid()
> ++                    if not (ours or not self._is_process_alive(recovere=
r)):
> +                         return None
> +                     candidates.append((path, ours))
> +         return sorted(candidates)
> +diff --git a/tests/test_soft_security.py b/tests/test_soft_security.py
> +index 2a49e1f..3da9bd1 100644
> +--- a/tests/test_soft_security.py
> ++++ b/tests/test_soft_security.py
> +@@ -127,3 +127,30 @@ def test_stale_break_restores_a_live_marker_a_dead_=
breaker_left_under_its_break_
> + def _assert_times_out(lock_path: Path, *, timeout: float =3D 0.1) -> No=
ne:
> +     with pytest.raises(TimeoutError):
> +         SoftFileLock(lock_path, timeout=3Dtimeout).acquire()
> ++
> ++
> ++def _restore_name(lock: Path, pid: int | str) -> Path:  # pragma: win32=
 no cover
> ++    return lock.with_name(f"test.lock.restore.{pid}.{'0' * 32}")
> ++
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++@pytest.mark.parametrize(
> ++    "recoverer",
> ++    [
> ++        pytest.param(str(2**64), id=3D"oversized"),
> ++        pytest.param("0", id=3D"zero"),
> ++        # This process's pid in fullwidth digits, which int() reads bac=
k as the same number.
> ++        pytest.param("".join(chr(0xFF10 + int(digit)) for digit in str(=
os.getpid())), id=3D"wide"),
> ++    ],
> ++)
> ++def test_stale_break_ignores_a_claim_naming_no_valid_pid(  # pragma: wi=
n32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, recover=
er: str
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    foreign: Final =3D record.replace(_HOST, "elsewhere")
> ++    (planted :=3D _restore_name(lock, recoverer)).write_text(foreign, e=
ncoding=3D"utf-8")
> ++    with lock_type(lock) as held:
> ++        assert held.is_locked
> ++
> ++    assert planted.read_text(encoding=3D"utf-8") =3D=3D foreign
> diff --git a/meta-python/recipes-devtools/python/python3-filelock/CVE-202=
6-112935_p3.patch b/meta-python/recipes-devtools/python/python3-filelock/CV=
E-2026-112935_p3.patch
> new file mode 100644
> index 0000000000..ec5cf824a3
> --- /dev/null
> +++ b/meta-python/recipes-devtools/python/python3-filelock/CVE-2026-11293=
5_p3.patch
> @@ -0,0 +1,425 @@
> +From 77eb01a21ce842659e7beb9fd50a3dc935647416 Mon Sep 17 00:00:00 2001
> +From: Javid Khan <dxbjavid@gmail.com>
> +Date: Sat, 31 Oct 2026 20:38:25 +0530
> +Subject: [PATCH] =3D?UTF-8?q?=3DF0=3D9F=3D90=3D9B=3D20fix(soft):=3D20res=
tore=3D20raced=3D20s?=3D
> + =3D?UTF-8?q?tale=3D20markers=3D20(#899)?=3D
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +CVE: CVE-2026-112935
> +Upstream-Status: Backport [https://github.com/tox-dev/filelock/commit/77=
eb01a21ce842659e7beb9fd50a3dc935647416]
> +
> +Backport Changes:
> +- Adapt corrected exchanges and cleanup to the older descriptor
> +  context; retain nested-breaker and refused-restore regressions.
> +- Add the fixed ctime-sensitive observation only for private exchange
> +  placeholders so interrupted helpers can restore stranded holders.
> +- Preserve older behavior for empty and malformed user markers; omit
> +  the newer general malformed-marker and lease APIs.
> +- Guard the older acquire loop when lifetime takeover already owns
> +  the descriptor; add a regression for explicit read-only modes.
> +- Adapt upstream fixtures and imports for the older test harness.
> +- Omit the standalone changelog and concepts documentation, which
> +  are absent from the 3.25.2 source archive.
> +
> +Co-authored-by: Bern=C3=A1t G=C3=A1bor <gaborjbernat@gmail.com>
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + src/filelock/_soft.py       |  57 ++++++++++++++-
> + src/filelock/_util.py       |  36 ++++++++-
> + tests/test_soft_security.py | 175 +++++++++++++++++++++++++++++++++++++=
++++++-
> + 3 files changed, 264 insertions(+), 4 deletions(-)
> +
> +diff --git a/src/filelock/_soft.py b/src/filelock/_soft.py
> +index 1681b79..dd076af 100644
> +--- a/src/filelock/_soft.py
> ++++ b/src/filelock/_soft.py
> +@@ -17,6 +17,7 @@ from ._api import BaseFileLock
> + from ._util import (
> +     break_lock_file,
> +     ensure_directory_exists,
> ++    exchange_back,
> +     exchange_names,
> +     exchange_supported,
> +     pin_inode,
> +@@ -27,6 +28,7 @@ from ._util import (
> +
> + _WIN_SYNCHRONIZE =3D 0x100000
> + _WIN_ERROR_INVALID_PARAMETER =3D 87
> ++MALFORMED_LOCK_AGE_THRESHOLD: Final[float] =3D 2.0
> + _MAX_LOCK_FILE_SIZE: Final[int] =3D 1024
> + #: Contenders act on the record in the marker, so no other account may =
write it, whatever the mode or umask.
> + _OTHERS_WRITE: Final[int] =3D stat.S_IWGRP | stat.S_IWOTH
> +@@ -46,7 +48,12 @@ class SoftFileLock(BaseFileLock):
> +
> +     """
> +
> ++    _marker_seen: tuple[tuple[float, int, int], float] | None =3D None
> ++
> +     def _acquire(self) -> None:
> ++        # The 3.25 acquire loop calls us even after the expiry hook cla=
imed the marker.
> ++        if self.is_locked:
> ++            return
> +         raise_on_not_writable_file(self.lock_file)
> +         ensure_directory_exists(self.lock_file)
> +         flags =3D os.O_WRONLY | os.O_CREAT | os.O_EXCL | os.O_TRUNC
> +@@ -81,6 +88,11 @@ class SoftFileLock(BaseFileLock):
> +             if content =3D=3D _RELEASED_RECORD:
> +                 self._take_over(marker, None)
> +                 return
> ++            if (breaker :=3D _placeholder_breaker(content)) is not None=
:
> ++                # Only our private exchange placeholder is aged out; ma=
lformed legacy markers stay held.
> ++                if self._marker_unchanged_for(marker) >=3D MALFORMED_LO=
CK_AGE_THRESHOLD:
> ++                    self._take_over(marker, breaker)
> ++                return
> +             holder =3D _parse_lock_holder(content)
> +             if holder is None:
> +                 # 3.25 does not age out malformed or half-written marke=
rs.
> +@@ -89,6 +101,19 @@ class SoftFileLock(BaseFileLock):
> +             if hostname =3D=3D socket.gethostname() and not self._is_pr=
ocess_alive(pid):
> +                 self._take_over(marker, pid)
> +
> ++    def _marker_unchanged_for(self, marker: os.stat_result) -> float:
> ++        # The mtime is the writer's or file server's clock, so against =
time.time() a contender whose clock runs ahead
> ++        # would expire a fresh marker. Only watch it for change, timed =
on this process's monotonic clock. The owner of a
> ++        # file sets its mtime, and ext4 reuses a freed inode number, so=
 a new marker can repeat both. The change time
> ++        # cannot be set and moves with every create, which keeps a new =
marker from inheriting an old one's age.
> ++        now: Final =3D time.monotonic()
> ++        key: Final =3D marker.st_mtime, marker.st_ino, marker.st_ctime_=
ns
> ++        if (seen :=3D self._marker_seen) is None or seen[0] !=3D key:
> ++            self._marker_seen =3D key, now
> ++            return 0.0
> ++        return now - seen[1]
> ++
> ++
> +     def _try_break_expired_lock(self) -> None:
> +         if (lifetime :=3D self._context.lifetime) is None:
> +             return
> +@@ -122,6 +147,10 @@ class SoftFileLock(BaseFileLock):
> +         exchanged =3D held =3D False
> +         try:
> +             self._write_lock_info(fd)
> ++            # The scan and the write take long enough for a peer to hav=
e taken the marker since the check above, and an
> ++            # exchange now would move that peer's live marker aside.
> ++            if (current :=3D os.lstat(self.lock_file)).st_mtime !=3D ma=
rker.st_mtime or current.st_ino !=3D marker.st_ino:
> ++                return
> +             if not exchange_names(aside, self.lock_file):
> +                 return  # NFS, SMB and the like refuse it; renaming the=
 marker aside would empty the path
> +             exchanged =3D True
> +@@ -222,14 +251,17 @@ class SoftFileLock(BaseFileLock):
> +
> +     def _abandon_take_over(self, fd: int, aside: str, *, put_back: bool=
) -> None:  # pragma: win32 no cover
> +         self._context.lock_file_fd =3D None
> ++        put_back_done =3D not put_back
> +         try:
> +             if put_back:
> +-                exchange_names(aside, self.lock_file)
> ++                put_back_done =3D exchange_back(self.lock_file, aside, =
fd)
> +         finally:
> +             try:
> +                 # Whichever name still holds our marker loses it: the d=
escriptor keeps its inode number ours.
> +                 own: Final =3D os.fstat(fd)
> +                 for name in (self.lock_file, aside):
> ++                    if name =3D=3D self.lock_file and not put_back_done=
:
> ++                        continue
> +                     with suppress(FileNotFoundError):
> +                         if os.path.samestat(os.lstat(name), own):
> +                             Path(name).unlink()
> +@@ -399,4 +431,27 @@ def _parse_lock_holder(content: str | None) -> tupl=
e[int, str] | None:
> +     return (pid, hostname) if 1 <=3D pid <=3D 2**31 - 1 else None
> +
> +
> ++def _placeholder_breaker(content: str | None) -> int | None:  # pragma:=
 win32 no cover
> ++    # The placeholder a break leaves at the path while it works names t=
he breaker that may have died there.
> ++    if content is None or not content.startswith(placeholder :=3D "file=
lock/break\n") or not content.endswith("\n"):
> ++        return None
> ++    with suppress(ValueError):
> ++        return parse_decimal(content.removeprefix(placeholder)[:-1])
> ++    return None
> ++
> ++
> ++def parse_decimal(text: str) -> int:
> ++    """
> ++    Read a PID or start token as a writer formats it: ASCII digits only=
.
> ++
> ++    :raises ValueError: for anything else ``int()`` would accept, such =
as ``1_000``, surrounding whitespace, a sign or
> ++        non-ASCII digits; no filelock writes those
> ++
> ++    """
> ++    if not (text.isascii() and text.isdigit()):
> ++        msg =3D f"not a decimal integer: {text!r}"
> ++        raise ValueError(msg)
> ++    return int(text)
> ++
> ++
> + __all__ =3D ["SoftFileLock"]
> +diff --git a/src/filelock/_util.py b/src/filelock/_util.py
> +index 98d4f6f..55990c3 100644
> +--- a/src/filelock/_util.py
> ++++ b/src/filelock/_util.py
> +@@ -6,6 +6,7 @@ import platform
> + import secrets
> + import stat
> + import sys
> ++import time
> + from contextlib import contextmanager, suppress
> + from errno import EACCES, EINVAL, EIO, EISDIR, ENOSYS, EXDEV
> + from functools import cache
> +@@ -195,8 +196,7 @@ def _swap_out(lock_file: str, break_path: str, mtime=
_before: float, ino_before:
> +             if os.path.samestat(os.lstat(lock_file), os.fstat(fd)):
> +                 Path(lock_file).unlink()
> +         else:
> +-            exchange_names(break_path, lock_file)
> +-            Path(break_path).unlink()
> ++            exchange_back(lock_file, break_path, fd)
> +     finally:
> +         os.close(fd)
> +
> +@@ -306,8 +306,40 @@ def _renameat2(libc: ctypes.CDLL) -> Callable[[byte=
s, bytes, int], int] | None:
> + # the lock counts as held.
> + _MOVES_WITHOUT_EXCHANGE: Final[bool] =3D sys.platform =3D=3D "win32"
> +
> ++def exchange_back(lock_file: str, aside: str, fd: int) -> bool:  # prag=
ma: win32 no cover
> ++    # Raced breakers nest: each aside holds the prior marker. Returning=
 out of order can strand a live holder's marker.
> ++    # A peer may move the path between our check and exchange, so stall=
ed breakers exchange to open any resulting ring.
> ++    try:
> ++        settled =3D _exchange_until_aside(lock_file, aside, os.fstat(fd=
))
> ++    except FileNotFoundError:
> ++        settled =3D True
> ++    if settled:
> ++        Path(aside).unlink(missing_ok=3DTrue)
> ++    return settled
> ++
> ++
> ++def _exchange_until_aside(lock_file: str, aside: str, own: os.stat_resu=
lt) -> bool:  # pragma: win32 no cover
> ++    # Peers need a few system calls to unwind; a paused or dead peer mu=
st not block the caller indefinitely.
> ++    deadline: Final =3D time.monotonic() + 2.0
> ++    stall: Final =3D 0.01
> ++    feed_at =3D time.monotonic() + stall
> ++    while not os.path.samestat(os.lstat(aside), own):
> ++        now =3D time.monotonic()
> ++        ours =3D os.path.samestat(os.lstat(lock_file), own)
> ++        if not ours and now >=3D deadline:
> ++            return False
> ++        if ours or now >=3D feed_at:
> ++            if not exchange_names(aside, lock_file):
> ++                return False
> ++            feed_at =3D now + stall
> ++        else:
> ++            time.sleep(0.0005)
> ++    return True
> ++
> ++
> + __all__ =3D [
> +     "break_lock_file",
> ++    "exchange_back",
> +     "exchange_names",
> +     "exchange_supported",
> +     "pin_inode",
> +diff --git a/tests/test_soft_security.py b/tests/test_soft_security.py
> +index 3da9bd1..0923b23 100644
> +--- a/tests/test_soft_security.py
> ++++ b/tests/test_soft_security.py
> +@@ -1,15 +1,20 @@
> + from __future__ import annotations
> +
> ++import itertools
> + import os
> + import socket
> + import sys
> + import time
> ++from contextlib import suppress
> + from pathlib import Path
> + from typing import TYPE_CHECKING, Final
> +
> + import pytest
> +
> ++import filelock
> ++
> + from filelock import SoftFileLock, Timeout
> ++from filelock._soft import MALFORMED_LOCK_AGE_THRESHOLD
> + from filelock._util import exchange_names, exchange_supported
> +
> + if TYPE_CHECKING:
> +@@ -133,7 +138,6 @@ def _restore_name(lock: Path, pid: int | str) -> Pat=
h:  # pragma: win32 no cover
> +     return lock.with_name(f"test.lock.restore.{pid}.{'0' * 32}")
> +
> +
> +-
> + @pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> + @pytest.mark.parametrize(
> +     "recoverer",
> +@@ -154,3 +158,172 @@ def test_stale_break_ignores_a_claim_naming_no_val=
id_pid(  # pragma: win32 no co
> +         assert held.is_locked
> +
> +     assert planted.read_text(encoding=3D"utf-8") =3D=3D foreign
> ++
> ++
> ++def _break_contents(lock: Path) -> list[str]:  # pragma: win32 no cover
> ++    return [path.read_text(encoding=3D"utf-8") for path in lock.parent.=
glob(f"{lock.name}.break.*")]
> ++
> ++
> ++def _lose_to_a_live_holder(  # pragma: win32 no cover
> ++    lock: Path, live: str, mocker: MockerFixture, then: Callable[[str, =
str], bool | None]
> ++) -> None:
> ++    (holder :=3D lock.with_name("holder")).write_text(live, encoding=3D=
"utf-8")
> ++
> ++    def exchange_after_the_holder_won(aside: str, path: str) -> bool:
> ++        mocker.patch("filelock._soft.exchange_names", new=3Dexchange_na=
mes)
> ++        holder.replace(lock)
> ++        exchange_names(aside, path)
> ++        then(aside, path)
> ++        return True
> ++
> ++    mocker.patch("filelock._soft.exchange_names", new=3Dexchange_after_=
the_holder_won)
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_exchanges_back_after_the_breaker_that_took_its_mar=
ker(  # pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, mocker:=
 MockerFixture
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    (peer :=3D tmp_path / "peer").write_text(record.replace(_HOST, "els=
ewhere"), encoding=3D"utf-8")
> ++
> ++    def peer_exchanges_back(_seconds: float) -> None:
> ++        exchange_names(str(peer), str(lock))
> ++        peer.unlink()
> ++
> ++    _lose_to_a_live_holder(lock, _live(record), mocker, lambda _aside, =
path: exchange_names(str(peer), path))
> ++    mocker.patch("filelock._util.time", wraps=3Dtime, sleep=3Dmocker.Mo=
ck(side_effect=3Dpeer_exchanges_back))
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert (lock.read_text(encoding=3D"utf-8"), sorted(tmp_path.iterdir=
())) =3D=3D (_live(record), [lock])
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_opens_a_ring_of_breakers_holding_each_others_marke=
rs(  # pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, mocker:=
 MockerFixture
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    foreign: Final =3D record.replace(_HOST, "elsewhere")
> ++    (peer :=3D tmp_path / "peer").write_text(foreign, encoding=3D"utf-8=
")
> ++
> ++    def peer_then_our_exchange_out_of_turn(aside: str, path: str) -> No=
ne:
> ++        exchange_names(str(peer), path)
> ++        exchange_names(aside, path)
> ++
> ++    def peer_exchanges_back_once_it_stands_at_the_path(_seconds: float)=
 -> None:
> ++        if lock.read_text(encoding=3D"utf-8") =3D=3D foreign:
> ++            exchange_names(str(peer), str(lock))
> ++            peer.unlink()
> ++
> ++    _lose_to_a_live_holder(lock, _live(record), mocker, peer_then_our_e=
xchange_out_of_turn)
> ++    mocker.patch(
> ++        "filelock._util.time", wraps=3Dtime, sleep=3Dmocker.Mock(side_e=
ffect=3Dpeer_exchanges_back_once_it_stands_at_the_path)
> ++    )
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert (lock.read_text(encoding=3D"utf-8"), sorted(tmp_path.iterdir=
())) =3D=3D (_live(record), [lock])
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_keeps_every_name_when_the_path_never_comes_back(  =
# pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, mocker:=
 MockerFixture
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    foreign: Final =3D record.replace(_HOST, "elsewhere")
> ++    (peer :=3D tmp_path / "peer").write_text(foreign, encoding=3D"utf-8=
")
> ++    _lose_to_a_live_holder(lock, _live(record), mocker, lambda _aside, =
path: exchange_names(str(peer), path))
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert sorted([lock.read_text(encoding=3D"utf-8"), *_break_contents=
(lock)]) =3D=3D sorted([foreign, _live(record)])
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_keeps_its_marker_when_exchange_back_is_refused(  #=
 pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, mocker:=
 MockerFixture
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    _lose_to_a_live_holder(lock, _live(record), mocker, lambda _aside, =
_path: None)
> ++    mocker.patch("filelock._util.exchange_names", side_effect=3D[False,=
 AssertionError("retried refused exchange")])
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert (f"{os.getpid()}\n" in lock.read_text(encoding=3D"utf-8"), _=
break_contents(lock)) =3D=3D (
> ++        True,
> ++        [_live(record)],
> ++    )
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_drops_what_it_took_when_the_holder_released_the_pa=
th(  # pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str, mocker:=
 MockerFixture
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    _lose_to_a_live_holder(lock, _live(record), mocker, lambda _aside, =
path: Path(path).unlink())
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert list(tmp_path.iterdir()) =3D=3D []
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++def test_stale_break_leaves_a_marker_taken_since_its_first_look_on_the_=
path(  # pragma: win32 no cover
> ++    tmp_path: Path,
> ++    lock_type: type[SoftFileLock],
> ++    record: str,
> ++    mocker: MockerFixture,
> ++    on_break_recheck: Callable[[Path, Callable[[], None]], None],
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(record, encoding=3D"u=
tf-8")
> ++    (holder :=3D tmp_path / "holder").write_text(_live(record), encodin=
g=3D"utf-8")
> ++    exchange: Final =3D mocker.spy(filelock._soft, "exchange_names")
> ++
> ++    def peer_takes_the_marker() -> None:
> ++        holder.replace(lock)
> ++
> ++    on_break_recheck(lock, peer_takes_the_marker)
> ++    with pytest.raises(Timeout):
> ++        lock_type(lock).acquire(blocking=3DFalse)
> ++
> ++    assert (exchange.call_count, lock.read_text(encoding=3D"utf-8"), so=
rted(tmp_path.iterdir())) =3D=3D (
> ++        0,
> ++        _live(record),
> ++        [lock],
> ++    )
> ++
> ++
> ++@pytest.fixture
> ++def unchanged_past_grace(mocker: MockerFixture) -> None:
> ++    # Each look at the marker lands a full grace window after the previ=
ous one on the observer's clock, so an unchanged
> ++    # malformed marker ages out on the second look without the test sle=
eping through the window.
> ++    mocker.patch("filelock._soft.time.monotonic", side_effect=3Ditertoo=
ls.count(step=3DMALFORMED_LOCK_AGE_THRESHOLD))
> ++
> ++
> ++@pytest.mark.skipif(sys.platform =3D=3D "win32", reason=3D"Windows cann=
ot exchange two names")
> ++@pytest.mark.usefixtures("unchanged_past_grace")
> ++def test_stale_break_restores_a_marker_a_dead_breaker_left_beside_its_p=
laceholder(  # pragma: win32 no cover
> ++    tmp_path: Path, lock_type: type[SoftFileLock], record: str
> ++) -> None:
> ++    (lock :=3D tmp_path / "test.lock").write_text(f"filelock/break\n{_D=
EAD_PID}\n", encoding=3D"utf-8")
> ++    _break_name(lock).write_text(_live(record), encoding=3D"utf-8")
> ++    contender: Final =3D lock_type(lock)
> ++    for _ in range(2):
> ++        with suppress(Timeout):
> ++            contender.acquire(blocking=3DFalse)
> ++
> ++    assert (contender.is_locked, lock.read_text(encoding=3D"utf-8"), li=
st(tmp_path.glob("test.lock.break.*"))) =3D=3D (
> ++        False,
> ++        _live(record),
> ++        [],
> ++    )
> ++
> ++
> ++def test_expired_takeover_with_read_only_explicit_mode(tmp_path: Path) =
-> None:
> ++    lock_path =3D tmp_path / "test.lock"
> ++    lock_path.write_text(_holder(_DEAD_PID), encoding=3D"utf-8")
> ++    os.utime(lock_path, (0, 0))
> ++    lock =3D SoftFileLock(lock_path, mode=3D0o400, lifetime=3D1, timeou=
t=3D0)
> ++    with lock:
> ++        assert lock.is_locked
> ++        assert lock_path.stat().st_mode & 0o777 =3D=3D 0o400
> diff --git a/meta-python/recipes-devtools/python/python3-filelock_3.25.2.=
bb b/meta-python/recipes-devtools/python/python3-filelock_3.25.2.bb
> index 03c23092b9..352ab29a29 100644
> --- a/meta-python/recipes-devtools/python/python3-filelock_3.25.2.bb
> +++ b/meta-python/recipes-devtools/python/python3-filelock_3.25.2.bb
> @@ -9,6 +9,9 @@ CVE_PRODUCT =3D "tox-dev:filelock"
>
>  SRC_URI +=3D " file://run-ptest \
>      file://CVE-2026-112939.patch \
> +    file://CVE-2026-112935_p1.patch \
> +    file://CVE-2026-112935_p2.patch \
> +    file://CVE-2026-112935_p3.patch \
>  "
>  SRC_URI[sha256sum] =3D "b64ece2b38f4ca29dd3e810287aa8c48182bbecd1ae6e9ae=
126c9b35f1382694"
>
> @@ -21,6 +24,7 @@ DEPENDS +=3D "\
>  "
>
>  RDEPENDS:${PN} +=3D " \
> +    python3-ctypes \
>      python3-core \
>      python3-logging \
>      python3-asyncio \
> --
> 2.35.6
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#132121): https://lists.openembedded.org/g/openembedde=
d-devel/message/132121
> Mute This Topic: https://lists.openembedded.org/mt/122207637/3616702
> Group Owner: openembedded-devel+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-devel/unsub [a=
nuj.mittal@oss.qualcomm.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
