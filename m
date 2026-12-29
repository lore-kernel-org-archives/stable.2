Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540939;
	b=GV7kB3dRx4W4dDP2M9LYVCARQ/rYZngyYSCsGTYTefH/r7XhsDWSORXAwyOLWvtdX+we
	 feqIClDL4tePIgnL5w9oMgDby/PrrkrRVexQshqb8V66nE/IPaLesh8voScgDfUf+q99q
	 EQ2c0ffowvkjjdWYdaFNJiGfg0eUMZxq8EF0zrk0WHC8vMPK2tAb4/89YW9nUfXANRjdA
	 GeCCr71maywmzGsGCoCzoUnq2ulCN7uAb+lPyeQkwRiNfNr49K1OeA707ItSlHbunyfN9
	 o2P2SbEAre+MOm4Uv7Rerc9dmijf8CDNpxcZmb1F5R9wtqnnF7c45+MC3KZ2afOoutQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
	b=YxMPQ3JsIWFB0wUI708YGIfUaTbBPc4lm2w3D1Uyq16ZFWg6peU2PjliuX3Cxm0xTqq7
	 1lUCLkedrGN3R1Nr0FJm3o16asa/2IOHW5hyvejBIN2MYMxbofPqhywJt+sYIadFOZiao
	 7BpfJTb1xjm/MqNoDwZpoZXj/KXvXsvnS+PJBMjvpuctpzmv4kIDLmJ5lFOgzK+m6EyQD
	 AF48FNy7FfeiUuVKjS01dD4Vmiu7Og/74LTaOiNDKONrcnB7Q8FNEEUqmj4I0R2BzWGUK
	 efVd6Svtia+Y8ktmScpOoVUqIHBDSmFr9aAUUjeaH/aAuARlAPc6rxFM7xuKCxEp90g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtOUWRXY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA13606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA13606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EtOUWRXY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kQj82668110
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=; b=TGsobSPhezKg2nOx
	YHpaG8YgWTGn709waIYyfm8k04lWvOAqFdnABSow/Ypzhl6mz9n+9OptzPmCtIou
	mjyXpNN/JKoxnCOtDfMV1hzAhHtoHjU6jZfEkcshlHBcR06Oxq9qVoVbQIlQmwZ4
	tZ5yGmOOqgJAWpnRKNZ/r4sUlUKmAugAZ+v/jgDl5taA1ycXPDVeKhqDEpjx1Q6c
	Gdtn5/K57xYGv7oiK0l652CtFxr9N7CEvWwxO507oPF17AkJTxlkzk4vL7jbVRb0
	La3h8JsTYPGzlYBN0hv/DMsOCsoIPfZ/gAsxi5BF9W2dMJ4pqzsE+YaQ29+H22Co
	+mEF4Q==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7jjmd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:42:16 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so3115962b3a.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798540936; x=1799145736; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=EtOUWRXYOPEbhKG5cDbGrczQopaHwIFQ2qGckLa5jpe3WUTXNtFrbBGRN/ifW64dTO
         GdL3CUUcdGEoPP36qAS/dyXX041wFg6e7kcx4ptqcnDWZY3zopL3hZAcL4mrCrVwGYYe
         OHlM17492/E+d9uoDHSKOmgm9EnParTm1JbvNvVXEF0bMq54qt8p+Zo7HNRleMS7obTa
         1wIs7H9MJBEUmSUcPAf0ZIKEQbgHAXG/C50a3PEav26uQidrJM4U6NQmY0UstuDybNIp
         c0E6nbTavHDD/i1fJbXkNY2KbiMKkPYHCQIc7b5fznbesgQWJpEjcJcvLsq23fOPfGI1
         hMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540936; x=1799145736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=FXrxSmlqk55z7QaQJtXsphz+EC70tlW5XcjzkgifbE/vdQaChMgDISe/zH8QSkzp8H
         DsKpFqT1CEpn7e533RM8COPE0yvrdFMp3rW2TY3Lv162aeUDXEq46kOHB+9D3FS156xJ
         SsI06caysEONeuEud1hahE/S0bxIrBmPrRsyEi7T/oSceVmV4/wR6+eGKl/BVFwxy1A7
         u+6z8dLKOLiAxqx17km8megwT59V9UjopWXlJptIf3n/M4zMrMl/i00T03gYNecMa6VI
         72ydqA3klqWqIex7Agi3VdCbLPwuPBtMFpWCu6mQyZBHrqp1z6DY1pnWMxkNmPYQ0SoX
         ZHPw==
X-Forwarded-Encrypted: i=1; AL+hErEeI3UMVFdHStoYtpIooq93wU61C0XNy4lgg61QJQ+8SF6keodk5mnOKefixEuC8zUpNzOtGII=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt1OPmiR5N71MIkx7y9jVw3JKTrNGPXMQqZG1fX6bxG5LV5duN
	3FLLwxYkifeU7a5czXwV070QvmYcfu/jQljMqtkdFPSEPOSI5qDt9e36L1uT9Ql47CDyiWx7lGb
	BukKHHtm0q7vwCXXSonXJnL/MOP4kptGYPK31CxqU4Sjb+V3sFtyz3fJp1peqhDnyChM=
