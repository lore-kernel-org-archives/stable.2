Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258800;
	b=fFQDILE2joTQWCriAwMM2oGwt72wimIuCHeMKBEtQloGjhm3yVmqdP0bngxeCW2PsWFo
	 CkGusPwQt4bhOLHpZZdHQgfRmTueAPnGVDDrowRe+A26XZHlYGtSFtpyG+LzekKZTF8s4
	 EXKUZv7L1GC5c3cPt67dwrPxaTXvaLQHrpGm8JdfZuUfYmE0xhJ82duTo2EzxcSZKf2QH
	 85ev/8TIl2GK8LI1LmsgLzK0Rg4VZiH1fPmAEpL51ZRbqjSjyZ2cgAghPb54Ti4svaE6+
	 +A4RHzjxhHyVpY0drkVRlrR9FEMn7V+biIzAVprbzpKj1W7Pb5vQ54OQJb7R8KYaZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
	b=qm9GEDy0hALEHZdzh3d2E7CrPATCB1RHZvpVj3vCxG1d+REdDCPN9RidUxSY9jDvqZwV
	 RwzjuSOY0yYwrf8ms/OpTgwJ/t2jyqKD1SL3YUWUWEb9+Ui9LFghmoxzRbxwkWN59+gRI
	 EqjhKlyf+/nVDXnMS5HtxvJRwpEOTlg8NfP6Tz9+1kF3dm/2WOQXivd3WZ49I1FmKccu6
	 SAMwsmHtlxsMOL1UDgj5ZcUh19A4EgQBn5Wuu9gSG8GERI5b1xgpga3qeiJ3Bd6mpNH6G
	 Ttq7D4KSh3csI9bPxmuqdpAd5cNRHyW5sKuUm1Oyie1B88nkREFBANg0riG6Ce2RETg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HioCQhXL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQTSfdc2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A759F606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A759F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HioCQhXL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQTSfdc2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk1B31919682
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=; b=HioCQhXLQ10kzQqy
	2lPC2TeJ4Mdzuaiy7f/nuEJNFIylztsx0pc7Jc8/hoMAYfJ+3J6z5IoYVC0Nqsyi
	4LZfJVwmhTEBPiIaeWh+KHjhuI7Yv8722U/cKE1ivxVIYakCYFRO8jXYv+K/7seY
	aAFdlyB4DaeizhL/1TuYrpv+ipq1X7aiIu1m9rkNPTATfAk/IKfVIdEAFzX3qioP
	6BU1mF7JAG9pFXIRAulOeMDERqlBtt5zmmueZSTFteFUR+HTEHE524ZW/IzDRA2O
	KyTHBJAw7fse924c0YDoPeHPwnNgWeRy4mGZWEGaFD96/KszDkFgTQAC1P8YkyHW
	k+Mjmg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988ya1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:17 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so148638e0c.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258797; x=1797863597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
        b=jQTSfdc2ECQm3EcCWyju6Y+jn4f0UaS2tLBwg6rFFXBeXrcwUXzZzW7LksHMMtHY5x
         lnpv4/6ElplMRepSfdDXG/RYPLBO/1GBknj2lNDGdU0CWz+hs3N6BKxi7XVo33udq4tr
         bVom4+kBvMuZ+wtwq5YH8P5wasqnRfLFwdHWT6G+mbidra5RAik4eWpibFCxyFXpWURZ
         tkQr0gluX7lXiMwhYrALvjlnYKkWWgm7IU1A3iuh3ZGbu7mwzk816Yak2gINLD9sF6Co
         drFQvTeKZSCZGxuTYZYjdFNGuKljflR3kG9shOiAHVwGLKSWs+HG9Umt5daXY71WI7Ts
         mvbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258797; x=1797863597;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X155E+/J/Zxmv2TRjCIbSx8MrM26BvrXlBDCMbYTAMk=;
        b=RfaSGgwVogyJBDqVbEnZ4k/5GF/+5ospsSH/xYX7Aw2AEKW4zhrXzLJRxKtstT+6ua
         9Z4HPYeF7uFqL+Rp41ppnlfyIoKKmN+PRPmtPZ9fSlyD9g1QM+D21DmQM9JeJ4K/wi/e
         kYhbND4VYRyqPAjDBsVHvqSJOVXbMcjMYJhcSWfCsk1R1QLQpItVz2kmdmmzF8JkKCG4
         ++Wxqa8aUUGBviPWrR7+CJ8xoO2jbQZPstjGbnuUt9bO+TnZ1qoK0MATyIX+f+pheuB9
         oOAOxTRZjPYz7FCFK6O5+TDCpRWonu8n2jzr+1DVdNZ3R1/nWS8hyLt8wRAq+C0+ilyS
         kXlQ==
X-Forwarded-Encrypted: i=1; AL+hErGGR01spz5WPvxvb9+N4Ifq9zc60o05GW/sUw3nqQBiw+7N78qjFTyiNI7gJq5cRc6OA4klU0A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyS2IE96WA+2JnLBKZQZLDltWmOANKpsT9ruPJsFLLg+OvXwwC
	29OoIJZxlg2KfA9YN/LvypeNjwA7MLdALXv5O3J6ENhgalcb0ItaY8ha3ZBkB8k0deeQcRu7NzR
	WTQlolmqNvhmbui7tENhmyczY2QL74yxIupSFt+YofbCFi1a8QT+SlZk8abk=
