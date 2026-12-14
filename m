Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246226;
	b=VCgpT/lwdCYM1EH4aLS2zWVlk6XHzpGDMm6l30mlNd1IZcU1a4q5qKFdHS/CMGb27J/z
	 YHzp10WA7x5hTDUPCPWV7KQBYH/u3a51MnMCz0wq0pmtJHPOOVTbata4LdDJX9St6rpZC
	 eKKcstLO8hrY6QB95OmgCfIA33S9l3flaccGfCbDExMDVE0q55yqOHbDFKDG9kKjVWdZh
	 w8vFyU4QmcmXnF2EOGKJSZVdN2/Heq1SveILBh47x2WKrItGOY0JObqhTCGt+gyBF6KMG
	 yQe3NQJezw629NvYTtPcEzDSWidKnF+a6SrrErUpQ12eT6sl55W6YXMDodUE1/tqFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
	b=UhC15eUnxYoRsZnZKQ4UQPcJg8aB0JmXYq3Q4dtFwF7HWeIa19NpgudzwcPAfIflsGbz
	 YTRxV4Wumbut+gi6aLVXlu/AD6SePswpouWt/xT5ag5Er2CcI6BDMeFoAAPMlVOyu1e4o
	 ZCtboaDCozOYQb5h5amgKlvlaeJqhrhX8D79D8f2ylrdZD7rhnoUiZ/1LLTCZm1fNdCKC
	 DaCpG0MxFbEuCG+xKG2/QQNMAsUbIOy+4NHE4316pK9b/SlKuapGxk/ErGIJTD0Q/URYC
	 2qn1Kib+nJxqT32leoG82yxwENFhljmoyFBFmK7nCa44lCXzSDBp4yQ/RMLo1gfDSgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cB/s3aZ6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F79606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04F79606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cB/s3aZ6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8oV1119954
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=; b=N9kc2Dd3KLeVwgdy
	MQs5m6oNY2Le9Xz83v6sV3x7Lp7c0kV3UW0uLpdUc3dKjIXdHTLARd9nT0xe+VDC
	LrFlwnZIItqFv1kO5qj7p6CmHQJRfbo5c3Wl1c2cCA92oC/b/rCT2gishWTv0ODg
	zIgmEejMfv4WEATF1wZQ43uxDR8rLtY6Lcx8MePBm8CnLlUWpJYYUc9IPMa1dcY0
	dKn9MizTUdv9CpETTMAmA0JwvG+exKxyCWA+pWaw9LJTtM6BQ5LT0cUV/TS/Dj4L
	7fX51NPH0TbcMcmRDdw/GaYKcABzByofH1n1PupQFWZrjvDKvpqfitxHS6aOZ/33
	AxlSrg==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkwn3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:03:44 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01884fba1so51760e0c.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246224; x=1797851024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=cB/s3aZ6hd1WOKrxm4/0m0tPRBNrygHcNLPD5not82ZKDmaocYlK98pDXWVuU6OC8x
         sQJcOfkKynGCIwky+o00UgCJc2pIxrlTxnYDS8cc/j8HJOADrWMCUlS6q06TPGZ8pW7P
         1aoE1t5WDxMuO2SI3uxEWEOGSfEvyOq/lMlhT6fbwdhzNGuQYpeHFajtMTS80BSjCtJa
         3Nxic8qD4V6Y5mwlQzfvFpxsmII/E5m0A6zVWQm4MP2QMEqTtVNM9l/T4mzSiNuXJnAI
         7COvyv528nwSnL8wKMq0sX6h4QjF+aiAHWUVS8u1QB+buOX6bFfJti/xDJK1Cd5ygCP0
         aJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246224; x=1797851024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=UpWKhwUd0272FLNIsLCcOWZma2iofu0gyB487LquNVmOemJsZoO85s/XhOHPqQEJsl
         in+XU28aTff3cscUJhAj93M26H2mvMJm36sd8ewJh6HjHtoBOu+WKlDiqdhUd73RLags
         +mmprhUxtaxdoIkrdIBMZ6xu/UXBiFGViTQnp+jHbdYZOcTf14W53+YLvIqX6DXPh5cf
         RUcuv5f9Ezv/t04QCMuXtIm87sQYCtgJ1e12Ro3YJ/6M3SAzFeh+N7OYyI2lHnfmwrk9
         /ODRZXNfTduKk3oaZuuHk2kEIsII0UI4LqdCAsHoAFWFZnHvKgYma3btgEQlkXdeqeoD
         A8/w==
