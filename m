Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322896;
	b=PSzWniXN8Id58mckEIgq22IJv52gVCQD+L6TzYEDR2lMsVRv+ebe2jx9vbA7atboEIko
	 u+vEAF11rAO+mxHLfzQI/3S9eXEAidlB3I01UtJb7kmv/tw9wdumoj9u+f2UoNvqym4vh
	 V7Wrmz0CKQdRAjPSW5qBr5ZBWu0pf0AnyKaTAGbxXEo6fGF+CBHrQqnZvAzXQQRWPmPkS
	 J4HwPKGB1WMsTBQq1Z+sNXOZk2yBnrR/MN0L1RF5qOK2BDzIVar6DfDBY0jk5CYYmPFbi
	 mA5ZXLhNLZSOrPRjHlOXocX2oNjXPTYKpBhg34Gii9aZ7sQ+/dEjqFgzadiko/RrZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
	b=lGUNjAhA/STSk6XX4Ozcxy7GIxEuyCrxZjrdm3Abac8Qi+yJYnZ4Enk83V+J4e5E+61z
	 0UGY8YFY6aFqMcMEDIIfsdQhDXvWn7GVpyFTKFCL5ld6Snz3pXlQXf2zuIlxCaxUgKztQ
	 y59wHUTTFP2Oe0Wrz9eP/d/LVmKQt9sTOfIHToL93b1LAPGjJyQ39xChINGVFo9PX1ioQ
	 J1pQAcSi9IfZOWVUUuGmtgEJ6VinOVfHe+k+Ogw+PeFcFIjQCsNz8c5yktNw77bSvMfxW
	 ZWaYW88qUHtSpnS/sB5b0lNeCvVX4rN8QYGbCkSV0SH9lB/ry6fqNszIU0byRp7EZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm76UIba;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIpCB7R4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B8D606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm76UIba;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KIpCB7R4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G7iq4125741
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=Tm76UIba74jpw2bx
	tQ2WQHPNW0q/RykIZVmKYs4Osp8PxdOb0k7YASdPQo1ejwmNF8cz0h0mU8NjnE8x
	hmK9srj6gLcw8oM5T0B/3BVVwDYm937F59zCTMUgZE0bAs4r4bKa/QhOtVmtLJFx
	tDMXBgxZrfrZ81q2w5Eq9BvU8aMj2bu3dIg7/EajeQgXVhVcDLss6pX0rLhifQt+
	NOjErDaY1U895nxLJ561d0mfWKzobZa0985dM8wka6Z9hstH25EWffaTq9EzsGWQ
	MGdbeZ1u1FmP/0lhqJg/A+wxpItNC9YIqy/M9ypP1BQZ14154IBCXPr2ClRAzRIL
	GeNeBQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1kr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:34 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a7eso577022c88.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322894; x=1797927694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=KIpCB7R4qGTvyXuC7ICwS/iDNO5lFZqZYHjFtTD9EbHa4/D+rRSLJDuDiyE2RxTp7g
         XdFuHYlrHC2mSN3/XP49N7nhnzKD48KK7+vG0naEGfaQoORc5/BLYpfg2GOhsRJHAZa9
         Qa0vOQRvLGBT3bDOJWbfCZAXfWf6V0TJBjt8XR5TM/T0xy4PrPHHV58UbZYnM7Np6Ijy
         UIeASW9R7arjoodDqUM55ievUvTNvxRvbiIlp2b1IXPk6G9Y33ktogjJcfr7lKYk1zCZ
         GSXJw8oCgRqPK+aSPcZLkFOKUJcKljGfd0UNG5BiE/IthOqjRZSaHmRwlto+JzEcX1iE
         MEMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322894; x=1797927694;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=v8FdjGK70lqSl4+DcVC4O2cwYoMUJbLxTH83xtA5cO5v/6S8VTtztOI04mHkfQnN1h
         5bw9uFFGC/JlsGUaVyyN0dRlBVGS4/WhQoi7iCurlK2FMzXU/xFcKkXrEhSaYdD6ypTp
         9KlPIuCCyavVxSbjCcIs3umsQ74peQmbWx5LVXEGieZ6v+aroAYId0g45aHrXuBZC0CP
         3y2vCdBgcPvRUvlpfr7ZGg3gWX7NWzdKWIAfMrNmGeYRhGKzMaFJNr3nbXaF/KT4ccag
         DTsOolGNY6QyeUvMBLNYuMBxUPzkvE/zsnXKzWLi2SmSGDBlYJSdCqo/pZjFle9Kz7wO
         EsMg==
