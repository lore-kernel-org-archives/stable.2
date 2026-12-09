Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813125;
	b=1diMfH3JbVlOj+3mH1r4+ljo054qmKCbt5reSDjWCmvDzZmsSacooJK+gamPt6WAKwRj
	 b07y0LZV8+V7Xd1x5cIIOdAXbCMLgHyWowCqwhnjnpQRCZxbB43VOoFPj13puv17uo+nR
	 nceQQd/3I+AEjNUf1bENzryF38yKJNNYSFIqJDBEmN/4UJugkfu4bZFHfsOisUd1y77gi
	 oo5MuHiA46m9PSmIfJ1iK1GTZBlLltgI4XN/JjLUP9OTQSRx+PQpUWZkryi8lEkp5hL1K
	 NUku0s19IQ1S4nTReXWz5Dow8Lx7jt/cQBCOlAcGLr6uE/2JrSrEM9v7atnbBYG4LhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
	b=yq5VELYHO5aKdZ2AwH8G3uXEwYvKy3oGL3pWIaYSzZel097E2Y/2q3vkKanbqZAyGUij
	 GK+1dtWxIFDxBc18VbbnSJXUaeaJy5X/4vjgJ9KAv7IIKITLsTlEdfS3wCg/tlR1rEd6A
	 leDzojKU4mTrdT5tVzhFc1rGLG9sOV/XpFJpfsKVn2vU9uLpwAg8lGI2i4u03wHcceZwC
	 u8Q9dUNaJFK6aA6w1V+xUtNIlRqc841lOw1yhAkI1plNLklE234XLxwx9/xFKBKRBle+T
	 aR2z33LUpqLDFQpyq5EIa2zjr+tt946XvYWRPdtP9Nf/ZICmYJKPFpDjHlM00bjmj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NZ9EX5/c";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="eOkzPHz/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC20606A684
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC20606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZ9EX5/c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eOkzPHz/
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9AT5vS010062
	for <stable@vger.kernel.org>; Wed, 9 Dec 2026 10:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=; b=NZ9EX5/cwf2qI9cC
	+b/rTnyyH7xW7nCXRsDv8W+bbavKkTTQSrOY5gsWWpLYvyvlhvBxPTLpW6BPdDL6
	2ISVbpA9snwcTEUKxhZKUZd6sfoIdIRvdj0V5g844z29qd28b/yQHZdbJV3sxvCr
	/NE2ZX6cVnGSOAVUAmPKD+tf18EqghinP+TxigfiEri5bGSa0popIO4MMc3PuGtv
	lQS5WB6a5mIlij7e8i2W1PDv13mHzW8EyxvmOdNhO/Xf6Vc6ytMjg1+i3wLFg1ho
	l5J7TWt3m8novTJ7BOzdTIqhnbZvw1x+fWpopUzsywtATAdwbe75Ap8iQtrzlzWq
	WmzRMQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf59181vk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 09 Dec 2026 10:45:24 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so9089515ad.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813123; x=1797417923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
        b=eOkzPHz/Z0ZSt0LwAzMo8cFP6RhBPQzE13uZUSok9o7FP9+v9amcJuq3SJGa07l6hT
         cFYBre2xQqKQd7XSRW9xRdW0HyKDlK9BIqzsfYar27idbCE4gj8bS/+Bt/gwNtmz36SF
         OwQXSXxfkNoqkWsOPvX98jjYo6K5zYIUv1apAezZxPLZVX9BXaqk8GsBMMB/UD/86Fjb
         BFk7Li7WtVK9DptHdnLJMqEetyF1lyeJuEgzf/+AEElFkLX/h2A+lgrbYmx8/NSEJPPJ
         WK8KBrN/rWgt9RC/ybkDyaNZRkkeFItf9XnIPTF8hPam3ZLtSpNzCNW83v1lFLDTVyUt
         L3/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813123; x=1797417923;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYUhUjj4cXpwxNb7a4bNQkrEuJDKbhu+OCAZT4goL9Q=;
        b=EVvZOu+vklzK7QdGltdBrgUXFLxI0u5uCPS+crBrHZzCOKZg5KlCAnZ+bi38AE1+6i
         8rby/qFAZimc8fc+E3ICGkQnC+Ww21mUnH3i2Gpa+4F0CkiG5xJVi/8KbsGOZTan9OWT
         hKGzLj9+mbt5b90PHVuTlXtZVoAeQGQU3190iGnTHM03ojAq7x6IuocQDcAe8DIl1pCW
         QNeyIpN9A4QUZCwA6pHSGyIN9+H2IdqPbMg1yU2YyF9y3ZxfJibZFG1Ln6+TiepV5JRW
         CDuYddQ1J0vjOJp56ExKFHR6tkZsqE6M51lYMm68jRqnDdQmm1qSVW3TIaLln0nJxCJW
         oIQg==
X-Forwarded-Encrypted: i=1; AL+hErFC61QvpeNRz3hqqJm90+CAQzbuj/BHf3GmUJvfd1/c6u3GG5KX/kgHnNMFPpS7d6piKHCNDJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqZRYJIFb8/x91fYmudXtoaiqP1bsf/Fy/YBJD/1+qDZkiIX37
	D2QWCJy6MFUB1HkFIsegpc138c4d1xSHal4csb0Mr8D1NXyLKUT/Meyku2A7aMqFssuBuf5SjTm
	vIOwNq+zRhxdS0H0MO+Yu2Vdin+wWrez7r2S8aNejlwBqgbvpNqsKOqisPF0=
