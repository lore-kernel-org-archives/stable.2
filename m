Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027396;
	b=tRwmoQWZvseD7pEuP6fyhff++Fts7jnSeMet9g/QYMQk1GfpPB77AopmRYuj6yDz689t
	 oj1d2VNDmfc+eQYdWiqXfKMibqxx0fW130UscyH1fMNdcGogZQIEbU1ngG0qFMl9ohWrO
	 vFVly6L10vEc5c6NrbIfvh6OOPBHUEs8g9AQnN1pP07/v4NyWPCVMixYdya4zmITY+t/V
	 2GkUm38bnde9qx0rW8+i18w+5efp+sa2i0ANBqiGgTVQPdz9x5JGFohtl7sF++AwMJ2Gc
	 s/cYMPOAc2RoDrRhIpvgsC1iW8/qGhSKrB6u2kqxTJzLWq2pp2wyC9zfeWW2KhtYr/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
	b=B9s1nLUv4V/zim9KDZdXQT+eNepOx2PTitM2Gv6j5Joe00MLz5gdrUmkH3CBBh71H8lm
	 x8ywC2ANkk8YIaMKkVmNN8PvXU4X9yeDOA3aCK+9R8uzDjVKxScZLaFENuUZzhTOvF+jz
	 STbNItzceix7C3bVUAjjEimVvuiPS2pnIc/jzJVx4o4deQFe60d8DL7yRxDBbaNj46tie
	 CMf2cMCAPB/j8OHBZF3p4pPJlF2/gfOeR3Z+72x/oemrsEDLbVZVvTUgMaKw1QWOIdasy
	 WEVRk5JFKRNs8G0EcoDFR4AOghMA0WnSh5w4us1dqiVWWPNq2+68O5/i3laMq+qLNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RX/mZjp2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kuPoLfeQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B4A606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B4A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RX/mZjp2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kuPoLfeQ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Gbtk2449172
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:29:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=; b=RX/mZjp2rNG3e3sT
	fTANgrWoEcNEByLd8D2PcH6yvCJxLLZCyxtdSMjJ6UmceMZxeBMaxhJ3SUV4KvSe
	6IgR7B+Vp9C6BF6G2NNyOlERycv8m5vyOiTuPqnni10auQbUQRW62c9o03WlNl4s
	P4+xDxSikuMARWcAc90svQXxBzlXKUtP1ELjKiYMxfEt/J5ZWFaEImK4jUWr1K/f
	7TRgm9bM3M5rpuZxCwDi7spw4GIecqaAmhcw/SOTUr266uNwy1+5tomABD/z0IcO
	x1UuoHqsMUfT6ptLMmddTDjkBsJNQ2d9O2Zw/kt3o/Y8FwxFYmQ+fhOztByagtAe
	oezeGg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgp6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:29:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so24822001cf.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:29:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027394; x=1796632194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
        b=kuPoLfeQS05yu38Q2Ytk9HZ/YC5a3WqHUAp9oDuYro0GVf/4ik8tB1tcNQ7KSSy+i9
         6NtDNNAM3HoEQ0kRjMWCkvJSrAdZRDUCNLC34DadGt7pujDYZbfNKiN9d2QiQEYWQu7P
         /l8B3soZhQolHMsQ0TfntT8UINWLYsyk+COdmIOG4mKxxshvZTtuh2vs6r+Yh4nhSqlO
         AWL9HWjwcqhp/LoTsInnDcX6FpGkN5fQ76+eEkW4qERiRGdJfxb0OoR789KU/LWO1ag2
         mnA7Sdt2LjoLPiThnD/sUVsSWf//D2ISrNPcMj1MCKKCWgwgRVs2Hbv5mz/cXInj0iUR
         2zEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027394; x=1796632194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysDah6TnaAqYwWS3z454+PmSf+arV50PPrBOzjkTI3c=;
        b=o90U2G1tsA9WaBDIjYzIciwDri8M5svGcfTFO/HI8PMGrPGH7J07LIjNo06ufduVLL
         CopZyrDNhzuIIVPizAF63CNDcaae0Qhk0R4LUpxESKDdsSA1gkQ71I5bpTsJfdTC6k4H
         ousXvKzda5tUvUvRZ8cJCxtkR1+pXn1plRfX8dBgJGEpprKaw80k2zfWAHQyGRAbTSgZ
         Psm6a9p5ngS5/SAY0bjQVhSgfh9PEaO+H5qlyJilMhx97GBDLwgXRmJwDBSlS8ifKeF6
         d7o2Hi8en5lham6xp+IwuuU77xQ2DdI7tb1Uru6+ka+cklttEOnZn6eOrOT++vQ4EgSL
         O2nA==
