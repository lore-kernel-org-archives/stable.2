Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021841;
	b=pqlxwP2KzIX48xyAUvRJ0Z2QcpzmowI9FwgYIAXMLnB0BfpI2BWNcIEqCsR3P0PKge+R
	 Zf5MPxcBooPDvRYVc5zY+83FgKPpxH/gZhWaRWczFn/+xU72rY7virpZh+jDeGInGIcL2
	 FosYqgCIa6JaKOF6Y0dcW//1oRvb3xX0WAOe49+fR0goL0V/kQxTz02VHJz02CWHQ2dEq
	 +iE4et8WIENOGwRcqX8UjEqoEjM5clLqnb/wIM0DA8Y3nvv/M7yeyPvP1TKfxUp2v85Mu
	 vDzjonDPTa0VYi7WHvUQ97I5b50rPPOARBm46Z3wC55Scp4bxVef81/vMnNXYdz1cBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
	b=qZaNTeOChQLYVcCn2ZvkozfNkr2GnV5qiUEl8qv+Lz6Hi87kxs2VgITyh8MoZfX7/xHV
	 GFegrNacdiCmtmiIwdQeUMHXcq2EF7DM5joRxDPpU8qSwyOBYx9VGhwymmrfb/4NBAJZP
	 w/de7/wuN5LRQY9WhVaeNofUIlF3+1LUkgMbKR+YAHSCF9gGDOAR54MEIrzAQdehDnKGq
	 vcZ+Ni5sWDWHusoM50udd7/6luBhRszw1wg+PUwLXDXMpQxwhbOc5tZ4kjJSN7wpNkhV0
	 j30zt9YDvoruem6TS+995sa+htaVnB7NHigWYikBjwLBffI0XEDN4QA6VT1fdATg/kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FZ/ry2Cb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiAqSlbe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22817606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22817606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZ/ry2Cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiAqSlbe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Ghx1787188
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=; b=FZ/ry2CbHrXgFexG
	kVu2Z7iBEShxTdKa2aAakTQdz2EoBjmUO2YALjq6KSpRMfG2ALYrjPQDBE0QhrQe
	hxGz28q6U9dCJcoea9M7z6Y0d93Pj6LqqoIyMiiYeLnnYT0DsEzvDrMF/MKkBg0w
	pd751lwqQk3jqP9Vwztuc7WeecNRyLefvAk8TJOhXvDDBpKLLUT+sf0Zu55v7EsJ
	hSqDXORESsByuI+EEZ/DQ5zM/4WgGVgQr+Hb56BBbo9lF6lXPimG/rQrL/INj3cO
	TFVOCBcuFiVwH4us/9uX7YH6/+18ukeRPcOiU437igQN2HgCke1Vq+38bbooYBlH
	hWiD2A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cvsp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:57:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso7621877a91.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021840; x=1796626640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
        b=EiAqSlbeuHgXPp3tBsYejRhhJK+fH/b2hJ5aRP9Tx1H31TLLIKxEJgn2HuVH/LcEBU
         q5VY/Qu5FZE18/cByELI4c8GjrD8cSeeZin25373dpaBZezMXCHBAWR9jaZlfvOZWGSO
         WRQShKVPO9huQqsXpJ9ObjA0N3RhdEQcf0NqKFpR4FMWgTE3u7EfZ9f7UPch7M94UMYw
         ZklR2Blm9ecWIxr/U4k7d7X4eLySvx6Q+3n/RBgzCsxxxdKZ4Ggst4yo0fQWhceWBhUH
         A5+K5rt6stEFfKUkaFXR9ahH+UA1C+Dl7nt0wv9WHRnG+T6B4SGDcVlRG/5f/N9e8Nq2
         KwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021840; x=1796626640;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=57yVAiffvp3dtdkewICPOdCaVOs4HS+b2c57GAXOKtQ=;
        b=sb3+F5Wy06JVwGuau4/UzspoIc6gDWSjyZUGI3WjQH4cAbqh9oZQRIMQj7c6siHrlE
         kug0tkFKCE0NRWW8ofKLOhNAfsgmAs5MXpIsGfh5CZWgMflN34yZzGJQHOfIhrLAxtOc
         b7LJdR2UuPlD8ExCD6YO60xXyVLnPb4RUrlMk2iJnoExm+FjtZ//CQgn5B78Mtnqmkyj
         TtRYO8nTWOIdwnTyC7JIxSCxgsHJmzJzxmZNBXm3M5IWtOoSazpOhN61xBpPBfzLHnIb
         LFDgSULaJMekqdlBJUS2mvjdXRzZ/dfhVELLHerIF/qUKpjW9X8QVdZQG12ox6x73wPC
         ru4w==
