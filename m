Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851585;
	b=O0HELJ5ktyzIQ4TfdZdC+OHiZak7mDOkrpvK4XGUc6KQp5bnEs0R122F4joB0YoI6sWC
	 0i0LF1uP3/90nh/x7yHzh4JRKWWe5P0ZmYY4BSrfbeR6LLsMC1NhA3844m925WejEDcFk
	 XmSUbseeYnO5bP1ug46eG+w1Exyp655jKpMaAeYOHx767A3Xi7pM99RqXnF4ER3W3Nfxb
	 07RqCZooWEIJHqkFQA7ZSdWnMmhUqZAy6kpQfPAMifQhstFBWi9H53p2ppQJV2tJw+SBe
	 V4KXuwOwjfN33qPYDKhnFste6Gf6+ZgWYW5OdNbhPWpsQ7rHfm/RSqzMc5EgM/EMygw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851585;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
	b=rbR8tEXbs8NXSUiy6c1/tTjqN70vD91nr3mmf9Ey011VFJXUz1kMig8WTfuEZbn+qV6q
	 HA0X9oNiALzwu2oHsMhDFxTzXAoFxVGFVS6CRup/4NgeY/bykl8FLTBspQe1o7iqp2xg/
	 hyzwQ+8srzT5gDWxC8qCOX+kFxCTkVAM7Yzhgrt5JfujbYxLI4P0mXoxOTeJEh3zvsR6K
	 JzjHOzWP4vdF8zzPe63N4brAYCcYI0DgVvel+p5DMw6Qfs/Uzer8+kOpcmKB2L486+GMe
	 Swg2cm3g+I7OAZPZc1DaEIs5y4hyeRehhj/+ZzLkyoREDAQAIW127t8eVrOyou/ZSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Um7tNtV9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCmAtl7l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F00606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Um7tNtV9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bCmAtl7l
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9nntY3066962
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:13:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=; b=Um7tNtV9YCxIHUHD
	cjGtgtbXfwIZ08K3UQmI3yUIRNF8swzAAedztOCRF5xlr8Gl9pieJYWYlY8HZQSq
	6SyNVePTEdWg9a7Ni+ul4emFy/J2Ve0TzsZzBJseW4QdS/tTmot7N8+R2HMvXoYU
	z50y9nZqNJnEKJNpeYPxOJ9KY5KNYJQ7K/7aYYKhIGjY7gS2OO2Wx0bziUlZcxBk
	ZZKi8OHFL4nUbZ1+NsRQ4+GCcua380AWX3eWmKecCYjZ/Z67CsdNCIufgaeZo1Qf
	Qp+/zb4j7YZwYExQ7PRM0caMDb4khLVmyN7x/9HAR5YFRJqnUdwS4UfG4NofeufV
	nLEydg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qryda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:13:03 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9248f737ee2so726226d6.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851583; x=1798456383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
        b=bCmAtl7lbryJ9NtTVLNXiGBFTuuXHoL1hfI82Ypcq7+iVqntp68F+lMoxNq4OSBVB/
         KO2PFE4O3aSnZZE5fUmjq8sjlTO4vuuEKFW1m9bIjRe+1QjqyFoE3Jh5Xcgx19Sge/Xj
         rtbZxdMqQfpp/FRZIw9TL2yPySr3nsbFZ26D9I+gkbCUJRny4KWVbEvdFt1r+0SjM0yz
         JsSdU4vqfp8fygNNlL1TnXjTNKxWqOpOqQyAQO7+hGaKkzan7t9qLoEfq5//4G9O4m3K
         yE9nh4/xc0Y5JMKrWYsIrEbNGDzLjwsBXHuVU488dgaD/0ALZ1TVexdK0fbqAUWjzE35
         o2Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851583; x=1798456383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGFWeIT480FiLPeaSd4XZuYZVBsK6zM4Kk/Q5Ug8XQU=;
        b=zUvGQ7nlOW6HtA6ixrZC7gEflDwCFFc+CusF1DGKf5fRHJN4ZAdUGCte96mAio8ORV
         AG0GMbmicxGj+6dfkvs0CTP18jgh5ZMu15Z9YkfpOm6EclaT2yZ/HtVTaSeDwtAwZJtX
         Nh9Jy7xKay9bb1QY5pRxeSvfHGdh/r73w+yppLpdaVkyvOQS79DOoXNhbPEhNMuL2evK
         tZKbXyyKwlpl5v5JQwcOk051LUAbY/0Oax1i+mHSuoxTaDCzUS2RSUv0WEwrabbtQeCW
         pkiKGfHy00QAAUgeVFCK/4Yr7YHzQZoy0Z1ygTq6MWoxb3b9My1RR9aoBqc8zrl5Stog
         wMAw==