X-Gm-Gg: AZFdTZc3BZ8CGKVLz4ZPoL/3QzE1Y+rs64alB+G40PImvdb2j7b0Ptvz9rvJH65k12g
	ldH1QuKYjc0EAU0+3iyxFXDEc0dRGXyOM6ROmTwRMrHQ1rstoWCR7fU5C37O3a+juIlMsqf8vP4
	/UUyLFgQIzxBJIrKGvIHqvAl3+k9lRERSlE6xC99AZxcU65eOI94Hy8LKaL74UzppSSMtxUmE69
	D02/IJ33r+c3/wpm0bPPreE3Wp9Iv7zKbtERJD11mLDniXdxNqEzTmDCJV3esMzHtGP5jZxGF8I
	G2/fcpfjh8yrE959jB8aD2B2FJ2oJA1O1l3EUh4Nm5QgDlpwWYMp0o3U5l8Atu1TyI/8ufcPmzu
	ziLCir8owbxgEnwIxp/rXezYgvEnjjCA6OgCUxD0F+rRSK2vZGCSBmODyTt0DUAIQG7111S3Md0
	MGFNT3j/UPYztoOz0zb/O9OuceLRSuo/vfzoMHFvARta2nvtgj0GtfukzOKfb9spC41YILinls
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626505b3a.52.1798540935788;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626486b3a.52.1798540935263;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm22438046b3a.36.2026.12.29.02.42.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:42:14 -0800 (PST)
Message-ID: <8bfa129a-1d8b-4dbb-a8a7-3d8ce2cb7e0d@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:12:09 +0530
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
Subject: Re: [PATCH v2] iommu/dma: restore flush queue use in
 dma_iova_destroy()
To: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org
Cc: Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Jason Gunthorpe <jgg@nvidia.com>, Honglei Huang <honghuan@amd.com>,
        prakash.gupta@oss.qualcomm.com, stable@vger.kernel.org
References: <CGME20261127171534eucas1p1adc65490fcfb09b573d27aaa834f2912@eucas1p1.samsung.com>
 <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXx8eVykMmcgHI
 RmUmvQ/ESvRglfhf+teIhlyYMsAdASPmjoIhHmW6aMnOE4Gu0up/ZLoaI4NFC7NswHJlhXY3fRx
 8/6jYMLKV0HdVT8ds8ui3fkaCtrpMGA=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b338e88 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hD80L64hAAAA:8 a=uQM1mEoLSWCTNDJfc5wA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: w2DEJ2D8-H3j5qbXy-5vcSez0hTNaOzH
X-Proofpoint-GUID: w2DEJ2D8-H3j5qbXy-5vcSez0hTNaOzH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXz+VGxp/IuuAC
 abyAQlNkIp4FLgMvisdScqnI3GbBMxyFxw6wEgc5KPu8FbJynG440BvlOMpuATMWxIbSkEvjFm8
 hGEwblTnQKuMNE+5rr10xrbwlrIYiEVu3WvVSQpm7Z5ueRmvlooMVUy2PVkikXHOw+ReSP3GbLO
 9yekjKVMgWoSzZZ3mlhgQXIz188U4OfxycFhtBKuKdl2rHdbSnZu9pNZJnq6iWYag75acFuYYKA
 LJh6U1OUl9nnlj+n6euCozUiXqxQ9CjLM/c0cAx++Oqg9pXnq5XhKGqLPjNaOp6oFmYW+aLbkuQ
 NYSSi7WOu9E1N73umHqmop6UpOPm8hwUki9QX6vXd8D5uVpMszUYio4YU8uNp2gpuYpdjCOtkGO
 FnfBFjYD+SElOjWCOlHyySYVFOrSG0jvvveYqnms3wWD6sWj3YIiaCDB/oWMQVYs46qPmzIwScg
 cN9P3bp8Dmk++7GMNTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042



On 27/11/2026 22:45, Marek Szyprowski wrote:
> Commit 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop
> the free_iova helper") turned dma_iova_destroy() into dma_iova_unlink()
> followed by dma_iova_free(). Before it, the destroy path marked its
> IOTLB gather as queued for DMA-FQ domains, skipped iommu_iotlb_sync()
> and handed the IOVA over to the flush queue, exactly like
> __iommu_dma_unmap(). After it:
> 
...
> 
> Fixes: 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop the free_iova helper")
> Reported-by: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/20261125135120.1126571-1-sibi.sankar@oss.qualcomm.com/
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> The series has been developped with an aid of LLM, build tested on arm64
> and x86_64. Sibi, it would be great if you could rerun your fio test on
> top of it.

Hey Marek,

Thanks a lot for following up and landing this. The sequential 
reads/writes are back to similar numbers before the regression. Sorry 
for the
delay in getting back, was out of office most of December.


> 
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> 
> 
> Changelog:
> v2:
> - dma_iova_free() and dma_iova_destroy() with nothing mapped return the
>    IOVA directly to the allocator instead of the flush queue, as there is
>    no deferred invalidation to wait for (pointed out by Sashiko review)
> - dropped DMA_IOVA_USE_FQ flag and flags related rework (pointed out by
>    Jason)
> 
> v1: https://lore.kernel.org/all/20261127115849.2780625-1-m.szyprowski@samsung.com/

>   

