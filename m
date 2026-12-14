Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251985;
	b=dOYor5Nd6RgevkwH88vKNgoUGo2pFI1dRqNenIYEqOhFXMP5Mp2ZU2NmLsmbCZXow5w2
	 OsmWcY25bG0mGKtdJJjKWPLjfiSoBlqmR3PcUbp8VpHm43ybvXpfU6p3Qn7c6dEuzk/uX
	 ni183jFuQD8owm+bs1lv+ZFs+HFs9n8BD13ClYprXV5xrORJ5ToucZqUZR2gyCir78XOZ
	 JX33vxLkm0tyeCjZNqMytvmj8f2BFmwATZSj9BIFa+YgksT0tlfGrCe3470IJc08Fh9p5
	 SHbOXi/TYqZh3dcnbUU6rgJCF4TlRV68+HhhxmNDWhxHExXX+V5MBlSRDT6yB6qYRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
	b=1YmuOvuS1CrHNQv7bRJZm9arkcY6SAqJ9aZHntbbKKErWGRfvh7BgpMOLgDi8zmwvPR+
	 0p2SAFDu3dV/UCCOUc8z1LBGG54TBHyH17jIg1zf4Sy1jRGF8eIzK3OFWr7vZoOaO3aAa
	 CEYrv+Ci0EqhPsYKB4Q0EPdYGk2z7JZud56AIkqyTSECxM23AsbwNY+TWHiBwW6ncCYdr
	 LnUGIg1jIYqufV7duY2cviUcVomwF9EsbJ/5JopVX8rum0reI8yq4voducHL01HFIC35D
	 6z+Fh3J5DEZl/w8BIX/2r9hlWMVrnauo/C51a7riVm5iTThRrP9tdtj9llc9E/AJe+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQgA+qxx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C471606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C471606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLYcUUEp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQgA+qxx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHHFr039042
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:39:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=HQ8hVYykgaga8ZXXlU9wDkkY
	m60qRKw2aqMqikglfRQ=; b=dLYcUUEpEEdeZTJYrvfZ6FR5THAWGox/fpNJBCmP
	dm+s83VTNHX/P02tEGOVMdhf3gZ4bVzRKoPKRLgFAb1oS+kYEkmIQ4JkW2WZd4i5
	wieunJ/H/X4byNXOjXDj99LGCtQMH+cjLdWlFIubIAGd/LjTlV8HSC6R83uQrDSt
	I6g03z6kUjUxHxasmGKhLQRjjjhn0jso7pb2zNxVcjFhE9tUH1hzlf6QhUkJUpNL
	FyVny6jSkGQ7+aeOU7WLwUnE5/DnNckD4A5pMoVlPIOoLi872heCLnKZaiVE5WDE
	aCVmxej0togXXYOyFlmD43vwWfCOw0rom39Ic37evERTtw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gu4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:39:43 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9907de400a6so445902241.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251982; x=1797856782; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=QQgA+qxx1uCrOcI86jquch6KOvXYlJS6an+1rnwGlCOQb9WR1yPSp3DqGsMFU56jQq
         jqpOyYNSBykkQhibeKTvu/p0uv9zbteDj9QVN7rhUWhr69E/k/eSZqyWPBs6fEF7Tb5R
         vf3vw2rRQiGTPQPZc2wr3nr1NKrd/7pisGsm5H6Sum8YQ3/San5SlRUafwsF+wkQQ7yw
         cIu32HwarzqGMmfPNQ5UjExvMQXoCY3l0ECNOp4vzJ/fEZRc8jFmadxkvHCzYFIOHcCL
         ZwOsL2pw+fkuRZeJ6fEdetGSOX48yxLLVJGv+S+w+GBLpOYNzvL9yMDWnQTSd19hL2sc
         veZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251982; x=1797856782;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQ8hVYykgaga8ZXXlU9wDkkYm60qRKw2aqMqikglfRQ=;
        b=WQw2kskQn14NmGpf/1O/vtyDUiWILum68agAaLoEvtGwA02QgVgyGSXGUoqSy4cmll
         aEnjZz5wJ+HsIk70ZlwDtAlyeHJP55hmCYBHtPpjDxR7r4140aKGX/nzWvxSrc0UetQZ
         qPAVaoSX8g7Szi4Ez5vp9k9CYq85Rfj/NYJ7qmLKPM8EkuzcvwPN00fmv5a/OJIJhNk4
         ued9yLgTVT96OKAG5hsUVMpP+X0hB60l4e23mLu6GZ8dW2vXGoTxVDxv8Kz24cpZ1C2S
         lHZd9s/c3T5NKg0YG5vYC998r50cYOOyOrFSzn4dA9IjzpthpAFZAT8Q6gb406lYupag
         dZZQ==
