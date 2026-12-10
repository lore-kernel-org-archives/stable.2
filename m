Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917070;
	b=e1XfJlD1mm0wTj02nnAwKM5Ro8JIgs2a5U7G9ViEZzpx4U0PWRVDwEHziCXVYGnzbCos
	 YdzKh7z52s5IpRf1iDhLEnWPyrYnmngdV6BG7pkt04/ba+9IuqHeIqoHjWdpSSfTJsbel
	 tyDFJXqRMU5YjQpWgggiPT622O3b0TaXVQFVpgZM1X87+VaiSCVrokzrGAjQqHuqBK5AA
	 2YUBXWKRgBDbDEEXR3fZyXQDJIOSBK74vSFRymV1ZSZU+3cry+t/wvj1uVXtVuVl3WaWO
	 ukG2qEjR9/6moVLmhwlNThU6toMP05cUkKqgdVqoJSIMtbv2TDu3ETZjOjK5Ho1yZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
	b=KUFzmaXTXbz3zfNZOk6Sv4Ce++z8SoLHRrwHbX7+hj6r6UQJqPIzd0XYiXBbRP1i/AMx
	 qyEh0NRsudQmh6wK77WNfIDQiqAxE2RmUUcV6a2OUIiKS037Yv/PWzYd6WAJsIVn30xr4
	 6XlWaa1uvcMmdy3nGb2e5fVPyomvoVlnG9qWmrBgLFvTSBkgIXbNtE82iv2ZfpyP4s8Yd
	 BkfHhYP4YKwsjLR4vrrCWdCpji3/TKIumIcJHtas8bzaNoVzKhNxmQ9gGhI9tLH8k2BHc
	 R23kO56L0Ceu6qeO0DNMZusP/j5OmYSHHUc3PJi0RiowEb74HM1VF4x4DVDjWlhVbcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B5E606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nna25535;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N8xGYq3G
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD2bLB3749405
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=; b=Nna25535+YHPYcTS
	94q04qYulOfCDbAFs+ayqQIij/LRg+MJAGbsf8mQKtP4ZsfvgIDNkt7QGBWDWtRF
	OQumEyKhOrDSieZehk+p6VXcERdtVEjjx5g1CA4z6Fqw6wSI8f03f4bv5T9wROwE
	mwoKirRYNAlEYCFJJHz8u1rQ1vfOb/debCRY6eL272NlrwuR2wWv5mSfgp0TetMf
	JnzD+VANXezrej+ZI4LGTd3jAWYHfGwKdDWnkiduCxgSJFk3MRf+CFZhxgAnkB8n
	NzEwqm1k0HhtO+HhT3QK1dlhE4WNWkwDyBdFLBImyF1lzWZLpTIw/wMBkzOIqbFn
	jK9nig==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphw82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:37:48 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-73a1cf1638fso63014137.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796917068; x=1797521868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=N8xGYq3GwqRF/Oq7TurSsRB/jumlNoi5ZquSSuQMuTNNMEMJh5UEUu4zgnzGiZgGwh
         d+2UHJ8qvvs8Q3uzy4OkCvF8zbBdhXDyBjNBGRMwEoOcGzFLFGOcjXMmYUITYLi5DKjF
         09EUqKc34xkUJ9HqdIXz1HmfNQ21/UemUA7x1c3VeM+6bgHC0sZx/Ss4Uua2Ejgit831
         BHlHmfxp08jdONXPaI8fywEcvTqH8JVhqWaOnXY/Zr/GeG1orUjg3U+kka3kWO/Bjpy/
         KXbnby6AWsgk2HBCEUc557rCD9loUNEX2BJzVEbRSEs04mnvOJqZExXi5nzlDa8YbxaA
         AhjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917068; x=1797521868;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nphRptXiMAY/CoU2LVmfX1gHH+bH5hbbpQ7yTlMxv04=;
        b=GOvGEx2jrKvnrM3gOvTP0vPymZYcnSCGQwydY/jggKimMGa/6j5mZURpj/1+RnLr0G
         kgJIkA2QVDr2kD+SLuV7x6KaQ1lj/pReUXoPf6ooOSJSZNKmV5nwBqDuZEZsiAfwvVT4
         U/ATtgGQVwFd+ITNq9OG8kNVHIqU2XtYrg7oB5cIOFohhSU3OuzdCJbtJW4MX26qNenN
         MWkplL1q9gpmBIYfzN2Xtr7rqjlDscZXnafgrebzaL2Hd9Sv/u2v5ICq5gY4GE5f8TC+
         9SXzO3zLhkmzSMROyv+MMHRbmjt0Vxd6K+qeJnhBROepbheNBI1xoNJQZxZZhrsfGaDf
         zqiQ==
