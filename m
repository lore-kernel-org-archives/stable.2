Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844468;
	b=5NXzfxD13DXxehWfZEWpGeqAZDfWZ41pNqGMtN8afSSClGZLFFa4zM3fVSpEj5Pi6hla
	 cAsJx5DUZQ52zedaznrEIFPYSKpiPK4tMZqbhoueDw7SUZmJDw3vB+HAafXCTmV32GULi
	 lN9ZG7bNsVQmDz37loMm2GYQw2WdZVYUmc/ohvI2rxtiO1WaKZqZUxC3IlV1si24W/hH9
	 9+syZjp5Z65LAD/+yt9UGidC3LqS4c7MlA+htVHCvkZFt6y0KjqCIwX87kmdKyussLLoe
	 k7ijjCjAL8pOkkHpxy5Yks2y9RoFsrYCACWqDbV/tbIulgR3xbkxbJ2RdzoqbepoGvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844468;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
	b=XNZT8xfIDlMHU0TMOiiRFPne8bi5MbFofJV5KKA4/I3yukrerKWLb6rShoA8IS4MeZMW
	 zB4FJB+3PRWa+M6g9/qPQ6RnfHpzksztZOl57lxMB4Vr/NhFK6d5leC66jYh1rkygtgbl
	 tFLkWNV325Ng6qjwh96bnHyvvE6MEk/aJ3x7x9Lw91U8SkwabuG8e84JoHYKJ7LO8xkVh
	 uCuQ9DSimdMCtFeXVkembHLIbmQ5FpjNHJmUv71falwj3TtiC4y3KYjhyJXNs5bj0L2eA
	 SIaVz+Vdt7l+DKE8x3LHJRbuDl60dRo+gIEf9GWLjnDfFQS9I82x13VhwAqBjgyxwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="h/2MTD1H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8UUxmyk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEA6606A33F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEA6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h/2MTD1H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B8UUxmyk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pG0r3785008
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=h/2MTD1HmY+Q0dmY
	rdnSgEU0/1nIVP6WHVS8S54R4QaUFF5/aoYLYsIUAOWqrInQCREZ8jtssoRsdiNb
	UUHc/DX4HBrXzwZNqQKf0zEIyz9ib7VQJJ+BmP12L5HBizxuwSdorVd2QOmGsfEA
	1e9rjd5OHqDBAHTKBcAkevVYI0bD9+8NSoIglKWEE33Ny4mTxhTiCgK787aF5K4T
	SvnC+MjdHki8I7zTdPSj/qElWvG1xbSNpzQUVH+MwCLuLhL8FZKTgLgV7Jt7vrji
	G7EYFMFFDyNf7OdCNq5yOe+kfnJpcS/Of0b72qYfY9Po0kDjRH7PUAN9Dm+mn3XH
	9W2PfA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2aghsu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:14:26 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso3599565b3a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844466; x=1798449266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=B8UUxmykIJEYuZe2vZGHBtmTNu1ukofdYhRNTSWSP0q1XSICafU5uOYouo3kQHrZjZ
         djR1pk7Qqb4eksKeVDC9Oo2rOLJ3rgHG7uGJyZkEChL4dQNUTDdEhji5rGAEYkT0tS2O
         2IgJrX75ma0p1484U+mq6ip8ycMSGDeKyJDbA+L9JlILKRiH+y3ZnuavrbBvEW/C0122
         hPsBYLlTXqe1LI7v39nFgK/5pe+EzVDlilomhES9mKVQOrZBKoaDYuOyiE+opsTJWbzt
         lSHnpqKVQjiMkFgRe2oPB3lw0cH+qCTolRvSRM3ZTmsxmyw/bmySshYK8ehFXbP1ioUk
         FHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844466; x=1798449266;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=0Q7eti2Z7djsmjYuIuNXh69HSNhF0SxAC+AqB7mSasRXbthnD7ULyBBpu7GeSy6iFF
         ZJtfsgIXdVCafLbS6Cz9njpkldY5vi7N9to8fIO9xiHn6MTE7vaQ6LoVHvYddQfRXZnV
         RvJQI4+lJWxrdyaID5sOCU4xghzqsMQQSFGW7Jmp9ghurYD1/spHYzFOjhF4ckcgyD5J
         5r8J2f3qw6Q+MFT24ugyNoUPN+1Rf+YUFE/WrztZC3nsRybOoveUTohEfi3Duz0Ak+A2
         sbVS2tFekJqoLE09oI2VBavrJDuN9xYZ47GzpAPV1uG/p4Wg/LMot9EsZHIzNMPPazP6
         n9YA==
