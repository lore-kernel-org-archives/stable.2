Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019356;
	b=jH2Xz5tW7eF5podA335zBgLvIfH8mQbQA90gBzjMm6yOSGjPX0xKxbBuMmSU6u9rB7Gu
	 aU+NX1epneKGwFnz0eNB2bx+L/+RB5zeTVJjw1rCi7eSGWErN/77tjVuiWobxzAorXd6u
	 UMlQD9Cvr4ulcfe80ReS4BF5uVeRDiX7SGc+4tL0rwFr3KKAwt1s8+7cUpL7K/y3ih+Zp
	 uvTLsD9AGNiMBx6WRe5vlw487+zRBH5s/gdzqRcQuOMTIDa1ejo5AZMtb9lvQFS+6N7Ln
	 rORFRqDeYyxuF92HxGDBfo/D7fvPq8GEfgRHehmdGvyQu80rdddEiWvVYRFwRFPpj7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
	b=Q216DZohtsf0duWxNW6yYjcupRF0ZaPngukdyfWQPuDvBhTvRHo3+DOoXTDXY7vOxWVb
	 zTA2ljqRNVos2MclxBEIga3J62aKVGBJvNpvVH8ofHczFOLYtP5rwS7YeK88VcUYj+e8R
	 IyvUYEqyX0eO4z6otWPrRZ9Pa+HOPOaI1nvSCz3t/8ad21CDOmncA90Gv4eP+pUw/oW3m
	 wGQsSoxx2aCY/2xTgYalkEvE+Ful9jeMNAMBuAG1DoXEvQs5hDW8tL9slz7Twa/jE5x8J
	 HSeiiIy/W0KLo3ffraH5yusGKSfQ+faxbYP+IwwHgf+1HhwJxsjdf2kLsla5EvawSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BTQ85Uuv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKN2bvxP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BF3606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BF3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BTQ85Uuv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CKN2bvxP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GQJ72653781
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:15:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=; b=BTQ85UuveSovF01G
	6zmwXOBtJiwUCDCvc4I2rQO1KrF5YCZyQ9dP9hArN2Zfo9JEH262hQffxI8o254m
	fVsnjJ1EOrXWWpZX8Mco5yECI7/Xye/SCpt4nodHNoG2mj/GC6zbjhXFI6GkazkW
	Il4WLZdQfaA9ljgFC3QzI0F9xoAi//x416lA2srcZGDfVT2aHs5KXxdYzeaC5SJ4
	gFatfJH2QmOqS/aAccy/iLuiuVNMhpvFx7ww8SpFH+TRv2ADtlta74FwpMNVpQ79
	0835ZOzVEWqaKDuqUc8zRIWN5DKF+13lO7tsYmSvLyIki7wO5RgJlxPMDdUDrJ2h
	FL3DWA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnen7be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:15:55 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so9845019eec.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:15:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796019355; x=1796624155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
        b=CKN2bvxPx/Zsg9NfWXvXTbqie8eZ28hCgmfv7k7xVVw6Gegmf3LNeTFhSjEY6ga8AE
         p++tm0XDAcCLvCdG41fWvQd6X6QgTAEa55in3rYWuF63vN6SZgczOwhgiDyeZBMsyXwB
         CwEcKgqyaOu31J61ZrroR6qgWxjIOvHFaEXKqThzn5MV2Olk1jH2XQtfKwMDEuHsFYmm
         iBceVg66ih8OBHAWAkzQqI+83d9NCaCL/woK4xag8YRfjmrmPVPX21CQ4gxMNvnSvKuh
         KDgTNO/BwLSPDfXDh3gbNO9XyTKnEo76mOX4hv2mEb5oN7O4CHywgpTnC+8BSDR2Mhe7
         Ldjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019355; x=1796624155;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=af4bZLaQYOf4llb70zdhKPEtutvBgXSw1y+XeGnL93U=;
        b=nPP4/VX1VmP1rOwk+LTS7CtzF++nbhe0l7uhlLgcGYqHMTnvJBSSXlp2R79mdugBdS
         +5IGAP2dv6eB72cl9KWSCV34prcx3bpY4QswWugTBC7pksUcbFLmUJRR5kb6kaifFMw/
         EkDWH6E6G0BCcnH5aD68JJSLwcat+kss8E28sH6ERRVcuTJlZ75c8V7o62PJPJTFpur4
         PZbj/LA0JrUrRTQdQ03MayNixT+Pz71XCJyvhsTT0mE+rXhUfr5cLM4goeeYQehy6Vd+
         teV48J1tYI/MbggclLrPgCvGNsZmgmKuPh193p5PoNQqo84ZqSgFL60wlG+IjFKX0WiI
         1DOQ==
