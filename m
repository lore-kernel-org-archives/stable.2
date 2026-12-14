Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246469;
	b=kpeVpsVuadS1pAs3NUDYfRikp4A9jArbSmCtkDcsYmDeBUurFTeLKLG8Qiiti/LrtfJk
	 xVl9QyTv+RlQ50AzJ/TTY57xlGMJMnJKNcInwTGFAfpBunyBXtO4XlFtsh7x1lV2hJEAQ
	 TuuBQs5aS4p1qts+jrik+WqaKNGWABs2JRskpwqqNyxnpigz0wPxtG4VKnTbud3zXr3Ss
	 otZHq4JgaVkdl4ZghtmpfcK+DgbACeyr8wLwBvm0CHWPXqqxMfTH9TGdy43HwE1UCfSFg
	 nL832mPz9fTPeG6e2dYTYa+vc9+iNVPvJrGnOz9EHnEXCOfFL4GRXCYGfqHpTFlz8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
	b=XmYBMXSBiuy+tUdkV3iw69g0Neux2D61g0t9wasiukhDjGC9v2sIZn5jLIuYC5x9T6Dv
	 OdAnAOPdR8zQp5z/xY74xbeOpitT8GiQ0Jg+zI9q7imSOEL/+7udGURcOXXWB9ZFB3mkr
	 tE+OsN0mSHKoNHgYGowlv64lLs9z6O1fBCicCAVsvEShZlHnrCFfam0/I3ElVxzMSHDx2
	 mBD7pjJ52GaeyF6fcArEIPVhGsyrgc6KBAsxVevkWu8FVZSvBwkFnMUyURaSXcCb1dizo
	 byEds9ZYH8FKkeZP3fMMrfYrTLS7mUfl3vOIN3z3H0SzVV0H5s1anwpB/F3t9zDBEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6506A606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6506A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y0qKcRRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1pxBGxI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3YRf1047266
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=; b=Y0qKcRRjzaMdanqw
	Dhd3XSu3uBiEtibRVVVouCP6XhEVheUbLlcR0Lpc0I96Q/r/MxFEG3K4n8YRGOdW
	WAZQyfozJWx+GOVGp94tOGM21WEH3yDtbIFQb+fc4zL1Bow7XZnzDtUqt0ISRBmZ
	67TIpMZQp7K9ljKAlNJykLoS+x1MKhxUxtz93GdWxab1pAhqUbXk/xUsMwNX/0ee
	2oGZe1arjjFudzG17ZJrlTHkFo1HP+K4bCgUsRHUAA4u1S8xbeCZh8NX7vxdtuIL
	UXXCjPbl7WhbUPyvCcjIySw+d4GDeylxckQZyFBRG1Ymk9+otVMd8uV0Gi/yPFib
	ErPR5A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr0dw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:07:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0636d859so115937137.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246467; x=1797851267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=M1pxBGxIoFNdPYA75kyq1BaL7rW1CZ2VTzVXDxDV5ZDl2O2XqNUIqHLL6NKqJiMb7l
         j0yVCdQ6F6xAJFcLe3HA9XWY+5DlaiUoLTEBhxN/c1KpBRuVoskUGYi0LbbHTX7PdM/A
         LodIwuFwwOGvX7CEKESElNyTqKaXEquzccP78xXj+HoG+AxsTvd16Lga/GCD0D7afEFC
         oxRTuWK7+feHeTB06ZZDgH0sqQ7g/1iQPLewYIaouAcfilcv6jnxvPagI/7yOV8DmXvq
         inQWLwAlQmnZ2ra5I270V2i6SkyvsDd0zx7cd44JEJ3e7o4NrfnQdYubpqSJ1Ei9zkgx
         aBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246467; x=1797851267;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c+YQXi5laPqqsCQdqfhisiIN23K8TL4lI0kH5U4ccE=;
        b=2DCTl2iDLZqW2xENOynBPIJFMiF6QFGjoJ2plQYqQ/zgqPMampXmcGSYbGSJAYzFxX
         F2rmxIXm015DO0ZQKsXihP+4FhnhT8i2BBX8q6HmITG035C0QFTAfrPutNrZW9q4KYCO
         Hi4TEJ5zSGX86j9Q1GV5zq1z7BNck/hfNiMc6q31E6RUGvSG7w5HpytmOd7dwx6CfqUF
         VQbgkbTQEB9mwHa2xZyTSmYwCdXSe/3Ylx6TjUOPUqtSvz8PeWT4bF/giIsgKVUjYjwH
         ++nXQYMXiz3NJa8sZKscBgxKO4oH4kRm4Po51RHHiao/hTn2Mj09ZmkdVDGmvQpyVXIU
         vSeg==
