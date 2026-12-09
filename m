Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821636;
	b=MXcy7rgzBNWpPWNd0uut+DIBAE/x+Z6vMH0lOU+u3g/rWFKybKXadd7SNvN6NyxmMH7j
	 ARC3ad7EAt6TXz6scd2cWSiMp6CzbyfuWfg1M6Wf+MSXAQd2cUeBF7vWxjbQ9Y8m/JLXJ
	 PVTwKPZCSUiUR969Y0LtcSV2wcgwROu+mxBimt6Rfg3OKoJSq+6WAUAXJHYj2RxCer/O0
	 5cJP/NKpFf8gD1ABbgv5gfDER011lB/3/Q7CoXHivT6fJVPDvQlPPI5iaL0hKopOyHRyv
	 gBR8dzD1yh2Z2nNO9YmK37da2ffvcIUJgAkfVyR9R9GBpBRg/HdIhsRFXkhA/flynpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
	b=Wuk5toXybCzu1lKRuEtIza8mQUlbHgrm2b74HqUz9ItYwUR4TTogspFURERHiUn1Vci9
	 mMffK7Z1WPoM3zBlmUpYkoXevuraNX09KAd/mBblTMVM5F/tdJOL93C3cCS3ta1JSpzgi
	 s8GJehTAaEDf3ndYmHMuSaRLrxiTuOggDq87ZZPYLM+bQnSoMdiSMKBjQLcLriZIyporW
	 pBf9Qer2kT34n4b/lwM8BCFqngGVKHg2YfKAt6NeaYuLTJrg6mnvRbwLhzwZqGrgWewHI
	 DVl2bZmZmoWTweIbgUAQzUjy9CTPO4DcT3+3ZlAP3U0W8BqACZZ9IaPJUlLoaPp/M1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBBA606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBBA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UFXUuC5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MxvA5KSb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASK2e423117
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:07:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=; b=UFXUuC5NgSgATw82
	hU+rmDQFSdU4Dogz/Fu2GYGbG32IanFaHIS1cVH9gE88b00vD5If4WhvWG/6VWzw
	8kycMq25K22FbCc8WVlNX5pHBgvOvm/wuqSKTqQCDADZQJnqULBUm1arOy7Jt0El
	MgLae9JLl3X4yByEO+hLSmCefN7nXmErpMpgqbSfLUrW+IWqRlkXgNd9iX6hD4Am
	94MZWKYBy/YWDbThFhYmQOGfL3N0gUzGbURGW3iOoS81YbmVBljS6gJiLVuZX3SK
	7aIOspqoN60/zU89CO2MfvGs/sXjPqiFJgj60dX9wFjusr70Ty9BqfTFY7bsCn4c
	4Skwww==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3t2c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:07:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f04ab90a90so62538e0c.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821634; x=1797426434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=MxvA5KSbdA43Coqjn102xorVDJTnlRgNny31DVYQ9CSETx1mJvFaVjFzA07eDi4Umy
         VdsAdHzHsDovZnTmEe+wVIjLoNBIQfNlP1mEekNIG7uAt4LbxUyQOsnBuspMNmjHPqdc
         qi5MS9diVXwEPhNum+AhO2IJ7hOIlCoDc4axyKeOdikoRTwOf3gCOIza0cA+VhVegpzJ
         7Usky1jnwQRyZjVYmKSKOb3QcRWMkSfJOqbZ0V3HfdRCOrjwZWSFLDrdQq1kpbopoe3C
         ub7Sc+IofiOzBlCAtR4PvX+XrnNPwTszlMRw0sUrhWKPWxvo8gcDDGpdZRlQkSOSv7b6
         G87A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821634; x=1797426434;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q0kS/y13FrzSTbCcy9Xp85pK3/KRBJ2XbAczaUrhO1g=;
        b=jh2xZ4QULqOJ8PgSz0cPyhwp1jHRNvZbxqKJGZ9Nhd/JMAqajL4u9PHgKz3ABz9S/o
         2orlf2QsexBRJkzEk6/3D+eu+MMrNpbTm+e9IM2/1vaAam0yATbAncuMRt1pQN9LbM2R
         lNphNFjahzXhDlvTk87T3CaB2dG7g0jOg7AhbGhhFA+5rF4G3ICzaArpYthTK9dTW9ER
         czngn6lTYdgEODxWMblD4GMdLqntx4yjicaBDQLmKTSuXlSOGnkK9RVKZ2OfYSg8GwnT
         S837jekdgpP/lF/6QkGOHqknFScoWh+U8eyHMpjpYS9ib712oxS/pW1oerXhRLkfgG75
         EHZQ==