X-Forwarded-Encrypted: i=1; AL+hErHPA4WCvVAHancVVNNquGZ2evjflunbgFb4ESok6sDTculudGKANFaGJpSpxw6JcChgMkcy090=@vger.kernel.org
X-Gm-Message-State: APuU4Z8i5y9hipVcehtgykcJ7oGALly8TFvpB7iG4x1NTBhFCok8jQj3
	MxNDi8LqayMWT6hIrFTery65yoJw6+Nw5ZoL+H6sZF44kLJFBtyhuSeRmtz30ilHAKdtFZNSejn
	dCWQK9G+mqrTR30I0IIrPB8wKQoHdSieX/l3v3J8mKxKpQ8zZGKLr2n1kH6c=
X-Gm-Gg: AZFdTZfJYD5Y6S6ybYjKnwh5KnojEoMBvir3eWrsU5C0VyEgPi00VoGN2q+EBgIY+MY
	wH6UzygjOwg7lhoWOSCFP7vX7DgFeQUcNJUFiC80AtqYo0Av1ojsM06FTZXNDTDlY/MFz17+xZd
	zx7MvkBdeNSIJ2U9mf/QXvXICH3NsuCVEaqGXA6IH0/xAtdcDy9dSlanN1NFcBIz9fxsl1IF3AQ
	uXu1d7JxDhRA5PzbjgPpf7ezUTjgWfbVnV3Eg48b+3iU0KU+YIH+a6A1SGqfXTKJmTTy9Qnte1q
	s2xmRLKjrakaatT55/wboUj/0N5OXVm25cDKJPGOI5rwjbB5hExWh+GD+ppPX0tPF3u4OPG/z4j
	oF1F3DCrYJg+XuxxtIzshFP28kx9oViel5GcsCwz7EvQKNyJNDc1ppNJc8ZBBtGZ8XBYGgJbzkI
	8ahq+0nw==
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id 5a478bee46e88-386a4166fdemr26143006eec.20.1796019354539;
        Sun, 29 Nov 2026 22:15:54 -0800 (PST)
X-Received: by 2002:a05:7301:a0b:b0:386:a416:6c91 with SMTP id 5a478bee46e88-386a4166fdemr26142968eec.20.1796019354018;
        Sun, 29 Nov 2026 22:15:54 -0800 (PST)
Received: from [10.204.101.12] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm101251364eec.6.2026.11.29.22.15.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:15:53 -0800 (PST)
Message-ID: <83a84eb8-6f79-48b2-a1d9-7eed94e9f4c7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:45:44 +0530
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
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
To: Bryan O'Donoghue <bod@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Honglei Huang
 <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
        Alex Williamson <alex@shazbot.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
 <CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
 <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
 <jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
 <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
 <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: uJ1MH2SlQknMxCPGH6z6JV1eaVH-nOLo
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d149b cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ly1iAhnK1ZzXGD-xFiAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX0twhxkCPOt9N
 zyCDHJ3NmhQsZkIcf/sPqoix5Mee/0Hoo0wngFUc2YmBt9+GcgKuayXfFbuJeWw82TfFD7A3KmI
 cEtXXboKPk7k7lzBFRrfwvKcZepIC7rnoN3B+pXLP7lckxwhiirEt2Tv0Rxd5XFeL+hbbcMg7ki
 z2gcQdZexIafEq5yX59WqMKGs2Jlv46HQNJVdWvIrRhBkxnMDT0dYzKRxPJfAMZPxC0VAwg0amc
 MKP4gp2aVuyxxSEOyTeG7ab6Vzoboc38JfuuhGXGIubcwRF69FPUH63HaV2+VJe5F3JqaXxvILf
 vbZ5CjJi8QH1fqUUuB0wM1tf3WNijYzNNKgGbPxup4y8QIKOMxa+2LyEDxHqPO3xDxeKzr+CIFA
 X/uiVYDSb4lg6Exb/CMJIIfZK6RGYZ490dHCyByzC2u7p/AMx4ipkTcjok19adtt4YHAydEO9eC
 UgS+heqqfqNO/I6T6vA==
X-Proofpoint-GUID: uJ1MH2SlQknMxCPGH6z6JV1eaVH-nOLo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNCBTYWx0ZWRfX9sMEZHlNOiaY
 pqp3QPkCtIGptSQivwUX4XzyRh1ucDdjn1YT3jJuBA1zeMICI3Ylh5IqZP2LalGH7NSks5wpGzT
 IvKD6haaoS2sTo7CTTwPgjijdvLPQ9Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300024


