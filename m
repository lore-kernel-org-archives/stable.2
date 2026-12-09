Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821601;
	b=if5m0cLLRPrCSrV5sFt0HD9xnwIsPuLDSVeWoC9qk4vw62pb5H7vv8fKBhlUjoaLLsUK
	 NRo2jdMCNwtl8bLI4rK5w8UXKxrAWgtMt00fw9mgBdrvoJawBDxTUMeE5xz6dvGksbr35
	 jCkd1l37oHF14ujKo7pdlljjlelv0TvFPl++HKXPn97WuaVgLjxs2D/xL3fj5G8ezTT6B
	 c28WYQ3tpgyRtYhQR3f9rL++ZcNpMGzvM1Ap13DkJFehfVkGLoUbwuHrj5tVozjX13HXp
	 wv4WOtuRWOzFdh4JS2iqot64kxefvPv7tUonrDkNhjqF7iLwiGtg9WOPhoW8AEGlo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
	b=b0aXQMYvQZdFmPAkOz20UNKu32Bfm93rMHWQ2lKNFRwf/eWI8YX71w9xaiF5kNNN0NRA
	 qjhV4OUdpY5w5tyLNr3HrB3PSjTan3D4zRqqumRbTUpiW0mAsWnd08Ifvmi2SpkkiJ+8M
	 J1A90YsuYnSnFwK7I+Il9b1kMpWjQFfYqueU0EgwVeJeY1EZQDVajS9LcSagNp+SWm498
	 uCAxq4L1LdiSfM8U5EUk9uJcV37IBCVYJsjCZJyI0Xr2TJvpeEQS0VKNmufgchvIm4S54
	 d5ZHFtqJ5fwma4BTl23EUMira4wgUFYcQDP58X8aaOtg2V3q5Hhjg7V9dDmqu4wW4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22233606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22233606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKZs423132
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 13:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=; b=dJruQtNkNhcuU08N
	tFIQCEqIjrlUTTlMnbV4PMB1mBXKogBIfX9uD0hVHDlUJbQeQChgESBkMtRfZUjA
	Ea4b0PIl9UURQblDAKe+l9bHscneYqkGpLhXPGc4Ov2eWPU844ME41mm9mwcsdT+
	L8jpN9ZHwTT6/pvv2aG6Mlj0tTsmCpRAlNJPNrMwvpQehkyV6c+z+H89vqZ98qVn
	RiUb+2DHq7JpzTS19q8dw+Nz38faXC+gRzSRdTsY+Xr0T2+ulUn3ml9Y/sP3S8zh
	T4qgCbJ9l73d0CIQELjPE4S+AFQkzLPc9JCQ+rdYppGaRDQKyt+GkgztgJhgJUZU
	WLvZBg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3t0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 13:06:40 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso36704137.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821599; x=1797426399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=Hk77mk09W9gMxyxnJFVXwwxYbKjsEqG5UosGjdeeft7/gX8D1uAFJhXwNEG0KCivQH
         p2tqb/lRVmDTq+hGLHtxH2CPDPgGiyFB8XMIyVmTQ2SEeyGuyy7RFg0qOIbGiYNXIIqA
         ptXJ4uOofl46XS6XfOPdZO5pBjGwUBWRr5AFnzEiN2LE2M33ERvQtmssMeda3VQQEB5v
         qfnRuHKDkD/n/BnOGkSdif+qpN3H3+f6s2RtpBzd471uiOmEc39Mn2iGVeSOSxV2Bi5g
         BzmZfhecCdiVr2f9ATOw0Xz1KJahXrNxk+e7bDjtueb4Tj6sNjOBtaOALG9GdgtVn/rR
         RI6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821599; x=1797426399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=IQBGVYIYerPnVhUjIq7+SCb3QMP3DeVFULAErzEnBNlVv8iPWFEanlUrGSbVpYcoJ8
         dlfG/bLyMX9z/z+3gP12slPUqHNG1HgEoiVy89r1QxMJ13dGsokRSuX4Cj2/gaKa/y7o
         QVpXvsuSdCFT+Nw98HVuPqKNcxgG9wI/delIKKRKUWEWx97UJwnnx3lLcLCfESXl3gd6
         N769k3k8gTxuvPa7KGkSLXBa2TlVW8KwOYHuL/ICVXR3ArWkpMl1YybwaXdUWPjtAPmK
         KqdozhbmTHktGlr61s+YWndOITlwMQQ8xZg6O+W5Mqqq6qrEKxV0ut0zcqN6y192CBQx
         dfOQ==
