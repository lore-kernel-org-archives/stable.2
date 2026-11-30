Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021848;
	b=4JUdZ49of4XsDRQJi/utbAU3pOkbZCOiIv5NBZ3I4/2a5pIPe/9Zg2XXjZKnkURhB8GQ
	 i+Hdy3ZYu8l/y1IrG2nt3l/fvgxHw4Ep3psHe7yUKhuGMXIIqSyfNEudW4ApTRfW/yz2Q
	 sMezKbEuUyUQ8UQjb7Si1YD8Im0e1Ma1kvP+IQ4o2LB2oxK4JzN9+ssdY5JP1af2xSPgz
	 k/sQCzfEfRX+IGWfXXz0zlKh7LBlKAOizRvCQdHrHuAXmBfiFOJtz/0SS1nNNUY4D0qPJ
	 +3x0cAABemWogV5zXZeHk1SD4q7tYgQU2u1l/YeNW2K1O8l/8cHpNt40Wv8JeiE88EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=;
	b=i0O73XSL0WkSWQVJvCUXZ2CAzXK6FQc5rPcCST5tbAvlYaCgnnMCswnC7l+5W3SYY1lo
	 +SVs+hzgYy2tyMenQWet3ZT4iphm8pJ/iRZcM7cvNEM9oxXBtP5FmlXN+gayXBtUa+FmP
	 qrQOkl9XC5RXLVqj8pr3CmJHOxRTLj45dGfIAQRBNXjWhS9zIpg/WEDWhb4V9laxHiN0n
	 yQQJSTWAk6Vs7chytDUX0kuDqPgSFpOnJv5a40ZwuUsLYhoMETtSzaAniGDASOX6BooE5
	 cVzNgvKlby5/ogHH9vQXBA1JclNCwB03RqBzK6Z5YBgP4YQu09oIkP0+zGcaya0hRTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Khu8kC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y39XctT3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44604606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44604606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Khu8kC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y39XctT3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GME92653352
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=; b=i4Khu8kCtJnhuKm2
	tNEBvME+oJVI3oL9ckf3jzwHJVibAfL7MJ0dQfL9KXQJ70xQdRAJSF8wcqZhCpg0
	ZIBvGzYjKvqELfT78rwoCyumDikVUzchJJeAgxz4GWkON2pEtV6RkLLUmUbO8cVj
	5/7Tj6lL/ra0t92zh3Q1hCooa40Q+e5a8f2rPvaL/kZNucE83hx4enj3wy78CGBH
	rmshbfeXmqbbW4Uds5nwFw0Y3Vo7apZcPAcB4Ujd9w1JhY+YV6gabkg25/H3itFc
	q6LIsnaE4bNHIB/AtQhJJTzF+Tj+lOSKnGOXPB5oLLgEtz9VIhv+Wz7UCT7+AZ3H
	M/EqKg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenbwy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:27 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso8660963a91.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021847; x=1796626647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=;
        b=Y39XctT3Orjkpo/Fj9ivZO7Q9wbgdfV82tt0JjfXsGM9S5rn3YIJf93b8wr7h7NnlB
         lQbFl60+TRkz0Z99TypJNiLvDUo+DZ/pzFNR1b3ymaafjc7kwrnZUjXdG6VCTrjUkcXI
         WyyspljCOJtebTELKJDNT6lgsCbQU1/87MU7/ZtjP9A18nVNijfRDF9Letr0jRvKmmXX
         OCdjJC9OEj/rCrFhdZfNgVPHS47JeAXAu5NUehprHs8I4d7yOi1Piiv77Opbl2AKKvjc
         T0o3SG72wMmJ/3eCdzBURKMUx9RsNsYCpeHa4Gr8yAGJiCFdznfNmijbAfJMb01Xlys7
         4YjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021847; x=1796626647;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=;
        b=RLpSiR3BmQhodjhVUKjflPyewEBVa8ByOdy3Aa5NbpYhw1SDCHVyEeePQyR5br1GM9
         X+JuUAhwRdC614SaFKKvKYIyYjwpNPd8UR8Fn7/+5xTs9a/PH3RQBorZmp0C3T7aUUv3
         Oem6/QDsV2Sg8oYfM27y9dTgxTI1NcSyQJltkBpcnOrUOos0j5wvaE6nWbLXSxfEsG8j
         CjoYdrQJs7G7mPsewrObA1AeYZCgY10Pnf5lBtzlsu9Yk9X8c2zncjNjYkp2drMtXz8R
         xovJuE/BO+D2x3A2MmlNNyZ405GCeg63Ls7bxX6i23V6M1MlTU9ISlg45q8cbq8JfXB5
         ou6Q==
