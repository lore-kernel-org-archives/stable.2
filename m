Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322890;
	b=uIdHqkGQZSR7uweiK3GMky05D5MRLrmOwawNUlP2O3PxLKPHXgLFbO7zeh9jZ5nkPuyT
	 4f7mj8DEm8WCK5+gFqUrpeJfZZfFMqX1e06HWco4owI5zP9TAQ+z1RIrBiWyNrkZkJWVz
	 qYhkqSrVmrB2wiybuHvq97rg1xpWnG2RodKTTuezVhIo/py8EbRLl6LvIm6EdnOeb2Z8g
	 6NPP2UWhxbnK1WMU1nxaX8HATbjtoVEn/PbdfIfSo1vImXFR9Fr9+hZcSEUAZu5uQsEuT
	 Igxqox/ugdqfE4blswNnhXr3hUb5PtFlpc7kZW9ja2+jqlmX8Aye/RoFT3Z9qlDZUCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
	b=ugAlcEWdppk5eJJDggtKffaKKLgWqFgQUObqh+9GBgHhY0Dy8MAoTxgOQRnbGfMyDpOL
	 Cd2c0g6nlyAFeXJf5IxgNBZNVtzWEvnYhC8edno8M9wW8Vv+S50/vptsGhqcE7Qihjouc
	 hLKovkqbWqOhGCzfSm37tdmBVFgNBxPi6p6FzbpnOn1kHqMN89Tq3jkwbpR5U7I89sgW9
	 mMge5UqGdzGSd/pXWCCbRigN1uH9NUwpNqYgXfjpp6kvqD7zHBml4kT/HSAT/cvZrNBcH
	 sgl0Z5N+KEdOCZoc78YUb8ky8EdNxvujITBstkjbl/aJ5RGTACEQFeWLsAThNpXtWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNjVIkkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By9wjK6o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB25606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNjVIkkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By9wjK6o
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3G8914125751
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=ZNjVIkkT4E22Ly1+
	NcoofW6w0aEF6SvyLKA5YCwOlXa8BkLKTqJXZFcwGf68tCxXRkVoYnTz5fmQv2+x
	tABSGMvLrmlxCAnqUNMxmrpVm+j/QpdnOR36KMkPsTTN8N93L+ycfsE/nvD3mIMV
	Ym+ZNa7dnG7ov04oLhEPCoeLoj7z6IFtMiY504oBdSn8bJ8PpCeaHeES28Rprp09
	Rx2k9IemkLqAb8L76UTaAJdKnPdz/IdUZymbwDhp0BXPtMvub0hixfGT/z+wuidE
	9BMh6fVizAPwNk7JYaKZI5eLKYdM+A8QXNfyiyI5q9yXFhV0hOlGs+sqrast/6F2
	kqW6UQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1kq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:21:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso1311104eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322888; x=1797927688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=By9wjK6opzA869prOalEhblrOXA+eY7UD+nBtpjk9pH5R9ItX0KPmNwxrjJVEplfpM
         5rgZ0r98gU4S4yeRwYuHSTLSY71A4sGXvUEmNVou9/obmFWdOWVbv2GtPK3cAJoZq/CU
         8sm6/793t6WlBtA0/sZpud2GWIWyMndgJo8b57/P7mfWx6UaHo1R7R9xSVONH2HpzrYp
         Y29rQcnVbEH9N7A139xzHHIMOcLDoGEwXgIl0oNyqmelyHOGJmLsL8d+u+Uo3Nbxqawh
         fviGm3QyzdYU8ubDvn/imd/HE7qQOmZZvpe+ayl7DUpnbUIZHwQvjRnj2VFBYeelb/OP
         /Q8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322888; x=1797927688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=E52eASIcPH0wgEACGo3ZUC/0mYokoK0Zwit8qC/jrcR/mQ5vgfZ42ZTBopAvkbMzIA
         iJ4c/7MMmhbbyt2feOyDpWZm89iG2fRs5UQRdRE1zwRQeCV9n4bSJ8c6I1i/8hAcuV1O
         fkW73yM0urfLJGJyatvyrkOoKdpDOr+fBXCwISGZ3FYqGGjBInvpYwSQ4UxFByG4aelb
         81hQ2RunM+WsxkzzN3eACXHwWAQN+/Blk4mpoGMMGR29LFGo/YFQzlzBViwMvmesHYnQ
         rWSaUE13Hib3XCK+dn1AKsIxKdXGYVPqIV6yz+W6YkDezWFA58qEPHxzkLYyyBxuri+E
         pLOg==
