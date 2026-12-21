Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844474;
	b=M9JasB3aKZSxMbuaxEkfR2et9795ZuiUhuovpZxA9bMKOUBBeOO0xO27X7hyOdLim15Q
	 XLG4dIALONbYCDG0vzhHIUuQVR0ruKJ4opkthEmxTeREPV+e/R97emBqoOHJQSOJV5eIf
	 AUfEtdNy2p5+IwnCVTfd+6EWgtFR/MvFRM5zf+cYgaHzTQH92r7KDoTiLvXOq7fNnDgyc
	 ywjtUFQ7d/n2N93SU7xMqgNHRBUrMbCh8GyBc4lO43bW8G9/7asORvnalbX/Syb6xWKwP
	 l2L3eAMjOi5w+tmy5p3ix4QAp9mM8o9yPHDYt7K+HPfg5ktBxaicxSor7CH/bC/JL3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
	b=2hJ/S41WV/bmqPS0T5HWHmukv4BvgXM6HEFQDChVvcxPpjMaHGgUJu+3Tw8Y4ty2gdPQ
	 y3Jj2blFfOKlXwdrAvHpS+7/TOGqyqG4ndYRvmtRcDQv+YY818hcWCHn2RVy2psci5bki
	 TtfypHQSwFmtF9BGz8ClvfYGCvaBVhmh6wtFzb3DmZoyjEl0mwJRlJpbv0wzf0YJUPKO5
	 PV7zqRa5GTqzaWRXf2R2WvrN4aat4T6MIc8B4gPVz4WPnvmUXGCyHBmHhL/6Juu3c+QLQ
	 Dn31qFA2t4Q1f20v/weJw4axZHmv9oSkCos9GYP4Z5btPmNTWsP5GAXNJq0MD+++xFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGcofDO+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNHTjpYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 443FA606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443FA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OGcofDO+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WNHTjpYL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pg522961660
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=; b=OGcofDO+x4QCMUd3
	NjrbSBi9H1giJXl4QWvhkUCeFhzsYTYodetXwvVMnEIJTXWinJQJc04NXy6CpeW+
	bkHVXp1If7PntosIxkZ/4mBJJwCi7oro9cCJ/vkfLCfcEC5U9pS4HPjF4ZBR98kL
	6h58GztBUwXY4+d08gxuqxP62gAldVWXR7U4fl5hnqDaqo42uoGIF5jWE3NFmS4d
	seHlpqhSYzW2i3pcuNE3PEDMYgi/NayvkNCcetAj059bAFQl9PqegUbXtbiMcGft
	atO1vMMLDX1pIQojbaExjsAsRNDndQcCNd3KudBU4LmO8j/l1alDjvWFHBKMeH3w
	Jg6PEg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hwm5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:33 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so2987807b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844472; x=1798449272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=WNHTjpYLUL9FMx10Nvz8cKM8FErHWatsqolD4KmS24neQbwDC8tdVDWC19n4ifZOnS
         vTIhfhWByGerNB9jYQZU9d2dWY5TcCyrL8Gtn7PD6TuZYb8mGmoB4wJA5wfBk6zohsxw
         E+jgEotMS7NTSsc9yP402NHE1POuZ2wDIBZh2DL1pgOkrfNqoFqbIhq5aVvSxOroiayI
         IHRC7OHI7AlKGUXw4g4XXn/Y8qjFpEAg9LgXP65dbrBwE+vyYU4HrLksx/UsDy4qI7AJ
         MBDf7fo90bE4MzkesrhRRasjcIy15hJTiyDhg/YdsuglAFeHUFA9sk4xKID4GswHr6fC
         faCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844472; x=1798449272;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4MHlkpg1m1lpbb4tqMUI5prJ9b3Zq1iVDsASltHLgE=;
        b=OXzIOBL7jL/Z201UIl0MhrnUq8fwRwNNGCChu0SzHrgDvvAEni4xMuD19f4idvGx4V
         tHgAKJ9Ds0I3r4kGj4wrPu8Y9yNLH9AddafAxyYLRrFPJSi6dP9N54hgK5NLo149mA5a
         pVRPVWHqQIU7dyCWTM+wQIJmRLmTplxDvjyE6W9PrfVbfHpWzSzhGjKfgyhKCyav5aAn
         kDLvQOgPXhvpcgpX+mM0Ou9xVmAnOF6733Za6BUPF/8/9F6CssTAsUmAumjdDg6eOAr9
         njFVUedQe3cM6NGPepTexsn+brHIXrcCSgs292YikZqYWSXePqau0P0SdNY/7BlI325S
         o9Sg==