X-Forwarded-Encrypted: i=1; AL+hErHEjzNEvTy/pRPFxB/udM0zxolGsZGMrq6T7DY6jQ1KwgtxkVVP33KBOJo+Z4lT6yrRJsnfRqU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEvmb4DbAazR1HnXIp1IN4kix9CknXLJLUmgZlvyqAkZFfLHJN
	NI1vbzqzGwFRsq1s/X/AlN1chsPsBn9AWNVjXjRLQ8kP7ohQDOu2Pzcb7iOriGPYkbdqgJ8qVEM
	bJeNpt3droEENjHPjXc7kgbisvz6uh2YA/tP0IsXBUJXCljDeJziH+uOn6q4=
X-Gm-Gg: AZFdTZcDfwsmkRK9SywEXPDc+bygWz+xa97R+8LYW1ysYI/AXvBFtjcJppcOoDwI0ec
	N0jXNo2FkyKDo/C6iXVTpd7TJjucJTQ7+4/E7CWFL+nKzASJAfHC9bCAsKL1Ebwm6n61BhQFkm8
	uJEOgzkZoINR0TSShcitltBzoAHox7SCeho57zD56gPM7XgB1qVqeSTmZRh3uySNFpPlAdPE1Bz
	R3Gzhw91/FX5Qfr4lORDxEU0SBt1Fku2AOppOgrRpr+zx/JFWXE/j4IqgWiNjCsE6LVjjgMygPp
	dXEZp2LaLjGaLuoYeiYNVcTXxfa1nJuIiGkd9nCsL4hFoD6AQiHwWtfEZkY39aHUPICYe5TM4RB
	xGNFOkIsT0X5Ea7RiaogDKo3E2vWwkXeIw7kemLqm2ThAVQVrrviTVS94f2UuIUb9x3ndhQ==
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298129e0c.2.1796821634347;
        Wed, 09 Dec 2026 05:07:14 -0800 (PST)
X-Received: by 2002:a05:6122:266b:b0:5f0:3828:11f with SMTP id 71dfb90a1353d-5f05660df78mr298068e0c.2.1796821633823;
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c98e83sm75659966b.81.2026.12.09.05.07.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:07:13 -0800 (PST)
Message-ID: <10e35f12-e353-43e4-a9b4-bdd9ff157ee5@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:07:11 +0100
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
Subject: Re: [PATCH v2 2/2] soc: qcom: geni-se: Silence firmware load warnings
 during probe
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-2-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: SMxbmnI7z8p4QMsXrmxn-v_x_cnTwsAa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX/Ftyp0/MV5xf
 Lso2PrPhQVsOsrljq2c3woIxaTY5o6fazv5vOjCV1DoM6HXZ48rYkOxboweIfn8GOVivjL2YwUq
 L0cqBMNrYxrXeFSdtMZTmZ8mCIdcvWv0wyQNjSXvaHLg6XCB/29XsUS6ciFE7NbDvceqmMENHtE
 xYtIGlWLCUfowlKfmFVnX11kxxAe6SfVQH7uZ58LgivXT/o0TNEAyZ5oUzjEe3R6Pby3+9k0Sb+
 jJdEOEwnUYndsPPI/YoiltVBWcy2tae7PBfIdtLfUv2fivc/GDaLeB8Qf/xoeNq1iUNXpvJABly
 fpMWA+pe5YR0eavJVs4PTGjP16VA4woGpB00VDO68OJrGov2d1MfdIcT2qRMEPYd7b3UCu+QsoH
 avZ2630TVdhmbMQwmAVRgyroq532pyK2hi0ICE8lxwr8bi7u+mcjITDkHpvXzjLfdZvgZIODm24
 iAL7Aj5IhaOgp/MhSQQ==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b195283 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=-QKQHb-WBKOfA2tGukgA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: SMxbmnI7z8p4QMsXrmxn-v_x_cnTwsAa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfXx77pr3d9eyi8
 sV2NpqYJ1rX4gcQsZO/ZtieosNjzBEUSbtB/n+DTFN8rGy84kPQYj5luXvuRnRNEPdqyM/y1fj7
 vT7qyE4UpA3/BQToFdGqGE3QDZePdr8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090049

On 12/9/26 11:31 AM, Viken Dadhaniya wrote:
> GENI serial engines are deferred when their firmware is not yet available.
> The firmware loader emits a warning for the expected -ENOENT result on
> every probe attempt.
> 
> Use firmware_request_nowarn() to suppress those loader warnings. A
> missing firmware image still returns -EPROBE_DEFER, allowing probe retry.
> 
> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
