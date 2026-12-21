Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844480;
	b=pj8tiqEs00LBp/l2JHQbS/eJ0wOUIndOepq/i0Oln1FvkVcFqp7VKwOePEGdMEficOVb
	 XW+Gqy4bH6Z+VQ+B9F46aOsXzwoY7Zr6cZvOokdqGy5Cge8E85HxZ4h73LTxt5g26EGe+
	 D0bj7ZKshAlp7/cccLhUPy6+4Bt+5NFBu9SBEi8dTQmU8KH/C2k/60VAetGrcxNptfqED
	 odcwlxXiTPQQ9Ogv/0b6b7jY7Eh8vidh4kbWkUbiO4JD/IJbJpDJBvYKlruxm+hTXxaWV
	 AmVdWe3+zwX9h8VHO2l1dwz6Fp9FtLslKu8M/1e3QCQYe8SbMYy8wro9MI62sixXMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=;
	b=TEFgzH27YnFBTmHQNH05BcRz8+15snK6WDIWMX770FWC3LoN9WM6rkGXhWzoTN4KZ0jh
	 QUkyheGWi3FhSclx73BcULyL0xDYI6srAd2TulMX+sHSH4T3PC0TX5IKo8ykrmUgJBZG9
	 RyLOYV4yoHE1THoiUKZcasVWECcaEIRbiYspoVDaM5VpUlWwT3BC9rwSMdot1urnjPIWB
	 sql3/9DCxoSNvCGiFg+27bfaTc97aDvMqxYWKk98HOb+8TXqeL3+wWw5NbGkh0OZCnmQP
	 ERmiTIWk0HxSg5Mz4+H5d1d0E5H6GrnOUr+lHZ3xWpW1lD+qqsF8hzZvzMpv7Xxa2Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d85LRO2x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KakY7MO+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096A2606A681
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096A2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d85LRO2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KakY7MO+
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pCwU3784794
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=; b=d85LRO2xTuDY79Hs
	sTgz7Agd5ikhtD7B1mKFnbMySnrYZJSzHeQopq76/G+7zaaQu5euxok4UmCnJaYB
	/Si8H0pcNxPF601Pfi9zzDE6CGYy/uD2Zil2vWD6QCuJWuughk0TGJbm0/9VU2g6
	ZccczyBpIzXzPHLvj05Oi/cqJ136SmA0v4KPwLIvhnD4NNFZc+GPDQLxnJqu7lnT
	Rz3BTQ6w+9cSDkoEg9f4B04/au5n7dDzdOUOMtjFXeXXbrfBZjCTnWLDrZkNjUmV
	L8oiR/4oDvLDHjy6PXnie2RwzvKD766PNc7+wtuZGVAgF7LiEqBHBypkMFEfzuw/
	Y4vm8w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aghu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:38 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f246e6eeceso1071341b3a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844478; x=1798449278; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=;
        b=KakY7MO+NNkDW0yuBYfPQS3LoPoreFrZ5dSEQ5ay0ZgoaFR1wmDk4EPXjXybgFzpZv
         OZue/8UZY4FQD9JeCCc4vzKR2yaZdEGAA8AUEBTeAgwQuoMclasqUw2A7ZduBt6g+u2H
         mW98p/RZxxXDt3BhnBv2PT093LKoI/8BQVyMgNCG2U5VRqYLSILjK3sbfNKJfMMSjIFT
         fZa8bj/D1LzqLv28B/w3hL7w3X+LZ+mkGPlzc5BpjuD0DaovVJ7UTNdTWG9f80AYiovw
         r2htYFb/76zoJgPwwb/omJZNVS/qqfPF1gERsw3dLgJXS4BBVVL1hJZN6pOssHb1uH9F
         dpnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844478; x=1798449278;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/oMrCP9rM5xTAiktSAw3jbZqGnlM6duvrAl9nj8+74=;
        b=eSfkv5hrTwc6wCR64+4qeenXq2Q6pZXqiNh16RhSrdRnonEReDL37MgJPbp/oLEjHQ
         5JCPWTNN/gHGIXDzRs7MVQdAVF2VA4wXlAVYE0w1NepUfT7lPhzqgbY5e73MmPIDDFiw
         SZPPe3jGg6y+D1Rf4+EaFNSLL17blOo3+TRj8sDWYIJGNhvW1iqMNmi++IlPLoTo626o
         PSQVQkae5BAve76OuNzxiNSuMm2LZ5ZGrlIPY0VRISmeoEw8bdq98r7eD3G8+wbcG9Fb
         0x5N322PSs4K+Bp+we1klwrhF8zHGREnUci8dGqgHyvoOJJdd4TbtXMM6Fdn4nFykisE
         BZQg==