X-Forwarded-Encrypted: i=1; AL+hErFGm7CNQTvCffxw4MmiXSQz71LTBn1MmpN9iGEBo9wjVTgpSK83fC7h1oWgpCZ8VgdLqZyrIp0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cJHGNXfvIa7imOwc/GU/xuv8sqWWNZZQtJOkKsL7+Jv8vOTtX
	sQ3Gr0HR8sBc6GT09t4JlIn2I1Ltsp3KFaKnIi9TSIk0K5qcqXjgBF67XNGtAQpMcmmr0rcZ7Mr
	6XqNuukKbjgmITXlkGarkG97BGBpFip2OZD3d3RnTfNyu14qeTU6Kzon1ms4=
X-Gm-Gg: AZFdTZcy4qY6NXyx0iv4PY37KAV8hHFcDir53hVz25VncsWDW89fSDjn0KXpQu9fx3l
	Qkjd6QCsD7CPM6+NCEmbXkuXz70s6uubgZ8a5zP4dl7aSnZUewCOQOQTzxv1QtYupFZR1FX5yEP
	fhy4Q/c82Lyrd6qbnpX7ZFg84/jjFczmJSoZrvX8Uy9/UqWqNxkPy/AxRPuoLR3v8h3E4H8LgSH
	JHMUG7o3b0bLtBWiHRWBhypxO2IPg6yDJK3PFxmI+vpg2+9/oU2Rd22xFTYZjYGTEya67xyQuxa
	Yb6kcRbcMj1MEalW/rlmyqK8PGXkCy8TVnx+ONsJUjirLvCG4TK7mocIxGmYBGAxnJbFJ6DHC+K
	msods7me8LTmQXkevXF9TJZ5oG+1V46fawKg3RDUmHD/of5DjEPlvRDCyQ1huYAJcLjEy5duMfl
	SbEI5bZflLKEeeetErlomY27iq9k6B0zyRL1B8
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr7354513c88.6.1797322894217;
        Tue, 15 Dec 2026 00:21:34 -0800 (PST)
X-Received: by 2002:a05:7023:e5b:10b0:1b5:4eec:14e5 with SMTP id a92af1059eb24-1b62518d2damr7354473c88.6.1797322893605;
        Tue, 15 Dec 2026 00:21:33 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:33 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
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
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 3/6] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Tue, 15 Dec 2026 16:19:13 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-3-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f88f cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: 9HnNZChlu4G7g1MBae-5M_IB4eS9Cna0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0DS2AM/tplPl
 OfZq7SZYhZKsuFZnxzf5UuUSj2i8Q10HkmTO2Am4/N3u0duim49Ftcaf+gDI1RDWExVypeCeuaQ
 0UobYtcMku4xjKvaxdRry4irA0Ayxxw2qgr7qwADU9xd9lKYkJKApKFMhMrM94PXSWLTLR6quOb
 89d28Q0ut7MEt1LVMnnrSb1ZbHZoOez5J02ykoqZJGweG+Im0VhsfoI6AwN1+vOQ3cjjdZTHdoI
 8QlpSA6Q8AKAh+5+IKJcQFRmxpZr/sNUYkw7y+oJuqa3BwtOpvHWq3d6uIZaZlnOKPwZ089lGP1
 ViWhcaKS4Axmj7vMX10E3vm0MXhGiMQ4qVD96HlSPe3H1w69beoRnVwlT54MdOnMck7pOfII1S6
 l5IkyjQ7EFfQBZTJrMfY2WNqy+ngYd+sO5/jRklLVlSRe2FNeKujZ5xhojeT0xk53Qmb4rqHyYf
 uHOA7JlfNdC4IdCweUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4J96QP2Cp0a6
 rQu2EHhAJZlu/8xFEMkKNVoXwQEWYxuqsnrnGrKeju/5om0fJu+c2IasV04xyUQM1+qI187vmnw
 IZugV1pb3fMjNPXGQO6NyqYY3+r1sEo=
X-Proofpoint-ORIG-GUID: 9HnNZChlu4G7g1MBae-5M_IB4eS9Cna0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

The RPTR shadow BO is allocated with msm_gem_kernel_new(), which keeps
it vmapped, but a6xx_destroy() only unpins its iova before dropping the
last reference. Unlike sqe_bo and aqe_bo, whose vmap is dropped right
after the firmware is copied in, it is freed still vmapped:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Release it with msm_gem_kernel_put(), the counterpart of
msm_gem_kernel_new().

Fixes: d3a569fccfa0 ("drm/msm: a6xx: Use WHERE_AM_I for eligible targets")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index f04bb03ed7d6..32d09626d379 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2374,10 +2374,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 		drm_gem_object_put(a6xx_gpu->aqe_bo);
 	}
 
-	if (a6xx_gpu->shadow_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->shadow_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->shadow_bo);
-	}
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 

-- 
2.43.0
