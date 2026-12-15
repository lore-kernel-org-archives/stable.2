Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322902;
	b=ZVIoaTSUJXAEePKiLkTnXLu6iB+hamBNJXYk7zVGyd72dL5Hv3YUUbo1Mar4/UvFqVmE
	 MaoyyZuesEyEUSnCvRNmYApu+p10Sy9sEja+0UhyxduE2sy+Obpg3nqZb7ZBQvON3FXLP
	 Qqq7xDOmdACjwb86OQqgIRj2RPfnYOm1pbXMgkhE0jwHcqWGEQpPD02l4UfJOY2AW9G7z
	 rpAfjsLNU7BsrZfBcj+cPKiLRZ2slJgYZd8qKDTRLnRktowIo2DWv2YJglihu+AG5oqnh
	 9Oqvu9BEnVn/QcfiDqymEj39u7tvL4JmQcuIHKHaRmps95LnJffXoPtYPDDFunIytfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
	b=ux+g0XsmqjAYuJF4l/ZFw5VA2cwor+k4sD+/TuJrEKsi6FNySWpd0E03RL16TlHigPpx
	 oPKyk2Xe/mAvWTCvU++3R1mffC2EG7r4ffjuujAMfp1y93tYDdyVGR8obFAwlMj/Yd9uy
	 +t2TL2L4Ipu3YpyoIPcLxGfOn/gK7oh+uz9i6YiJzS9ycQMNWkhQAT37bkrCFFrrtfC4o
	 gITFW8l5C6i3zwTv8oWJzqrGtM+N3e8ccODxt04oSv6U6K5PFdYegGt0nmvSy/LeYhH0r
	 9hUaYMv3j7lQq5gxqHzAeo3gw+ixmK7mtJoVC7GlZjTINaCwNviqBim+pYxNi/5lqaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLB0t9U6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU+jDVMU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB9C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLB0t9U6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jU+jDVMU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y2fZ4029563
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=; b=CLB0t9U69XMyYxqj
	OnkqMjVblgOVki9YX+10KBi4fX6yCThfjmjdYyhLT1qDmrLVJMsTFcARWZ4gAKiu
	PwVyu7P73FbaSDtC28jU+7Q9fk7Lmq9bkVMEb7nlTM1gew/rmzqgQypGtq3NvdyE
	3vV8qqUwSiER8buSa0xK5qkB1wjdECdxSrEKjvPT/z+snRBk0TqKxJT18Hej6fkX
	kCwrRzzAnn3jNblv/d9WbEevtHyOQs8cQ3lP0aK4muiy7LjyuL5oyi00fKak6uqr
	E3pUOletQZ1lv2ln0AWhwSOnOi0hACekL/TkerM1oazfmF0LRcpy0clmCF9MC2UT
	YFya7Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08m9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:40 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso1056200eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322900; x=1797927700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
        b=jU+jDVMUuTGXkZ8l6ry4xst3DDlr4yM1CCQe+k976hr6huqL8153Ao743cp2GNyGQR
         C4I50NwLpW85Kwd/z+yL50OnNAMVcsr5bX42MUeGo+m6J7M50B63UrxaJ3dfofisDehE
         euFd/LPF5pa9wOK91yWOT04HDVayMDeydUgCkNIRRNRf7ek6pB8gzrknM1aL1H9DhW7C
         sIMic7QYU5nMke+Zl4qTZZzdQB4Sn86doaNeOIQE9p2jjBT8X8gvqKSuqWIb4Jj10IOm
         z6fQxTg56DytxSzso9REN/mryDwzV+aeI7MQ4hkc5lCe9x4Ee2ykIOkjGp0Wsfkz6297
         NgLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322900; x=1797927700;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5J7ITWtFJjRvcHctN5o58byyWKH6FREdZ2h6kLp/Ko=;
        b=ylNbpsHJvDAds9f/smMasy5woreQqbbeDKrkeHCIBbg1mljhEdDyTcsIgaLDMSzlMk
         3Sy/Lx47VSOvE78T/vIXjIpmeC7TvHeGWYToWi8qdEGaaq7n6flUFqEoWbPz7Q2zGOV8
         AvuaR7vw9fIiaWf8bKNCUrYoeGx1AWPFuGaZjENmkXKQSkAO1JII9prWaa8ZydU7lHlt
         vpQitL5BX1IYHZoYhOyLj01FsMqmnZbT6VICUeM0ZI5+xCIIRVgt013NiOeflh/RSf3q
         iDNNrFDjeekKWS1LINcta6469VVFFeKG3CLZYnEhpl424WT76aBEkeY5RQAw5Fn/lPt5
         /UGg==
