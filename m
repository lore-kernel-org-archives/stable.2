Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694320;
	b=i5TS9QBQk+Ol5TVeeoVYaoDuA0S+vlUCJDRAetlKwpfYCjGBe96vT1FPrVip2O9xQuM5
	 bD8rsiWIcNtxIyIgcpxOpmncEL6/tHoZIiXBLbir3a38imyxsZ48u3+hoCl6TkiFTeXrO
	 JspStRvVnGjQSQcMLh/K5ctZG/Cp8uR7JrUyg1b/itwmcaBWQafeMNEJVCbZSyPpe6nWL
	 XkAx/FtOf6t8UcYT7har0XaSBaQgMQ1GCtPD+/MZX04sQmn3LG9LQfQhbYC4RnyrvMx7w
	 6W7+SZgPl0d2BTLNs2MNNl/hXluxMHx33qz9gayPjYelLAJ4delgpun00c0hNp79ilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
	b=P8zLDLy9+vVUP7qSY62jsSG9qpsGkOsX6l2/UflnO5fxPWZuZBEC9MVZGm67zyIXWHzz
	 toFUV7kdHKbRvuiGN0/tR/a4MVDMVw12I1OOJHj8NXCZVrRPgtiFNlleWt1+JkUBkVpOv
	 I7mziZOxFa/rS9B0M+0JicWuV1PBWodv9RgS4Ww8aJxS+UtUjVn/wiFfIu9WbOqGTpeVy
	 9g5eUU0aA5cVnYRSz6OJ3Y4nDt0gPzc1d22bfWBaCW8Dantbi8Swr0ddnQ4HuoB7BaFd9
	 6flITbgh1Rwo8LQZ/Vbfqb5l0+bO5U8nbQ7AEa1AmIAQ7uHNnsZX/tJ0n2HTpqVmsWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqhWivm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWIVSOFO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2D1606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD2D1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqhWivm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWIVSOFO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV265xx3510829
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=; b=GqhWivm3r3P3EmWX
	PeN0XYZrga6hthDiE/65joJO3YbCJzlyzL8Hk910fNEgZ5g4jC3seozn1D4ixBup
	AVer4lKyeBcRPPx0GH3iY/F3WRPLMx38J9MxUrFLtvgbStURnIH3EGFfuUpgzwMQ
	nmY+faduNIyUv4KVoDQRQFdJ7BqCjpnbu1rmrr6dpauq2aaPCzd5x+dg86vrYNn7
	+wS74wHSacIrIBgDAdJrsYk7UC4GEWUDi3ctk+5Xa7aUf69UzNUG0J/M/ihFiUAE
	FyekD1HbQMnbMLpFWEpz1rCG+04fcOoci4mk5aCA38KYUknyLfy43dgGGgGfJy+8
	n4sCLw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayufxh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:18:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso9659041a91.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798694318; x=1799299118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
        b=OWIVSOFOHa2z8Pjeiz+P7MLWdS4OTZq1R4fdAexcVFd+wae7uCqAxLmtgIAnjKNP6q
         7662exY6bAWIEnrOuiOy6sWe5VRPxOfKN6d4RANvHG2e5X6HfKnickMP5R1PtE1TvOk7
         JyncJ7jrzn23UTMqWt55nSP3aVhYoB2+FxfXNYmJ55QVSMCLx6mnESD0TBtF6cFtLr9L
         v0XLZD8Mmo0kGbp/jYxdrEIkNMeAp3VYF2zDtF/N0pBu4E4bfku/NCSpzl9P/rF7Q7Ew
         WdK9+eswK9rKvnlf+8Oj7KTwySZpKPCHkziiHeQG6bisG6xg6oJTPPB2ZCSMBDNgkC8p
         WzJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694318; x=1799299118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
        b=YngcI3pcxvJx4vfAvsCaixBox+2O/Fl3T0l9yI10RJSUGICrk6hDlhBvYeGETF+gRq
         Hf2CYt0l3cFB2X95ssO8o9MGJZcaeNt3pfZNpihwvUYP88XINDY/QqixtDlKs5UBZjh+
         gW0akdiSy7jnoG7zHm2yKDrdQ0N+KVSfjlHTg0SyJTDDFrpG0gpsCS6DPGYCdWiHxHPn
         biVrVCZizoO1qWn12oQbar6ifd5NpuZ2Ccs3S7i7JSViXWQQLV/dJMXl2QDTFHatdVZ2
         +V9v8EQjx/QeuzEgHwYLiBSvKnyosWVd7tmLSgRxID/xoFeFXm+lWT8VUSXhmZFeb9et
         dA7g==
X-Forwarded-Encrypted: i=1; AL+hErGaEbGzTMonHN8Qw4D0hwK0u/pLqwpM2uI4aZficZ9DpU+cn+lhC8zHOtvsuOIsqjS1qQznCLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfJrQVcAUla7AZajmK7xa+ECdc0/I7Kh8DRGtf3ZdGBGXfSJkp
	OMnseREtkXU0Z1O5/MXkPOGaf7obplFzQ1XQc6fTDx0ZkKELyhqy1ve8TkRMwauJdoHw4CC4OvP
	ninfZRnqDHwLw6+2G9K330MC9mSWMrTLDFv/1K2YKlVfYn7wbTze58W6hABM=
