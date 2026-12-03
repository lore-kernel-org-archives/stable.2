Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308354;
	b=TBKmHM0y6YJlqop6n9R54AAYDVn8xnZP2Se0S80IrjBlf01/NCxP5i23txrREYzyWti7
	 styYQyNWZAUwdk0TtyzB3ybQjLjzQUJCPmxYYrWWRSqpeREBeFq3bV802m2NOIhnQoYhy
	 DBp8ekm9ZivbDpImCDFimWdrE6Snuirh3OX+DZXZ1iWIfKAjwLNHGySODtkKwwJyojy4Q
	 iP8/DJqWi4XepqlDCsuFKK/67s9FvLPzbwuGZmuDOIiVf/3tsm7+vK/yu9n5NkQYp2oh4
	 +GC3bm3koho4pLFQ3Xl8UyLM9l8vggVCnqoxtR1jiaXiv/QDlijnA0tswf4vgBqWq0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
	b=s32m8dyS9Nz0pl6XeAypVyuhrRfwlWx7O+cujQemdqdc7kEqezIQeRPh7j3nGN9kjdwo
	 TmF3BlFEEWhIxIe9aLIVIRscPeyXGRVORzdwV/KqPUVp1w4ZPfNK7YER0tjJj8mzHdp3C
	 hSfCpH+/2Rp7Fxb7g9bS33h+bqQgaz828sE1YBSXYyoR4S4FIqH94DLTHVhvLAtTFD+2g
	 O9GO0zFOcDz8M3NgJJ5flutKv7zrq255Y4h38gvCwc9stQZtLFG0gfGfZFOHxzvqSbHox
	 VaAdE89HQnyUK1YRaaFEOX8tsWL9k2YHUbYIjeb8ATiAFdu551wCMDK7BgBejU6Ei9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2c5Qbet;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XKs/K31Y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F10606A33C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F10606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X2c5Qbet;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XKs/K31Y
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EBIHM046852
	for <stable@vger.kernel.org>; Thu, 3 Dec 2026 14:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=; b=X2c5Qbet6Hvzl/Mp
	kN3kdOCkVfvauAlTnAnoCvgCNhFvE9raaNKHdOGiPxZ5kuNw52NWTCDlyQncuCLi
	TUM7GwGsIlAhUBLETAKOvj+OO/P964fFojsZ3GSE9Iyi2npymiGQjkJXYqcYjHHj
	cU5m19EfjOXPdMiyCVe2iRdIfbsoiv4CYT5UGpzY1SrFt8H/dMwCi9DoRhnTFA6e
	zQGjtYMhlgr3Ako9AMm0NxKNW2E5kXdcbmbLOmwrnh+cnSJ5/D7ckdNntFkiBQzP
	wQ8BAPXPtb+DI4tHxGqvU1RvtzP4iLsddKNUci58AZxXemN54IKKHJyK29cGw/YX
	dW0RFQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s9j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 03 Dec 2026 14:32:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53639e47be2so280256801cf.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308352; cv=none;
        d=google.com; s=arc-20260327;
        b=c95m73VITaYnVA92oPocsEQXbmrhcgH+LxoAKtYGA610s3tZl9HkNzTACLOtmd5SbA
         V61yzwVL9DoEtKiQlOBY7/XEkkTkw9jupasjMb11fHOtLoB632a5J/bvXfBtJgRYNjFd
         Q1bE+fE5ROq+AQYv+i3RnUXchKN+f8zz3vsDdxjzytJMpD44759vdG6gwc67U6G2QM43
         6FdtFC6PHLxBfEQtK+QqCw7Rj3Jo4pVt9AyjXWJrQeVd9r5ucClrgoYjLFX7otSmk95n
         pFLt+cLtN8e1VxbyoKnjRmVB4X9B7mKRSS4lPqMmGwL9PUK0M9mVUHZ0L3L3MEWPOnTX
         nzIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        fh=xG4Z1SsvJaDDDERPBj/L8VihgRZDVSKj03GzVnQsH9U=;
        b=ltxpcz3a7pRP6FpSVToMJWMLc7HoC42bl4ANIDZyHJYxhgFtGWG69Duwo3DajnzLgD
         kQx+ZJ3lsgtvcUx3yXIXqOh81KEKDd+UuWIb7xJVt+7ldnFZoOWx7jIFttLys7VMf9R6
         xa9I7fSmW3e4NVYBoy7BGLbF1mW9R57mhMMgLbZTY0Bg2s9sVlgatnCRWTcXT1/zDIdY
         2vzrrExkqNn3B9+y7j70JjsfsmXetg/StfaFtFqaIT3c8mF7i79c9zrs8iA5qJgasK0k
         YN+d/xaR3uw9XPB8qJLqp2w/Rzd3ZqWUq+eat9vhAI1I+7jp26vWcwr3b5MtBkogp3X0
         M0Vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308352; x=1796913152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=XKs/K31YluE3SY01qsi2VzXJ3IdflRKxm3ELWiMXp1Be1NLgjL10zK+8Qt5zZFaLoU
         uqaeMG2GG8X52uqXyxcXhEzn1W0+Oz8xRKRmx181iN10AV+j0vUfQ88B0tOH3W/Sctbr
         WjyANhcz9Hgb5BtM4sbqTzrXLSyWg/mQ2YG4M/YMzKTRB/WqGKvqYPIe3u9zLNvybirf
         HsBsZ32ROfDasJrQeMDsRwvkwuzUyBNY2hJWEBR/vPAz1X6bRNfb9BAx/9XOlQ4W4oIs
         j785X7gaxYLai2LB8TDYaVZBYhbrHSfYm2tCPOKmPH+n6hVOZC51UUS2/hzjJIyWDL4t
         u1pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308352; x=1796913152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2qLumf12mWL+C2dfGN48cJ4QCb039ZLf8ku4AoGvHs=;
        b=sDCHtP3/S73ZLeIoIE+Dev+A0L6YuzAiL2f6OP1BtRGKQkF54C6MLCZ8Iq/4KncCjV
         S4LrK/LMEUQe4IkEowZryBEI5vXnQzkwg6gOUG7t75MSAX1KSrUiHGUEmE6VPmBr6pX0
         KKL5etKhLIfvdBUhtBRkebQWHmBaVHKZNILe2hL2uEs2Sz8wFkhf39xdGeMdSXI24xRW
         dDKhyzav18qf54/n6FXDp6ydqjLIjfb0daP0hE7T6C0xq8ejBpb9YaENM/rdWIGnnNQG
         Ae8nn3mf1vd+hiJsPr2d7VrH6ONAwD6P0zjFodmbXkp0Gt6F82lWaizSb6W9d0zDvIsR
         C3nA==