X-Forwarded-Encrypted: i=1; AL+hErEXvdkDpt1qPGHK88plccFuvGXJ0cyZH5sY0rLXldKRCgM9TONyqN/NwjgN5tZvEyB9bu+nM34=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DoN2ODrdHq0vzzxYb/4r6TvdO4FKz+0sAuN5beVztw6Ffj69M
	cBCUY5kdjqST3T4nZbwPI9w/m8MWpGTRi8cmyJggJVnD6xvon0NF97kpWZ2irLXmKgrBjeSmlXq
	TGibHvxe1cwLfgiVGtJf0+mXaOL5vFNUe8DuW0kd9o6WHF8sgvU1xWKEk7tM=
X-Gm-Gg: AZFdTZceN0dDFaHjvT27h9NCV1/Rty1G1BKJfKbG4UNwucZjs5Gi0oe7eT+sjNLZiRu
	Ch5gIOtL3bwBMIO1JOWao70VJfVpuVLgBBYcXelTezt9FmgKJGi5FXKzv4TlO1qdcHPelXq1tz2
	qpMF3YainqKi59QGUGLtmWaj6LO3NhEvX9S+o9hitFusN++HGV7iDTaRpz+1C81Vn0pfGmQEJqo
	YgjCGcOtLwejkS/I8xhK2zFpGmBOze8TF9S0Em9EXegcsMcpdDbK8tIu+PdLfWdL1AD33rX72qw
	rwHJPBdUgajS5H9E3HLvH7g/lN19gE11QOoJzMX3n/p0OvQ23P25HiZuO3H/xSzfRc9UKEjcbn4
	8nlG3CxtM5a79tHTpYMRWHZ7Q3Eb3c9jk+H0st9cZOF0mbR+dn+dVBckUcBVJPOwCgIXzAnOOLx
	bZ8yiG9QqZK+arxZW74NR+muOBJreltlWuhIJh
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1b78602f10dmr726334c88.13.1797322900008;
        Tue, 15 Dec 2026 00:21:40 -0800 (PST)
X-Received: by 2002:a05:7022:ea48:10b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1b78602f10dmr726312c88.13.1797322899483;
        Tue, 15 Dec 2026 00:21:39 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:39 -0800 (PST)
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
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 4/6] drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
Date: Tue, 15 Dec 2026 16:19:14 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-4-c54133fdf882@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxpGJsY3Jiaq/
 8+OfXxa6FxDS6faYEdWyj08DbuLWT08Vnk+Uf5tIcMtLyuRD8ScKi39ydJhLksUCV2qAHMY8cqe
 alICBMF6BIrJSshPchq0zggrXLUxHBO/yTFVB2q2ioBfVko83w+HQumYHe+j34Hl48zsU/5eYff
 P9+0Mkf8DyQHwqmnOQRSf/FBDHOR8P0L96su3yf1SV8Kkkr9dpBJjArGMpI/md956z25kFyP3Ct
 +SWxqMFe8MQIj4AMcc3p88srf8gjwlvaowEX1IUc7rWIyYijiiMJ239vMNr66pQ1wDhCAAx5cwO
 JMsxvsGRkic3ty34rXKTZDGvbIJPglZ/GsV2GOrPBi9F5bXePkZOK0nmpFlxz7A/mjWq024Pjqj
 BSumYNENPmw2bmEPKTmyEOiRLtRrsD/uWwqiBtBIsfdX+EjKVraHEAczCNlopcLrdT7aVUmobRJ
 SqxxXnfWBg93CAFQPSQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f894 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HyfvAh0NV1jr6mwKxCAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX5hVMaA6T1+E7
 82NYZEJ9cOxge/Ah9aqci49Iybs1DRmJ9pxQMTf7M+kTA/IKwF92HDB2wNL7rRasE6XWLqA6RcH
 91A/t3dsqaxnuU7dDqS01NhCBzpqcFE=
