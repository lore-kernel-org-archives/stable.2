Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844492;
	b=FSun1NCAjkXlN/3v2Ebxu6QllB7T/MdFQq4XaZtdB1SDvb9tL49r1MT2lKE/RlRrJVfm
	 0eRCycdPLGu79XbiTJiT6gBOR+r4qztIE6sx1tAsyGDzXupsBEmZ054PVXLwGHR8D2g+x
	 nuEKXJcT3G/zKVE2HPbgqVlmqNc0jo1eS+m63QFdBrXJ8UI6lcwV6j7qraL+sFu+Q3UVr
	 7T2qgi+wqrb2vAqh9SxoOorPuBCrZg8snyq165vpZxb9JbUXQp/cnTXMOasNcXiMHUVi5
	 4+7QQ1c1P+HjZTGqpI0kdJDIcHTvNqkRbL/tsn4xqkVcJw6MdObsD3KHcNhuCXsv5pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844492;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
	b=lyX14fYpksFeKrk7/sg1cu0jwVl6AJaSmWYNNIgll2X1hfuUXQojhBWhzDnIe0K8bFOh
	 VJfVbeWfYrdFL/vU7B2EIdyjIcynWunYVQSRBEvGoJkLogfE0TW/wSXgo98P6y8AQKPkH
	 s79oBbH3U1WmtWBONQ2s+tacbmS5ucEigUrmOaLaHnJnI8Md/CBT/ueAOvyXcDrSBvZj4
	 kfbo1WJ3k41dd3CN2UwBjJnKd/eEiCwMsFIHIKejlXOUMM3bfFwMX8PQMF57OmAibTNiY
	 VuT/AYEcdbkBmnNb+jxbfzw6bPLaosj+SyQk8mcdScqsO+7bbwqrvxtQ0vlE99Y16qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlWsPsv8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1YNYffG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B53A606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B53A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlWsPsv8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1YNYffG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pX2Z4038527
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=; b=FlWsPsv8u4jXmutK
	GaDLSeMzuKANxonK51B7Rhgxb+IBZj2AQxasHpVJ5MMXaBoqAWphODpZDNq/KSqi
	B6nRscnm5k7CPDM6xAvhSRr8bb1wXlDeERL68vMAkqhGlczVXaz2MRTco7fRH6xU
	n5NFVZOjW8Z2jGRD2Zg/aH4f9XK6dYCC7ylH9JhteTZ9azNmoNWKQSqOk+QTOzqH
	hl83SdOc156lSlcdWciZ9GWYWn34PGc7LI6C5kKJsPfQyz44WiirVHvXdR2ceDlf
	l9v9Ij2uUVBs4THZVJK18iOKhiva3WZRM1z7IH6GNRo3LwWUT9rxc1wFeIiKOPT9
	uVsIow==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5cye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:51 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso1481805b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844491; x=1798449291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
        b=M1YNYffGlkcjLJwDYEoJDJ48f/x+MUPTS4kV2WPzGFgVAhhYsWaMBK1XcPGsnHXYo0
         0BgpOoDn0UJoC8mQM7HTbB+q1ZQSpLyZc35NnzTv/oga/9aN3i/smP0A90E/ztGlb/1Z
         lgdd9tFeoMPGOHsUCMyPg46mCnheBQyJtfVXoVbu7NFBaxWfx/9yxwjm0leG/TVpHmxT
         UcBKg3DVyPKWwL0PyTxNKeIlo2iu4BX1uGnlmf+zxFHe01nt0L0y6JUV3N1c3sLdWOKN
         w+AlBFgFC/Lutsoleuqn/TL69bMSX3pph3251i2l9Khlsb5YMomJZBl2EaHnzrwXrM66
         G1pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844491; x=1798449291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
        b=Y1ihRgbVK5WtVD3hxHyMrmMRZctLZx1WfV8/1M5tXieioCHc4eR/KcNnlnbcBK3v1m
         vw2DIQs2DvG0D1NNJkaP9R+4lTrjVSbqVTo3hkxhary3GcDvk4/Bp7iNDgI1KPbBa8nw
         +tPUbozE55ebp40Gk/N8NWBKAVIyMilzHxlrD5fU6PhPimYpkD/3/ZFGdk6To6cMDGTL
         nlpyJXdXzRl+JZpefxFchN410CbXXAlEufM8RnpXqPUUqLdRRj/50IcIceRCnI/gcDFd
         11cvrOciJloxDJEZjbyFMMxeCPl0IFIB2bhPDLZPvD8TSWCVrI4I17fv804Zj/NZRfEx
         mVTg==
