Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374279;
	b=ngDJBs3AhnorUdNv7tvWQuhqovc/ewb7gwJ7qmyGyNSlUWmPWfKVqDbN+sxNnHyZTfmM
	 QnHVlR8BCT8IwViKSIGlm290QrlGCHIUuXGjktq82k2l+DK819jM5FPmL9600xzHkwlTF
	 5uRHL124qIFh7py/GGMtISC7Ni6ezsrK36C7x1mdxnHaHxzEYq7CwEYO8yeCevvTbaVww
	 NghARzN+1TSy2pQVVvquRyXmL25NQpJWO77SyScU0JiL+gAWKwGA8Ddj8uGw/9cNdA1x4
	 hReeh21BVpLme+/Cb7kuZJpG2dn2egD2OCC1m5Dy5vgILNAfCDCGiH0F6OPLCRxbckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
	b=2ZDHBoLk1p104iEWgRC/MrC2gIwdxgIdM7o1nlVvszgwCJdJGkKIq6j70tKs2hylSL/x
	 M6lPeN0q9V7WVyVFWmyi5EwQgl4zu0AINwwkO3+q9qgJIR2ahl1v/xZRt4DXKGFddhzq+
	 6BRwD9D9KEfFl4D6xr/v829dHhg5JIKx5qIpEvoRz3t5atqNnOqkHm4r9kHIAqEZmO/O4
	 urh4GU4cF51IFD6ezFzkslpZkhjmz0ek+BxeRT7/Nhfhx/QSn48PV3o7XD9e2ZyRIn0KP
	 F9mlJKJcqLoNv8yE1xg2s3/1zSc46vceyZvcZ+it3X5KKxDhXPcmcFBjmUjsXot6Mng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gY/pzJlD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAE2606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAE2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MX0Y8VRV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gY/pzJlD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH9HN109462
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=b6kV5a2Qu1L
	Qen0hVdT64F70urqjMjP0Q+1AOCQfbmc=; b=MX0Y8VRVcwlbp25fDr9gp/bEgPf
	Z2AYdngePGyHOKQuQsrsYAajJuSW5+dXbPvxZ6Cse7UkOTPBK8YAkTPRktp+s4hL
	mtJgn9OJsa2pSlanMVGfwEixlPqxblfUl57qZ6ibi8dxE4ubRBnaozkdhi3XLJHV
	H7g/TzR/eFjrgUvcIuxNFFpONC/6oHBARkAhYW9KNi8vnohETTewuP/xlJdkyo6N
	RUN6ghBAghmzcRujUNlzZfhihRCU8JhO7zd5uxzQGlq0BgXXfUXs2BX1ydGDz7bn
	y1BmDfa6jnDAXFZ48zvpHi3jHKPW0BK3RK/VgiUuwmmAIu+IJfkeizOAMGw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3nv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:37:58 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso753361a12.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797374277; x=1797979077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=gY/pzJlD3G9cJb/ZJyEOiwOjtG4hEZUzF8PEbLIpDtW0sQ7nMYQlFVaNC2eGQ7bVX1
         Np4CRRUBnYID/5T+pGhNhGjG27WwbPtsxsDTApj9ZFbcmwZ8Xge+zS/FwEOBcPsno5Fk
         uPAeE0AJLXgd4w51HTrvvZPR8RaVz7cXNNvUOR3go6mxTVyi/ERDkzl4frn3RBWDmjjY
         IsMrOvSI+N4siU6umc9TIad2Yujnq9ZJcVA+/jDMhgAgM8Lih+Q6Tvuhv6G384XaSFyM
         aWee1ktIfjQTedl1CfeZMehvPnCP/rFTyEgWugnOXNKrcuS4hqigBAbzOzP0i+Bmh/2P
         Q1ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374277; x=1797979077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b6kV5a2Qu1LQen0hVdT64F70urqjMjP0Q+1AOCQfbmc=;
        b=sP69Zs5X+Jh8usmKr1SewcQFNytwBxpWfWfd4/Ru1CBI+mpu9+ykNX79bhhd5eMjnT
         KaqrwZRV/BEDXKSc9EX3UGNeQREJZA5CvGYw/rD8XlpPZg+Czf2NIjh89waho+hjc8vY
         vzE98R3aMFuJBJWVFlL5IIeg+H2rarbwNQyqf8hVSOyx6PG86/+Z84jW+g3OFQKPJ5PI
         eZFfygsa/I2eb8E1XFb0lPDmFxUbZieH+SnPdbOJfQBWDuEDzskXkQhWvYyu0k0U7Ur6
         Q9JWJEQsupYV+d92tovVx+VO/uxYzUZM5uG4NCclXT0m73bHL+pzj8awqCSHjuMv58k3
         oDrw==