X-Forwarded-Encrypted: i=1; AL+hErFfPvDi1hINKBCqvygj2gN8g5UrEyTS9xW+oZXdMF4FdvRLlQdZllOBVm4Aaa1KiPX2oBylKuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6fexFC2f97lqf786b5CynUO7QbCHlaudJ5nVq3XZq+RlCZBbT
	UzI/oSbnKWQ2KSRuJcqNgLD10umllhDyrOSMW9vEvcbCNOCtAMeip9RH1RaNlEcBREYDkGrAI23
	vjMP2hjuvPTaOh/fsgHIAPCYyCL9P4dc3gJEQSHSV05hShMdOYG2x/MyIPRw=
X-Gm-Gg: AZFdTZdReR4YqDY53MTO0uKoxZEW7wI4UvdgbKLjyRZc3+6ZfnP5L1Za2+HyvPFj/SH
	kgMq1Uy0GIrxh/tof/K600ipCgkQye6/IzQFvD/rcdD2Tl6Kvqg4cvfPLPZ5SryrgPwiCToYwW6
	BNy27vxSbBPW3e1o3nWhC4Rd4i0N0lQVN/Rium6cRmR+FwIJsXm7eKDl2SdH5wXEyLiEd/xxAQi
	MOQcsGHKBrAyCPunem8PCbQkIt3oGRn3m6TGddglqIBzqvF50eM1WfXBBXjtksEVNYL4KNAHjQH
	ZIv8PD6OgCvbtljqVU7OuYkbJ9U4j3cOKJpmsnlTydPGZFwICvQBAS6+AXtSAQyC9JKyibokrud
	6DIPe17K6NqvNa85jWL3fUeWEtoNSBo0iwibcRqZrI/SjEs2FO4LEp/j+bI2CXqWkfBJyoh0iC9
	SSuweFGUSgpynAu3Tx/1alr28ooftrrIt2xa1E
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id d2e1a72fcca58-8f2460b0036mr4754177b3a.16.1797844471934;
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
X-Received: by 2002:a05:6a00:148d:b0:8f0:77d2:1bc3 with SMTP id d2e1a72fcca58-8f2460b0036mr4754139b3a.16.1797844471463;
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:31 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v3 4/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 21 Dec 2026 17:11:32 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-4-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-GUID: 54cFC-187wDarK2XCyHDs1FTXb5UmW-L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0V3KPP66tgDK
 npeoFTrKPMcSNRgRrFciw7WOMNKhWo9NE26gmq3fnWocF7ii9M6p8AgdgMjpxNRgYaWMfWue4IB
 ALE8FNqx2i2punwZtUQ0SZCXvrwpbVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX5dxBdFoASl04
 POJtadd/pVvvRGNrmdta0ZxZd1rzy8Yj3+k8N6Eil8b0pFviMXNzAbcyHRoUtZuCdq1Bh7rXo5g
 qVTCoV2MAHkZ91RaN8d5XmPwiZqODaqyEgf37PamKGRm1/TeFPiRVHAo4y4ah1iJZirJZ202MYz
 adpPVYEyrogLZUA56XmdR0ha76Pmh5Pz/oDtAmQumkbAzLxGUv72/KJ9szR/uVf2MGILGjmnoSj
 geCQeHZ6aAgCrSA7opLf5dy3ICVUi1xGLmM8NwApbdHx4CI9FGZmh23zLijbouVo7U76rF02krd
 Cuzi0kpyLAuvdHU0ADwpfdzuwAEIeZwqsQaU1cTBGACt9jfa931ifLrWvNuKOcyOhuaCGxptdbz
 sBfUWf5rZpNhjAphFdMHCwq9lK05ogfshw21nsI+OBnyLHtnNhbPhH05kO3IyTIp9QxP2ogz+iJ
 luLZF7h4o/qsx0485sg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b28edf9 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 54cFC-187wDarK2XCyHDs1FTXb5UmW-L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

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