X-Forwarded-Encrypted: i=1; AL+hErHx3nJzQhvAPFaOlRdTEJNcPNZTQZeBkZFCPhNeK1oTjLtaSG3xHczzQVUGOkYuQxxZ2KTZIVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe0Ko29WVOTiz1O5j8PNjFYJ7uXUTUeSQzahRdFFqLo/O/P+RK
	PRYGG3IqlcWthkS1Vgxgn7u4QClPjpZcLlpNFeGWiCWDDLiGgDdu2hDhXdqQyj8oBIOtD5s53X6
	20E0TiF9grSU5Aser/nbBQQ1TkixcASe+6lKID7VoU1CSArfaXeA8WW9s1pD7dCfOdXk=
X-Gm-Gg: AZFdTZeUrPh9DDTH1Oo43bfekFbJTLvtwpzeebce9VH5zm3W7seGaYAct/7qfyLUmbL
	vhzq+uwFPdkQQwcpuypDUfKrz7fv6unZe50nP0fY37n0POiGILjIhzmcTuOs/vBtF8bDSEPMX1r
	VYaeKbwnWlX6z/J+3JBvx/xq40XLSUXVJxuZdpp16+tpnRk5Xo7zJeNvGkZ9fXN+DzESP1ni5M3
	utsCHPvIK4ht1EHAO1yTVEQ3fLz2HdP6Tx4vml+8z8H7kCqhF2IA6f429HOTdG/yaIizcilJI2f
	BsEzrUc8aMgROsinEdDxmTkSDK2qqcVPMYAxyQxwRQpPbYkQJFtgOuq0GFJI/OPGHOkU/wU0e3H
	Ih3W4/SSDybULBhO/J8YoKP2EIYmwGz1Xdouto7E8ZE2z//3//AebNSChNL5w2X3GAOvVLVM=
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273063137.2.1797246466838;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
X-Received: by 2002:a05:6102:1677:b0:7d8:d919:d151 with SMTP id ada2fe7eead31-7db87251126mr3273051137.2.1797246466367;
        Mon, 14 Dec 2026 03:07:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04ada7sm1881875a12.11.2026.12.14.03.07.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:07:45 -0800 (PST)
Message-ID: <ed3328cf-132a-4aaf-bb13-58f8e2cbb931@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:07:43 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: cpr: avoid 32-bit overflow in
 cpr_interpolate()
To: Jingyi Sun <1045704958@qq.com>, Ulf Hansson <ulfh@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <tencent_69A770EE44BA7F15E94255F0D968242DA608@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXwpA5yQ9j7ahE
 iGl8o66d1jpAxCD0rG9xiDNlYPER/ik4Uvwa1oFLdvFbdJk431q6hzv34nZA750vppB0eJBh6dO
 KiXXglJxrhYIwpas4xbk7d3q/gOUJqrogrc8lpU7AYSV+wao2PxJtWbkrZjBzCd8JGJWkRwRXTV
 U2hiMd5K9m5hcUiF6Lux+xkPXLS/AoWreyukryq+AYhAe5+dwLp4ityTyhejaGze3dqk1rEwbGA
 qrvnG2vgj4iyTzcMbmBk15JYSHRSBjIzaSdrvKlYJAeK3gEgeowqSxgNpsHjQaFK/QB6YRAikd8
 JWkLB5fUNKhWhfQc538SbQ+u2iboDOCH347HYs3t5bOTmYpOznRnCd1EnDbCgsuFSqgkR/Ks8Kk
 MHD7+yEIdmW5t/kK5fURKUyguoG8Kpl0Nd5R2BDwaDANm/H2L9l/PySyYObWeniszqBAM606yTQ
 ftJ5KV4EBz3HYZ+9Q6A==
X-Proofpoint-GUID: dRvNE1ZXcxaXFnaIhTwZVz5e8Lb6hf0p
X-Proofpoint-ORIG-GUID: dRvNE1ZXcxaXFnaIhTwZVz5e8Lb6hf0p
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fce03 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8 a=EUspDBNiAAAA:8 a=RMfEcbvsf8JM0JnZggEA:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXwTtR0tbjHSYo
 zpT5nZoC9hu4sQTH8tuIuANyFj8k/oK4AZW9dynv7536zC2X/EbQgTPoer5ivnWNj+OexyCYyE8
 brU1ifz4WwEUJyradXnJq/y7Zb5qcw8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/14/26 11:14 AM, Jingyi Sun wrote:
> In cpr_interpolate(), temp and temp_limit are declared as u64 and
> divided via div64_ul() and do_div(), but f_diff is unsigned long (in
> Hz) and both (uV_high - uV_low) and fdata->max_volt_scale are int.
> 
> On 32-bit architectures where unsigned long is 32 bits, both products
> are evaluated in 32-bit arithmetic before widening to u64 and overflow
> whenever f_diff exceeds ~2.15 MHz (e.g. with f_diff = 100 MHz,
> uV_high - uV_low = 100,000 uV, and max_volt_scale = 2,000 uV/MHz,
> temp wraps to 4 uV instead of 33,967 uV and temp_limit wraps to
> 2,431 uV instead of 200,000 uV).
> 
> Cast f_diff to u64 before multiplying so both intermediate products
> are computed in 64-bit arithmetic.
> 
> Fixes: bf6910abf548 ("power: avs: Add support for CPR (Core Power Reduction)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
