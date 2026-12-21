Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849553;
	b=3MWGrrLfb+PHnqPOL/Ik1JcwS32ts+cxtsPTd+Xm/ruvEerAYN8jEoVR246rgfzEUhmS
	 OX6Bw8V3OHThcvwgw3cYobz8sm51aVT+T1iXJIh5LqkvZWahDCOwSflWx6d0tSu1sg1h/
	 ffxH8hyOkitcWe4gM5mrNB9Xndp9IqW+NbCPh+eLON/oGxUEiv/glAO9zjtJJNFUGHC7D
	 PonN3wcaN/gVoG0U9FJCH5uxIs4wQceN/Kyy3IA/lPPvQLS+eeEqCUqjtc3Qq279e1Pzv
	 p/JjzauPM8T6X7/Dxwuv5yHAhCDOQg7LM+2Rs7vH2VhinMz8P2/3SeqwmVCQ00OvSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
	b=skBB4hYA2yOnVDW3RDrVhID9noqNQa2/v9FPDG5kU8z3e8kfZA8lnhRatMlIYv5LOSHc
	 T7gVNyT+Ue+mLxiMadPofD1ZSu42WgrWy1eRJOZaRLG49bMQ/S3uAjl42p8vD5xxl9c0/
	 +MLoPTRGtmivVL+PBPpgoWVw6x+z0zrf5zWqi2IrLfYg5V1ARQUWetfHtIlaDeLGl+6dH
	 GudXo2v8cFDfbZ9Evk3eMxPOdBw/M6cjj6kKSDlwExI1ppX33Mvh6WkncognONu5xuEUq
	 TxQAPZPmYTlW1HCLNODV9BGZGPHcqTQuuXbKLh3eGeMmnsG2VWAVaQ3RxuLEGN3tNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C330B606A335
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C330B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3L6ou9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm89vS9b
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nfGU803936
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=; b=c3L6ou9ZL/y4XCat
	vd6Y4TVrzWy2R+o3QjQVKuLbNRMR/6sIHikukfrCpp9Y7zdPQ4lx6XN0+bAEmzcg
	Y/V9uDBPG0kDqFfo9NNf54c1/z5gr/WPTqVF+Jvcgoje3nVndMKjpqMM9g/G3eFV
	uehngO/fG9Pv9nafcQjQPTBbZb6Mhe4fNFRFYWZSndezzjsnqrfI2xUTJNVwnUIP
	QPGvb5eIp+cgrzG8/sPaK5Dj4PF3PmioXprfvjn1UsLQOGqilqZqjdPIMnkPsUcU
	5pHeGIggGYGbITUvn5bFOnvIMccdba2/j6EPzo9UbioWNRK2nLCB8WY6I+E6qR43
	hW2LNA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgtm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:39:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e8dbc494bso122876385a.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797849551; x=1798454351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=Lm89vS9bpY41UxCP0/r8R53eJP6XLhNsycY62rMRNbaJVkB9GUk0wjRH2GAz/hhgLO
         LJu7h0fQ84lRaOKA+gEeUQCrdpLMQUSBRNA9wB0kCTBTbVu91Npa1DuHk9TnhmkpbsAO
         2GVRAe//zPnPWMu3enajy84u/+bYucvdVJqf3pJaE/wkevH6dEe8bwXBKaMSJpg8VeVq
         q1+buCBTu9OAaBalWNidSm9dwgnnOXdkVr2kdDzNXAjZJiZw/RoA87xkyuOB5HCL7j0C
         M3aQweWzF2r+47+0xNbvf6KPwQh2jTkAVpQIF1Q8JoW7NmtRH/3z3Kus10LO74RnsysO
         GnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797849551; x=1798454351;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oz/O2fnxz0zOUaTH6ck6cqwGBsgu1k61DNMxLeheFRQ=;
        b=Q6vPPyUndc9T6IFNhRnuZItITEw3Zp44WsEEIUbV8jM6KkezBKV9f6D6PuuB1fcbba
         /sj13sU8D4cvSznY2+0RfZBEfzXv0eK3kbFeWTXvWQBcVJmzp7nGyU/PsvGKft5LtWIw
         I/BUK60XdkEwkUWp0M6s3pUbZQG8sF3MYzHZCpD9nsqu+sDNP4gzuCIUzpCAt9A2DAgQ
         GZgP7wrOpd4fmEvzxnnYF1HHqRZ92pRlkqF4SM+kzrYWJI0Ukyf3G2SLD/FhiEohVWOi
         0xRHA+I611qDNMifw2EKl2phCAc8qUNhx4/WQaehRnNffGrbukqbLPo8Bp0f2VAVS+1R
         kWBA==
