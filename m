Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734980;
	b=iRQdj5oBYT/yEpcaNAU41m50E407426K5rtJvM1CzcqYGOZSra9NPFef/JJZljHmQBEE
	 FR12LymkpexeT4ilFJjgJJYyBTF7To9im4tVmJZrQLpjUrRVHA3PrpPSz56kZOwv3m6P3
	 X9GXn2l9okWo6mU6xEDBC3gGK2+PT5zT8XPVuefWlloxZck/ba1j5TW2Xs0GODV1ZveHn
	 0poqa1C+bwqoSxzGuZgTEuhjk/WlXs8f3n/NFfkj2NrVROuwZyf706nJtzy21K6fRuLLF
	 Fgc3yBWk7gT8FnQaRtZZdEMcdOLdUj6PDkODpMwGgyrhvXjhMD6WBX+CN1JOKuUqSnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
	b=UxPAa7aIVkAvw+qZBRgzFC1kp9+yzIOWouaC56Fs81LW8DseMoS5YYV7LmnCuZ81O7Dg
	 EGqZR1gzF9+HrQ9YyVUk+0E9kxm7SPNZLVfN8lPuCh8e982ONi4HV6iSxJ5gePAqZCTMR
	 Bb0WI59+NcNwt9cGxFmutFyh01kd51aCkM+OVsV/aHX0bX5HdTXy0uMmuVVHszLWaz4Hu
	 yq332ASLYhqXboTcg/Qgunx7+buCb+kma7d0infISN3otwuIPZmCa6Qeh7W032jW6EyZZ
	 HhFRE5lBM5wiyNKzi1tjn09QzaonxCkSpWnwSI2/kitTpp4kLPHgIM90RPhTxjmOCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFABB606A33E
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFABB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQA1S3078160
	for <stable@vger.kernel.org>; Tue, 8 Dec 2026 13:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sF7LufwiyboyrRiIjIw4U0xr
	/CBc94R4wvopTDWgofI=; b=fvLzZdsgwKNLo71tCs2mAtuve8AmBD2o+2KZCupQ
	4l0svrCkfwaFcHXJDoAG6FRqMijvzQyTK3ApFCtQpOIrFZQDDW74wR+avZHDR0qx
	5+/98XWgv8McMGfmm6YMfrg+j21S77ImvNTuUaBU9MaTiN7D76pVcN4PdKTKWqh3
	3xXcM4bI4wvbcwgfjQlrlhN+A5CErvPRxDZUlwamCPG40iC+ZJ1Z+W1wuW6K56QE
	uKyHZHy47U07DKHRi3EtpxLoZCrrP2Cxucq0bWCkVtsxhxSyf5MjPFvJI2XaLRH3
	/9XDmMTltZbF34qZpNe/+Ua54igd1K1sOVvZuAb5Kx1dNA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv692wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:02:58 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b5f6a28d54so69197877b3.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734978; x=1797339778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=Z1GLrws0akHZ297SP9CsJ/oR57P5yGN0ccag4VHtmQpWwpOGwd5qpd1RaZIG8Kkmxx
         TtYJqG4nD6SdHyyVSrnf5oOEXbCLE3Pd6F62P1LZ80IqifO4Dbzvr10/rCMml8JsqKjP
         r7Lu9VkdsiBCr6w7jnTZlsEFI8oROCULDoNTz39/sC9xnBOb87HB0JoAxm7uw6/EDhnw
         qg0ow8KhKXTSQLnSR2NPPI8pQGPTOiwzM6OKxOcWclI2orGeR+3eRuGtV/GcZFmoPXXK
         cs7Yw4Fik0dgDCrHAggLkoTiAA1juUUFtAjFL+sivwPgLpjLzHByiG7m7D7M9E4CV6LT
         65OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734978; x=1797339778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=yow14FwXHlrRSATE/OMExmNu0MR9NhlSQp47/jMZP/QAFWxyjIdONusxZ3fiCia+M4
         OnADjUaJJU4Meo81N4o8U1XOL40ETz6hx88IP+j7d/+8dHYPEx/izIh2IExyD3caZO5t
         WGnKs/upkg7vWBO1KvFNVyhKohQBMyKReP2+NVGEjOpYZ4KSEHlp04iVgH0dGIA+inui
         b4emJI3xypAKbnntGeAGWYM7ehSK6x5sYYH8fIcqORqL0QJ7TvnTzzmezDeEmYq/QbD3
         vmkJw/c6ez0FopYPMwmqVMff7gD1VV0AZnoO/q6EsPSqtrmz9kNKPaWICJxaueOgwHvT
         fLvg==
