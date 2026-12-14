Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253595;
	b=0IG6BhaTKf9Z+UU7ar2s6qceLj1KUObwBNPu5XU9FhhBsrxff4qk1pEGwJobcBy0+fli
	 ae94tr0Xf769C+J87ihFeNp/fzvJUpgdxWUNzJ+0RWAZQcD/NMnDZwbPGTeKpRDyPwZoT
	 Z2VvOwgwrK0cXTti6qAe9Z5QD+jDmAeqgWT4fczZzwGEXDJ89yJP7p0rUvbsQsn9Rh6w4
	 /RWQjN94qshClSYtmm0taEFYVzNr7mlJ3edpT1uTr0lEuq8DKTwr1g74DkCzd7+2mz0mX
	 m1yttfU8FJ/fkGQ9A6M3hfSu4LXH+rfNR3bwYP0t9zpFRfb7FoHJJXbVB/wHHI2BsRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=spuURa0nF8LEtCiu25yZemDiwgtRzWTDZH/0zSd7gwo=;
	b=mDjXCPl/bDYXaRRjTDl4aMe4Tc7284yhC1/oJ/nqygwexDIp0QYIVKHwGfsvGwaJ8f3L
	 NCAvfHjS7v9j+hnPyZJ3doBJUze0783vvJRwJKezuS3nSaEjdSDiNS8TnLOCgXVq1y7SB
	 bza040FUwPU+iKxXpZZJcOKBoxHFIr4PZAvVnl+4nh1NDKw+xMOFJwgYncdp1y/Mj8gEj
	 +aFOlD5UBcJCC81uwOwNZusU4WSq1BsEM3t17gAhLRSzCFPVc9wRnQHbYSD9EZuQQOKTB
	 dkmCUxwEzmowFuyAALaTUtnvjZ/nQOGudhd/OKSu2b1fTtdVQRYgcto40bUKv0MjwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iF0MF5oR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7442A606A31D;
	Mon, 14 Dec 2026 13:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7442A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=iF0MF5oR
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUVH41537616;
	Mon, 14 Dec 2026 13:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=spuURa
	0nF8LEtCiu25yZemDiwgtRzWTDZH/0zSd7gwo=; b=iF0MF5oRpoBkir/7emkhkc
	fOTv7CwbDXAhkD+9Z8enREe5o5TKppT83cW6Ft5ie//f+02FIC7PWFKw/ZP141gt
	rBc2IUwtfVX7LeM96K+izOzaGOVF7kUBsfx5zveZnCgvShVLJfmSRa84pO+ratNP
	9R9V0Yqvqp6NYqMSqBvNwOfxS6z5IkB/67WZc7Cc18ko7Kky8xj5H/xnuODyX9Ku
	Z3dQsPHbUrbtltH+Gx2XzWFFNQ3M7mplNMKOBmmZJTHjlYxMT9JrLY3yC97KO1WD
	Wo2vCb91+I5DyvzEAUDxX+sN0OlAcPol7NWg0piYryt+IKMKfUm4/EgiRaD3cCFw
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm8wbw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:08 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJpWd1918539;
	Mon, 14 Dec 2026 13:06:07 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3gvvnj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:06:07 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED67i815401590
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:06:07 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2CA1A5805D;
	Mon, 14 Dec 2026 13:06:07 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B047558058;
	Mon, 14 Dec 2026 13:06:02 +0000 (GMT)
Received: from Linuxdev.damusercontent.com (unknown [9.43.93.123])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:06:02 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Geoff Levand <geoff@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        Arnd Bergmann <arnd.bergmann@de.ibm.com>,
        Thorsten Blum <blum@kernel.org>
Cc: stable@vger.kernel.org, Geoff Levand <geoffrey.levand@am.sony.com>,
        linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc/ps3: Fix failure paths in ps3_create_spu()
Date: Mon, 14 Dec 2026 18:36:00 +0530
Message-ID: <179725330881.40760.1275786456356236312.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260804113712.60967-2-thorsten.blum@linux.dev>
References: <20260804113712.60967-2-thorsten.blum@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1fe9c0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=EenKK6QCjHAwCS5U-JQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: rgEtRl3TRamJagJ2GEx9graAtwH9dhkL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX72Ef0vUPLhld
 1nwh0Pz0ypC2dE8TqAn7RenjrZAUQUYGwNXtcy8akGe91k7KgzwZpVoxoM2l8Gym3GQ/daD0hqh
 M0eAv1tnXl1j/Q8fgO3tiVMlhjaOvxg=
X-Proofpoint-GUID: JYHOJ2Q8pizDJ4aWjX5vKvb06izJHthz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfX0VyXgdCM9+lj
 vtQjfKrvwRsokWWZWN175pQkqnDMQ5CV2WSXfJMZejUSD6esMDBecERAqt2BjN0iQ2BXILzv2MJ
 hhUCSnD1wb5Fddyi4HX7RrM5qUnzsflXQ07WrQUNscSBtfcV+hTGR8uXJF5jwnhEfKxt2pP1g+K
 hEsuYDWY+B1V5gtoyNzSCCTqkY/nFznC/1ZQVdEerNWxMthWQDv5JOIfqB8RqEeXx1NJGJGvMgB
 +Z66AjT++gM9kDDv2WeeY5qyMYzurobaYhFYkkqSXbTVwYHwaha1bq73cffLGe480AEKj7wfo1A
 naZoBFVyVGVSXBW0x4ZmYyQ2+Qfcer1tVNnrC8aUJ6fhG/k9O5SldhE2EjM/3N8H86gwShKc/Ub
 7XzzSm+0KFFRY8MBkN8/Njb1RRLaUbyIOCcRrJ8sim7peMwBBm0kKWjcNED+PEYaTaR5ysuiyUF
 eaOO0pylCftPEDd5v2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140051

On Tue, 04 Aug 2026 13:37:12 +0200, Thorsten Blum wrote:
> ps3_destroy_spu() expects the logical SPE to be constructed and enabled
> successfully. However, ps3_create_spu() calls ps3_destroy_spu() when
> either construct_spu() or enable_spu() failed.
> 
> Only free spu->pdata when construct_spu() fails. If construct_spu()
> succeeded but enable_spu() fails, destruct the logical SPE before
> freeing spu->pdata.
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/ps3: Fix failure paths in ps3_create_spu()
      https://git.kernel.org/powerpc/c/cff2b75ec89fbb013ef1b0d8063c7680e8f2f6de

cheers