On 11/30/2026 6:40 AM, Bryan O'Donoghue wrote:
> On 29/11/2026 14:19, Vikash Garodia wrote:
>>
>> On 11/27/2026 10:56 PM, Jason Gunthorpe wrote:
>>> On Fri, Nov 27, 2026 at 05:21:35PM +0000, Bryan O'Donoghue wrote:
>>>> On 27/11/2026 14:29, Jason Gunthorpe wrote:
>>>>> On Fri, Nov 27, 2026 at 12:58:45PM +0100, Marek Szyprowski wrote:
>>>>>> The IOVA reservation code compares dma_iova_state::__size directly 
>>>>>> with
>>>>>> the requested chunk size. __size is internal to the DMA IOVA API 
>>>>>> and may
>>>>>> carry flags in its upper bits, so use the dma_iova_size() accessor
>>>>>> instead.
>>>>>
>>>>> WTF is this even doing?
>>>>>
>>>>>        Fix this by reserving the 0-600MB range, below the boundary the
>>>>>        non-pixel stream cannot address, using dma_iova_try_alloc() 
>>>>> so the
>>>>>        IOMMU-DMA core never hands that range out to a real DMA 
>>>>> mapping. This
>>>>>        reserves only IOVA space, it does not allocate any physical 
>>>>> memory.
>>>>>
>>>>> That isn't what this API is for, and it isn't how it even works! It is
>>>>> pure luck that the first call to it happens to take out the lower
>>>>> address space.
>>>>>
>>>>> We even had a long discussion about this driver and this need in
>>>>> another thread and this is the hack job you guys merged?
>>>>
>>>> Have to say I wasn't aware of an objection from you, I don't think I 
>>>> was on
>>>> that thread.
>>>
>>> Nobody ever shared this insane thing with us. Seriously, this isn't
>>> even remotely using these APIs for what they are for. Nobody thought
>>> "hey this seems like a creative use of APIs, lets ask someone" ?
>>>
>>
>> Sure, its a miss to add the maintainers of the file which defines the
>> api. Relying on b4 alone was not the right approach. Noted for any
>> future submissions.
>>
>>>> It would be possible to reserve this IOVA range in DT so given what 
>>>> you've
>>>> highlighted I think this and the Iris commit should be reverted and 
>>>> the DT
>>>> constraint implemented.
>>>
>>> That was the other thread, obviously using DT to describe a hardware
>>> issue is the correct choice. But there was some problem where they
>>> also wanted to split the SID space using DT and then the DT mechansim
>>> doesn't work because the whole thing becomes too hacky :\
>>>
>>
>> We discussed this earlier here[1] and concluded DT as the right place to
>> address this.
>> The DT approach is waiting for the series [2] to land, which should take
>> care of the reservation in a definite way.
>>
>> [1]
>> https://lore.kernel.org/all/c7b956a9-d3e8-4e18- 
>> b780-5d08f5cd2ca1@kernel.org/
>>
>> [2]
>> https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-0- 
>> d90486973b73@oss.qualcomm.com/
> The other direction is to have venus and iris register their own IOMMU 
> domain and then the address allocator they will provide places the floor 
> at 600MB for the SID.
> 
> Jason, do you think this is the right approach ?
> 
> drivers/media/platform/nvidia/tegra-vde/
> 
>          vde->domain = iommu_paging_domain_alloc(dev);
>          if (IS_ERR(vde->domain)) {
>                  err = PTR_ERR(vde->domain);
>                  vde->domain = NULL;
>                  goto put_group;
>          }
> 
>          err = iova_cache_get();
>          if (err)
>                  goto free_domain;
> 
>          order = __ffs(vde->domain->pgsize_bitmap);
>          init_iova_domain(&vde->iova, 1UL << order, 0);
> 
>          err = iommu_attach_group(vde->domain, vde->group);
>          if (err)
>                  goto put_iova;
> 
>          /*
>           * We're using some static addresses that are not accessible by 
> VDE
>           * to trap invalid memory accesses.
>           */
>          shift = iova_shift(&vde->iova);
>          iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
>                              0x70000000 >> shift);
>          if (!iova) {
>                  err = -ENOMEM;
>                  goto detach_group;
>          }
> 
> Vikash I can prototype this up it, reverting Vishnu's patch will bring 
> back the reset and the upstream code now relies on dodgy behaviours. 
> If iommu-ranges lands, we can go back to using the default IOMMU domain and 
> drop rolling our own allocations.

What's holding up the iommu-ranges patches? They've been pending for a 
while, and we’re waiting for maintainers to confirm whether they’re 
ready to apply or have any further suggestions..

> 
> ---
> bod

