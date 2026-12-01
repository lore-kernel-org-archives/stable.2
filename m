Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135656;
	b=aurkVsqJHQ9Vywx/aHrANyrDafiSrC2FizxjVOaAHjQvr2fOzL23ynP1bBI+SiCt2Y20
	 /f/DltB+05Z2zQ3GneOLoHCSwayipAy8BG/NQ7nYT3QHo2MrDMJMXQUvE5rngrJmmYa0n
	 IwPFIUY53i0fPfiEpft/afdHhzuR4wyH436OvOQNsURqR/c1R7AFL3V/+R+elnNaLox38
	 oEg/owG5uLiNBwxU4FLnk8N7K8j63PyTszmtz5nFOtvNJc5ock1ggQ2kdVF5QX8g8ldyi
	 z15wCHQDKoLgUqyT5VdGFP+dPJ+KVoDbHQXWPiW3xOSA80Mdswh5chdcCw+iJrCaTJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
	b=k6jZxbf8jGt+IrbDTeAQGGLtiR5vQyoPHQaDRW1OBQQKO7YulUtZ+cEvQWhQidni58Nz
	 56oN3uX+tF9gdgCxJCzCni5lOO0Qr6OTmTwTzGOatYJc6LbC5o0v8CFzJ6ws8IPs1Gy5V
	 GXQam4OeWu0vA4n1UcWbHUIaDib6vB/CCamYcpfuHYBPLgsHRQtpHeK6ToBvEyg0/ueYU
	 mhZtEbmib5bWWzO+uPSulvgUu1hcPD9jCjXBhTLtPo6w6q6IFlRizQ/hoex6+QNZB+gw1
	 atlvYDpJIekA9VgEsukzCJYyV2f1wEWawFrFFQEoTWYXIcWuFmmcmQLb+Q8AXBXmc9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EZUMe/sI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmsdhblI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75209606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 14:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75209606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZUMe/sI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmsdhblI
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1clA006964
	for <stable@vger.kernel.org>; Tue, 1 Dec 2026 14:34:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=; b=EZUMe/sIMnawo+Qy
	0OLSer9gwJ8CDabGRIj66nFXL+8sgg8OtOUCD3UOHwIk2QbCZycnAVOIe7kHNFJ7
	5KYGiKKlysrGN/joxpk5z86UqroJ8RnunHImqx/pAfUarvNaUYLn8EpMFEDu+K1k
	PsTFj41K5otK8SVyVIr4A9NXI2TU95foXZzJvlz0Z0wCEMG9UREH9q3bG7/bxKZZ
	4O/sc+8Pbt2loowvMSR3Mn0pVy9IvUu2HUAiAJG3HnxGKTZ31Wri2thav/SkLGUc
	oiVNH2EAL/Qr1Zg2HOf7XBiBjF4fUxYpkZptLzATM05vT50PFeY/FRupU3jmKEF2
	ed1Kog==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1ja3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:34:15 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so471925e0c.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 06:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135654; x=1796740454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
        b=LmsdhblI4rlGKHt4LARgacaitr1XPrWNMVgNDayIUG9a1Q8C2cJrDzUDPQlVHdj1CE
         1zC0NvuqqlCg/vcIGnJZ4vzGeY24HjJ6327KLgnsOS4OOPYr74KLabEq5LacehDhs9xd
         qPW3N7jDrPn/XK+pkzHj6jvA/tBpWlevrVw7e5t+tIi8J4Wl8QCUKMyN58cAEGidBVuI
         xNVTMm6bcbi+0fk1iA1Rx19wedEXcYgT/a8uxmph24Vm0h5Eq3dpcoyDvtcAhiAyWY5X
         iwx/4leDlZzkUXFeYhG/8deotv4gzFoOUM7b8uF1Fc9blKcol/TfuO07jK+EjCHfgf2O
         q6AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135654; x=1796740454;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mizKIY3IVZyiA1bx8m4MaG4GvB4BwvyQPix6CEmjAQg=;
        b=GgN2P3MbHuK735lDtKjTSbYjmvl4z8qbyWDrIVuSTtPt6nJQNvHeouGGGzhFKvraPF
         cQLf4bOhMnuMkrP13FWV+Ra8zyvHiU4fffl6DHmlbR0n5LbLMomzCOhCSg+vSDDlMpi6
         0TwVsocibRFZ96EVU4FJUnUUmAn+bViZf6n+73DYYwmARr5HMYodTzVzOUcQB0L6qJKK
         JfZ8EEqAnjjKqscVlbNvvy/RKLC0j92e9+Uf3m7YJbxxCvG7guDxfQ2iwqwO5A10NJWO
         xBzDCYvl7n04uiWiO3aIbDpzGuSo5I51pVsa9lJmZ3irLRSG7/V9uGkbXVPpxdtyrdg8
         wbPA==
