Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463158;
	b=LJrepoz32rq4pK/wwRY4Mr35NHfESCVS2LrLWKQqhc8s6z160y7oxtfMtzgg8Jl0+62y
	 Rdib5xuQ3QKTUoXfGHpmGKxVugQj0Txe2Ty09fV3Fxs82aam3icUe5M/i39JbgtGFVOiu
	 ev5aOv9qSzFgi9Wj/Dfim+pdZ6s85PditpP253ZkhdxSymEdUr8r8DgGXGVH0mvXUMoMg
	 ZAe1wMbGo5v0G7qJjpo4GyHXlYpm/u7/t/WtISu6WPuFtV9cKX/4zb2cbrToKNTVGFmLs
	 +5momILk6RlxxDWIfTt1ItVFlUMgaXQouNPFPldet47PfQr3j107bFITKvdEdYj7ufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=Lv5wmgoaPVk3c5qofiVOarHgurbz0G31Fa+yonhN9t+18z2Z4BrfkDLppb7plC6T5LfA
	 eSo4v7lrYjjDS7vaCYGUrjErcKnlRSNov7rFEd3yuwJ9752p+5xnGBxUbXTFFkq+ZOj8F
	 SRjyp+tgmteCGomgomQbR79nCX5Ud6d8pg12wEYdMwRkMf7zT4v8wWzeAcIjewvHJSHMS
	 kQUMqYy310X+PCcYy69O6oSz5fp701g6Q8X1ZrIeBeuEVSUuq5lYPJ6NRwu+/wJos7Fbt
	 GTOHJdELOIeK7viWa2z0RFPrrtrpH7IB+3rkVyb/kPd8UC4zWrN7G5cdIowXqiZHhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6412D606A338
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6412D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S1NdoOw2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DnILkoTW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6v632040065
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:19:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=S1NdoOw2UUh6R5e5DmP5D2LFIpM
	XNZ0temBywGsTu1vjkezRrkW1A0/2L12+FZ1FMDIuODd01ind303YVD40trIr9AW
	X3fjLAQC2/tF+5+xRfsMFahAm0eR+yHgKMoiek2x16quugQN4Dd/qpt8cG3uDguO
	iOEachQv7Qc6r5GtuKx2+HX8ZA/4GEEvMU0HfMGnLdumqklfHUz4CidHithPQyS7
	hazg5s5IwegKvfS4dWTEFDMUQSclpBjJq2jbEGgjyjidrDqmwtlVFVlo2KWYMkV/
	lJ5nTAMUUtXVBdBJpfhzgOotPrcK6X7c/yLgmLvG6SulaPi/hzESS4VrVjw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9272-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:19:17 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso413883b3a.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797463156; x=1798067956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=DnILkoTW7BuLL98iH9Ctk7AsjI3PvZvT2rb81Qt9DOZH9YWZg8aPJF4rHH5Te3gPue
         5A12vQlsFP5VHbQkQP4O+NZeBGHWguxRcpQFlaLQYLSPCpmfuguEcGlAvB+cg4MU89j3
         HlZ1i/8U9TY8ZVHiJ5Lbxqs/xP/l5p/MFbZ7jMHsUQEHlCib+L1lUGOMglYflu8500oS
         ahxXab/s1oJ983Zy9QAWav/47Yv8bpTkK4ywwXOiGqZFi+H/QLsqakHCsMVRSA0IFeGV
         MAdg98ksF+HVH1IeL4vRgHbesCd3DAZzIpx/cw2GjLbdM+2Uw+HUc0zkLfh9DqZZNZpg
         D3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463156; x=1798067956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=Dq9dL7pyu7oixFXlmPYpO1vnEHBWitWettvXTXs1OmFAlr8vTTr+OwCPgDR82Iabkl
         K7hlIM6le1RzXssadoehYs2nQ6TRWhSdcqsEdYc0tb/IAHaLQlplS8Warsw/IOBW8ioz
         P/P0mnNMfJKK/29Ry1TTZ1RMDEs/CiPDJT77D5rOgHYwGrXkJf79CwwaNbGRJk19zBSc
         rsrIsu/B5HH4LD/1QQmMPVJSu/Yfed0w/7hUvOBZ4Ty1KuOS2pvEBqM07hhnNyREHSg8
         truRupkNzD2z9MFTw1Egf4Z5G4WNIbVgne6o4wBYYM0wWh3XdxAAR1EHskGZJ0YPM+j2
         rFnw==
