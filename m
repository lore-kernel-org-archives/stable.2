Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880047;
	b=bYOtoE/2pb593wXhf5PzeGJlNZtPeMw+OZ20FuKxzohGBm5F0sapZIIgQWHpHgTcn4YK
	 baEB7srADvL1s1dCBfUX0DouM6eMV+mzIFu3ot/dTaw+xF6r9Y3Nspe4eYxfAXZLxWoRo
	 P7eNfFaYpEJzv5S2FBbosZ1DaNJJzgv82yQXW3hX4OGZ1h7NWrlYQgjCAseQ4BXG//g8j
	 2K5F+55ukbBh8b2VXn11XRdw9avsEFaO481O3ZHWMU6BL63OrH4ISE3OljU/thAlF7I56
	 8tN34/p6ihFno95HFnc19nVJRm+JDLgENiop1U9/rhqIxsYgCYlrxK3QvyKZ+iFlV3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
	b=RLKmE55nM7ELsxjywNNjwPVzanWpiuKr8IMIiwuY7aWw/ARdTeh84uPG331vbkQXstts
	 T1ZpfyEgGUDgAlGN+L5HbyTooBJSqomv/XjYxOmBiINCMn56Ps8ayRaXhV2kq2y9+5VLq
	 h9uTEO/Vyl2a53RF5/nhiNzZ4foedzAjc94134d+lTS9iny4Y6jPLpcOVffUVo2H3x5tB
	 b1PAUBcITv1nkUtbHpYnfvyhhsONJfIm4zlaKqtUBqkeqSfrwfyQ7S5bjS9y7TO1cRlse
	 CSngJGZYzOck7jWdzW/Zp4LIHfVCxbQienpZekyXrTLqgHt2b+6CzY6N/iarou74gzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1E6606A335
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1E6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AHHZBCau;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ppf94LAi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9NXkvs1064104
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=; b=AHHZBCauWEEtYAMM
	OJhHls+WTKzTsFzvQZvsKrM/mJ6W8LE274q7vu6vS8crNjt6NVJgVOKzkp2mVq1h
	ARVQwJLvNzpZVKrNBY7wFJzth6OJZE1qOVSY9qXN4NuNh1GtCzzwr8EsOR1kECPx
	6lHdlXs08CkQwlp+DEXRydoDTa0zV5R5kBCwTT0jCOyf4DixVOI3o3IKhTWi2FeP
	Y3IoQmAcoMexZLsxeUKVuZRT1hWvjn3gLP2Gfb84To6xCH4uEkrj9GNuDajYgLxA
	gzPGFZqDfx9Cc9r7ZmH95RA1pm6ZwiydnPU5szA80g1co0jgSpYs51Y7A/I+p/ml
	bFylIQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqv7ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:20:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so3791765ad.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880044; x=1797484844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=Ppf94LAilOPlNM4j2zeeTKj7B4N2W1OI822RKP+QRVa2IzSBktjyNY8/fv2qXwCTE2
         h7y4IOBeCeKRMPlQmC9aQMjocRf9y3fDXOjji6GM+yt8ZgnHVTQ0hqwkKbpEJokZ0D+K
         GrgbYXufIXQOZijJuv14X+jaMsbDM8NhKKlexHkSiKgn+nfZ6ZQ0Y5b+9mv3+xyd50ub
         SoKLJT/NI/MBhPRihUSA2UvJxQ6VTGjZOJ0ymqZWmnqI9Mf9VjtSRSgXWy1qXvb3AmsB
         nP9N7V4lT6N6AA8/8m7ShaEjA+sySdTY6BOa7KjjEnvugZO1wFFd9T3XSmTujyprF0hO
         +BfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880044; x=1797484844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hizANwpRzvvbVPYOXTZDrRslxjvr0GLhbIcAdc+SJTA=;
        b=DsolPAU0dGyB4+JhInVkQ1Lcwa1hk8QnlDwZmMthdyraPwjtHmyLVE9AaoO0RL9Udr
         7GJJmjOgTK7k3VrBfWbnYOUg/ByJuMBfk3Ih9Es1Yk5YNbSHEImGJbqKMvar4I1PzZa9
         VAbZ9DNKSvNJvR/szbYValkzUyOY+cZuF8f2RkI3TMTzDWQWLeeFEG4ZbL1nUKimAMth
         +qZLGaZztw7FHeSYPWQEJvBx3dUP/KsRFSXDLXIZzDhn/e2MrraG5mjyA/t0nbRnENVW
         lZw6GxVRvoOvbSS/2Ymv7ACuwDlqFKdPdYVfMFFhjfdzUZrCmNIGNl2DHcQ477moglwG
         /JSg==
X-Forwarded-Encrypted: i=1; AL+hErHvTRpdrReWAA5SoLnBM1UMCVbb02OeR37DjBJStFfKyOiNjuUjP+Yr5LbNSi7tRfmXnb+e+6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkn0gk0+vRpG1iDTkxet4r4uwK/EHLiUR5GwD4XnrsuPFPjrZd
	o/RSjXuw+ensVvZwmfVqk4rqELWbAkS7WP6rsmwVUrWCTSEWq0CdRmlwE5RMw47zkk7kA/PMokU
	JxJIe/6mgpJffaVBBIpBGIA8UdKJ2y1dcaFuHHxdeihPd/WCLae3c6PPYMrw=