X-Forwarded-Encrypted: i=1; AL+hErGFobPFTXu+fr0T9ntUHjz6jJ2TOLiBqvTOUixK43YhB+Fq0sNh5avL75HIx1FfO83uAGUkJ00=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWLdwEhiVE8CTaqPqYaTV7tcg7nowCKZmQkH2pUMrGctpRzR/r
	A9bsKs1WyvPwhaQxT6e/Ksu1xWtyOBPHxnPoMbhh7tKin/Xay6Fd9ekRmR90Yf0Bk6/NUsARBOY
	UIHMbenG85A+Hc+kSC+3mvqOadfxVGHL/06hxVbF9g5VgMjW9nIeUmTNhkTE=
X-Gm-Gg: AZFdTZf6uNZ7gEbwZFgnWmMIyNxQuL6d+jB/HkcSc8lYwU2L1EwBIXkD/U6qT+A9Tg8
	OSCpM7aZFnns/5fTHe8Ajx2nfGLA8pQiYhcJ7oFn/gmy0n7vtK//B8OTTy5wWawWB+/hKxzfQv8
	FRdIvNigTTr631nWDBe2zdnZnIjXw56cSWN2J5P1un3yl0ZWzLW7NW5NJGZI6VBr3KArFNN7xqF
	OpPHfJrA4iJ4NxtMh0jjI6SvQ98gxnIcvOkcL7tth4WAXb3+Iuj36+GTbNVS2Od4j9LjYVsdgMk
	ZM2nHQV76wxUk9Q9zC/q3BZtsoVwWL5GIPoqVgYe/AYQtRWutQF3QR3adYhPXDL7dwUy+pjniQe
	pIB9GlL15IVnRfcIBfFn+IVkt6cL6KMys6gFd4nVi/O86d+sBy/p2zB3iHWliTL9lROirfQytUK
	+ZuqbMdg==
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59737221cf.4.1797849550994;
        Mon, 21 Dec 2026 02:39:10 -0800 (PST)
X-Received: by 2002:a05:622a:a911:b0:560:7b8d:15cb with SMTP id d75a77b69052e-5607b8d1892mr59736951cf.4.1797849550545;
        Mon, 21 Dec 2026 02:39:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f57c5sm160364266b.47.2026.12.21.02.39.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 02:39:09 -0800 (PST)
Message-ID: <1290a179-75f2-4269-94d9-f27dc39ce0a3@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:39:06 +0100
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
Subject: Re: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
To: Ziheng Wei <zihengw03@163.com>, Rob Clark <robin.clark@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261220093427.183398-1-zihengw03@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261220093427.183398-1-zihengw03@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfXzjqV/Tqtw3+a
 jV3I8x4QYNN3liSyr3QxoyjQzVwrEvuUFGrKh+EaEpzl0p5Kqi+mSojwcVXzdPtoYDuQmAQczar
 8AOeQnBIy8G8v3qcRyOh7ZqIqpqtzyqxzEe/CN9/+go22eNqs8oLMOppji6le30Ow0mFrvIQXpx
 AoRhsH60mZrXDqVttNwGmXDrO2oIUqsSUTSTt2Kule1LAnp/stfcWSLbwmkc0W90Y7oBB6/JrIR
 8trfGm/lYm0EyHm3E1z+WjOTuvi9bFSQ7G4KwzNx18J3G6dHiuGHlpwp55sXMLGNlbHlfSuNQSd
 2GWizH1N2wq12pXLfpI2A3T5KCQmTwm6VrvuWtzwfC51b3JNUH+HXhcwqJ3ESs2cT0t8fY+IdRC
 pCkhhYN+y7nDY0OHNc9MA9aA4SOOjdUVAVnGSd9Q5D6lynloE6jVS80y+AsWdLDQLzEfmnj4J+J
 xLvNegWGhLgkYfa+sbw==
X-Proofpoint-GUID: -nV7XvRMmhqLO-gz3XHhOPvhI0UsimQi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNyBTYWx0ZWRfX9cP5eNk9pbML
 JN6qQtiC4z0nxKsbzSH7bMuXME8/t1hmscdoda0P7B/xZdSw77k74BH8h0YC7owUqG72kiRYOjv
 o/qrhHRJpng7mwGzPe9wvxFGG9n/eBE=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b2901d0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=saiNxoTd3I62sVBXaX0A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: -nV7XvRMmhqLO-gz3XHhOPvhI0UsimQi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210027

On 12/20/26 10:34 AM, Ziheng Wei wrote:
> a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
> a5xx_crashdumper_run() fails, frees the buffer without clearing the
> pointer. a5xx_show() then treats the dangling pointer as valid, and
> a5xx_gpu_state_destroy() frees it again.
> 
> Set hlsqregs to NULL after the error-path kfree().
> 
> Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