X-Gm-Gg: AZFdTZdhc8je1aLp27jIfPuslSpb2S9QTS/IXThN4tzgJobYTZTSFt810U2NyYG8+7S
	6BpooEhcEZhpQHYcCfRvlQZzVD65AAWkb/SDZDGnYS/I+hyTQjhvIvP0RKdxpd1/ptVCXFH/mIA
	H8uuGWVoRVja4Gk/XIokoq3dTg+vZ+Z2tm/EagiR+o913ZQP//I2F99ya5tpkhjQA8etRNQXViY
	Emyie1rAOPsKq4PNJCIl2jw6ai6mmqNlRiGUq+8y1o4cUWv/wmGsgA6s6X3rGupXyPjreKuFuUl
	XsLOEIZhM17xDeuugd9j6FZQeytSmtzdwm9PkS+RVQjHEl9ZNlW1kQN8nzPmXqZUOgwni3CvjWX
	TUUJGSVyiMaeRyXIUP6DPmTOEEUC7rHdxrttWkBsCMWMS2XXLcl1QiUxTWuTKkdmzoLRxw/4=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr4760432e0c.4.1797258796585;
        Mon, 14 Dec 2026 06:33:16 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr4760371e0c.4.1797258795951;
        Mon, 14 Dec 2026 06:33:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601817e57sm181398166b.83.2026.12.14.06.33.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:33:15 -0800 (PST)
Message-ID: <621aac6f-eb74-461b-afe3-092950b4617d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:33:11 +0100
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
Subject: Re: [PATCH RFT v2] clk: qcom: clk-alpha-pll: Fix the rate of Zonda
 PLLs with a negative alpha
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Jonathan Marek <jonathan@marek.ca>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Sashiko <sashiko-bot@kernel.org>
References: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-clk-qcom-zonda-signed-alpha-v2-1-79b8bc894007@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ffe2d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=b2FJ1yMV58xJQJOgxtUA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 9oYQ6pF68R4kiDrInnqTBiwewvFobfPV
X-Proofpoint-ORIG-GUID: 9oYQ6pF68R4kiDrInnqTBiwewvFobfPV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXxGExAnw6sAh8
 KbOyIohtW51Zwx7Fp9CNM9xKS28DCI74HIHcAY5ES4ScTdmuigzOGj1sTmAO8yIaHSFw3GQvisA
 5IwthUtZ9bzTlc0we2BezOTT13DMOcXz2jazMwRGWz1EH6s7QgBrmeczdj3YEbGB1HXdFJJYzRj
 l8IJzalGv23S5CYBOtp0xnNkib1RecFrLUJBckmtXC/aneP3w9zPDPAZgWz+kyT+J8A2tWIOz+D
 fHInB9ZSkTcLS0IHDXHcAIn9RSMOZ+9HFrDz44jnT6cSMyaM2MxOClvuvveoRM3khHxCIkL3R0f
 OkwlCInXkjLIplnCA/jlSMjp6gTohj1htzfq+3IeyTKNkqXx5ws+cC3fw3Xb9+UkloC8iRlC1i3
 KOiXgABnisBhQohbi8Bk9rYSHeS4UMk/C46tbK+7R8kihtdZgEn3J4rkLZRamBuEOPsk7ZIXPcE
 SzwEWZZjuqlUB1OsB/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX3ivEOhwCL6kH
 ZVQyWL0ryIBU17NqYt+2Th/8DV2oCnOoa8+dVPXtuh3k8dW74w1W0P3N5nJmyGI0ENs3gkGdL8O
 YZJ63s5Hujv0OchiqO2F16DJd8Xa/XA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

On 12/7/26 1:12 PM, Abel Vesa wrote:
> The alpha value of the Zonda and Regera PLLs is a signed fraction.
> clk_zonda_pll_set_rate() accounts for that by programming L one higher
> whenever the alpha value has its MSB set, but both PLL types use
> clk_trion_pll_recalc_rate(), which takes the alpha value as unsigned.
> For such a configuration, the rate reported to the clock framework, and
> so to all the children of the PLL, is higher than the actual one by the
> parent rate.
> 
> Add a recalc_rate operation for these PLLs that takes the sign of the
> alpha value into account. Use the alpha width of the PLL to find the
> sign bit, so that this also covers the Zonda OLE PLLs with a 28-bit
> alpha value, which share the Zonda ops.
> 
> Fixes: f21b6bfecc27 ("clk: qcom: clk-alpha-pll: add support for zonda pll")
> Fixes: 0c31f6a3ab7f ("clk: qcom: clk-alpha-pll: Add support for Regera PLL ops")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-17339f1f-7afb-40a5-96cd-70361917e0f2
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---
> Tested on the X1E80100 CRD, which boots without new warnings, but does
> not exercise this change: the registers of gpu_cc_pll0 read as zero
> while the GX domain is off, so its rate is reported as 0 either way.

You should be able to test that on an x13s if you have one
(camcc pll2)

Otherwise this looks reasonable

Konrad