X-Forwarded-Encrypted: i=1; AL+hErHONvbjsh6e+o/NkhrQSQqF29ywnkdXWIx4bl6ffhgZhS6EluAc9+aX+OmNdNfSDuwR5lvmacc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9u0PCTZr1Id4Icz66Z6kD7p+kcbap7nYYN8plPwkQJH3tx4gL
	RG13L4x6ISzhFvkfK5f/p9XwEsoU+B95260vDswcJVJy+X8M7SH3JwBuuNNR+TPb1f1PWVqTddX
	zpj15ZkvxpK8Lr4De2bp9BeZmxnfUB6jJEkCZR67LIBXV4i9BJSQpxxitmFcJEp8fhlI=
X-Gm-Gg: AZFdTZcvDQGNHAhmui8jvy49zAhVgt98G1PNETBIQQ/QuHDXAvwxw44Qx3iN3AlDaZ/
	AGNT4WdlMXfHzYL9AQcXPzmv++ncAE/vWfyOwfqCumzEyb3YA5gIgCr0/NtGdKqFRVmxDYOGgY0
	G29eCc/yb/eU54gDQTABn0pWq1dejNtaYdZZ1+9Irj+MFuBVAQH96KmiK9E8c4Ud8vYf3DQ+AQq
	qbp/rfy5tSkXlq6kgKBubQsQHZFRLMz9tu2fuy4Y46WTI9q5tnimZBUuC0HKS/guSqY26L1gZ/0
	tBX4xRfOJbT+cqvRG4YUKrJcNjSqfTS5KlTqjgP4cwDlMMqrV1kTTTlxxp6SnAM4wR/EBEEUJrz
	x+2SOtKwpyoA8mawNreW2wXDWTi95/U1LIKZqjlkq3ilAip3ai0mgKDu2PIx9++DyezAv3rc=
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585023137.0.1796917067999;
        Thu, 10 Dec 2026 07:37:47 -0800 (PST)
X-Received: by 2002:a05:6102:6818:b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7db4fd0d665mr3585011137.0.1796917067545;
        Thu, 10 Dec 2026 07:37:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm204011666b.2.2026.12.10.07.37.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:37:46 -0800 (PST)
Message-ID: <f7e3f923-1ae2-4976-a825-8e57960b072d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:37:44 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX65Q3wV47twsU
 n0j50qNblvgSjTf5+i6Kql1BVaf45jURp8BzAqbem0Gpp2uPsPRA9bdDVyn5Koeux/dLreVYBvz
 NKPWpZYENyGCAUg0y/pUNffGwGUfYax8yR19SY/fSNaLNYQorNcsdKKEtBPxeAsYc6HEb3wiuBh
 t/43cNl/g6tTlf81/jO3pfnfKzYeQcnq8gHNXOE0MxNh2FDHLBTY3+U4BiPHW+TqumVoZURVBME
 7RQfiOtFmtU4MAv4TNbLJA9GtmyhK7+YxmMQLkbBek9KAU6jyPc4zCg3MRXPvHaPYx10/p4pFZq
 /0JLPDOkuB2r8OpWXvLTcpV2P3NcL32/fjd23kenAyDpupTssRp0C60zMM4ZLqseshvjDRaOLKR
 vlycd6snmEZPWmSVzi9g8s9cYuOdkuf+1hqWAz8jNC8lrwPamQoPCt6UeMpiGfgJKxILIw/8FDn
 N/ZrM/ARau/DB6akJbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX2Ik1jsXplSSp
 S21FvuVIlMXs5mSqg/6dleR6BKtAeCjc+o2IwydVe92VE2D7iKZ6d2skex7RZyJt1IbBc4jLiRt
 e9ly77gQdMlBluedmgzD4jObsjGIXII=
X-Proofpoint-ORIG-GUID: x5KaQFrCgldB-GFb5gA68GZxYq6xrBvR
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1ac74c cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=mEtLixGp2UKio7_-EUUA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: x5KaQFrCgldB-GFb5gA68GZxYq6xrBvR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

On 12/9/26 10:40 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property
> 
> Cc: stable@vger.kernel.org
> Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

The commit title would preferably state the imperative action and
not the reason

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
