Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212703;
	b=dkmE4wzVH2Rx/1zEg1lqgkk/S0qMiNFIV/4aKr7w+k+y1q72ayXp+fWtTMwRtjAKlmc1
	 lidJIXFAd1H11/822NpNGI9J7LtVMSJQctNiHU71y6scb2QoU3xz0yVwNY0yumrIV7aIo
	 W7b3kfTTtbdJrXYl2r7XcyQ5XJyBY8Bfi550xPKb4Ao86Ry/jgHlKAfVx/w+TFfSE2bgp
	 4wKJ3MTE8eO6hncNQ8GKgjF389NtLqBAYa078AFUtvi6IoIwXgDP9LlQpx8gT6zJ4ImRV
	 VsAHfSNn5/t8xpDYjy5lX1us5JCspaBQkpa2rnQ0wxbCHaTxzNb3VPSSUjBpjQRjfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
	b=bb8ZubaLrvgDFQU7bD+/lML9gCSq5W8Qm0aMDgs2lIYoLIZGHwTVuOWxnZbh6jKlxkVO
	 U2K1aEoufBlKP9vtce/uuPjLKDfiY8eUB4gLrtUqb3XL3rW7igoap+SXdVBgmPpX2x/mm
	 Zg7bFNQFzIhe3AVqEyzt1bmHQEdNLisbWUrMBcwUKEvjHzmlUNDlGOhq8L52vsEQX0G9C
	 SaNpQC4rCIGQVhdD9MzQVKF1XAyRHWR+/Tj3MYiq/gPq7grdLWp8L9FtkQCsgI1/afWlC
	 uKvM9r6glZ/C8eXgV4ngn5/HONHaixnPLcEcgYIi4MV6fSBjkIARmdiwTSvuCLGNh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D05606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nVSsVrE4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QP6YKq4W
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGOi3829926
	for <stable@vger.kernel.org>; Wed, 2 Dec 2026 11:58:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=; b=nVSsVrE46sOOYzQO
	RS+UbVOgsc/vYrBnZPOcShkC/f7G/uuZ3PaDK+ldJBo13X6QA+P8zJi4rTik+ipv
	vM2ILr1PZREVpU7U7EyYac0zpStD/QRj7EOnxDG9Qeyu0PPhxL/UCq6g68V/MK93
	+X0pi0YmfLl58WK14/mE7CEmAwGJz+U5++GPNfR+Bf5zUn7Uh2mRm/crGNeaZqOR
	7u99BHkJyfMZ6UgZH1e8BIJpS+id/dk1G3t4yQTDI8hq3BI+qHPhzc4FGv7ACxVU
	LhbfQMlb41z7b95yZca0iNc96ZLu7DYvc2cw/NTKYPoBNRY8yZdD1oEvumk0v2Pt
	DVr4jw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9kcsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:58:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94960131b4eso1360295185a.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796212701; x=1796817501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=QP6YKq4WK5fb1siDsiP1UtTZ4hfQTTWuaFH9AC8MBOIT1CxbiO4HdlyOqIguVQes+9
         MNiZRZamMhwkBKW0xmr6i+3AAh2eCeSxdxHQGjRSrqI4aL9hOU6q9bFDZ56vKHCuLr5Z
         q7Btv5gg281UqBEtj+6zY9fgYhUe3wVTpOa14pmBWbcd4zoCFJE2UdYlV2vA+ZtQ2kXi
         ds82GoqgGsDAOGmh2VWKJJO/2+NfAnAojm6UUPLsmmpyrxwzzScjvWMW/FubtjGJkTp2
         lGzXJ4hCNx5oUr10nngEmMCEmsPg01VorvzAFzglTAXh2NS41qKMjtTVxW+JKPF+haaT
         Xzjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796212701; x=1796817501;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZN5UfeGSU+l+CJP9b5BXZYraCGlU80JU4yvS17w/5s=;
        b=ZMvPx14O9QSGoTX+wwNEOVxNIyfz2/er2R7VLFuxhDawTljtqcvn8V/ncaih0xLJvo
         hDA0HOK+3F4Zc9d2cNPAXvMnqt2qZtrvNaRxkzo3m5Ax4gO12A53H+JgFpeZxnoI4C1A
         FuQJQUKhKuNcJVBIw6f6fpmai1cVJE2FdogXKotyzQjTM0qHsctUF0loNNDxF0bdjqXl
         iDl4M+uDHnPpoW0w3euLZTaGbiG2n+I1sb12uTenFv46HEDTd0MxYJ6+ytVuAo1L0xBp
         E2j0NmRDH2N1VbzMvdUPnP1+yl9/zX6OP7kfBJ5ca4ty58bCSsl1+DqoDRzKYJe6axJD
         gXeQ==