X-Gm-Gg: AZFdTZe5mE0JzuSFijCIodbJn2cc/IuNfcQfF5DDQyEFzvFXXOzbX8fat7wL9QXY1J/
	w2DAsGyWkcfs+YeczL1jVGxkAtQQGQg0EV/4OjfngMABwoeg2sbIhErnFPtTMv2toPGVRuo9QaS
	PwfbE16UfO9u5dHh9+KyjGB1nVHbTCwiAnFlsXfUhm8icFGbkBRi+zRl3XaKrvXeK7XfThBARBp
	uJQ60pP/2B5DIPtqfUiPTJUpU3wuOM2WlZjYXbtHs0Iwde0+/lsw0bpMiA1X8p9WQeIloedKW+8
	vERe5tsRDbzJNUslSJ2SbvbzkkRORWYNH82Al8TXJXC1dtArx9F2N3KL7fi7zVzGamTVTEUyYhG
	1bLc2uJgSm4Yiv8Wp2/ts9KIDDN9BaHVhzIbveah2sekvhxiMc9rgnuheCxvXqCiglGjGaaAE0s
	49UpwPWQ==
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr22613275ad.18.1796813123505;
        Wed, 09 Dec 2026 02:45:23 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f42c3ebba4mr22613055ad.18.1796813122966;
        Wed, 09 Dec 2026 02:45:22 -0800 (PST)
Received: from [10.218.10.175] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c4124bdsm13673255ad.73.2026.12.09.02.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:45:22 -0800 (PST)
Message-ID: <36a8a0a4-52c9-43fd-913b-faf9f3cd463b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 16:15:18 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com>
 <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <f5e8a881-d9c9-463c-932d-1160a4942934@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: TBzVclfNT6UrGPDZGTypF2T3UI5YsJ0e
X-Proofpoint-ORIG-GUID: TBzVclfNT6UrGPDZGTypF2T3UI5YsJ0e
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b193144 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hF_1FFl_4bZZfSf_YtQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX1WvWwpTTqaBK
 cl1Ksv2B3dZysHNVDzl6X6OY8hTIs3pLMZMfqHgoV5aQYyDBsEwEGNAkeXwexW0BjU+bfPEBWPb
 VY5hpuQOJ4DCliMKPWEWZzebcV6QCJY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX3oWlASiBczJT
 bkEdrUncWDGeTg72xqqKeSbVNkdVlR3fQIwQps/1SUlnx2w/b8La7KB8ciNHwOqasLxWcStiTog
 G5uTryfc/jcZ47u2tan1mEVfIjbb5MA5P1oyIvNw2R8XUZ8alngbCVqeRuaqEJNIAgB9oVmAOP5
 VBmk8+Q+c7UrnfBJs2H7XGX8+zmlloOAIeYHdIsGJsKdOqT+OH4GCmdd6MbX2VC4yhQMopkasWo
 /FCleY/D+Zo49WupINP2VoYNCZ78N/3PGxPnCj/hJZgVvvLj9QDxt2gs6KLusZO2LctVEV/aUbl
 l8aYo8jnk57DFbguBKVtD1LaKFenOB3MQZEKSyAsa6ShuFWVrYZ2/Rgb5WHYNVglkMAmU7TTOuo
 8VEIWjUlVLg49WMqnRij+Qqnvsw0kPUGCZzlg9qgmwjOPhxT2QRq9kWRfBlWCDXortbbm0npwWK
 Pscvh1gd4gvjWeyrlDw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039



On 12/1/2026 8:04 PM, Konrad Dybcio wrote:
> On 12/1/26 3:11 PM, Viken Dadhaniya wrote:
>> GENI serial engines are deferred when their firmware is not yet available.
>> Each probe attempt currently emits a firmware-loader warning for the
>> expected -ENOENT result, resulting in repeated messages while the
>> firmware becomes available.
>>
>> Use firmware_request_nowarn() to suppress those loader warnings. A
>> missing firmware image still returns -EPROBE_DEFER and deferred probing
>> retries the device.
>>
>> Fixes: d4bf06592ad6 ("soc: qcom: geni-se: Add support to load QUP SE Firmware via Linux subsystem")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
>> ---
>>  drivers/soc/qcom/qcom-geni-se.c | 5 +++--
>>  1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
>> index ee519108c107..5257ff7d7918 100644
>> --- a/drivers/soc/qcom/qcom-geni-se.c
>> +++ b/drivers/soc/qcom/qcom-geni-se.c
>> @@ -1599,10 +1599,11 @@ int geni_load_se_firmware(struct geni_se *se, enum geni_se_protocol_type protoco
>>  	if (protocol == GENI_SE_UART)
>>  		mode = GENI_SE_FIFO;
>>  
>> -	ret = request_firmware(&fw, fw_name, se->dev);
>> +	ret = firmware_request_nowarn(&fw, fw_name, se->dev);
>>  	if (ret) {
>>  		if (ret == -ENOENT)
>> -			return -EPROBE_DEFER;
>> +			return dev_err_probe(se->dev, -EPROBE_DEFER,
>> +					     "Firmware '%s' is not available\n", fw_name);
> 
> Sashiko has concerns
> 
> Konrad

Addressed in v2.

Regards,
Viken