X-Forwarded-Encrypted: i=1; AL+hErEPBZgIWmdEybkjfiBQXdrWxPHpxksuH40fGLR+h93Fvb0dArX0GLZKPvltu5Ed2vSCOGInlbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHaKulmuTgaoJQd9Bnv0oDgFOB25toDIJ0JGdbJj1k7MRlafnW
	N0H3jz1t8qfedYlltpMYnZC18LTbAPGMXyS9uY9m75nJ4elJ2dAUphy8NLb/3uBtOaLiiJvuJv1
	gaib6Vik8KcE83XpKazUf3DmB7ry/BtuScjYEGgM3irD5bHYiuup8D97+KT8=
X-Gm-Gg: AZFdTZc1a2sLLcNpipLOkRNpxFh8WAwK/irB97hLM8g7vMYt8WwcNeEtBCg/x12dL7n
	RJidW+whgjb/jYMaxKDlnuxbwWD2wkj7Ukcs9gz27+gBvtPIl+x/oXXG/o+Jt48hL0jWfajguhF
	8jO2kEJiOgW/CRHE5i5r9l+IJXlt7QqSzKvqLUB9/n1U14duMlukfkztS/El9/SE+Oir/UsMjly
	xkWkGpbuEUObUCponOSY7cwlUydk/zVtv3V1tgBN7SeSNQx5upk6SzBsH44PPBFQ5syv755mbyS
	u5OwbCW8wYtF5fgrk7LNNjy1EEI7r+ZpgEcmhoee0fomqLW93D8RbDmUpenFVMNANTtmc4tWKio
	6eN/iK1IsrNyFTryY4pi0qAlNWu4iMj3kJLOOMqkfJm7IYb9fiY0A69zJHOB4Jy276algXfDMki
	LfbdROE6SIfpB0OQxOoxO7nQ1yllF+bBU2CGOd
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f245ed11c0mr3398408b3a.1.1797844490583;
        Mon, 21 Dec 2026 01:14:50 -0800 (PST)
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id d2e1a72fcca58-8f245ed11c0mr3398385b3a.1.1797844490094;
        Mon, 21 Dec 2026 01:14:50 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:49 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
        antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 7/9] drm/msm/a6xx: free the preemption buffers on destroy
Date: Mon, 21 Dec 2026 17:11:35 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-7-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXy7CLp3x1vnrv
 HljRsOKVKVb3zb7QE7f7O5tDeIR8HW3zdUlfQ5LdzfRYosrzL4A4/Yj7BNO4H20VoIHXg75B4qd
 up79M3R6IY0AS7WhwVD5nOYqiubuK8U=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28ee0b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PaBSGzieb3p4zXbFfIEA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 33uU97kx66d60bILpLPzvkcCNOx-gL0G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXzrzJDbA1cx12
 9vC4WwF2HShbOeXFw0O5Xo/N3UrOO3JHRxPKDuFxJs4lejfcezb3PH4eLcqOxd1Y1eE9Ne0gs5V
 5HjdubHscBR5zD1ntB42XKGTRHDxZgMA81nfqJt3U17EiVyNJjHWpIaZDxmAK8qDfpSZkAyLvZO
 +BuuhPil7tt6XXCEHl5lz+XAuk0k7FVJHaNFmMQpHQup7AeRSPnxUCfhTfLkhRh6FzYXnuMhYGO
 p0hxwrz7UBCtcc238wW2m33H7sAdRypT6DcFrkQxV6sjD/JT8mCsvHqRz9SrnyqAYwNLva1D0YR
 +w94cThYTTzKsLsvDGURzjUB4ML27doXbthi78dU5UA1kUfOM5kjtoI9o5fbRJNiSk4gB45BqUR
 4n/Fyt0gBPbNHDo0FH6v3tRAznovQQXG2B6QzloJizdHhZV9f0TK4vIYmypztY30WeFlSoVZjpt
 OSmLkE93Gas6AriY7Qw==
X-Proofpoint-GUID: 33uU97kx66d60bILpLPzvkcCNOx-gL0G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway. The leaked BOs keep gpu->vm alive, so its SMMU
context bank is never released and the next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free preempt_smmu_bo[] and preempt_postamble_bo in a6xx_preempt_fini()
as well, and call it from a6xx_destroy() next to the other BOs. Clear
the pointers so that the call from the a6xx_preempt_init() failure path
followed by the one from destroy does not put the BOs twice.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 2 ++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 9 ++++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6dc8a36d7048..386913a6cbab 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2396,6 +2396,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	a6xx_ucode_unload(gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..180a1bef4258 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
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