X-Forwarded-Encrypted: i=1; AL+hErFynSM/ylgQgQDtDwWF090jOeC/cYeKiZGuZKq1idKY2N9xNh7w6To+8jtJO6CO3gQiYTBdT3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8ff8jLrMiWvkHPxGzg1Im/fdI0JkyUEBax2ZfpcCKbniCcf/h
	tmXXr42v1gPWAU2ZlM251evlYmdPw7usWoYjIOZ38Q31SABUE5hOf2Z2gd4NUgkso+ByJsmlGPW
	i95u1zzjZDg//oY1Lh3nvPjWCnRh80WkIRng5lj3golQq2lrFPghrvITlEi8=
X-Gm-Gg: AZFdTZf6WsIeCwsOnWlHycxoBSyJ9HNTIPyMPvW1nyWNTkdlJmmtSnlgT7ywKHYl2/3
	1GTfZLzjtvIHvgiJh4oqtat8ZgtfKWQhBccXZv0FZgqT6g98XDRbmN/Egw8NQQJh4AxZst3qH3A
	lGXLpGTwu49+1zeOBSts/sf0zx/rrmDUzB7N/ULRhzUZcFLYuVGBPxPgbzv78X7IZ4p31+ZRw6u
	2YAQp423rStT6h1AKC2s0X7vhBHE0H2P7FH9kOpFoE58gY9736ZL0jH4Lp0y62e1/XMErtXn9vD
	6cslTaApCanL5s0VzognQ2BOG3Ot/H42H5JfC3R92v6UJ6ndOUztxruYeufOGIVHeD5z3EigrUL
	TGT00bMUWjrMTwCdW++MlmTYuPniRhf2Iqq7dBcWlnKsJfCUe7INNz9e01g0DldEfjukZ3WZAge
	Ht
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081066585a.42.1796212700679;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
X-Received: by 2002:a05:620a:2708:b0:93e:7944:b869 with SMTP id af79cd13be357-949bab1dacfmr7081064585a.42.1796212700315;
        Wed, 02 Dec 2026 03:58:20 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm79039228f8f.16.2026.12.02.03.58.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:58:19 -0800 (PST)
Message-ID: <9d8474c9-dac5-4a36-8bc9-0b96a606dea1@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:58:18 +0000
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
Subject: Re: [PATCH 2/2] soc: qcom: apr: Publish GPR callback before client
 probe
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022144130.2443667-1-mohit.sharma@oss.qualcomm.com>
 <20261022144130.2443667-3-mohit.sharma@oss.qualcomm.com>
 <bfd794ab-7c62-4627-9c96-44a8a3bf5d3e@oss.qualcomm.com>
 <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202115458.3298480-1-mohit.sharma@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Hgur5Rmcx5ZPPpWuyOoe_5coqz3_lqPo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX++99oKXNst+m
 3BIfXGLX7/jyRIXv1KnxAn/lPttNCUCTtpyJBRoHQXydUUr+4jbMTobVSQj6avi5a8YUI3zrnLa
 BjYsgEBopdz62/lmIr9KObyvIIezTCg=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b1007dd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NfNxyCbOeKvCvTY2FrIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Hgur5Rmcx5ZPPpWuyOoe_5coqz3_lqPo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NyBTYWx0ZWRfX9irs9n5VWNf6
 HCP+OvgbmhWOALBCiV5Umg7KXBFev/q0vWbyy9gd7qCMQl6sWGg5TVfd2aHl8nQ5oUcVstq6W6g
 F5P62wgRDLPbIUGAjOmei4zrALICXuOb2NOQZVx8+O6+snRDisq5EnNGVYCjwQFaak9iBOkVWgW
 PJ6wKHdwGqHlLrfUWvKT5jz0LJeTUVvfGISwqmcq75+x5OT0FEmuWOLPUq2gYEs3NgSzo8bMK9Z
 PyD/ZTZF2riC+PYSFUAVQO6OXWSAt8YdLmENpbqWgGfT5xmJEpCcIby0lEEK2dnKp+o9YQNVklA
 F3GC6vfnOQR1sBW0crHfB9mUrvGUa2IL+DJAX26XU05kcIGYdVp8lX6Un1Ar9oik3HwrTFuB5Bg
 6jP7iSyaNhT/r6ez26lkw3Sl/aLSMGyBG+ihzhXsaTNJPvLUxdLCKJ+TaGUOb/PVBGzEzWfKzfc
 SlPfu+3B2SkFS5A/eig==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020047

On 12/2/26 11:54 AM, Mohit Sharma wrote:
> Thanks for reviewing.
> 
> I added the PR_TYPE_GPR checks as a mechanism to keep the legacy APR paths
> unchanged and avoid causing regressions. The GPR RX path dispatches through
> svc->callback, whereas the APR RX path resolves the bound apr_driver and
> invokes adrv->callback() directly. Therefore, only GPR requires early
> publication of svc->callback. The matching check on the failure path only
> undoes the early callback publication performed for GPR.

Please be mindful when you are using AI, this seems to be done by an AI
bot without any context.

--srini

> 
> If removing these checks and using the same callback assignment ordering for
> APR is preferable, I will update this in a new series. Please let me know.
> 
> Thanks,
> Mohit

