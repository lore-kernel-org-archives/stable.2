Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237383;
	b=mv3cYXyWVbXXtyzBL6VZww+dxuYul+XQneMcPU791IC0+C6tOf4upnK/rqQf8Qbl7jvU
	 f+ujv/oeSEenGes8t0iF7/mMHMeX2U3MChKf0bKvnylFMQC/z0E1bUU5Efe7ZUIxJ/9CL
	 X6CuDrhVVQxOBjAhUp9/zWC9A5j7z4HnHsX88EL2Ps0azgusaAXNZhwSDRXyzlwa34oHS
	 iknlZHuz++Sm9F8vX2M1F5q8fCIBdRHTDrU1X7ZkTmGH6cusseKapv9ynhixCQj5FanlQ
	 73oDGismtJOHN1Ll+um67T8oambJvWlrkBkcfcZE6JGaXlWoD/8GWgX+5FqHwdA/KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n0VwsBfEP0wrY/R2c8dbOXGn6CPGq2xmopJoGA9Se7I=;
	b=VhTExPUVlfWMdFXNo88vcYEDZbn8sWKMQU8ZxwlIiEZfx3SUwCs77NknCA/Zrftl1QWl
	 dSlqNoplNKzM8m3QAzfCl+vh8fQijqF7/hOPGef9rn5x9ncnZmDnXLI7D1v631i41Vmvk
	 KiZHS98yMWp5NUw1rMxJFBFAktAdqrvMLO4093lzMz9DdeE6jTWfVjRQhGZyiMC9w+u2P
	 KUFPTFgPgjwWrg6Gmd6BqLygmWF00sKFPWe0X1KO3Ax7q93QXS9xGo8e3dCvePcueWNjk
	 IM7UryRgYUdxh5xx6x6BsZhEBnAlxFlHHovCUGpu+JyzRU382OK6c3jJYS/EMd+qnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k+Elrf4W;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8843B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8843B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k+Elrf4W
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7UfHA965586;
	Mon, 14 Dec 2026 08:35:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=n0VwsBfEP0wrY/R2c8dbOXGn6CPG
	q2xmopJoGA9Se7I=; b=k+Elrf4W+tvnk5AujPpkBtgDApqwlJyugfP7W4ghL0zX
	14eKkJf/3jmax0tvnD4L1SWsF7bSXyI/4TMwxzNLUu11FlGy/jYynbJTw6bj26FL
	91mhZ+0mgyTzGkVC6L8WAXwYGwplBNFZp1OVHiMnz7g1CCLpMWolch1+zC0ROFRc
	V8l5VyHea/JClO13QK0FPf1V7Cx+Ct7DrGBsA4ytZPYsVSry/s4kUAhwCCYFbkpP
	O857QBEl0ateQAc649lg2kgJpYaOfUK2SCNvuwaUHHrAB5plS02VptsEf1Jp5Yx+
	aCJxUcxGaHrjIvn8GOIsHlFbljGGO4fM3bvIVZ05DA==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm7wcs-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:35:58 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7YJlK451761;
	Mon, 14 Dec 2026 08:35:57 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhgkpm9c4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 08:35:57 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BE8Z25264487932
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 08:35:02 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D56235805A;
	Mon, 14 Dec 2026 08:35:55 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6236D58067;
	Mon, 14 Dec 2026 08:35:48 +0000 (GMT)
Received: from li-4f5ba44c-27d4-11b2-a85c-a08f5b49eada.ibm.com.com (unknown [9.43.92.98])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 08:35:47 +0000 (GMT)
From: Sourabh Jain <sourabhjain@linux.ibm.com>
To: linuxppc-dev@lists.ozlabs.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        ritesh.list@gmail.com
Cc: npiggin@gmail.com, chleroy@kernel.org, shivangu@linux.ibm.com,
        hbathini@linux.ibm.com, mahesh@linux.ibm.com, adityag@linux.ibm.com,
        venkat88@linux.ibm.com, stable@vger.kernel.org, haren@linux.ibm.com,
        kexec@lists.infradead.org, baoquan.he@linux.dev, pratyush@kernel.org,
        akpm@linux-foundation.org, Sourabh Jain <sourabhjain@linux.ibm.com>
Subject: [PATCH v4 0/4] powerpc/kdump: Support high crashkernel reservation
Date: Mon, 14 Dec 2026 14:05:39 +0530
Message-ID: <20261214083544.156366-1-sourabhjain@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1faa6e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=Goximf9yKJbX3pxBOa0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: Wk7ZBSl0y2sW8jSI2peuMt0VbfL2F8U8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX2ZS5gtEeBSTF
 gzCtxdk49rx1ldxReO+z6hz2F+AU6UYxshXmWbcNUQxsAXEls+xL2Cv9XtlZ6PcautR0pLa1Ey2
 al5GYDd4a7MK1f6+iudDAUM9W+U9Ox0=
