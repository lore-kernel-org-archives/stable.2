Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844486;
	b=zXiK/Vpmuu556OyMz/TMFZD01gNbdnMWiPtJXgCZ8osStTYcdKExJuzJC5o/to8p/k/l
	 XC2ZnbKl0je9lSl69t13UOYpu7gyg37TB428vdLD7Xgztax8djGUXKt4vAOuxZ13nxIln
	 EsB7n2QwMyNz3AyQEX3XwtXkTJFTmpJAj54Gc/l09GZoKEH+ulZg/0F/9tHuKn0BsJvLu
	 UxJk+83v+7Tc6chIj4hgd3TYm+cxIvYSu0nqn5IdVr2r0ePmfT4f7d5ixxeyD3evHNKRU
	 nOneaT5z7gAYIHzY6KFYcPDbwTzGYwvVZQlu67iVnSTsd0Op3QRWzcC5LOvBwbw7m4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
	b=Ld2EHwnyVVejfvRwKrx2PkMC1vhXpzLZXfZX+XTg4WMZV118XEJfiiBqzt8zKc2RlY/5
	 73T8WOU6LiKvGLwzxW3ftuCHFj+5A1LTXs8R8sK2g6+xu5E60sHEh+XcL5inlzrknTwvL
	 sr1ox/sB2ueQe5lHJwli2lDlQfTzk/a1VrNAkSpy9xuRFawIDHQ7KSsYITdamwY9ti8hc
	 a6tZmXPEIYndZZ8dc9aKCb4hwD2HBUk5r0Tg3z7wbTIud+wkrIhS1PmA9z9/h5gc1K88s
	 wXqNrLpFYAVcEuXG+iBthSsYx/EGdTi46eEA77Qu32Ixnq3hb0c37AKraIL739G4Atw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxv2bJ8+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVkOnfX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7402606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7402606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nxv2bJ8+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MzVkOnfX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p5mv2421058
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=; b=nxv2bJ8+zAWpR3SA
	8k/17v/B3iK6Ht5iHXEy4vfun+JJ6mv1olhYluBIf/0uOD4sM6e5gZ/tX0GWhw8/
	/qZn4ZhfCG1tlhsb+AlikQUCSx3rD3JobgcLzfpCiLIOxZeKScnAURO0qUBZyvgS
	+CcPZhT4VrCPIZNtar2Lz07o6ESs1lLtzgy0D614XyT7MqgvWOo2Ufb3UHuk3F2B
	YPxWGkU8YGvX/qHC7NZFzOpbEU10NN+Yw3zd6TQl6LCB7e6Ddzj5uoRQIT6pismX
	LX7cyThtvaqjSUNEVxpehObAzA3Jxsd2DYUiDOHNRsd6DN5e2PSph0cf57PzVfJ2
	1mZ4JQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrhn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:44 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso2972234b3a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844484; x=1798449284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
        b=MzVkOnfX7w61z52nuBoZ9G6U+sLUbsiqUMX7uLfJFtJDkSjWSH6kAAoc7pPfhJMl4g
         EKaHeFY6XiDeTpJHzsLEBbzaCeCCe5u87o2eeoDveDkgwiBvd/xXR8BTFnDxBnSuSun1
         lpcvLw9BuZQhMMdejOXd83A8dILN6Ap2ewUZQdCyRMicIhyduRzB5PQe3VvZ0NS7lQd8
         mOcl8sSQoMFNo3aKjZO/S48kgnoG+uSFZJqgtxAcsrhO0pl9GixKRqoNyF7i1QSHW7Zi
         e/3CDr2LYSaLJVg+mfelwqTcXVWRP+WVqdWAavJGTMASwD+bQCFdjNXml2B92Vd3er0X
         hugQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844484; x=1798449284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjZJMBM1ijRrdWiyxjAIaAihtY0RV/ec5lBEWqygzrE=;
        b=LCP1yj/IR6SLEBM0SjmxHLXyV+Gyw/OyE+Jctjv+c8RlgGLObRQ+fwW9MAWogQ07O7
         CbiKMABqfZZLv2Utw/S1jJWwPeQ0Kru5ZB1rkW29G5FUeeXBv6XDEliG7o2BxxeRu9pk
         9Kb/+SXLSJH1y6G+IOvjAz9BlWtd77N93hMLTvweZaRdEC9PfuNTqRpd47PMzIPkL+fg
         5hL9lZGLR/yAkl9LthzkYv60tpSzz7mpcHtXraU9fZX8TYvwtiiNF1Le/0ddLiQ2HlLq
         iD6PTryCNAvQDCqA/OOSOsSw8MWkJFwcadT1ALcCgdMAQYouuOdYgNw+vYj/KYCvKbjx
         zDtg==