X-Forwarded-Encrypted: i=1; AL+hErFgJ4QH1voaD02in9NKD3z/I0Mn9U85u9jlb0vYNSJx+UbkdrGNL+OKQGavMUp+OHMBmgkmGB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LwtinFIhgAlPdNnMxT5S1XJ3dCVAqyFKVa3JVVM8ACcdmlhYC
	vff3QQ+Eocp4zm7PO3eS4JUx9wR6hB9NmhdCtikEyeNvfqX6wgINIWwf/TI1VWLt8Dbjpkvo6QA
	sa1jH47YJZDMYWSpEbQ9aALkDo3++u3QC7SLVE1fVIGoyrPVRAj5DSUyWwoM=
X-Gm-Gg: AZFdTZciFde14n0do87aL3isTi5YFp1eBirzZrOR4wurDAYwM2sv9lxgNsweeFWnr4T
	vMoyW2jqC90yQ9x/9u/878DRy4uecdMonhaTydTdplDo2CnlMUwxg0e51dXPYLP1qEozAipPEoS
	/Pz7RxNGNtRnhCVtOHOn49GRH555U8jElXZi4f7kKaltQ2ifEmk+bpB2wnhrvW12983EfVMLg4a
	o1+whCzVgDB7O2TUnJ2Vg8F1c+eKCLGCpbNXLoA0ILwgLKcUFpNKU5ksg5KrfvdoIKRky1gQfdr
	Jare4tw2e1LLNB1WEWB88JFooRtOrLQGseZuRbTDS8uI108ptZ+i5PGiq9Vb7N0ZunbbSo4UXGG
	yVf6I0i/NRMe1DKCY95YFhPA41SxQVHHt4KdVLP533hYZNaqC4k2pBkX2BuksI/dZYezDTM4=
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr574965311cf.5.1796027394036;
        Mon, 30 Nov 2026 00:29:54 -0800 (PST)
X-Received: by 2002:a05:622a:ea0b:10b0:55d:3798:5ff3 with SMTP id d75a77b69052e-55d76ad4456mr574964961cf.5.1796027393602;
        Mon, 30 Nov 2026 00:29:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed607sm1122695066b.77.2026.11.30.00.29.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:29:52 -0800 (PST)
Message-ID: <7845a147-a666-4c50-a58d-da39c3bd46a0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:29:49 +0100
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
Subject: Re: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions
 against the GPU device
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, quic_kalyant@quicinc.com, quic_vpolimer@quicinc.com,
        quic_khsieh@quicinc.com, jordan@cosmicpenguin.net,
        konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
 <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: IXhMNugAy55hgIc8Vlm4bGS4WFKRrQvd
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3402 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=cI1_8yXEIzFkfU_PD-IA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX5y+BeIyGGsjq
 RIi6V6J1/qndrRmCv/XPu6jZerUTmPDIzopVLczgmzJRtbQkU2b10kdwVR8+4pQ5CyZkfrUYRwj
 TR6SonR6tFUEn+tsyHhKYF1ItIqcF8k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX6l17gSztm7lb
 EXKtj3puo1q0TwFlCDSO05QYjKoakO+FIb/ZzmHgEoRIOdkjGR4mhjUT6/Ntbau0juzIF8b9FVy
 lH/JxAfKWs6BYcD+CmMQ0xupEfK/+qvLad11+sS+kQCDwrw3RO0tNR2S1Cp5rQCjM+GZIzQRnjy
 BkPhUl0ly9OyiyIFqrf9ENNgMFkLAfRGIRakWOMCJnqsIJFFBS8h6uJ6mBUdMrvMA9LUKEifmXA
 boVt0/SqMtpmQRtjidTwGSU31LZ8ApqajyhCQsxGfnfM8y6XAfJxwr85vVmCU8q46vbzESKv6x1
 oaffNCT46MfaYawFWUJjNUV5QycQlHxwspN1rkaSPM+sekId60FyyNSKMpN7gVq2TYDHUOShXtf
 wrpasykx2+zEA+kj9F1Z2dAiqy2542OKQeURi1iBhn+pltmXuzv63C5wKn75O9xV/rvTc8MdVP6
 o9OlI2ONnlIK7MlcNWA==
X-Proofpoint-GUID: IXhMNugAy55hgIc8Vlm4bGS4WFKRrQvd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/30/26 7:55 AM, Yuanjie Yang wrote:
> Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
> the rscc, gmu_pdc and gmu_pdc_seq regions with
> devm_platform_ioremap_resource_byname() on the GMU device. That device
> has no driver, so its devres are never released and the regions cannot
> be requested again on the next bind:
> 
>   3d6a000.gmu: error -EBUSY: can't request region for resource
>   [mem 0x03d50000-0x03d5ffff]
>   msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19

msm-next currently carries a patch to bind a driver to the GMU

Konrad