X-Forwarded-Encrypted: i=1; AL+hErEf2sKt93gIcWNGj092vhoFPvlj3qdXhWiqdbJnKIpCC/HFQDri+u5/F3EyfQu0kyNdA2Fw0Fw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PwVdfmDZPq+upXxlhzC3WRZ5O8tUb/mtIIEYmf8iwPXMZPIRT
	flTN3aTbu1EZYdhhAczq0Uz/UcjYiUtwbxahaSMnFx+r+WfxbNcyGgmVDCd6a4J9naYj5alv0i4
	Ny8+eM2yUY++03J6MGRTz13pS16U3zxrusfE/cOve1bbILY345UmgRM5nsIw=
X-Gm-Gg: AZFdTZerGVBVUPxM4XEvG439rJK4gmnUVxlMbK1m9hhLFmE+ikS9JPyLP27bWC37O5a
	bhyvO3+nU6HvfV80ww0SqMrfkdNzTPwSSMm0ita1Pwf2Z/RPFwZiA9jRyl2GNqkXwyB14v/ItMk
	qxKGkyWIBkKfEv+mdLhGCwpvGlbbsLuF2vNAQpkdLfkJ6F8LiasPqqPWkKyg5DWAv+CLN50xbGz
	sT0T0AE1+lyucQVDj9633Pp7rrAPx2kiLtBV5tM/2977W3kTECvLdfUkFDJ94VA/dQTAmjYNTxJ
	KQDRqjfFV/y/44X3fHZwmq+ey0DApF1frR2LBO2rUSxV5Jb9bOmqRkrzB4dE7nZpeCcz46jknmk
	UtHwtF/lO7YscWJ1apN+2kQLug/TvpqIsN5okAhveqPRUxMHi0l0a2Cish5ViVzUutW4VPHWCyz
	CapGNP9ULdQVIbJW7NMLUYlP0w
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283866a91.28.1796021839838;
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
X-Received: by 2002:a17:90b:2e8c:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b41c9e45c3mr33283848a91.28.1796021839355;
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:19 -0800 (PST)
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
Subject: [PATCH 5/9] drm/msm/a6xx: drop the shadow BO vmap on destroy
Date: Mon, 30 Nov 2026 14:55:08 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-5-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 9zHtEwiw4HlrdIB8ghh9tghdfsU6H_-d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX2dN4AZ56N80t
 7/3QBQYUOzfmzG4qIuT9PMz3yrsuWwardpXRDA2iuV14z7sPK0TJ6r697+4tK+j/3D9OlAcT653
 /He0ntxiwExHRtqTUolyEIwKcTcPu+k=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d1e50 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hFL02E7ToaoBrDivq9gA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX13SVhjimKr0R
 lBo8w1kzk+5YdKYNiAvs62/auPIAkfI1hCMx8XnL9pJ881WdjHooKf/YSk2GvPnmCTe5JiFkw1i
 tfSpk4+tBvGpflzSwQxF1DTBaW5Jrj54qNm2Ob5iSD6Ao51/R1qrGWPja2OA2urB1qEAaVYh223
 0LFyfj0/vMDy858+A/yhdoX85AiBYKOJstfbv5x27/DfLEK5CCHLhSZlfkSG7IPpEYl7N8Q7u33
 BOQ8D75jpMsTvYcqTwUsKzgn0gEyxzKKcRUTnauW+mkdlZBO376KLCSeRUHHDZFBaepNb497+Xo
 Zmesaw102E/qtFLVkh1aFIPODuLTCT9BznHSdF7GpITbMPBula+GWmcjvxte6N66YM5249Y7nak
 omvHBDTgCW2RIrI8wAoTaKHxsQdQQujlMnBkgYxaXkPtWFxjXXuzJ402/nodI0SS6AW5AYS0hRA
 feMiZApJ4OWnbGE/sEw==
X-Proofpoint-GUID: 9zHtEwiw4HlrdIB8ghh9tghdfsU6H_-d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027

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
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 57fede45e044..da1202474dee 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2325,10 +2325,7 @@ static void a6xx_destroy(struct msm_gpu *gpu)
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