X-Forwarded-Encrypted: i=1; AL+hErH2P5KEAn58RXqrN3x1SmnM7PHQA9P9A3P37ZhSOJXxhiYrvlO97vvy+Bq6o+u9zhqs5QhGHKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h0bVRPmtMWGxz1STF7vqlVzZgIkOfC9AENtMuYwtKY4CVNrID
	AEUR2mjB5ztovQfYltbO1fY05v0AvC17+hS6JtkgmwEPmXl7+pCD1qyv0sqyRtUoFWjxI/WR9uv
	SlPxKBPJW7TzsiIRtBZmUTOmxRwJSz8gySSMbZtN22WHFd9rsoIiKCCoAsjwEuhPol2WEPtAINm
	7fWfALdyZL6NZRI0cDFrT5P6EA1eFwb7t1Gg==
X-Gm-Gg: AZFdTZddwAAgBi2o17AX2cD32tq5GJd604OM1atH3w1hNQnhaIo6FAfkLtos6BLJ3sm
	1bc2X96a6Y2jP5mzP5hMT2o1y5cjQqnb0hEVua424We/0cKs51lKDEHyrneq9j7W3/LuOcFLWrk
	N82LxBuMzxacdD9+B+GbZBEfNSsN40ITDqWQnhXBl8owaJzehX52zqKTdmbNsDgVlim4WcSR0Gz
	CbGxyqLFUCrM8OwKQ==
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id d75a77b69052e-55d76a76454mr828706921cf.43.1796308351995;
        Thu, 03 Dec 2026 06:32:31 -0800 (PST)