X-Forwarded-Encrypted: i=1; AL+hErHCTpRPGZWbeJIsEx7Q3hoKeFwQZ86Ej5v2LryyPiBRpUHhIeEu0YhqakCJcpGWbr7Sl4Ell4k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yxJG0yBrmR5JfckrD2tL4hT0vwtW+PCxKHFlBc7s2gvpiOnhu
	zc9lksW3/iKnXFyl8TXbltyxG+5YrCjjl6umjK87uDRqN2pmTxYsjcd1G/Xnzi3o7YjltQcmmAX
	2rVgE2N3ROXO2IzzUV5Z3rWzqH8LVoLxarFGTbJ/sLoaV6M94icr8+E7eqss=
X-Gm-Gg: AZFdTZdloGqxv1kZJyv8jbtYpDGyiriD4zuJX3haslF7rN4pHF7tTvGCkHtgcHhk3DW
	Ars7kRkMKFVJKFoQe5vezoB5yODpa4VPWq2/Dcjd21azxklQncoq7THudWKvdEMF2j7pPINOQky
	iRZJvymHhzh1VxlESIyMPUerPKHX8wYMh4UhixmwGlNksHoPg5uiMzsDLW7IrQP+BdVvBTQu10L
	1hYr5++ILVl0HfjxqjoZ7DQo6kbo6E1KhHi7LBcB5ckPCcFGBzS9PuQxbWOswobz1stOs/+6nUh
	Ekn1mQk7SwcevaYVM0rLz42xkmY/zOCkwQGCbCajbJI2JNAgYuWFkSlCdE85qj+PAnO6PvzyrvQ
	H+3/aRs0QRKfF7oozOJCjbaHng8Ucx4QK18XpHpX2lS6FWox++R+MjQfx94MunA4qCwsJnA==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29373631e0c.3.1796135654512;
        Tue, 01 Dec 2026 06:34:14 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr29373573e0c.3.1796135654027;
        Tue, 01 Dec 2026 06:34:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1239139766b.61.2026.12.01.06.34.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:34:13 -0800 (PST)
Message-ID: <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:34:11 +0100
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
Subject: Re: [PATCH] soc: qcom: geni-se: Silence firmware load warnings during
 probe
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 42MDAtdVYVDE_XSUUcwUtogllmNImnUD
X-Proofpoint-GUID: 42MDAtdVYVDE_XSUUcwUtogllmNImnUD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX9Lk2UKGwqPWU
 3oxrJbvn3mu+ZUv2NS0rW4e1vwjnN9LYzvmoyWyJqef/lQjl6ovxOAlVMMczwukrsNis+iteey6
 BPPBmzhcqED0kIIggADlzPJF71J+VM+zD63kPNZXXY/IOYwnLVcTNMABdHo96JZg9eSa5NmHmyH
 BKOY0etM/l6YuCNHHODbu+FMD46ola69KYDW2VJHADWZ+0XEslFkUHd5mPuOI08iRYTi2EfOGe8
 OH48m8EanwK7SgHfsZ34pdjGvcwcLe3OJXmHLQjCGQ16/0mjnPpyuS88yoKwB/i4MWZK0Blv7YF
 +fS9tGONbGcBgG4XBP1eDEjb3sbGS0+VHZVMg9qlKblHjQposp2wSPaDVh3SKlgNw5kwdjoXCed
 6k2gWU5v8MnzdbO9L+K43drS/O8Y+XeYkwmqLcfwkdGG0GxqTLulJk9PpPMeXKa9IfyfznCh5Ss
 epKfYAQecq2fjXm6wXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfXzFFT+HmSOOUW
 PhL8jBirOH/UJ0qx3sKfQieyvrlmMyrp+UqA3BL0AItWTx4q0MnhNDPezUUiad41xXQZxGJoYoy
 YvsE26ekJDQqxV0CvN/1p+1A3F6Y/V0=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0edae7 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Chi0RHJ5SAk5zInioeAA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010057

On 12/1/26 3:11 PM, Viken Dadhaniya wrote:
> GENI serial engines are deferred when their firmware is not yet available.
> Each probe attempt currently emits a firmware-loader warning for the
> expected -ENOENT result, resulting in repeated messages while the
> firmware becomes available.
> 
> Use firmware_request_nowarn() to suppress those loader warnings. A
> missing firmware image still returns -EPROBE_DEFER and deferred probing
> retries the device.
> 
> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---
>  drivers/soc/qcom/qcom-geni-se.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
> index ee519108c107..5257ff7d7918 100644
> --- a/drivers/soc/qcom/qcom-geni-se.c
> +++ b/drivers/soc/qcom/qcom-geni-se.c
> @@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
>  	if (protocol == GENI_SE_UART)
>  		mode = GENI_SE_FIFO;
>  
> -	ret = request_firmware(&fw, fw_name, se->dev);
> +	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
>  	if (ret) {
>  		if (ret == -ENOENT)
> -			return -EPROBE_DEFER;
> +			return dev_err_probe(se->dev, -EPROBE_DEFER,
> +					     "Firmware '%s' is not available\n", fw_name);

Sashiko has concerns

Konrad