X-Gm-Gg: AZFdTZdtMrZDchApdhNQ5q2hBV7JOZRPKBjGFQbEFlq4nLrVAi5p75GOg1BGYmNJ0pR
	NH5Gm0DO2LkaczEVGss5Q2COeZOWp+dAIVioiSzCg09O8Ks8JsAKx+x++Jzzz+94dE+Qb+5Ulnn
	XSbaNRqHXBQ7T/hq0Cx11J6MpbUyUdLt+a0GqUe4ejc2VzWdMAvzaHCZZFLzubYtIl7xa2fNlKB
	9oqt30BfBv6Wlgkb3KzhZe+7++NjLEj2/L2noVqv47OJYNOKgWXsWTsAa3AwtF7nygzBOorrHUV
	BfJDXezc5C/qkxYezDowIBLmaGrZLB5jlN6rhH1jIkaILWNJZq2VTYxN5pOt+TC22E7VrhWQr25
	yPW23XcWz5K9qSlQpKj2q6KDKj9d5OQSnKdG9SjbWjdC9pAyBI3WZla6Sau5UrESEo7oZh2BQbE
	ItDvGkxlSr3rn+RYoOAlY=
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52256075ad.6.1796880044467;
        Wed, 09 Dec 2026 21:20:44 -0800 (PST)
X-Received: by 2002:a17:903:3201:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f42c3413bdmr52255685ad.6.1796880043919;
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Received: from [10.152.195.205] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5872sm30478945ad.25.2026.12.09.21.20.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:20:43 -0800 (PST)
Message-ID: <41947093-5fd4-434d-9e4c-6b0d2f77fe23@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:50:38 +0530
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
Subject: Re: [PATCH 0/4] arm64: dts: qcom: ipq9650: add and enable various
 devices
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <axM8i9ZuPp2m0Bef@zenbook>
Content-Language: en-US
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
In-Reply-To: <axM8i9ZuPp2m0Bef@zenbook>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a36ad cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pquNMGYyqBtphdk21qYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX6NSQbbqVGQCM
 h+XD5o7onlBsn33cypgxOghMMolIbpLGRv6BDlRJ8n5Vu2TUhzoihd+TXB7jDTynccCfEWiI6b/
 Cnp9IFI/1BU1uU2Jn6P+kunheQxLwlA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX/dbaqi4LYWv4
 qjHz/Lp26mfqzNU7Q9j+wjdsH7A14UVJmvaYBvj8CA2fUxzlY8XZs/ECrOKVNKLMLCIvRZ09iAu
 JsUZCNwp6Sl2783JsL+8z2tpv4sf2GDhHQwPTCGK8o1qJemUwEaj5BIVHxHBm//zBci4s/Lt6DG
 wsrwZGbnfy4TPd1nS1rJjQVO0sll84vqY0cY0vKAb5UoI2HRbJYZijQyp6lrp1oLvdq24ZYrTk+
 Cx4SumoGBf2Kh8NlkL+UjfFWNUa8NPojGRLwBUdfkqGFClCcMrb5M1q/dx/QJyvTwl+d8kboVDi
 Nlx76WkngGhU9THN9h0gfUhhL7mTHALwKgwRN81vROPdesMrcYhy0g50rzz15WJQ+U8nxWfIxfb
 kcJQiMJHzuza9lZ66UcYqmbKyXlEMg55lahhrviDgfoliLClYeLVbOGeXR1/9swL0ZZX+t1ETrx
 PG/qVq2/53FADoFXqTg==
X-Proofpoint-ORIG-GUID: JCIOYs8KVIwQb-IzsHaLUW2U7X41Mj30
X-Proofpoint-GUID: JCIOYs8KVIwQb-IzsHaLUW2U7X41Mj30
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021



On 12/5/2026 3:50 AM, Bjorn Andersson wrote:
> On Fri, Nov 20, 2026 at 02:29:05PM +0530, Kathiravan Thirumoorthy wrote:
>> This series adds device tree support for various IPQ9650 peripherals
>> and extends the RDP488 board support.
>>
>> It adds QUPv3, download mode, QSPI NAND, BAM, CPU idle states, USB,
>> DSU PMU, LLCC, SMMU, and eMMC ICE support. It also introduces a common
>> RDP488 DT file shared by the eMMC and NAND variants and adds the RDP488
>> NAND variant.
>>
>> Additionally, fix the incorrect TCSR mutex address range.
>>
>> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> 
> This would add a bunch of dt-validation warnings, please check.

Thanks Bjorn. dt-validation warning is due to the prerequisite patch is 
not merged. But it is available in linux-next now and no more 
dt-validation warnings in this series. However, Sashiko has some review 
comments. Let me go through that and post the V2.

> 
> Thanks,
> Bjorn
> 
>> ---
>> Kathiravan Thirumoorthy (4):
>>        arm64: dts: qcom: ipq9650: fix the TCSR mutex address range
>>        arm64: dts: qcom: ipq9650: add RDP488 common DT file
>>        arm64: dts: qcom: ipq9650: add and enable various device nodes
>>        arm64: dts: qcom: ipq9650: Add RDP488 NAND variant
>>
>>   arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
>>   .../arm64/boot/dts/qcom/ipq9650-rdp488-common.dtsi | 376 +++++++++++++++++++
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488-nand.dts   |  17 +
>>   arch/arm64/boot/dts/qcom/ipq9650-rdp488.dts        | 183 +--------
>>   arch/arm64/boot/dts/qcom/ipq9650.dtsi              | 411 ++++++++++++++++++++-
>>   5 files changed, 806 insertions(+), 183 deletions(-)
>> ---
>> base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
>> change-id: 20261012-ipq9650_various_devices-fcd1e358cd1e
>> prerequisite-change-id: 20260820-ctrl-6015e1503b24:v2
>> prerequisite-patch-id: 648145477ef49e49ea4eac0423acb592882281ce
>>
>> Best regards,
>> --
>> Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
>>