X-Received: by 2002:a05:622a:58b:b0:533:3192:7a8e with SMTP id
 d75a77b69052e-55d76a76454mr828705341cf.43.1796308350553; Thu, 03 Dec 2026
 06:32:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796286447.git.lee@kernel.org> <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
In-Reply-To: <bea0760c0ba24a64096797f8dd377738ce21ec11.1796286447.git.lee@kernel.org>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 20:02:19 +0530
X-Gm-Features: Aa3M54pg-9JLNSKaVtZaDjitbAAFKLVYK21MJoRpc7gCIWlqpW04S7EnJXodVh8
Message-ID: <CAFR3w37A48LJkACSMnbmmMwdJR1d_GWwhe4bt+0VBZaEnXFwEA@mail.gmail.com>
Subject: Re: [PATCH 03/10] mailbox: riscv-sbi-mpxy: Protect per-CPU shmem
 access with irqsave
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Anup Patel <apatel@ventanamicro.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, linux-riscv@lists.infradead.org,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: lIBGimduoiNGW69fpLniTHbh5bcAmzh5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXyWXAQ0c/5zpa
 ndoC/1uhf4GcRc6EIm/T+acEx9fERz6BE/iRMdlNhOdTvt2ftPZaL4BKj5V0+sh0/dgdzzFsZRQ
 FWhqOo7jUp6y4GBO34usQ1VjOss+8f8vgfsCATblVHv3J25XiyxqeK+2Q6YYuyy7ujLGouitoLV
 iSanQ4D+kzfIJu39hiOZLGE6/hEN5ZAdms+TW28bCym87ouervdHn+MczN5d1N/OAvL22Q388cG
 nHaWzE1Abo7qZSeEPdobEnMwO4NiN/z5rCBNGklrpUSnvA2otdMg9ijqJMccT7ZXZFiTBdujZau
 CEmYBqbJMVkkPuihN0k/Qq2Am2+LgM7zN2N5bMQnlQJIubGN1Kfjxk6vD+uVNXwCpPp1iD1aIWT
 RODx9HkXAB3dZgUd9DlPV4jjW6bpAsuDjlESqsL/dDXaeEmAoaQ+QwPlgUoxD3DMCnGSWX/1+5D
 rqVtZQdKA1wnvS6fIhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXwVQjgTBKfA34
 nbQ3ytmpf1tj1OSEftKluXzwQGhJql778khiRR6gfbteqgGTlAYVjO6h7pB2hIPBp9MxXEmdtVg
 MKvsyck8OPruBNlqDY1XGyMWlq5XZ7g=
X-Proofpoint-ORIG-GUID: lIBGimduoiNGW69fpLniTHbh5bcAmzh5
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117d80 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8 a=JfrnYn6hAAAA:8 a=VwQbUJbxAAAA:8
 a=wiiQepDmbUWUMcuP6bEA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030057

On Thu, Dec 3, 2026 at 1:59=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:
>
> The SBI MPXY helpers evaluate this_cpu_ptr(&mpxy_local) before calling
> get_cpu(), allowing CPU migration between computing the per-CPU pointer
> and disabling preemption.  They also leave local interrupts enabled
> while using the per-CPU shared memory buffer, allowing a hardirq caller
> (such as mbox_send_message() or mpxy_mbox_msi_write()) to clobber the
> shared memory buffer mid-operation.
>
> Use guard(irqsave)() across all per-CPU shared memory helpers and fetch
> this_cpu_ptr(&mpxy_local) inside the IRQ-disabled section.
>
> Fixes: bf3022a4eb11 ("mailbox: Add RISC-V SBI message proxy (MPXY) based =
mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-d2c1eefe-4777-4ad6-94c5-504e347f3=
add
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>

This patch is not needed as its being
already taken care by earlier patch sent
but not yet merged -
https://lists.infradead.org/pipermail/linux-riscv/2026-November/104034.html
