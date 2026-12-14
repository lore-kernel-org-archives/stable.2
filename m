Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254446;
	b=GTJ2RgIvNqm+mH3iB2J6AxkZadZSd2SVKF5A9WNljcqI7PXYnX2M12OI09+vWcBTPFTR
	 YlyInFPY1ghA3FUbbeNrytZfztKKKKijfc5Vz87ob9JTcd4JP6M6potkPALT0CU0BTGXb
	 Vf1jC1QOtZaCr+dzcWaL33c4hgbgIOntZoF9iOj216goYVpIHFBVzleORmbSQmbAlgzTP
	 zj10bPDD88+e3rZSubh+pd5ShAXBg7KwNbh4jTBDmv5PExzbzVR+b1VrCrCNFt2IhMd1v
	 glAiTlEQ0s+UTAUvQhmngksUTt9X6hzcz5iBEtmyytCr2QaLvYPXxATjcsReorfGC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
	b=DxnPisl0ppWhWHV57/zbpBmtyqcSgfTDsE98cInEVElBZiUdjutIoxtRZeTKoXdTNdON
	 31bF6NUmm0E+xQgkogy3Kb09FEobMmSAdUdZ5w/Jff/gVfT/LzYiLwjhkb/CenMisdFGY
	 QWaiXC7xBKh2DfgWo81kxJ7I0BrblVuLqK/I9eHCAZ49MFGZDYeISt5mnz8EPPc8zaPXz
	 XPOnGtqLFnlZ66t6BawjGtD5Esk1ejVz3GSJXSWsmpjkjrz4obidC/omcOGojTRjUTUnR
	 Z554q9pN9WhLdd/e2UeoUMCNdGnx6SKpdPzDYbxZ5Iht7JHN5guc4FvSzaaaZEqwDrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C15606A32E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHY6V1966738
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=; b=ZXFT5AZ7Wf09Rt7y
	pvvq+ctuQOyKe9yyK1gwBYc7FJthpVtVSVB1OxTzayXA+OaT/6XKJPCGnjHxzReH
	+6W23FLFiSPBCjV25tYqjPGuHTKwHs6/kfkMqxLWxutHQScSE+zefFHTOTZpxrOD
	qahzWUdkLJVE2mfE0hsJltS9M9JJ720ERy1TkpeQBZQo0YmGNGkpIN9EpNM5BP8X
	XukG2St6H91ksj63fbm+S/1Omk+O58JHUpvKRia1hbrhf6nBijzSbiVYndbzqONy
	0nsumSHFs534+bCPZQ+l3OtFsPTATWvRVFEbeFev+XF0bWjXLAIzyceXE2/vB4YP
	La5YCA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8v48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:20:44 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-77f133855b9so112296137.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254444; x=1797859244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=aKXBB0TgbnX0WcNKtUaUW2meis/rzBXRK50iUPiLDmlo4CRLlgJp7xJjYI1S1Uk5kv
         Yphnp+f67PgSeij3WS5ZQ2Rs6++MyiSU5tGJRkjcFCQ+dgI8N6hHLXI9HllaPT9vtAzs
         +GK1ClpFLDQfUKF367KEHo0XQ8cOSN4KaMXrD67IDa/bnsQaa1OOrYxH0DclkXJzN86v
         Ll/eYd5SNhkOveLrZkjMrOhE7YuOjNfZhMkAqvwB2jzG8GQoPW77PCa2Xz+fcvRDO389
         vgCzkBJH+/ynFqx3axiA94+Hic+XYrsKFM2Ob3cV7YRYlKq2xPk34D7rIIrqZMi4T6rS
         uSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254444; x=1797859244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=NAsCyqbgSvSKonGDfUJ6NvxHsJaR7k2lAbkLwKSc+Oi26xeRtzFnMKGopmwLDmgCN6
         Ha8vdrDG59nXoCSYXli03KkyfzOZmHjVVC2RLjQepAiBlXl4dwxyGB8W0yKbxqRKEGAI
         6jstszsbRNrP0Ru3frTXoYhpDobx8qBIfjWV/DyURPII10QhxelYmjuFnfHNf3TUj3/g
         aJjH6lX/HqcXyxz/3xRBnuy3/kOSDo+ssdNoGuN4z1rGRAKlP5STD3fL4DusGZP0tfZo
         3Mc48hRGbLLLPe+a0n47S5FVYJ4Hn4/gUto+RdUboHJ1W45kK2Gdg2bs+QOO5amADEx/
         9H9g==