X-Forwarded-Encrypted: i=1; AL+hErFSGR9V6npsObqpRzUyPdbx8WPu5UiwQVJJg+jZjkL65+83esZm/rqjR0zbCWuY7kyLEbJREQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG1Ctpwi+xgib58nIt4z5Biugdu4po8FnD78lSUc6ZTkzujIeA
	8zC2HSDf4pjWmkyomUxW4+A3x/LpatA8PkENcmdTfElvo5pFyIq5yY3hiXsLdir63f28XKFIwaH
	sra3bqOmL0TwbfH2tYcad4JDV4fp9awDCb7y0T+aPHb3zuGgV+C1EY5rhaKk=
X-Gm-Gg: AZFdTZcuzZus1FyEAEQyTgz+72f3FPDW07W3RnO2qtOvS3Ljz/2NL5vdifCQpolmKwR
	byhtz+XtQKTYyWP8tcnMWgZ9kTQAYfDrLCSFhUTzVzkPAVfvKxfUVPVZTiRUchBd1a1kWSE1pwq
	w6MxlxKXzqnAP1DZBND31C7SrGC9Mm+m92nZ5I7many++wEunnUOqGteY0shnfjHfsSDYdCR11U
	pGB57CuED4shGHoSkvIZMjBR6jBrxgFhHGGcIQGkbGX//ngeFhRn32wDqy82qzp7lLWni/R9y84
	z1jd6ZpvlCBuwFEW2PryP3GzqKO7QYW0xoQGhXdku6IwYxFxQ8GRO5/qKe4W8fwywLR/uVTWNgz
	ZyYsOyvxTzXKCdBr0BqIkUhjujhIrNScCh3uNJ0/ES1hoZ1A5EmnYehX+zrsv3+5UGk8hP336s7
	BYhd5e7DPAx4DMveiecOySEPEGJkx8nID4AhuI
X-Received: by 2002:a05:6a00:2e85:b0:8e0:ff80:915c with SMTP id d2e1a72fcca58-8f240bdc92bmr4179763b3a.50.1797844477774;
        Mon, 21 Dec 2026 01:14:37 -0800 (PST)
X-Received: by 2002:a05:6a00:2e85:b0:8e0:ff80:915c with SMTP id d2e1a72fcca58-8f240bdc92bmr4179751b3a.50.1797844477338;
        Mon, 21 Dec 2026 01:14:37 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:37 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 5/9] drm/msm/a6xx: free the ucode BOs when loading the GPU fails
Date: Mon, 21 Dec 2026 17:11:33 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-5-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXzSMLsF4pIzGv
 HlDjQMjPuzTuuh4xzFChvRzM3qoCM3rDRrBOrm05leWv+J9bWSW8DUHxq6U+I5dXwzVd7mfPxfp
 T3KaqXCCYCyPVvmrsguNNV76x0si3cA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX94kf9bvdL/An
 D10t5ahdbpzt1cXTDWLt12+qgdAKA9BNfUozWzZtKqV3fiMsTVmf7BQA/NCQc9pgtTYIMbn0zYC
 8+GCi/xMYmwlxRpFYzxhb2gxBvtGd+qmS9e+AUGF02df7hGYGc38C2mIx09YM0OgqGoqAjmDuuu
 K3vdXsKrq0z8gkvy4gxBCG51wBhXyw58PX1hg2Tl9gtV6qY6Xkzinlc+7zUUf0umNFXJZXt3P9G
 9AeAhxA5SOKrGtnDobehWutu2zM6UBc5e1L2bN7q4XzMFXW66MIifmx4PDss9Apmg2zvfRjMNiZ
 5xDSkT5XBdXrguvnVzfMB8WQNaFuZL1aSOjLuiGVhQS3WigBUvKhojVPLeALYl0LO9Wu1rPqvRa
 nIitxNwSLqhwJXb6Q29haUjr6/w0fjuVH396NpyTUE8QSzFQSeVSwa2THf+LmPXDaferfidQHuZ
 1/4+wdEM6rQLHwhLlCw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28edfe cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0zHkGONiz1uEHs0bN0kA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Cz0ElNoHoOPdQHVasv8QCCn2lPzCk_tn
