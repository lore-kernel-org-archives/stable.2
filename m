Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041603;
	b=QKNBLi0gkviA5AAdwEkFF3+dSg5xy97IayYwUBXAgYvYoI1xkvX4+MITP3WCmAIDoekS
	 eSecERdDCdls9ta16/OIECUySGl3aMbJQyW2RodoewWnj//izJUVidHPnR0tmexRoh7gx
	 SgHBqSodnocZjyuCPh9js9/N7HUcCcrDDth4LgbXhF0JiHXlWjJi3dvSzTIRQ224/oH62
	 nB8D6dYJrTsE6MTLxfoB9k7I4fE2H/IPXqyNzUtrjcVY9bqEOw9waBkhgKV/OENbD/Sph
	 em5HIjF7xMnSU+8WUuRJbooUnJUxpp8d9zinKQ0WS8YGsRrYTDW5oW04tHJ47dVVg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3Bs5u5MBajMvcQ486Tgfd4uQq1pfMlxhRgq2mHCqh0s=;
	b=a9xaBse1aEsFNHeg4VnEfMkE2JzHw26ZjZXdi9Nl3JFBU1oCOdaTIQJkHXOgE9KDF7Y4
	 dMl1tx4F0+cQOL93XuV70jjytG13JhjBoq4/FwF3JN6vZy8QYRx5MWJ/yR/bGyMBPGPrH
	 a1IjZOKoDjkTxHi0NzTe1yT44vNqPwwnfBVyApFRY/mUYoXPnrNaTxFLAUgKTYEfAA9bR
	 x5mXM1zZn9ZCsUr+kWqnxJzHx0r9IP0Oe6Ga6ES8DOKOLUAx08cmVgV/68WU4hqaj5XYO
	 c+OPjipizzlCRtMfU4VtOZzLuc44ZSfTZXkIk9j0TDsrh69oAuazXyHtEYgysdKJrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SZE5a2Lf;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09EA606A31C;
	Mon, 30 Nov 2026 12:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SZE5a2Lf
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YpNk2755986;
	Mon, 30 Nov 2026 12:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3Bs5u5
	MBajMvcQ486Tgfd4uQq1pfMlxhRgq2mHCqh0s=; b=SZE5a2LfG7HqSyaon7Kddr
	aEama/QY8BRAse17w7fws0hJlKPssWRLaeCbgOr3/FMX2wKzfcY6D+YFtfyJaMBD
	t1l1Jqgp4WZM3HR76qYa1HOPLDNuMpEmeSUJnBpaehOE8SaMcZFMTBqVHY6mkr/i
	3fww/ONwxsas+yjvdg37WCw+OXlavzM2S/CuDrtnmp4+hpFuLd7kELicqeTErn2L
	lklK7zalL9KknBi5zWCsaZSWg5J4W8ZjFffMCHTe0qDlUXdQedngcX1FyK2R7Si4
	tG1xNqT5EcYqN0DiVi2Sl5J5WlZnEbFTdIWGx2++BHGCx/5HrWRTFjuwOakyRZ4Q
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck7mk3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:31 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YP9N3289232;
	Mon, 30 Nov 2026 12:26:30 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvcxmw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:26:30 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (smtpav05.fra02v.mail.ibm.com [10.20.54.104])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCQSGl44302658
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 12:26:28 GMT
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B439A20040;
	Mon, 30 Nov 2026 12:26:28 +0000 (GMT)
Received: from smtpav05.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 79F2B20043;
	Mon, 30 Nov 2026 12:26:26 +0000 (GMT)
Received: from Linuxdev.ibmuc.com (unknown [9.43.87.11])
	by smtpav05.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 12:26:26 +0000 (GMT)
From: Madhavan Srinivasan <maddy@linux.ibm.com>
To: Hyunjung Ko <hj351016@gmail.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
        Ritesh Harjani <ritesh.list@gmail.com>, linuxppc-dev@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] powerpc/papr_scm: initialise metadata_size before reading it
Date: Mon, 30 Nov 2026 17:56:25 +0530
Message-ID: <179604151698.510846.3688813035745786379.b4-ty@linux.ibm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261119034745.1460361-1-hj351016@gmail.com>
References: <20261119034745.1460361-1-hj351016@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX2Z2+FoKWYp7r
 nyeDRYUCDShjgugBQcBT7V/g0VwDYfJkD7gu5Igbq3lUJBMtxwCjP4UWx9CuQpqed8x/q+wzBma
 lZWV2sBffOUBReaB9/imkaLlAlKo0CY=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d6b77 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=lT6L5O7AfHne93-ccrEA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX13w380bRig8m
 C0pToeMVvaQxCR5DnlDlFeyv5jToh0gKlMJ+8XudD0HO9M0jadLLjSSrCoEndZaFfyHzuUq7+QR
 XhzNuHKba+mPc3pDBHPJunOHEYcCcnx7yEtiPcu6to3sX3Wqj8065Eznd7/RvRuWMMHVHcGLZRV
 Nodm2GRbMyZU1E8W593ltBLrLNUt7gQACd2gnmXWNuewRkDkD425MW8p/6b/AU2Gvhpub4DtHm6
 7kRrwU2p4R/nEphZRCR1KjQI4nvWag6LraZVtNZrHluRWol+zQvllwJSy9wCo4rcXc09+OzEbhm
 4KI7c9JamtM9eIYOuma8U+OKp6smZaN0MdXxngMNmDKO35YtRBTRD11p4f8sgKAzTxijKu11z3+
 Hl4OS0wt4Mlolm4/pfKo/cEzKHYhNMAV+o1/GheI2gqgQBHpyOqwHv6zccW0Ygmc2dtd0BOlNrM
 4VIgO9uWHaQiGo+2Gfw==
X-Proofpoint-GUID: OR-c-kHsbaWaAr6pCXyvbQAQaY5oeKhw
X-Proofpoint-ORIG-GUID: dxA2wCrbUYkKJlmoPkzFHCM7wDsPNP5q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300048

On Thu, 19 Nov 2026 12:47:45 +0900, Hyunjung Ko wrote:
> papr_scm_probe() reads "ibm,metadata-size" into metadata_size without
> checking the return value, and the property is optional, as the comment
> right above the call says.  of_property_read_u32() only writes the output
> when it can decode a value, so for a device tree without that property
> p->metadata_size is set from an uninitialised stack value.
> 
> p->metadata_size is the bound for the metadata get/set commands:
> 
> [...]

Applied to powerpc/next.

[1/1] powerpc/papr_scm: initialise metadata_size before reading it
      https://git.kernel.org/powerpc/c/cf5c56b7b11bec941befd913fbb0732d1d227db3

cheers