X-Forwarded-Encrypted: i=1; AL+hErGzDt6sWS+mdgfxfJZ4H83lzd7BFGgaqc+5GyqsIiOmsc9p2/2aqAr4x5DU3Q1QtUmhyNYJwMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8q3q1YKaO2sFLpqkT0tj2JCGce6i/KYbGETk0Iw9GcApuJEv
	D5vlSPWw9bOH0XpkW3AYZBrPbb0QLXldpdmAOJlZKxFxzEqFqvzbS3/yWaxxO+bMvD+uKBSqp5J
	sg2V0Ozci+bKSAlJ3wy2byEWC9HGE2gLGVNJNEsVPQxHx0E0PAj98IFrr59A=
X-Gm-Gg: AZFdTZfalGF2Uhlq2plNvhuqznw7qJd1/9ctl77Bf6E1Mycx7h9mrnaoGZabsPrj9dq
	i9OPNh8+CYI2NktJQpxB4k5KsgrsfOsgKpG+RsF36u1PNLs+ltHu0YzuWbtXR/ehTRUffecQZQu
	MAUDBL9A8W7a+izA1swU15DBGBsQd5fZQP9vVKaIwtcoeyy9+8jPZ23lP2rOucPwJOoRgdi2X/C
	2yNiV2IUalMepeNLk5nF6e3fe6Bp3ZPZov2bWunULdpCanMPwnSVtfilt9L9d6oVG+3kZdowKnI
	UNU2iWSlp03j33/fV7P9A7vDd6fYFl7spx1Mx84aYzAIemiidlqv9u9Hrk8EJlkRpzyeGJmyK5c
	yGvFRc0JfX63OO+aFpTN6yR8x21HMMr+Hvk8DoRMzhFkIwpiBaqI1ePh/V1f8
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548707b3.50.1796734977809;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548547b3.50.1796734977088;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm72571235e9.14.2026.12.08.05.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:02:56 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
Message-ID: <424jd4kjgqzm7c2oobm5lijicl7426xlo2wchlgoiqqhhuknm6@s6zkhinjgv3m>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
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
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
X-Proofpoint-ORIG-GUID: wWU7WUzzS6yc8BEww8JgucsmRx-30evh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX9w3JmsKoM0Lt
 3poy+jStQb/wV9qVFT1N8akOwbWrh0TLlR0yjTb5jfZPwicCkcque7GszTv6k4NKn0+MXaoKB8W
 1tAKWVm734m4L07fYb2+wk3rvVVWPrg=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b180002 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=CjuIK1q_8ugA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX32/NYNIBuwBI
 6zzU+IO6jRyKsFpDNVJRWdBq3aB4P/RFqvscF49Uu2z9dp+2/JGhwPAxS/3xolcKYq02t3UVjyv
 HwTZdMcaJ+pHFqZ1F1f4ObnHpfnpXjyGbDuL7XAFZ0ovKnkAJXNY7BKKUP5Gf5OFyhCbYOPEJMk
 jY0RnOG8Ltw4zSDnHDemaC2IKQ4paH5E4Lo9QBbmCFAb+hiG+wp5oB2b20Lp9YDOR4lQBQK2vW/
 O7T7IsKT2c8XukwHMl1bHeFXh+QXlpsqNrc80ljyzz1wEm3ekTOvcMvJB6bPa8FTBOZ/fCKiYPb
 sJd5RYHbmuO2QYkCbahafQ3XuXb2YKVDik9HcWkRXOdxxcQ+nhXo8oRzmdZ8PTmVJOLSbAB7vsn
 UKeChvY6qkEpXMFwQhSemBkMYp53r82jMR58YxLHnxk1Qn7Qk8Yawyf1l2+cT/uHEBIz9D6vS7s
 +TyM4GIYk1KIk7BofMw==
X-Proofpoint-GUID: wWU7WUzzS6yc8BEww8JgucsmRx-30evh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080044

On 26-12-08 12:50:28, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
