Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021827;
	b=HmCANODaeCW5KAg1tx3zzVw+Fk3lJ8hSIezEEASg+yAOmGbhO8CTabnNPWvTEXE8xUKB
	 xOIOyW599Av1vqQiEQ74XxG7e2F8HPA4mfJuuq6b6nnzyrLLLdLr+dHtG9VkIv866SnxD
	 jPxbsCvri45N9696UAZNK6pbX6ka9A/Lp1wNer6oeP4C+993BNsknN666sqhJWZzO+OqA
	 k8PerDy1SnMvzGSnreRZ+hzMz1FCkPvuiEHgsr4wAncN8nikXCwkj0pAg/eDWJWiSY0GT
	 sM8+CW9NZBYNNCR1klhbRQhcHboAvQWkbmXaoaqIVqZQoOv6nvaGTlxpe2tzgP82ITg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
	b=nL7oZcfjorpCZRMh7TPozPIHZBLUaFE+3BhwIW9X0lUtT7dOBR67I1b3SUwX3fFaGiPC
	 1WV4XVL9mgyNIj2UyPVrcxBkAW0UqxDlUmbN9z+hKGWSa10Qw016D9x7OKxJEL1mkT/PH
	 nBejIt5zLKzaHeuOtX/qXfrwQ0WSffUToMj8hVMw73H1iNEsN6k96yRIOQdWKcTpuRDwu
	 QR/Fv7B6RIRfd5KylZK16lvZAEiSrtaGm9Ih3qFEBB57nQNqvdSLTIt+oFWXGQgQq1h37
	 v2Xu5NRwL2nO/EgH80pp+3SDFBFWY2/m993DXVldfUKQen12xynJQdfEN4L0GSoJyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3jsKl1m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac+b3JpA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAF0606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAF0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3jsKl1m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac+b3JpA
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GYDn2653932
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=; b=Q3jsKl1m9EzL9KTU
	cEOP1IZr1dpb1TYj3SmfpkFWpZkYBjpQ8hPb+j7MytWugrcr6bRMBRbV5tmFxDsX
	3i44CZHkPrO9vBfi1cRgrQBl0q2lrjU6nRx36ncQJ5JZCg4YivzAse3UzC6wTeg6
	5kwKaan9H1J8s1Wp1xec+u3MSJ4YthMQpyFklemEsZvdgioUFuqymEFNZjogW2h5
	v/M5+54jq2+jkd9E7Y+Bzi3IvWW7XMiATc+A7D/dazbddEyDj/HZTs/x/fWt1AM2
	qImvXMT62Jj6ZnYOttOP0b6KxK0dony3QHtFENP6AAQ7nFfcq+z0MHGgHf4CK631
	TanNRA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnenbvt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:06 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3b4208826so7172173a91.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021826; x=1796626626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
        b=ac+b3JpAyfspal6GYhTzPiYd9i3UxH5YrNdCxyV7CjY3x2Z4on81Xik62TEQ5gVQYR
         4Kn17mvtQgMpWarYm0uV7jdKda0L6lJpmvO4cX7/NPr3H3YFWfJjijSbxgL/q94k5XzJ
         bYNJbAERjCBfJQItg/n3SDHp4D0enF9Y1bPnWH5R9YOQHg+kfeoffdnKttJO5qH1N9jA
         lFZ0d5NNRYktc/35dBSgRkGzoi76EWmmpNCTmMTlaLtclz+Nnt26GVHzViTHB3PVTLPj
         KvHmuFwKmc0OwiTvrUmI0szRK7hsHEACQ6Mt/KVR199pvGQFsDqJ4SqSj9ym+YTjMO5a
         owEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021826; x=1796626626;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
        b=NJnGdIS4XhQL38qjnne3/RVTz/0uQtbLhwULvGgBmGSuXXyB9aXbNnsw2lBhmybLyH
         g2Swa0pWLE9sVWGJ0U5Gi5NUkQ/lKYpvbq5xd2za0Kecil5VBtkb0BUgdVm/TT2l+Q4O
         ebluuIuJ/dPMgI63cXCKCRe2orOx7fL/hILtL/SuH31vzdYm8IFm5IFBK4Nv6e996V8f
         IQYvFMOtuUJ4tqa5xugsyvvV/Pfhg6fF9WVF7M92kof7jJ2lSC1206QT5wRk/Dv3hNsJ
         1uh4fCFArLfxv+lU8JM10vP9x9+ZiNdNGQg20aAFamWhP4KFc2v+F72VwS5VmKr1OmG9
         8l+g==
X-Forwarded-Encrypted: i=1; AL+hErHQ8ZvlCU6VgFhcFS/wCV8iW3HWnXOoMNfcA6W8MKUqT74MbCNNGf+q61fLgmnXu2LEHBQoK1s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+npP9DQyBmZKzXZya5iE4ebOY+g0HpswraUKwt+1bA+RskjfCa
	HCmKe40/ebrHae7v53BmudCFcSDj+esp1whloOykKxenE79YfgR2/yDLvPw59sLdNFjLjpVY9iR
	ErMYNxO4FkRkVX8zh5BNYY1H0AWkSvxTPyUhT9SRAe/GohGhPrsf6L1ctEPY=