X-Forwarded-Encrypted: i=1; AL+hErHR2FAozY6bRlnoggJIUMbx4zpQbRxWfmkKxxRpIEUyuGRzFsn570wJ3eBcR+xesgHTTiL6/lM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm5NGW0EoSxEoc3qiwu0FQOQuRw50m2wQ6UdLfyKDVXruyiEYN
	lgNVfOmN6t63YrRNa6ydzKbP7huDaMFNp9xKQiaEn+x9h+AcbVo3h+BrZy1PTICfzeP8EkqASpo
	LPCe6Ip8BXGDygXxFeqVW8DDYz6sF9g8lFxMEZp28VMW8iteLD/AXPmUlLdk=
X-Gm-Gg: AZFdTZc+lAZB/7hNGHvA76y3PZKs3xW0Gr/RtnAo8u82epTnxK/RNOy6zv6geCZ9a7g
	VfhT8SgJXIWOJ3RktjhhAHFb7rw9egKSsuNSliqXsWW6lMArAwb5jrTsOFxLRkHGeDlGvQYtlHD
	L+IHpo2Tr591V2vQJnN6F2gG6nYPhupUjm8NgXpxi8uJjLocMaiM2Hf5lgnG0e0ztqYejqt7YiR
	IT1bGmIZqvKHLkSC3hTVy77AyfA+ExLZbSZmKIeq8Yy5jGIp1HxjgaeYmwqTVot/4NMNn5Pcmrq
	642MTywn41ED3UeI/rCwMAAv6z0JYigDSvT9DeWj1dloCx+q5HBqlKNKjQxxgyvTmeXaxD3vpXe
	y+TONkDzyHalvKsYCktYjOkQMML5pLwL2aljNtyKJcrice9zcbHV30dVNJ3+Wx8NyERdcc8BFz0
	nIoo1ttg==
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96366951cf.1.1797851582882;
        Mon, 21 Dec 2026 03:13:02 -0800 (PST)
X-Received: by 2002:a05:622a:2606:b0:560:7707:e7fd with SMTP id d75a77b69052e-5607707e8c9mr96366501cf.1.1797851582420;
        Mon, 21 Dec 2026 03:13:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm164948066b.6.2026.12.21.03.12.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:13:01 -0800 (PST)
Message-ID: <5c3ba75a-f1c7-41d4-9085-7b36be714d81@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:12:58 +0100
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
Subject: Re: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org, abhinav.kumar@linux.dev, jesszhan0024@gmail.com,
        sean@poorly.run, marijn.suijten@somainline.org, airlied@gmail.com,
        simona@ffwll.ch, konradybcio@kernel.org, akhilpo@oss.qualcomm.com,
        jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
        stable@vger.kernel.org
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: EYehtpeEnJ2nnUmT3e2hhF4FYzLKd2AJ
X-Proofpoint-ORIG-GUID: EYehtpeEnJ2nnUmT3e2hhF4FYzLKd2AJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX33jBYMeNwt9v
 vfIyQ06J+CIQfc1I7HBLhGh5FYV9DK0nJY8NfDzhbg89tQ1LoCwOSipeb0R3duxVuxEovtYSN2i
 1M+jZXHmFvIB6d1yxq7izVWKhOT8Qek=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfXzEvWILrQl+6K
 X+kFXeXEWcDiq6aCo39wA2H04fFWUvh3cBmBdmdWw+Z2d8tANENnQQiNCJn9J+gWIH8qsbwrirS
 YiLOu03av56Tz+H7m5i2DtMOt/VxMk2uSzXP8Nvsa2yW94djgM58lL1S7EOLOJcmKq1jWDw1Hx3
 p1npMhzFjcPolZ25Ek43wHpUE6D/HphfEaO8XkQTYLERXbOUgbzfdf4ukDcBDF/GbimhZDlHiZg
 mppBe1kXW7Z/JaCmtTlWY5V2wUuL0+2mrso62vgdgWrejEvjQg6eqDA3RtBYuAqk0ys+XGKpLcP
 MdoL+jxdneauCWvk4ngitjO6wjLbs8ZbSS1aq5w7SL2TKZnFtPV50PFU+UwBcvg3MpmhXLZDqkJ
 cuMz8OtEiawrCssYdcXQB2W024Q43k9rPcIL1wYtRdEKALOsh4wJ9oHI8ZlV5RyPxPyNG1AKaPb
 k7r12GqjiP7JcKQyXAQ==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b2909bf cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0BiEyQwpd4GhQSvdZ9gA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> eDP probe()") the eDP AUX bus is populated at probe time with
> devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> depopulates it. The panel is freed while dp->next_bridge still points at
> it, and the first connector probe after a rebind crashes:
> 
>   Unable to handle kernel paging request at virtual address
>   0000000800000000
>   Workqueue: events output_poll_execute
>    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> 
> Drop the depopulate and leave it to the devm action. That action runs
> after .remove, while the panel removal may still do AUX transfers and
> runtime resumes the DP device. So keep what those paths use until
> devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
> and its mutex, and stop clearing drvdata in .remove, which the runtime
> PM callbacks need. The driver core clears drvdata after devres anyway.
> 
> Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> ---

Sashiko is still not fully happy with this one

Konrad