X-Forwarded-Encrypted: i=1; AL+hErG0CpH7Ap+bIE/tkCIO4A3UDgplNvnLhI8Ar77GZwzZitEwGNyAaBmuW9ZKW1QPBpNthf33XTM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI9CZ0Z6RwK2zeYiJ5kWvFHmL8BPqNakkpiF4ipEDpOQgvE3yn
	qCvtw92+DCvjXyLf/lUru2yWxp93TTxQOqEXUhxm0y4XKqkx3qS4PCKzS/k7Be/TnJjlDTeHIiX
	RzuAc+TTeGvUHdMkOUR1huF3dsK6ShAqMDMeN5J4PQtiWI9/rAIkoNDQM/Lg=
X-Gm-Gg: AZFdTZd3NzT9kgdoc0ZrNcErF/yfmO/zBvEav6jAk9uZv+W9fhWy/xoYYqg4uvpX+c8
	tRjEia570X5sRERbLCRy30/ACIkJ/FgVlXdRqXxW+Yw3uG6kJUJ7QST6XLGQQACaHp2+EQfjvGa
	OCYEPvyQZEfrVaxEzQ3ygL4wAr7fdL8gts6lzckiiCpVcF2f5xUB2NKkbCzcJHfFiex38SU/jTC
	s0NBOyQenM1bxMwlHDT0o/GMNl+3CWsDIOyxv976uOA/Rnjei/oPVk7r5OBxqa/Ll5u765Z8ghD
	sCFJSrJ4ioLeKL04NMwrICld2bMB4LVFDtMhISnf12XCgSGc0pOhuonQceByQv1kaEEpXvXZV0b
	WOYjWD7zSMq/XZ7iScleBDS4/KSoDKE5DQJaf98uD1hNKi7ILSUn02p7A6FHyegRb8etkxik=
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118983e0c.0.1797254444090;
        Mon, 14 Dec 2026 05:20:44 -0800 (PST)
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118965e0c.0.1797254443676;
        Mon, 14 Dec 2026 05:20:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm179435366b.3.2026.12.14.05.20.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:20:42 -0800 (PST)
Message-ID: <17984956-f65e-424a-9c74-c3289dd7f0ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:20:40 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Dang Huynh <danct12@riseup.net>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3PgzxBKyu6nk
 3KZWZ/0p9OhaEvLJsJEH0xDovMsxX0l/3TQaMeqPvfsufnyawF4WEWe8nXhjGF4xvbTQ+iMvu24
 R30nG+akOOp8Gwo008w7IT1ld44XQ6dWBEXzsEfnqDFytQ/DRzpMkNV5Us01PEJzTceYjQqj1YV
 NlSfEMT38rj95BW1S5O5OWjZPRkdFxa4bNfOk41fVeQ1SDGdZlNqnxUCLh5isItt/pGJz7AeWWt
 4MMKzgc1jFBMpwGgmBa8k7dZjz+LCcpPNKzsxZ/PbbUg8LIyFEzHvQqkx/fGoR2XFn7Z2SyroIZ
 V+SI2rGR2EJlhzr+Dy20IWiHEkMKiJp/cKPnFiVvUiAxSlKrMOKSzV+OKyQMZUbe5x/iljLVNAN
 wQwA4zbL6YR05dfdsD+BcgVvBEgly3z0q0+QdMTgjG1d86X0NqFvK6cQjspMXP22LFZoiHz+NLC
 49gduDDjvG5xp1E5S3Q==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fed2c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nT8EIW_gvmIwDm9hc3oA:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: U8RtLDUdARuM5vVojhx24Ur_-b8wiAGa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX6FUW13DgyvZc
 gNb/5Z18YXPnYxCfbQU31hxnGsThCHu6rhs0VHfK0QRq16BikXArTlfhSBWQ2uoo2hbIONQANzv
 9e8/c+1UurmjQBz+USsx7j7i9+qP06o=
X-Proofpoint-GUID: U8RtLDUdARuM5vVojhx24Ur_-b8wiAGa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

On 11/12/26 1:00 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