X-Forwarded-Encrypted: i=1; AL+hErHM/rDkQaeHzOXRROOxZhTDRbAoq41ji5+qgV4KHBnCoS5liTrInNt2Yjk5hq9gO2tbK+nIbRQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z82TBdAitRIPq8qG4NRKoBWJw642/PfHGbJNuTwNjp96LUXaKjr
	jX6+AeAvwIpT6Z+fwy5/GLS2sotjjUZutgcZ9kCu8QgFrB4z38xSm/dBFcZYa1U4khGnKKAxMKV
	tPUAg/7G+5V442iAwSRzG/UNDttq7j/QAzFtjOavZZ4wXFFvw17+1a4VHV1I=
X-Gm-Gg: AZFdTZdXsud7PoRZJzMUXn8/lmIzcoGMbNZS4zTbK77+J7z4Q9O0Z5PHJe3zPihqvS3
	USCEq3NagluSO7PdmxTwyH8VqprhJdoOA6AyQAdI+52XndrOezcWTrTBAGMPbh/6Wtti2PZHnJf
	w3kAHCM912d0v0Ex2f7aD3nzGgWfUfkRD1/asGQvZlqEK20cZ95i3XLXr0KvGAKToFq9nQaMKMf
	Eb86Cr5wtBvMv6u+kX8NyKxS9zGVxbRQxf7sDbpDD/sWRxXDL8+oNkdE634JuFqVF8KmuGxEP6Q
	MKgWj8EASc5F6M2B4oGtEwnYf9mHbMq9NsTcxnE6MwT7W5XCZ1bXpGeqTDm6DCnp7nMW13Yqrz3
	YAx09Bm/zyb3dKwuBGjF/gAKU/sj2TZEVdQZIcnllmKofOlFwLQDx0AaX4BpN6HSXnJGiV/kGWy
	TlUy9jMMIiLmMIadfSrBQ0IjLS
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr31943997a91.15.1796021846796;
        Sun, 29 Nov 2026 22:57:26 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id 98e67ed59e1d1-3b41c8dd1a2mr31943976a91.15.1796021846323;
        Sun, 29 Nov 2026 22:57:26 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:26 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 6/9] drm/msm/a6xx: free the preemption and pwrup_reglist buffers on destroy
Date: Mon, 30 Nov 2026 14:55:09 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-6-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: S-7q1PcPulyJLdWCFImbi3VciZHYGXPH
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d1e57 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=A4DmiWHL-z87m8xw7acA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX7DtZe0yiqyhA
 BjXKt/BsTMoaMK/7240jg4k1i9Jc8QKyp4yTEx77+NIOY14701gIZG+KHZu/hItZ9D2wB4N6dZR
 GWJ8JtUA1cX+2uDTd/P7MkjL+48f6a17OvOD/8sgEVVWjaxZOdVlH0UiMZh5sd2iP4S9pGKFqQX
 LKe1hEWBOaKg2RAm/8kJi51r7q0bnPY1Lm3j8IC9N1mlCjAPZg8C1sGaSpO85qkqG7u9bXe1xnK
 Ne5djk2qwXwf+CNaUk5BQORutWiBg3l28BpjuFNrIX7/Ti0TZh163Ipeoo67o8CkhGJffuB1xw+
 u0TNH0xOuudRS0xMbd8wcT3U4K4zHiqRZeFx+JGoUkQgjkcfcLw7SbTLwFPqOOezmCKg8374/2g
 DwdQxhLMSqr3QwRdel8KbzaOg5w3DyFh/uw1dfVUspklM2u6h/iowiFbQnw0FEO3EtnCtBDIyyT
 lv40MffqSn/rfJtOrcQ==
X-Proofpoint-GUID: S-7q1PcPulyJLdWCFImbi3VciZHYGXPH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXwKGr4Odqip3m
 f9Q6oJ1Hu3wU/7erciZxk6ynPhI9ckk29bFywM5Au1esIVC1nFHYNQla61TpxJZNiXpJ4H0waVX
 fB0yPbxU2ACDxOWCeaNyawP3ZPBSts8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

a6xx_destroy() never calls a6xx_preempt_fini(), which itself only frees
preempt_bo[], and it never frees pwrup_reglist_bo either. Each leaked BO
stays mapped in gpu->vm and holds references to it, so the GPU VM, its
IOMMU domain and the SMMU context bank 0 reserved for the GPU are never
released, and the next bind of the GPU fails:

  msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -28

On x1e80100 the final drm_gpuvm_put() in msm_gpu_cleanup() still sees
21 references: the VM's own one plus two for each of the 10 leaked BOs.

Free all the preemption buffers in a6xx_preempt_fini(), clearing the
pointers since the a6xx_preempt_init() error path calls it as well, and
call it from a6xx_destroy() together with freeing pwrup_reglist_bo.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 4 ++++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 9 ++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index da1202474dee..c07fc8822ff1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2327,6 +2327,10 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+
+	a6xx_preempt_fini(gpu);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	a6xx_gmu_remove(a6xx_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..821c04bfed00 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -354,8 +354,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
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