X-Gm-Gg: AZFdTZdTG1ldWZzY3aS4rlBX3yX8FzeLWrNYksuhN8yMWD/dLTqHBHKz0GrVDcS2q3o
	CsiXhIQL+I6/baK5wCV+9tFq+vi0hTDwRoo7P7erFkHMeihijCAX+zSL1agSgR2SLYbVZaUKpYr
	baR5ztlV0B+rDQX5jdM5EXrfysNyZOpZnKPndyqU3+rWGokBfjmYwYpEhkl4TiYeEe2mztzZrTg
	3pUCe+kh4M0ngsKt1jRrVdc6PtuFIt/RJYx0RNEIoV8NbNvDyIVcdvZsESvmN5t4J1kkWG1t+jj
	cZUXkalFQSH7jmasWakSGfCNmb1Uk1tyTs0nk/2cxU8jPw6m3uwDzREWw3/TdOy8KQil1L1Lmi1
	xVEQS0eKAlACTcaPl5E54cyz80fpXh1mqrX0lg9UBDAumRLaIrXO/GU7zekTRch2SkP6k3fi9LS
	Sb5bzLT+s2jAssyi8COaHPDFY4Rhg=
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr25834938a91.31.1798694318247;
        Wed, 30 Dec 2026 21:18:38 -0800 (PST)
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr25834919a91.31.1798694317756;
        Wed, 30 Dec 2026 21:18:37 -0800 (PST)
Received: from [192.168.43.245] ([49.42.48.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm6874371a91.1.2026.12.30.21.18.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 21:18:37 -0800 (PST)
Message-ID: <0f405033-614a-4d17-80da-76f270165080@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:48:28 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/dma: Only restore the scatterlist entries that were
 prepared
To: Leon Romanovsky <leon@kernel.org>
Cc: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>, logang@deltatee.com,
        krzysztof.karas@intel.com, sebastian.brzezinka@intel.com,
        joerg.roedel@amd.com, iommu@lists.linux.dev, stable@vger.kernel.org
References: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
 <20261228162338.GA20225@unreal>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261228162338.GA20225@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyMCBTYWx0ZWRfX45eLp7rKKa1s
 Wqe3Uq7/NUmGsMFH9u8Rkvz8FYeFyLeny7QeYs6wkVWQIHL91o2b44YypvNizl8bo8dzxcn4h0C
 0jccS/x23fuqtlIoZONm09+8uJgTKX0=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b35e5ae cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=BUIeSPa7+PbLi0adTp+T6g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iDdGaAKOy-2pGSrsxcUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: Gm17B8h_kXB2OoYsPmuT_7U5dOM5PIwW
X-Proofpoint-ORIG-GUID: Gm17B8h_kXB2OoYsPmuT_7U5dOM5PIwW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyMCBTYWx0ZWRfX47igOCm37Kj0
 MZrGwLV/WhaT6FcWLvmyQxNvrVILCMODoXyhjAtbSAocr7/EI+zZCywUhAtFSFObTRAZAgrlyT5
 Sm2nKhSfhME6DmGR8195BXWcHQmFnP7XWAlJoESSh87YlIKbGyiMMAlb+u3v1tqB5ou1KaTlzsI
 ykmNHvvmTPZqUQ74xk4LRYjlXSHTJNKBs+50SAtI0d3hZ8MfvYLX1C+7p3TGQrHMlETPqZG/D5D
 zirR8woDT6uRGVYydLUfXhJ5NUK16MkmvflC+3FojhKszd8ajCf2KLT3Oaow6JpMqo5X3sfUAeu
 X4h5EENem2zc3UH6CSudpGFXsoCnS6PwNm6PnVbSBQWyEOe8adR3WOHQheLfhypAo62pdU1Sk8k
 dLGlEDuINixluNmdYiyh+8NovPzXXRIBaCmSWsbDq472PPk3ef5KcveV2MXm5xk18fbu1YrvSBl
 o+LglLHn8Sff1PMJqMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310020



On 12/28/2026 9:53 PM, Leon Romanovsky wrote:
> On Wed, Dec 23, 2026 at 10:41:03PM -0800, Gopikrishna Garmidi wrote:
>> iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
>> its DMA fields and adjusts offset and length in a first pass. When that
>> pass fails part way (P2PDMA not supported, or a length overflow),
>> __invalidate_sg() is still run over all nents entries, and it adds
>> sg_dma_address() back to s->offset and replaces s->length with
>> sg_dma_len() for every one of them.
>>
>> Entries the pass never reached still hold whatever the caller left in
>> their DMA fields. For a list that was mapped and unmapped before, that
>> is the old IOVA and length, so the caller gets back a list with
>> corrupted offsets and lengths.
>>
>> Restore only the entries that were modified.
>>
>> Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
>> Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> ---
>> Found by reading the code with the help of an LLM.
> 
> It is overly optimistic to expect some entries to remain valid after mapping
> part of an SG fails. iommu_dma_map_sg() is called by dma_map_sg_attrs(),
> which returns 0 for nents, the number of valid entries. Callers can no
> longer do anything with this SG.
> 

Thanks for the review.

Agreed that the SG can't be used for DMA after a failure. The concern
here is the CPU view (page, offset, length). The caller still owns the
list, and some drivers, sh_mmcif for example, fall back to PIO on it
when dma_map_sg() returns 0. For entries the first pass never reached,
__invalidate_sg() can rewrite offset and length from stale DMA fields.

This was found by reading the code; I have no reproducer and don't know
of an in-tree caller that hits it. If you think it is worth changing, v2
restores only the prepared entries and still invalidates the DMA fields
of all nents entries.

Thanks,
Gopikrishna