X-Gm-Gg: AZFdTZfqZPMh6F5CK0vpYG7DvKUIeQmBl8rRMFnvFGhutcwGkZ5hdAGYhafOUdvmEQV
	468kIqkF1nhzo2+lDl2wJqO+MYzCKZ9ytz1Ii5Nvf/v21ttF5q59Fph9usMt4yLMUGmp9ljhrTz
	xVWi0OCSKr3VfjS1YY4f+COLmZVuQyqZ1YL0ebSVuqNUaLk87chBmyZyBXPzmafPsWeJxZWYRui
	thE58dt3nQHYiBmUgXXxqGiGjQoslm1kHvOQ2h19RlY+cmdcyZ79PPXF1/qVJ400VmbKXKXL6aa
	kVFlSP5sjXicQulBQF2jP3gk62n/4SLX9TNJ2S1hF9kfyc1rogQJD/C7Sm33WAfJFWx46bWD6ia
	H1ROVD0CTnmWMIQy7lgt9tUB7fcw8BWogT/3Dll12m296MjEfC0UxG8Q0EN+Qe+EAnZp8Do8O2v
	STt8mWpymNanBnIUpYKOdaiurG
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b41c7bc5d5mr22229586a91.4.1796021826058;
        Sun, 29 Nov 2026 22:57:06 -0800 (PST)
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b41c7bc5d5mr22229554a91.4.1796021825441;
        Sun, 29 Nov 2026 22:57:05 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:05 -0800 (PST)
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
Subject: [PATCH 3/9] drm/msm: unpin the fbdev buffer when the fbdev is destroyed
Date: Mon, 30 Nov 2026 14:55:06 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-3-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: sqVe-UnR_NyvReFgg-FgGhO4f95MPW6V
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d1e42 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Wrj8nZ1zA467CsOpTG8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX5j67p872Upzd
 2LskzG+xk0cnbdsjQXj5EDOUeUX0oyvexO9wt3Fx6TIpeJEbIzobQzAyDvzILS2nLX367+jDrhf
 fMR3qLVX9q9nz3Op8RmKZ4+RwRqtJlYloDkmgw8DRyTRmtya30Pu3r/NhAFfUR4YygSaM3MCtAZ
 xNocFE5s2a4qq1etx7kTeb6pJBnWUfeNrxn5PZUYIgB/Gw7VQrPKOnA3AQIz5Jyqp4kWaS1fphN
 YrDvmEa7zm7JIeavM/2NUhWcXo8bPh8b2ZsOBxqL3Ja5CEZvebbrk/aZs3a392WZbLYq6AoBZ3z
 +zDl7xNxgWLI8x0sjHlILZf/WLvSXbIMYEhxM3y8w4ktRZigEr1aD4xvtSMXJ9oMpE8aizZs7aM
 VN6j4Z4USVFMo8WsIuNLzJ7y3yBuieLuTK39O+rIVBPz3VRj8Jv+tN+V0/DUZtbgAawLcrrG1Hl
 eF9eR81pKdcG4XqMUfw==
X-Proofpoint-GUID: sqVe-UnR_NyvReFgg-FgGhO4f95MPW6V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX9inZyEo04pla
 77w1/UWpxnAkARO+KXWWHPyqEMPN1HhGeQRDsQCWqdQyhf3p/t1JAMzMYnjGTmGNC+yJrlAFD5X
 ukUYEyJ5zvoz+FUuaPW2J7qtIUN9sPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

msm_fbdev_driver_fbdev_probe() pins the scanout buffer, but
msm_fbdev_fb_destroy() never unpins it, so every unbind frees a pinned
object:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
   msm_gem_free_object+0x1d0/0x260
   drm_client_buffer_delete+0xdc/0x108
   msm_fbdev_fb_destroy+0x5c/0x80

Drop the pin before deleting the client buffer. For the KMS VM,
msm_gem_unpin_iova() only drops the object pin, so do that directly with
msm_gem_unpin_locked(), as msm_gem_put_vaddr() does for the vmap.

Fixes: 9fe041f6fdfe ("drm/msm: Add msm_gem_get_and_pin_iova()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_fbdev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_fbdev.c b/drivers/gpu/drm/msm/msm_fbdev.c
index f37cc3f97a21..e73792d6d5b1 100644
--- a/drivers/gpu/drm/msm/msm_fbdev.c
+++ b/drivers/gpu/drm/msm/msm_fbdev.c
@@ -48,6 +48,9 @@ static void msm_fbdev_fb_destroy(struct fb_info *info)
 	drm_fb_helper_fini(helper);
 
 	msm_gem_put_vaddr(bo);
+	msm_gem_lock(bo);
+	msm_gem_unpin_locked(bo);
+	msm_gem_unlock(bo);
 
 	drm_client_buffer_delete(helper->buffer);
 	drm_client_release(&helper->client);

-- 
2.43.0