X-Forwarded-Encrypted: i=1; AL+hErHiiXS+cWxgwCl2L6ZDwtL/WV90cG3sZfl3oIfifLxi8YJYPdMrpqK1RhulSNphgTcBlGUfFSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6a5W8PR7cZxIyH3VhNQKYWLYgmOLZlcpTWv8ErrTTvy63Rip1
	zVujsC7JEu7xfjaKxGK4R8WMhLJ1cUwDKiGfbM/JSOJw8cKumpNnKbb0i0DWMqVQyH1oTJEG4qi
	ycpgc9QKAQANFVXWGE8sdHqoyGvj4hWarZBM6hPB3cBb7e+tggF7C5ODq/iY=
X-Gm-Gg: AZFdTZdLFyzti4/MN90/atuuZd4HeHKHxYvh286UR++fExK4E2yx2lwxfjOUKA+1dF5
	UVLNX8zQ+mLYg3L9gyvZH+fuyu9BPLnj4WfHZJqzAAP0YKRQzh9yG2BBKFy/rgzZa13bwm0Ke1o
	2j/+Qc1jn3QcF4mWnaYLd7VEXcARtNbJXc2ul+Brqp3h9cWkg5YhUenQt8yWAKErb3O7kvRGwX5
	gGudkTzIILHjeNqz6zXopJPVKFBe9E83U7kLb+pmto4jP+joiNqMUo/GY6jQI62LHiNt9lyQPuI
	agS/4yr8MslFh26B6HsUykD+GQInbp4BsU6Cx0JxZvJx/ZLGDtlsPuAeh9440iYOtsRTeIrBetD
	AzczQW4LZCJTdgajatStYTppkH2QQLNIAMkF1xZbnEcJlzb69UnqpJ4cgASu4nyZWxkMSzA==
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331689137.1.1796821599276;
        Wed, 09 Dec 2026 05:06:39 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331643137.1.1796821598756;
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm684922a12.27.2026.12.09.05.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Message-ID: <8655df17-7b5a-4379-ab9e-9dc836a5c34f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:06:36 +0100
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
Subject: Re: [PATCH v2 1/2] spi: geni-qcom: Use dev_err_probe() for firmware
 load failures
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: kezKyVifR2BEVVdPD08watb-JTdRMiA0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX97i0cmXq2jEc
 AJ6/lFDDfq5tX9rZgDJWCSe/j+brMez8+c91I/3lxaw2ZipwSq6/82Euogpexnqrai3f544mxz7
 ANTdu8MlRy8NaFwQISR4ZpNO1RREJU6D3A6BsnoJdmC6r/+MaQg/Llb15dy9rinttQAG9dV5Nn3
 csC+CXfdJBkmnfV9/vAH7Fg90nyqiqPzMHcxshEdNh9CLjp6qWbrOGJswybnOZ+wdo6+eW2enZZ
 +5S0t57rB0k3cqa0jqbOLLdH9Oge4IzuwcxLo63jOnuRQz+w5g0P7no1qqENwORSkCXEMgcXcMc
 8dYDVFM5Lh0YFOImGfaEVTqz18CU3wcN0c6dXRXViYoVA6ovbv4pDy12l3cCfUQHSiSoozgilX1
 FyNxexIpykbZZLSyggtuCvACOjuO5UVq31GHTW++g0yw0P+OlEDejQ2x3lMBsVz9uOdghVlBPTK
 a6PwBEAR8/if0q9/ICw==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b195260 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=woKYwErzVfWzmjfpW04A:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: kezKyVifR2BEVVdPD08watb-JTdRMiA0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX7p8cA22AjfLL
 XGEbA1mGwQGwcnEEiAjGxeIfkVCex6U2v4qhGGT/3lNESvIwTNQ1j8N4jUFtHiBW5LpIImicIdj
 KJB5WyxKMsNS4UAt9Qz7g5HxDEIX7c4=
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
> SPI probe defers while GENI firmware is unavailable. Each retry emits
> the normal-level "spi master firmware load failed" message.
> 
> Use dev_err_probe() for the error path. It records the deferred-probe
> reason while logging -EPROBE_DEFER only at debug level.
> 
> Fixes: 99cf351ee1c4 ("spi: geni-qcom: Load spi qup Firmware from linux side")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