X-Proofpoint-ORIG-GUID: UzldhVVMTl4khpn3YLFnHlgZo6aFGfdp
X-Proofpoint-GUID: UzldhVVMTl4khpn3YLFnHlgZo6aFGfdp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway, and never frees pwrup_reglist_bo. The leaked BOs
keep gpu->vm alive, so its SMMU context bank is never released and the
next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free all the preemption BOs in a6xx_preempt_fini() and call it, plus
the pwrup_reglist_bo release, from a6xx_destroy(). Allocate
pwrup_reglist_bo only once, as a6xx_ucode_load() runs on every
adreno_load_gpu() and would orphan the previous BO after a failed
hw_init. Also shut down the preemption watchdog timer, which would
otherwise fire on the freed a6xx_gpu if a preemption is in flight at
unbind. Do it first in a6xx_destroy(), so that the timer cannot trigger
a recovery that would use the BOs freed right after.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 21 ++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 12 +++++++++++-
 2 files changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 32d09626d379..dfdcf6c99f0b 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1122,15 +1122,18 @@ static int a6xx_ucode_load(struct msm_gpu *gpu)
 		msm_gem_object_set_name(a6xx_gpu->shadow_bo, "shadow");
 	}
 
-	a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
-							 MSM_BO_WC  | MSM_BO_MAP_PRIV,
-							 gpu->vm, &a6xx_gpu->pwrup_reglist_bo,
-							 &a6xx_gpu->pwrup_reglist_iova);
+	if (!a6xx_gpu->pwrup_reglist_bo) {
+		a6xx_gpu->pwrup_reglist_ptr = msm_gem_kernel_new(gpu->dev, PWRUP_REGLIST_SIZE,
+								 MSM_BO_WC  | MSM_BO_MAP_PRIV,
+								 gpu->vm,
+								 &a6xx_gpu->pwrup_reglist_bo,
+								 &a6xx_gpu->pwrup_reglist_iova);
 
-	if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
-		return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
+		if (IS_ERR(a6xx_gpu->pwrup_reglist_ptr))
+			return PTR_ERR(a6xx_gpu->pwrup_reglist_ptr);
 
-	msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+		msm_gem_object_set_name(a6xx_gpu->pwrup_reglist_bo, "pwrup_reglist");
+	}
 
 	return 0;
 }
@@ -2364,6 +2367,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	if (a6xx_gpu->sqe_bo) {
 		msm_gem_unpin_iova(a6xx_gpu->sqe_bo, gpu->vm);
 		drm_gem_object_put(a6xx_gpu->sqe_bo);
@@ -2376,6 +2381,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..35f6204f4761 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,18 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
+	if (a6xx_gpu->preempt_timer.function)
+		timer_shutdown_sync(&a6xx_gpu->preempt_timer);
+
+	for (i = 0; i < gpu->nr_rings; i++) {
 		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
+		a6xx_gpu->preempt_bo[i] = NULL;
+		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
+		a6xx_gpu->preempt_smmu_bo[i] = NULL;
+	}
+
+	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
+	a6xx_gpu->preempt_postamble_bo = NULL;
 }
 
 void a6xx_preempt_init(struct msm_gpu *gpu)

-- 
2.43.0
