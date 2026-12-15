Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336362;
	b=a/gLrQcoBZlYv6nJVEY9R6bThQcAgkwj4vez+VdSAXXJlU0TNQpoCRYVGreutKQUnfj6
	 L3YBvvJAWPNdqH5v6AxvD9oDTKgaq43pRrgyRYvG7TB6t0f0YPTR4yNzKjZE7Fb7X1O3O
	 18HR1KBTdV7wEPqvR3Tum5KoOvflM9sN7zhk5mnP8xOJE2h+KC+i+OUNnNx5R0YePURDc
	 XwpX8zrV1t+YOvEDa86LdFngp92mAPOceozb8zS9ryb8o1/9VT3zuz4osUnsjoyK9ylS7
	 2iGn3YfUGvaBen2vnIeEz8t78k1Z07f5F6TlqAW4AITh0hxlwzvAd9SUCGv9tn3Fhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
	b=YP6IQe6JTGkrmZ4VtkkqNLG+n1z+QPZpM+fgvYN15KOLWTsI/nspWg2zHnegClfawWXn
	 fFB1F1X0w67+NC6lF64XKBMnbMW+96pBHsrITQ9+EprqWqaslgOTgsZiD4lSmeA74Oowq
	 VIp8G4hHiO4CaAj6cA6RmlDNeSRVQWSvLZpql9OSY2w3n1bUP8BTPmxI1BuJwgijUEjk4
	 HtQtplhLt8Sj+5DImSk0JC7VUkuhWcZYs3BpVSe2nTUcxtpd/FMU4CxH3niFok+9vCYUJ
	 WdyNWcHzrRoPjKbbcoiG5UFYf0ARWFsVc+8gQk+Up9mRTPPmo2aOr+wg4ZkAdH9AyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ln/9jRSx";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM+arEt7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15B0606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ln/9jRSx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GM+arEt7
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9ocdd144735
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=; b=Ln/9jRSx8Z/bVfMK
	56q9XjgbuuGxVc6l9ZOmT/vP9/N8RykkZeSTzRYZ0FW5KTzX5D1FPREs6ZVDhtCg
	ei9Jr4tZFQWDhPXEgFvvduvj50MlPx6z8ecdkYrZMG0sfv4mEcmLhK3i3MNjAoHt
	7ZctB5KJI/o67ENrPwkAfeoy+9ATPwsR3teGQyB4q+WyQT43HrMipSk3d6Gu71ob
	Z3/ENRfUscljFz6SVM9A/5PgxWJb0jTxtdH4C1YHqxFwnjivrJbu+a0FWpArRxfG
	Nim9+/Z2ChIeAVbDvVLfgxymnKFuEr6cUiTywR+7fSdy0wCc/n06BOdJYWWftXcJ
	qIrMwg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhtaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:06:00 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04d6b4736so20550e0c.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 04:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336360; x=1797941160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
        b=GM+arEt77637x8N2KtB+yDRKNBevRGPqxvXigG06yUSZS6xNDm0KIPGjEvsy3cbPky
         AWNhVKbnsqFXk26hbszX/oU2zTEH4Akox7SINShO01q0dKana13LMHV1Atrnh0Cq8ZV7
         eTKWXv0+szGJt5Pk4+OonMk0c+KsW6MC/deykTw8twwsQGMLQqyrGdIMRq+FJ3jRBi/Z
         MtAMZWlgQkOF/OY75eJwuWtkWwGub1vfIe5FyYvOhroFDMLpo27xR0oCY+qVJs60Y52i
         4y/xmvhFmWECmpJFKMZvjWDVXsv3K5CKP5cjbwcAuT+U4Y8wXTu8fQ2Y9JB0QIIpf1tO
         xwTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336360; x=1797941160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feAonxzkxyJZqikU0rBPFzKaMEuzDyQSxCM/NTHVZQ0=;
        b=gUs/AjwEG/8n8BYG5TjS+tUcyjNhJ8Lwep/aVhWj9msvPypt2dp5T1zIQ1IUkaAVJ/
         BBvE0gMU6Ai7jg0Uaqkr/e6vi/zru1l26JEVW4tbem2ON7nPbtNqumagLLZ1XrAUeruf
         8t1WZLJ8fjmElb6GJNQCug9t8vKQr1kFgYidy/4hd7BQYB00r06KPihKi3u2hsGS3HOw
         R4LEYRypU6t+88xeI8OUSBWwCSiqL5T081GevtzmZRr96fQQA/XHTTILc1XTqTuzzisy
         lH1mOIy/AdM5B49GQg6zai/UModX1lWryfP7UdSsdb6FgU/yRL7TyJve85YXFq7d4mkQ
         aBDQ==
