Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239922;
	b=ai2C5x2k2DXQgIUIEwWzwjvpW6tchlTgfSu2etedsfOIVrShR1EVCN7NXzyjGOnOJEp5
	 AYNf/1X+/N30NXWJyeBkjFwnqyE+KufsIuSLUfPLgsig5BsRKTsLJicZHEiHng5bebGOn
	 d5YTTzfYcQ8/KV9jwQVVQEO4+FvXogCiG1GfcipghzET87DEnrWqP7CWuv/0yy5q0POVg
	 2PUoMvlwN1M25ET2zE3IBf6h9yO3xy0h/+9lZ3Rvrx7hMDMOLhpnLE12sIJZWbygwY2aD
	 rInPSVlYFu/jIOz+n2g8Ewib56NTxlY2ndibOn6j6NP4m1dq8aAMBRARQVFfcAGbgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
	b=4awE3Ydew22IuNaA5SWPDqYLkcEHw5mRBMK1CLtoB2cSAxptp+HUZ2jdPUJefpuoE5QE
	 CiTrJaELxi9toHk37CBpkT+t75gwmwDvp0DLZKBAspz5f0X7czekVlZYfLnLUHdQF3gde
	 12tQe/fT/Uz+DGAXi/0Yi0sAQtqmHilkoX3C+/iJUOAZlM7JSUSOPseYOwoqmbBRtK6w4
	 Wt/ur1t70t2fxhQ87vSr9OT+bwQwlfBDlWCW7Swc7rbKz5yIhYNiqGhS4sw3r1Ly84Ezx
	 i6EQ0nNl34dceMnvcoZStrxbAOC4VVwfNgkdUPYfj6iY1i1tmNuXlAcl9ikAOD3d2HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HicB1G/M";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6624D606D18B
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6624D606D18B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1LuXug+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HicB1G/M
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V8UH115298
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=; b=L1LuXug+f8nAHcDJ
	wuS0qy8jHgOsOVrz2ch0zb1yge6Ap+mOsQe5DhKjdujB3JYsktIadIFg6tv7gRNV
	pgIYSbWrrWyLLcjD9mU5J3ry6lLlp3IM1IdIzay+NK3eAAO8js/6lw2cFOX6F0Ii
	r/FUjiNSBFm1F2VEF1tOSUJ/GrIK715q0WK7XtN7zK9RZHSpIz9IVNTkvcigzqcW
	9TKBWXJoInPMV6zVodSC3TJiP8LAso9qNWi7jT+Xi6hihTbGgIFyCnV/tFOYs95E
	CJyhMp+kvRdexAiHCRHFhMj6jrkzwMSw8ezgteohVXwzsJPo4CXHxAzh9wH+q+O0
	NstWUg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshffd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:18:40 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ece5baa1eso4915591cf.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 01:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239920; x=1797844720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=HicB1G/MIJm25b2ABV+972ZvZ5x114NDx8B2HjboTta7A3xoNJXQbNaovDIQky6lDr
         ant1bcEhyAh5peGei0o0ci42BQeMxwrq3UZKV05nn40KlatHtmugcU+CdNaHMzvCoAlC
         xazIYxE+NH/4oBxB7g4f+eEUYHd/2IuXZtAIevKmvi/ohNvgsPrWs8MqjVm+CNkVEkfo
         7w8BbRUWNJqLHmsU9CDwBb+qgn9QWiC1EZTgQRYUufZVMOTEXgxBE1M4YJI5L52uPJc2
         feKGP5Q1zq9C3/zqQAe+4osLdD+Gjdgun2mze4ZVquRIhiui8o/LZA1lifTPYLD9p12R
         T9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239920; x=1797844720;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1bNukOXTzevLwsaiktabuCYoRQ+F1V88fWzM1zpedc=;
        b=oBZLbqW99qApXsmiZLX4L+3AAIqNkvZIoCGGwFAY5MPsvHZOvsTDZ89oRd9Fea8NlZ
         UrOb1C5+1QR5xBCaG/YqqfZi/LV+a28P28MQWrlH7A1/fw/+wHXX5FWSocYspwNc5cdb
         tUg9CVyYoe16FDzjm8YWRJCuenweyJdtYA4ZqUcVMvjJXa9sz4LBuFaaJdhxBBrv/yWA
         VmqCU8asahPYwtXazQQduumd50YZKnt2ADqxMSPRh+do7dpdALF6n1gYpTLEmjxo4dVu
         GR29zNrxfKu84E6BGP89VPOQspvCcpVJMFMxua8A5/VM4PzGp8HP4Ba1KrSjh5CiKO7o
         viTA==