X-Forwarded-Encrypted: i=1; AL+hErHIGfUDpnQbu7SXGswO4x85ULjQv4xYWH/diznT3UimptXBGhtgnkjscm/OwML9blI/eXRMFIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzHPIpOkFynk3Wvkk81vaTLwVqXkCVp07Wc3P2W1KK0n9Dkxok
	cagGojLP8Zd0srcgjImpQ6b8yOWDn7LDoypw88D2lm76rqVy7fgsJ16mCQjgiMS0r34fFfiK+EX
	f1u8mK4HXc36JdHGz5alhZn7godIlhincljOLzsAUkoaUKoWYRtZ7bVcmpDM=
X-Gm-Gg: AZFdTZfU9UAiDd0XBzp2Q21228MhRzq+DXkx+6TPGKew+IY33o7IPainnizfPn9IIUJ
	bdDGjNJmixmZUlrWeGifaivisSfahhxXVUl3lkq5gh42ajxyfx34wx7+sdLqkQA/+4ywybXfUh0
	pqJz0Ijz24WUu2JX/OiwKS4c3QOpuq1I32UfNb2vXBvMQ0NXN7MRQQ6UvVyzn8YpLTRmxAc+00H
	roSw/QXmaQXmVGxGc6gVzyyq3AWN/WIim2WTsdF1GAlnw9la6tnWzSmpQksTDAuD6BlCFJ2waPD
	wzYSz/0VgsazHW3VMJMlhVkhmApGi80HJYQ0u1+OZ5icMFu4XhGZS6E5bj5EkMyaNC2ZGYGvxcp
	Qh+rWvS1RzRojJQ1tQ0aTrWxeRtmFKkaIireHqL2J3kdwIzOyEVInOO0cCmgwdRJd837pBcVAqn
	Qbr0OqIkscTew+rUZ0kyC8VRK73f5wmVCNxPCP
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id d2e1a72fcca58-8f246d957f6mr4374505b3a.31.1797844484080;
        Mon, 21 Dec 2026 01:14:44 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:886:cae0:fb64 with SMTP id d2e1a72fcca58-8f246d957f6mr4374480b3a.31.1797844483601;
        Mon, 21 Dec 2026 01:14:43 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:43 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 6/9] drm/msm/a6xx: don't leak pwrup_reglist_bo
Date: Mon, 21 Dec 2026 17:11:34 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-6-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: ZZNUhgJlkMq1Ld3amoL7P5P3WJBLkYnT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX7hxSfzGdGKmH
 pb9A1JBVkbWlJptXJxhBFcrS7ryD1niuxJjTcnHTshi8S0w9ohQ/n2ufVdWR2ZIE9LDbTbAeHoU
 kMUXOY0MIzeMkbY647WJrm/Sld4JVlg=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28ee04 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=WAbVtaupg5xzGEZwciwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: ZZNUhgJlkMq1Ld3amoL7P5P3WJBLkYnT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX1EuCQsMniaj3
 lV5Qh3VP1m+9TmsD8bvimpGLwSJcRvPhBaBoWgKox2iu21+YlP4GVBNuLSxZ4ispDBUypCrIIGS
 l4mGdy8JD+7BhIkAcvs40l0eAIOYBDTjr1rOVFlLKcbIEu3Y4LceQHVg0Chd/a8KEICalFCoKVU
 KUZi//gnYlCg01nL6ibnqnV48FWvYjiTHpDKbgl+ioirPwxGkrE50girPDl1cP3BLk+iP0xg73p
 oiEp9ivhlfbddeJhbY60CkeCxstEPfsOO8jU2TjIojiXMFgcnk1XIST6CMjzOnhNAOYg9TGQvhT
 Gnyjvh26f3zgVY0KSyEteui3S1s1dL7jpso2n57xjQ4WKddaIxh9Q3/rLIilBpGGCIVOPeCjPi7
 xmbg7dpf1eD0k7wMCSxdnT4BNfCGCeubs+47ANnT3MEzzYTFoW7SyXNi9a92guZxibD+X2gu9gU
 DQfuO72KlD5ccyN28rQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210025

a6xx_ucode_load() is called from adreno_load_gpu() on every open of the
device until the GPU has been loaded successfully, so it runs again if
anything after it fails, e.g. hw_init. pwrup_reglist_bo is allocated
there unconditionally, but not freed by a6xx_ucode_unload(), so every
retry leaks the previously allocated one.

a6xx_destroy() never frees it either. The leaked BO keeps gpu->vm alive,
so its SMMU context bank is never released and the next bind of the GPU
fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free it in a6xx_ucode_unload(), which covers both the load failure and
destroy. Also clear pwrup_reglist_emitted, so that hw_init patches the
pwrup_reglist_bo allocated by the next attempt again.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index d419287c53f6..6dc8a36d7048 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1078,6 +1078,11 @@ static void a6xx_ucode_unload(struct msm_gpu *gpu)
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 	a6xx_gpu->shadow_bo = NULL;
 	a6xx_gpu->shadow = NULL;
+
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+	a6xx_gpu->pwrup_reglist_bo = NULL;
+	a6xx_gpu->pwrup_reglist_ptr = NULL;
+	a6xx_gpu->pwrup_reglist_emitted = false;
 }
 
 static int a6xx_ucode_load(struct msm_gpu *gpu)

-- 
2.43.0