X-Forwarded-Encrypted: i=1; AL+hErF1O/BkxZ7PvHtRG3Cp12pRKeF5z9uCMeHc830LoyIzocWPkhAROUwyGcN1y9+4yY1O/Mmf9Lw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4/10iDbIIccTgcxozZmVbSKI1NhZ7HBh/6r2m54UtL4MVxvSL
	t/NMWAmht3+Hdys/KjT36faCXhEPheZO8Pciah5JDxohFxrSy44d1oh6IBEgw5Awhx1qA3jMX/1
	Tr6sBXj+9eL6msDzVTawlIzGYCXf+pnK63wUyqRFqdNniYU2+tvJ1xtB5g0g=
X-Gm-Gg: AZFdTZfofn/+x3gO7j0A9jCv87LPhNp8C0gQNg10mIYxdQ1oum93s/PdZYtwGLbHikz
	YhwqYrxQdj0ntdbqFa/2mvaBecK6fytKPr6BI4wEgw2CxeceRtGQvsMStVGcaJiNwNqqAKawhal
	RK+0Mhr6eM/h9onCeaPakETmrcGQKtmewysCg5thzYFlbnA7EbnOMWnwRmAG61vfDOckyL+LT2c
	+d08fuAzQeS+e2NRiToq/Vik7fQf5vnnkDkyXD5+nHky/UEqrccSK1d9lEJMPamJpxDP6WrE7Ds
	01V2AvyZJDOc70vEdyEKIwKL+qRmzue76/hrZcyrvWkZ8Cr9JewxcWpetM8T27eqIp/WmRF9Q4X
	lZcIoJ9F90mBjhCTHlTZTymGmy2boCrYWmv/I2j5mnnNVYzIKDx7j+qXaCuK0rk4UR+QXdZxwxk
	Xnc2FhproY355yaRqBMA47YTwXoWnN30+ElCaQ
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8f2460ecf93mr4014915b3a.37.1797844465851;
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
X-Received: by 2002:a05:6a00:4107:b0:8e0:d480:816 with SMTP id d2e1a72fcca58-8f2460ecf93mr4014901b3a.37.1797844465403;
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:14:25 -0800 (PST)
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
Subject: [PATCH v3 3/9] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Mon, 21 Dec 2026 17:11:31 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-3-edc3853202f8@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfXxscWcbtzcCH0
 1+AWIG6AkTNPQQ+nkG+ppcP3L6AZMbbkJUPZm8hCWAfAW+ybJepvQ3Gl0TpoUfTaCAGLOkfTYN4
 PziGTS0dFqCXxIu/UaiadQ2m4XowC7I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX/XrnSVIBBlwK
 4MNXLJLxJ5rkkVLA7sov/MJW8S3+Ank1npKOAt7nM72Ynlq+Y6tTl86sNWrSPcnEyg0GOKuUnxq
 XMQPZlO8+qMzBlKOwbcGNuECme/LHDgdrMNDCOXT4lUURoC4j5L/34gYNV4WMvgMB8I7rFef96r
 4azzowmBOwbK/JQ5qp+nqgjqJTOONA43rLbH5aDfjdogSMBYIqYIGjMcp5KUASGc37CmoWZGSWI
 6CaCfEjd+grT1PP7CxaoPV4yYKmeDDSF9tR8AW2UaI+tD9hiyR8njZM/kBHgOvuqKzbZ3kwbzrW
 HHKfzkCxsJqvfDDatVwHnpjw7o0JOieICyS94gX0fYmrVDkRpn1E5/suCKDNaudg0b+2gLvRPyM
 WhbeTtOu4zeU3U8WkKzeqr4OeykIXpbK1JHqY9x5JC5ixyzhvwYZNKGP0hdt8ODnSxs4bh+w7KR
 3Ey/KEdaO/J6QRq6q5w==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28edf2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: BbMmxxM9WykmDL-PdiUJuVV4-1GOH9GT
X-Proofpoint-ORIG-GUID: BbMmxxM9WykmDL-PdiUJuVV4-1GOH9GT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..f04bb03ed7d6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1001,8 +1001,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0