X-Proofpoint-ORIG-GUID: Cz0ElNoHoOPdQHVasv8QCCn2lPzCk_tn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_ucode_load() runs on every open of the device until
adreno_load_gpu() succeeds, so it is called again if anything after it
fails, e.g. hw_init. The SQE, AQE and shadow BOs are therefore only
allocated on the first attempt and kept until a6xx_destroy().

Free them on failure instead, through a new optional ucode_unload hook
that adreno_load_gpu() calls when ucode_load or anything after it
fails, and use the same helper in a6xx_destroy(). A retry then starts
from scratch, which prepares for fixing the pwrup_reglist_bo leak.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      | 95 ++++++++++++++++++------------
 drivers/gpu/drm/msm/adreno/adreno_device.c |  2 +
 drivers/gpu/drm/msm/msm_gpu.h              |  2 +
 3 files changed, 61 insertions(+), 38 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 32d09626d379..d419287c53f6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1058,47 +1058,65 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 	return ret;
 }
 
-static int a6xx_ucode_load(struct msm_gpu *gpu)
+static void a6xx_ucode_unload(struct msm_gpu *gpu)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
-	if (!a6xx_gpu->sqe_bo) {
-		a6xx_gpu->sqe_bo = adreno_fw_create_bo(gpu,
-			adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
+	if (a6xx_gpu->sqe_bo) {
+		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
+		drm_gem_object_put(a6xx_gpu->sqe_bo);
+		a6xx_gpu->sqe_bo = NULL;
+	}
 
-		if (IS_ERR(a6xx_gpu->sqe_bo)) {
-			int ret = PTR_ERR(a6xx_gpu->sqe_bo);
+	if (a6xx_gpu->aqe_bo) {
+		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
+		drm_gem_object_put(a6xx_gpu->aqe_bo);
+		a6xx_gpu->aqe_bo = NULL;
+	}
 
-			a6xx_gpu->sqe_bo = NULL;
-			DRM_DEV_ERROR(&gpu->pdev->dev,
-				"Could not allocate SQE ucode: %d\n", ret);
+	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
+	a6xx_gpu->shadow_bo = NULL;
+	a6xx_gpu->shadow = NULL;
+}
 
-			return ret;
-		}
+static int a6xx_ucode_load(struct msm_gpu *gpu)
+{
+	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
+	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
+	int ret;
 
-		msm_gem_object_set_name(a6xx_gpu->sqe_bo, "sqefw");
-		if (!a6xx_ucode_check_version(a6xx_gpu, a6xx_gpu->sqe_bo)) {
-			msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
-			drm_gem_object_put(a6xx_gpu->sqe_bo);
+	a6xx_gpu->sqe_bo = adreno_fw_create_bo(gpu,
+		adreno_gpu->fw[ADRENO_FW_SQE], &a6xx_gpu->sqe_iova);
 
-			a6xx_gpu->sqe_bo = NULL;
-			return -EPERM;
-		}
+	if (IS_ERR(a6xx_gpu->sqe_bo)) {
+		ret = PTR_ERR(a6xx_gpu->sqe_bo);
+
+		a6xx_gpu->sqe_bo = NULL;
+		DRM_DEV_ERROR(&gpu->pdev->dev,
+			"Could not allocate SQE ucode: %d\n", ret);
+
+		return ret;
 	}
 
-	if (!a6xx_gpu->aqe_bo && adreno_gpu->fw[ADRENO_FW_AQE]) {
+	msm_gem_object_set_name(a6xx_gpu->sqe_bo, "sqefw");
+	if (!a6xx_ucode_check_version(a6xx_gpu, a6xx_gpu->sqe_bo)) {
+		ret = -EPERM;
+		goto err;
+	}
+
+	if (adreno_gpu->fw[ADRENO_FW_AQE]) {
 		a6xx_gpu->aqe_bo = adreno_fw_create_bo(gpu,
 			adreno_gpu->fw[ADRENO_FW_AQE], &a6xx_gpu->aqe_iova);
 
 		if (IS_ERR(a6xx_gpu->aqe_bo)) {
-			int ret = PTR_ERR(a6xx_gpu->aqe_bo);
+			ret = PTR_ERR(a6xx_gpu->aqe_bo);
 
 			a6xx_gpu->aqe_bo = NULL;
 			DRM_DEV_ERROR(&gpu->pdev->dev,
 				"Could not allocate AQE ucode: %d\n", ret);
 
-			return ret;
+			goto err;
 		}
 
 		msm_gem_object_set_name(a6xx_gpu->aqe_bo, "aqefw");
@@ -1108,16 +1126,17 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 	 * Expanded APRIV and targets that support WHERE_AM_I both need a
 	 * privileged buffer to store the RPTR shadow
 	 */
-	if ((adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami) &&
-	    !a6xx_gpu->shadow_bo) {
+	if (adreno_gpu->base.hw_apriv || a6xx_gpu->has_whereami) {
 		a6xx_gpu->shadow = msm_gem_kernel_new(gpu->dev,
 						      sizeof(u32) * gpu->nr_rings,
 						      MSM_BO_WC | MSM_BO_MAP_PRIV,
 						      gpu->vm, &a6xx_gpu->shadow_bo,
 						      &a6xx_gpu->shadow_iova);
 
-		if (IS_ERR(a6xx_gpu->shadow))
-			return PTR_ERR(a6xx_gpu->shadow);
+		if (IS_ERR(a6xx_gpu->shadow)) {
+			ret = PTR_ERR(a6xx_gpu->shadow);
+			goto err;
+		}
 
 		msm_gem_object_set_name(a6xx_gpu->shadow_bo, "shadow");
 	}
@@ -1127,12 +1146,18 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 							 gpu->vm, &a6xx_gpu->pwrup_reglist_bo,
 							 &a6xx_gpu->pwrup_reglist_iova);
 
-	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
-		return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr)) {
+		ret = PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+		goto err;
+	}
 
 	msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
 
 	return 0;
+
+err:
+	a6xx_ucode_unload(gpu);
+	return ret;
 }
 
 int a6xx_zap_shader_init(struct msm_gpu *gpu)
@@ -2364,17 +2389,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
-	if (a6xx_gpu->sqe_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->sqe_bo);
-	}
-
-	if (a6xx_gpu->aqe_bo) {
-		msm_gem_unpin_iova(a6xx_gpu->aqe_bo, gpu->vm);
-		drm_gem_object_put(a6xx_gpu->aqe_bo);
-	}
-
-	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
+	a6xx_ucode_unload(gpu);
 
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
@@ -2840,6 +2855,7 @@ const struct adreno_gpu_funcs a6xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a6xx_recover,
@@ -2877,6 +2893,7 @@ const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_pm_suspend,
 		.pm_resume = a6xx_pm_resume,
 		.recover = a6xx_recover,