X-Forwarded-Encrypted: i=1; AL+hErFH3mq71v3Ue54WRK6jeIvJHt0SFOpx85x1Pjkjg/plAEmxcUtN2+aanYbNKYgUHhJRO+HFzuU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dOFslg8d5nQ/mzFY8DQO4NjARdhtIPmabZU7d4v6K5kCromas
	B1PhokL8Ir2KlafFqbUlNrYElVGcwTcj5dXlWBuDW90+TjK61CpZxHYmOczAgHfLEy9XFbGAe3/
	fBJbCmkN/0HvXFb4OBWblaQWJk3FwkUVFeiLRo5QpFI28ofJIO9qrMHqV1aE=
X-Gm-Gg: AZFdTZcjb0kgUyBjoXW4C00FcRndNA9Cp8UCvzzEud2sHJ+Axdlvmal4KuTuqvNnaB+
	kyWZpp++Umx5XGTjN8cH6CCE+EZxnmC0sN3Bb7Jq2gZADKVq/6WtE1fZ2bICHTzMdJBWo5u2++N
	JliXe+4R1cgv6bj2cbD64/aKwxt8R8HxVsfZd+rJT6RmOY/O/A68dTlwY745UAzM/YTpnO0y6yR
	0Mx7mDiaXFt3ZPeHguL2FO+xUfrFj4Z94jUPIgXMY3GmPeF6VFI+eC7kr5snbodh7nuyGEp7h/r
	V9mVy8SeEGzTj+Wrna0M2Ran2cUEtIdye1fZOhGA3H/NT53ILTWHjAOnZJttXMCISj3boFjTsUS
	3iI4d3OYsebdVdTqprYfCd9EfJQIr7pYJ0+jIYSHVqBM0lEg+Eu6je95vwhv8IiWL7xsbviA=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329391cf.3.1797239919655;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr108329111cf.3.1797239919196;
        Mon, 14 Dec 2026 01:18:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm159064366b.52.2026.12.14.01.18.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:18:38 -0800 (PST)
Message-ID: <96bcc996-e43f-463e-a8fd-b99121bafba4@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:18:36 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfXyODQjGLqFGWM
 MiITskIRrjj3WlNjI5pJvsSELcRNs79P9tzfNZfCuJLFbYcTcvs5hGwAIQSrWMWGaWb7f8HsPQH
 IOXBv7isKJZwxz6yY9yB8kTu8K3lwsk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX6xfUVe7vzT0o
 fGCgil+X6MdB4qvA7/F0DochSCVyLShvxUu/3DX07Ua94Kiri506T6j2SKqdLwhFz6ldANg60AE
 LrlkkZJneEDhZZHsvbW5AmYC/E8VpYy2on7gUBSq7PDWRXXU0VtjmrD3XC/EjZ2t0ogk+cwuEi/
 T7Uz8J2RhyZcf5iUws2fkuMnQjTrRBlS5asOayQPY7gkZ3Isq2/nL8mBom05z8XJNZCc7KG5xYW
 Ho/elLR+E7peIWmP4oWHN52nVDgB+CcaPNy2oTwljusrtFoktHUlVEOISPt6Hd6BRj+PKVhFAuQ
 wQSExFkzflCBjuLErXgLOrM3fJmj7gR8dR7QUZK1MDS7t9I1apfW+rIPPhigyiBxo0tLcLgyFGd
 bV02HxQRtsgYro4H9pqFcMWUo3kDikprbP31dRkYLFh/9PHpuZYx88WkeVXClXUMg7pJVvrU0kz
 e7OWYnuiNsJ9nnm/UxA==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fb470 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: fqlCBFW_1Z0L4ZEs_RLCWltlW5Vajy4U
X-Proofpoint-GUID: fqlCBFW_1Z0L4ZEs_RLCWltlW5Vajy4U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140036

On 12/13/26 9:36 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
> 0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
> inherited from sdm845.dtsi and causes CDSP boot to fail with:
> 
>   qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
>   remoteproc remoteproc1: can't start rproc cdsp: -22
> 
> Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
> following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
> (0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
> reserved-memory layout.
> 
> Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