X-Forwarded-Encrypted: i=1; AL+hErG5Q4UrHKm6deC0H9PGDVfDnbBz6KL3ZW8QgDmHVqULnZmtZTGpTRhq+TafZUunKxehxAZfMR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2c4pgFwXF+ceTQWbxwjggzMHlCKrJP9cAVavZZPMD+HF50VLf
	iryUCyBVx+YM0bUzCZEZp9xvjDkfFUCS3Ex2e4YSzcpM/Fle+lbjclbEA8AMYgj8Z6uZIc8mQY2
	qPleVxAB0HMC3Lau4DfWbsMEKPoej8/ouOahGf67L2djeMangZDVAOpOv6S8=
X-Gm-Gg: AZFdTZfBHeqIN3e4wzcKE+yZOkKv5Pizd+VKLLCHP7EgUnJWIHp91DZ4kSbBDVSN8OK
	4WXhv29Ahrg5H0SATG05yZMk2Gah+1AhB6qT7w7nG3qI7h/7fj/fQioVBTf8ywJEy+guTMpa44T
	fmYw53hkvLnN2aUwTW9zp6TA8UD8d0+YZklKQz2N0rSvpO8Rn17lQQsyZnlGZRNdk7d+jfT2ksZ
	CK2JtZILfRFcObdrrveiIOhz8I06S6jyCjKpI4IXCeWQsO4BiZxtoVRsrbLjclWB6YPJlVYiDc4
	qL2vZbPgSYTia+tR4iSnrKLlUqCATJMyaH1a0RMCXZUHZXINdrOwscMPbyeDPdqWhTRROK/v7OF
	PpkABBLcOd4QdP9h/gzxhDg5GpYMToGDLQUHJ0uH9WMgDXuQUvnoOG63c3OAFNnpzk2pKNz83oS
	m9zmZNPzwQdNxwJNQZjxp8YMYLAeExCWjzjkzp
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a40ac19c0mr1979527eec.18.1797322888063;
        Tue, 15 Dec 2026 00:21:28 -0800 (PST)
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a40ac19c0mr1979482eec.18.1797322887472;
        Tue, 15 Dec 2026 00:21:27 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:27 -0800 (PST)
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
Subject: [PATCH v2 2/6] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Tue, 15 Dec 2026 16:19:12 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-2-c54133fdf882@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b20f888 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: hHAa7KVqopWfWJ5j6_FmuT4KYgVlNciN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4z4Fookh/yGE
 MrWlFE8+oz7v1dkoMAT0KQW7TlLA1xuGkaNR+zkfvN9iub3DmS5eTMYJdaXovDAp6EEpxPlK9O+
 dzPn6NY1eKB1YiLDL0E48rn53VO1lhoBXrYrCJ+etFAQzGiCY6M3GuI38ymqFbu4WtlQCkR+AHr
 nVY3BtTokgn4Ln7CyXaKxybntVoCnhFe9lmmY24oO4Zei9AmGgB2PXYAl8p1f5v07t9PQ5kMdYd
 DBOtJwRRfME8XwQrehP3omA6+cA3mpaiN7HrMuICLhKJ6S1PUX5FaqR75vAAiJUvbnelqYqhjMJ
 7Oo8PN9TUkwsgGdmBwe0RfcEOKLRaUkE9COHaWh6FXXZuOxfc939lYPY0bERf5gMQ9RaP0XkOdx
 iJB6Go/cvwCEz/aa0W6713bocER/szcgpHPgXp2F7YnnR42BYiaCey4i0KjzY5c4vaDKMN0Z+KG
 /hP8EJmbm9Lg5Da+o1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX0eeGWnfQ/PBu
 YrnED/0O20ryjQrBEIa6Cot1WW/r9a0x3Ks/ubrCjLCZ5opIk5pKD6m1Sjbk0vswOJOb7GuhzB4
 pCuUW9ySAh9sD/JvHvcOb1oDDINXVGA=
X-Proofpoint-ORIG-GUID: hHAa7KVqopWfWJ5j6_FmuT4KYgVlNciN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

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