X-Forwarded-Encrypted: i=1; AL+hErHX96uaIZQWimFGQ21BIveBYUDkcJsq2dLMP0ojZmF/rz56F431iejdFq1upxWUiZprksedapQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoSauVG2WrPI6Sh7NgS72c0MamwK45z2E74OOGf3O1tcEZaJND
	EREPMiHr4V76qOqbZRY4I26E9b+Vc8RCJYxKZfrIQtl7vvTuWrj4cLYOpxAkTRozwyUphiMDAse
	yXsD8Fl08vUAVz8hJMYUn3dQwvXlr3kuVGifpCwc42lelGDjlrf9ZkpudZMk=
X-Gm-Gg: AZFdTZfkzshw4MoZfP80odgdcmlJXlJkN3fiTvBPenE/tlHqSQDGSoB7vN/P7WSLPd6
	wJSWo9hANP/wYO+wVl4FOb+2OpL2Bla8RflAW+pR8lBF8KZDpCcN3n4LMj1wIYKmuP8MkjOK0jy
	tkvzvieFm0yTfu/fU/9mCvVcalHbIfagF+5FgCIjkjHM085wYBQ7taoBg1vix7MVm/La5/6jPH2
	X+GAVILfl0b3MmWQEgB0Oz9417nLI5xaJEXNfOjuSPbz9aehtTc6Tp5Sk8aEQvE0Ql+sPccu9RU
	XLSduF+eqUwg0ZBSydUBar1PbGm/utZGOwWfWr6vM9e9y9dkKhT/rQTAkQwUhmupIAPfaLrIELg
	x5IARHsPVluBRovg8RH6C63lG5WRNLpBkTl+wx4Z6W2X80COuyNKhKl56L6FatvgXtk5Hxo8=
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662379e0c.4.1797246224034;
        Mon, 14 Dec 2026 03:03:44 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662359e0c.4.1797246223606;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm162936566b.12.2026.12.14.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:03:42 -0800 (PST)
Message-ID: <fa4ee6b0-8da6-4b24-80b4-a0185fe1291d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:03:39 +0100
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
Subject: Re: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX5bgfVjOWH9BM
 NMIky3zLHGiI3g9qfC8bJqChM9wXnyxTdDnOyCsml6uVHu0/d32VW/Pu0kJDMJOtFoXkadRznp7
 Sp9nZkvynpAsliauvJ7l2Vej8h4LECY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXx0oMVy/L74Wo
 RwOYsZmMit1lOxmZnA0wYyJ7302/KvpdhFRTKFTtieZ0cUMvQhtIyurL0QnNi449T4kQy8gA3zM
 TrAqLqnQwh0tE9anE8dZZmTRCxK18WRAtTG1pxKJid0VhVdLV1hcHqhbW8hL5QT/uavfguQ4vAJ
 Qm2F7wtJ3mn9A47NpQEGoMnPZTWdYIvBsgiO+ybkkr/hwXqEJ8WQadC1sYpWuEh5wnjCIoD/APc
 gddYAG57VP7hCv6VD8a3SliegEPyeP6AF61IkO7+CUTH1KRewY8cpOUzLL7xzrSeGGVX62uBHMW
 F2Ih58KFS/Bp5a7UxG/1mN6cpjm5LBA7+JWEC95r4+m8eWOlFVz2qSutK/eMzE0diFs78Ls8uyk
 AsLq0c62kFeTC0WeILvMiuN8dN9omA31K75FFsomvM6ErGcpiEi4RuLs0zgenMjyL3wF0NSONOq
 +dGAadjF3kyRErsBTuw==
X-Proofpoint-GUID: XbkMdTAAml5wL1GcPQP3lcY0PZQfp2Os
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1fcd10 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Uc7zbK68glLzCzRwQ7AA:9
 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: XbkMdTAAml5wL1GcPQP3lcY0PZQfp2Os
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