@@ -2911,6 +2928,7 @@ const struct adreno_gpu_funcs a7xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a6xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a6xx_recover,
@@ -2950,6 +2968,7 @@ const struct adreno_gpu_funcs a8xx_gpu_funcs = {
 		.set_param = adreno_set_param,
 		.hw_init = a8xx_hw_init,
 		.ucode_load = a6xx_ucode_load,
+		.ucode_unload = a6xx_ucode_unload,
 		.pm_suspend = a6xx_gmu_pm_suspend,
 		.pm_resume = a6xx_gmu_pm_resume,
 		.recover = a8xx_recover,
diff --git a/drivers/gpu/drm/msm/adreno/adreno_device.c b/drivers/gpu/drm/msm/adreno/adreno_device.c
index eb96a2b35518..f3e4395b4e14 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_device.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_device.c
@@ -133,6 +133,8 @@ struct msm_gpu *adreno_load_gpu(struct drm_device *dev)
 	pm_runtime_put_sync_suspend(&pdev->dev);
 err_disable_rpm:
 	pm_runtime_disable(&pdev->dev);
+	if (gpu->funcs->ucode_unload)
+		gpu->funcs->ucode_unload(gpu);
 
 	return NULL;
 }
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..c69c23854c94 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -58,6 +58,8 @@ struct msm_gpu_funcs {
 	 */
 	int (*ucode_load)(struct msm_gpu *gpu);
 
+	void (*ucode_unload)(struct msm_gpu *gpu);
+
 	int (*pm_suspend)(struct msm_gpu *gpu);
 	int (*pm_resume)(struct msm_gpu *gpu);
 	void (*submit)(struct msm_gpu *gpu, struct msm_gem_submit *submit);

-- 
2.43.0