X-Forwarded-Encrypted: i=1; AL+hErG6BbniN82ywe242ZqjWPZRJsceHMPF/nbTFUvjgFUzgBmXgxMm3jhWIOSzXTXju1ytdhyMjaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPiB58sMD9PhwPUBIrH2OApXlpXPVNHNlsp0nHd3/hf5sHoBGU
	uB2LiSTdEEoiIJeDig7QNp19zqCO8RIHCraPYV7ilOvTfU6ApFvwNQd5r0pxp8GCULbfpwUeRhd
	BMg11AMnAQbrPEk1bNLYlTjIKZSFSOrLNNxyVPSvNrq3dg6QrvVzp+5lSO4/y94ppAWg=
X-Gm-Gg: AZFdTZeOuH3WvYVko2vPuIQ5RlUkH9Z/SaEEQVNr/c7SVDEGUqYZHzGWnVbkhPTr5na
	SbFZUUOPNhVCLB7HrojzTV8ZQ5vbYcIIbazutvAJpVWauk1/zykm3Bjr84k5MSsEkKbNJBXPoho
	3OVtvcaktDeiDJtwq0zzVGoSW/CBcscVrMhcneYZBpFgbzGD06F5Y1jZIVCD6xBDNhVnyHolMHq
	F81y5kVs8tbCQMAdtDPtqDtXO1Dx16UeAEWWE1In8C76aZu5y/uh8JUCKiuT0itHaa5dKa2PH4g
	8io/CxrnPij1CfVMTzRKbXPVrjCIDjuS6APVeAMRKXv7i/9p3ezDtv4gPa1olBh1cJYzufPesM0
	DnQX5DSbRZfk6i88PTBPLY1C4w0hpSPaoP3vBjHxFc0qkhLVmWRo4hDtHBufWyxsJWWd3YffL
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419533137.35.1797251982414;
        Mon, 14 Dec 2026 04:39:42 -0800 (PST)
X-Received: by 2002:a05:6102:5cc6:b0:7db:30a6:d8ab with SMTP id ada2fe7eead31-7db88d90359mr3419516137.35.1797251981656;
        Mon, 14 Dec 2026 04:39:41 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261695sm9967638f8f.48.2026.12.14.04.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:39:40 -0800 (PST)
Date: Mon, 14 Dec 2026 14:39:39 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
Message-ID: <o7iilvg5zy5bqvzps6cuv5qlx4mhoyfzas2bw2vdgs6svdpwsd@xdtew35rrq6k>
References: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fe38f cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2i8-H42JEvHh9WZyvNoA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: lactcGI82czgQaT3cB1ceHsmmCiQ8IZ3
X-Proofpoint-GUID: lactcGI82czgQaT3cB1ceHsmmCiQ8IZ3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX2CEQi5DxcVtH
 EyAyQpIpk1RelteC5Visyt+5y+I8Q6PrVVJgQhIxQsK2t4VtVnfwRjmshSH+P6j7jyaEqfJt8gw
 YFEc1kzvM60pkWBvj6H8xV2rdbxHm0DJZ3TLy/qq1K1AOzQeparujAQvXOWj7dt+vPDK5X59gtB
 63Ax3vv7ZZ0FmlxiYufxchpK3+WNJisQYa+AEvgQDlw/XNDgZY1oxQ98XRp93MkGSNzsIJglQ/T
 uCQoRlL+VCBGRNrYbImGR2l74mDXZloytyX4CKDKBTErXT/H4tpKMSBet2Om/BbtHYFWN2aAIGu
 ajCna6pwEmUgkxTkro9C+MqBrLPiFJWXUmGL81o7rtlprwPbtzdN1DlrtTyKz4b6qea41hq/Qip
 9JUvUqdBaNgUNmIPmmcBJaA0fLEF2mMnCyLAxpJR4CCpCfXG86VCIYa2NG1tgZqV2DfXV31YRbr
 FdkHzsrSPJZ3GkBa8jQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7Gb7rzSaJMWp
 1hIJwnWxrtJNcIlUi2KBzZjpSM0qNI7FXZvb/GSf02O/DBf94afCvs4NcSCFwczFt1PVSQ/Hxqt
 beSEEO6/N/77r3Ietu1ATkw4sRNW2pM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 21:36:52, David Heidelberg via B4 Relay wrote:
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

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