X-Forwarded-Encrypted: i=1; AL+hErGG9UMC6l/gFm157OCU4J708nUpBWNgNJsrPPJ+phEPJ+6L4djNFCPGcRXS2zNEhGxoLlMq0Do=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgWyytWkKUozMMGswBnXYE316IJdJ7l7kOsHL5TsxWeSm5G1wD
	zNJ5a/gMLitqWYoqeezzYLRMeVGp22MqUFTAN8/PwdjrerpRO0kUTiXrkFp+yAL5ffRlR9Q3zyi
	lck9JB8/mDmnj5X4u+QsNa9OeOmEcNF96vpL5SYcbOqa6ebfPpRF3wYw65oc=
X-Gm-Gg: AZFdTZdKpAXR/J1QQeMHD/t2zzSvNljw9B0+Ey4VWUvMQ8Vzk2kNujMfr//6/m79JJD
	OHR8vv6wR+hUOEJE+IPaAXZ3bbOuR7aAi/ORLqe6XeDFR1kNoQEwCYH8EWmhaEeTdNAvBZk+mq6
	hMjGeFs3qpBmIUDcUMHLulk+xaOwRVrbXbar89YnE9JJgBBcjSjvO5q0PkWsTalUAgRYYqwZMiv
	hINk1iBtqnfw2GSAFe+sKt9h6jJfgSXlfN4TfuBEXWFyyFLcU+LVl0tGQB/QzpuQ7AbKXS0cAFW
	iPvELGWXc1HJk++oTzcKtEFu2KaDbFcNR2pQVUmdOuMhUnP0lwo10xNX1ZnVpUdmF4Oh0zB3Ob7
	TeAZL+rCYc8PqYQ4XZ1X2R+fxsrycbOphAIUbuKlNbS0jtIUkDerRt2XrQM7R0uhI1YHRHZtiR1
	fVMxXIVLlOH7C4JslGBQqUdIocSvMcNFIFZZbMv+RGyCqH15bpQBGrRyZRHwOnRdLJ2Pny6u8B
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936719b3a.34.1797463156119;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
X-Received: by 2002:a05:6a00:2381:b0:8df:d313:9f44 with SMTP id d2e1a72fcca58-8f188dcbdb3mr936698b3a.34.1797463155598;
        Wed, 16 Dec 2026 15:19:15 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9176sm6220420b3a.33.2026.12.16.15.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:14 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Jiwoo Kim <arpe1618@gmail.com>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v2 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Wed, 16 Dec 2026 15:18:49 -0800
Message-ID: <20261216231856.42175-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
References: <20261216231856.42175-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: MXooVtDXLliRFAYvdnRBoleftJbyZkrq
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b231c75 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX9xmQE2g/3w2P
 bGTmjrPTGwKsjUGsV+oBLRkFSxSxou4OGKjUnM33o6+VACsdoSkN29XzWXGTrTF8bq29KQgbKgc
 iF87ABieugw9bSy5w6r6Plle0nT0AN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX+Crb4XdgSDvQ
 q+TFcH4JvIPctDCrOYwFmxn9hriyNzElCYQgFMDUBoF7FvjaBQiTuGUY14hqtNIfgE55vf7zd8E
 NlTLqPwWjdJJVJba7rDN4qqPAe/LlTKtfFBxoweus5BkYDpzgMxAViFolAJ356JkelQdBhxBLq8
 fZL2rGt4ql6btR10hKNaeY6+D2SLcZau/uzmh8VGNh2i41W+O6EU58ByS37zhGk0Q6Wt46PCVw+
 oztV14OMawgU6yixnLAA1ntDy+JyVDiVv0FgOCXGAOxrN2m3bw/aO9E7OaNtaWUBhOcktKp4XEl
 CYziZvHxAKVKimpIZ4kV7sBCafbTH2R41EYmvS5OIISPblIzD4te6Knnq5F2rOqFGPphnU772Qf
 eG3XzQCsuWsxLvhAuOx5zDsondMR9UKtlVIyR6N3v6EV1YcEYLbKNYE535O+C16hJc+ucaU93Gx
 tX0rWQu8XY+wN6MAM/g==
X-Proofpoint-ORIG-GUID: MXooVtDXLliRFAYvdnRBoleftJbyZkrq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

From: Jiwoo Kim <arpe1618@gmail.com>

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 289c6f34d45a..7f937b37635e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1129,6 +1129,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.56.1