X-Forwarded-Encrypted: i=1; AL+hErHHXg0KUm1K5aMaJeJ9h4ybSm+04hOP1Pag0YFuKPScfnFowaPvkW5FP9ymNp4iOkRCvVd4QXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz9nKmQaxhBPJEW/SD3yRUnV4bLxNWs2t7bmVLfePyju8t9IqZ
	ezSbd5sG9RW7EdIRxlxWH/isZ3hFj9KueXnu9+bhiQM9gcmuEiu5uJOf+D8V5eECzuRSmSwixF1
	j6jkWh3zFJiRExUFOM5Y+/qmzhLisDwRo+iJTZ2WuAFGB5ZIsfOPEMDQFx8k=
X-Gm-Gg: AZFdTZcxSq8ELqzcm7D6X/bK87VHUAUk2tJJjmoX1BqdL4EpqcTWwOZy0A6cAQKUQIM
	LVi1k174f2L3dfe88fwmTOrj3mRHipnuYiCJkfcdmiwI4n5inWrytJ5bUNEp527MwCwADyeW15j
	Zh8fGF+t2o9sJXwgTP7uz8LbAPpWyDiS6XVzlbXpKjMZWf9UCSosOiwybWfTGr422GJzC/NelGK
	Y79qcvlQ3lB2yVRXE5BOSTLYW/fhNVi8fEtKz/HHmA9ze06jSP2vQsDRtq3T6zBML30lzIV6rgo
	zeyZhrNongo6nrgkCU0SAStcACV3UmZWLSD7nXr4xTmNZsBSK5em69jJFReAf8lF3mkx3Nh7xUT
	YjMZlwBTB5gTaz0KNKIxt655ucX4hNHEc1vNydavkOyumAZWssLdnx/DdkbTT4TCuFFMPS1OS5Q
	V6dydGgE3q/dYJEmRCbOhd9SStSLhQh8FV/JVAzS6jcjabi2tQeFJacjEPi7OEKA==
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239051637.64.1797374277409;
        Tue, 15 Dec 2026 14:37:57 -0800 (PST)
X-Received: by 2002:a05:6a20:3d10:b0:41c:d7d9:fd6a with SMTP id adf61e73a8af0-428613b912amr239032637.64.1797374276918;
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm418506a12.24.2026.12.15.14.37.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:37:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
        Jiwoo Kim <arpe1618@gmail.com>, Connor Abbott <cwabbott0@gmail.com>,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 4/7] drm/msm/gem: Reject VM_BIND of _NO_SHARE objects of other VMs
Date: Tue, 15 Dec 2026 14:37:35 -0800
Message-ID: <20261215223743.233144-5-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfXyrGsjGMXbDkV
 P4RPYYIR8U0fxtF21Ln+ABVlBOA7qBzvr5zfGZsr12T18uai4xFIism4A/MxnzaNF1IhHSLDwJr
 6Wma679qNNB4HEdFoKKjGdMuGYJWVcs=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21c146 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=dcu7mqQG04rUZ0y91VgA:9
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: 14PL2FHuXdT7129nSDza8gP3QukYyJZr
X-Proofpoint-GUID: 14PL2FHuXdT7129nSDza8gP3QukYyJZr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MCBTYWx0ZWRfX9+5FLPKJ1Gh2
 LwqMqIu1QHkfZsPoKXS63hRBXNzw2n5qy4qwdAJeSLWFucEiNgZrpRqmJMih/DawRQ2kPQo0wTV
 pFa1ULzyTsutdYwicR0LaH4B6aFiX038ARfv28jJhHY2MStNKcnbGzpHYBPKQ2207PCcNl7hwSW
 Jd/0CIO6C5AJn4qaGcJQZI5532xfe1Gl8Znx6xkJstXUbW8J9j8g7v+bngFj+39J5dEnCJBZ2fW
 gQhZfaODnFrGZrM9OjMdjROUyidpBoqgdjVZKBDT5GB+RAfWJIEc9aEmu4pme3pOLDtu2vAz13A
 ZpsiaO1DneWla/Bh+BgBdKF9Lbmn/V3UM8b85g3+oV559K+GY2nTwoZrwiNliMFPl/6DQIeLrw8
 iutGnZdODpufaJGQWCmbf/vDcDzqxxY4Z6zMymoQt/F163/+y38nKGZUs9gqAqLDQRTZa3HOE2M
 eChFh1GfCRb8bnnLEDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150090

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