X-Proofpoint-GUID: eJA8IED7Z59h3V472rUkQTNELlEN6cu-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX5AlKCEqqm1/D
 eyFGDy4sxx51GzlPLQ01p6wfRwiUkkAw/c3gGzTa8xWtNKQriN/uTvcVzkO2wt+XD9+9eVxSL6o
 L98RGw8HuEgaR2UqcOusnEOK0hfqBNwRM4IseMAgh2e61FE3an3wJTqO/bVwAXQ8I2ThgQ4OPla
 /NlsTdMWZM7Tm7vJ0+QfgCDeJofdxZIyKdTZd/i94V4w4tIuzTUnviQlv/+GGTwA6fKNQWhKDxY
 /LMgj/G6VGedwiV/0lT2DpESPoKR+JiqnI5NhbS/Qxc/Oplp27SjFmBpsdfVg9SoGz6+kkKPkzJ
 h/KQY8OnrwgjhPItK40MTmUZUjIzas50iDotbYG3CAcnYB5LFvGm30SyqD+vUOHIX+pZU7K/2RM
 nAJK1qQGI4RuLcQHDxTOE7n6ikZ+ZhWNP7UIW1NPEnLkxtLswywSAb8Y3J7l/k9280uW/hTNWBA
 OmcVFYz45UPpfDGkVkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140033

Add support for reserving crashkernel memory in higher address ranges
using the crashkernel=xxM,high command-line option.

With this feature, most of the crashkernel memory for kdump is reserved
in high memory regions, while only a small portion (64 MB) is reserved
in low memory for RTAS usage. This helps free up low memory for other
components that require allocations in that region.

For example, if crashkernel=2G,high is specified, the kernel reserves
2 GB of crashkernel memory near the end of system RAM and an additional
64 MB of low memory (below 1 GB) for RTAS to function properly.

Currently, this feature is supported only on PPC64 systems with:
- 64-bit RTAS support
- Radix MMU enabled

HASH MMU is currently not supported because kexec segments are loaded
into higher memory by default when using high crashkernel reservation,
and HASH MMU does not support booting kernels loaded at higher memory
addresses.

To support this feature:

- CPU feature discovery is moved before crashkernel reservation so the
  MMU type is known before selecting crashkernel regions. (Patch 01/04)
- RTAS argument handling, allowing RTAS to correctly return to kernel
  addresses above 4 GB. (Patch 02/04)

This patch series leverages the new firmware capability property
("ibm,rtas-64-capable") to enable 64-bit RTAS support and significantly
changes RTAS call handling. Feedback is requested, particularly on the
overall approach and implementation of the 64-bit RTAS support.

- The approach used for enabling 64-bit RTAS support
- The handling and conversion of RTAS arguments for 64-bit RTAS calls
- The RTAS call flow and MSR handling in 64-bit mode

The new DT property "ibm,rtas-64-capable" is currently not described in
PAPR.

Changelog:
----------
v4:
- Do not introduce a new device tree property, linux,rtas-64.
  ibm,rtas-64-capable property is sufficient. (02/04 – Haren)
- Update the comment to clarify that the first memory block
  added is usable memory. (03/04 - Haren)
- Rebase the series on top of v7.4-rc7.

v3:
https://lore.kernel.org/all/20260824081202.264913-1-sourabhjain@linux.ibm.com/
- Fix minor format issues 1/4
- Handle the kexec where prom_init() is not called 2/4
- Single API to find high crash kernel support 4/4

v2:
https://lore.kernel.org/all/20260708143357.673251-1-sourabhjain@linux.ibm.com/
- Detect 64-bit RTAS capability using "ibm,rtas-64-capable" instead of
  relying on instantiate-rtas-64 failure handling
- Add proper 64-bit RTAS argument structure conversion and return value
  handling
- Add dedicated 64-bit RTAS entry path
- Read the actual "linux,rtas-64" DT property value instead of checking
  only property presence
- Simplify rtas_64 initialization and tracking

v1:
https://lore.kernel.org/all/20251027151338.819957-1-sourabhjain@linux.ibm.com/

Sourabh Jain (4):
  powerpc/mmu: do MMU type discovery before crashkernel reservation
  powerpc/rtas: Add support for 64-bit RTAS
  powerpc/kdump: consider high crashkernel memory if enabled
  powerpc/kdump: add support for high crashkernel reservation

 arch/powerpc/include/asm/book3s/64/mmu.h |  1 +
 arch/powerpc/include/asm/crash_reserve.h |  6 +++
 arch/powerpc/include/asm/kexec.h         |  1 +
 arch/powerpc/include/asm/mmu.h           |  1 +
 arch/powerpc/include/asm/rtas-types.h    |  8 ++++
 arch/powerpc/include/asm/rtas.h          | 10 +++++
 arch/powerpc/kernel/prom.c               | 29 ++++++++------
 arch/powerpc/kernel/prom_init.c          | 17 ++++++--
 arch/powerpc/kernel/rtas.c               | 48 ++++++++++++++++++++--
 arch/powerpc/kernel/rtas_entry.S         | 17 +++++++-
 arch/powerpc/kexec/core.c                | 51 ++++++++++++++++++------
 arch/powerpc/kexec/elf_64.c              | 10 +++--
 arch/powerpc/kexec/file_load_64.c        |  5 ++-
 arch/powerpc/kexec/ranges.c              | 22 +++++++---
 arch/powerpc/mm/init_64.c                | 26 +++++++-----
 15 files changed, 200 insertions(+), 52 deletions(-)

-- 
2.56.1