X-Forwarded-Encrypted: i=1; AL+hErGqKWKb7x/dXWINIekr9iizcSYzmARfgwDM52FaMuyCnpi/Y0KyCUHB5zVS5WbfcXT3fu/AP+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsBYcstKjpqmS0cIOSqE7h88xlwRcbUHOnpQ2h9aHI2VhFT+jO
	DN+wcmHFnX1MxmOgbY3mOaLM3Cl4e25zmbo0pXwOIUGQbH9nlfDXvDRZDUQ+p/sJEPUf8MXrweS
	jXj5AKqftZhI5nET7pjDUkZhsirLokLC4f7fyvLtEVbaCiNyPH4BwoD2zUmM=
X-Gm-Gg: AZFdTZegykIOOg2631DW1bJUQBfUpKSz0fSUNfRTi0pd3ZnNFtctuWl694Sappk82WF
	tucgEvdIQS2HIXWLQbFN39eWjEbgcKRhclqOEdA4gbshi2pLaXReZgJCBaNlQ3uo9nF0yQEfyln
	hn3SeBU45kI/DTyPWrt/seffv5IDanQYQ4bnKq9TkHNrwGKGdfnJqZzy3zN9l37uTt/Qlmfq1ok
	DS4R7YYkkPA3J/Onhxyza5g/qtyPCXVwddYDz95siOD8NUDHTQxBV39GctE8v0LC46F+T0+D8k0
	6pYBjwg6mAadduCUbEysXBCnl0lh0IXjiLY74yVSLsCjIxHU1blFLWOLNH/15GbVIwKYsuJiR3d
	vZaGKQg9U3j3pTXvY3nFF0O6VEpJgnKVkyXLjEFIzS+NnWwofqHOIH0/LZIbEUUMudUMr614=
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr547278e0c.1.1797336359941;
        Tue, 15 Dec 2026 04:05:59 -0800 (PST)
X-Received: by 2002:a05:6122:4a52:10b0:5c9:91ba:5d7a with SMTP id 71dfb90a1353d-5f1a16bf2ebmr547246e0c.1.1797336359508;
        Tue, 15 Dec 2026 04:05:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f85d0sm51471166b.25.2026.12.15.04.05.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:05:58 -0800 (PST)
Message-ID: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:05:55 +0100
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
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ot_bYQw2uD7iJgvZpKHMnisjjO1yJ1-R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX8YTy13dnPoit
 nRRXV6h9HMG4AVDmYng3EM+vSnuw1DJKf7YJYSZ29nc46v9JqFs2B5debzxsXH82d+qsta37Ljj
 38QA6keSak7KUpCLaHVr4cIdBJ/Ikq45we8XuC1LleNnEbX6KY3VfIaaUq74DO7/G+81pgm5LaV
 5ZwX7rKgsjZN405uz+FqDWRGWoJDp/0K/w5x400Y5T9AyFhRAdhF5oFI8Uv96ZV22n1X1DsFCSa
 fFyrSzi8BEk5ygzT8iqHElij9XvqaIrmRscUM1e6yKvl2p9mG4NgtZJ5Es/EJLjVdbIfVV/V5IL
 0/ohPoi6GdODYxt1xe9OmdlQ7LaszCwDS8T/mcauj3vRDGq4eqDB4dX6gbeZRBhRgjufd7QJ0Gd
 Rf9M9XgICWzzygMUNhHY8im8z2P5jBWEbvJ+wCI+oefwL8iqWD9XzbuYUjylsA+3vP4fPdHShgW
 SDE+uSYVXhGFGoFdCng==
X-Proofpoint-ORIG-GUID: ot_bYQw2uD7iJgvZpKHMnisjjO1yJ1-R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXwq9YpIc+LLMh
 5PGQUrL52cUrdTYSeApsgrAgYlwvIM72KRFyaYS3R8/hMltbL6cn3x2zj7tPDbKRDo6g2UVCJrX
 jbUzgpXBXbfOTtm85eXxcLm7NOu9gwo=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212d28 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=OF2pVuE9MXJa06HEay4A:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150048

On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. This frees the panel while dp->next_bridge keeps
> pointing at it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action registered at probe
> time.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index 3493cffb989a..bcbcb1aa013f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
>  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
>  	struct msm_drm_private *priv = msm_drm_get_priv(master);
>  
> -	of_dp_aux_depopulate_bus(dp->aux);

Sashiko has major concerns:

https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

Konrad
