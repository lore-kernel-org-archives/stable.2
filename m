Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379565;
	b=vVK+3Po1WxWL+KDU4AinKPQc3Nj/L+mptOzI5KIVlLmODmqXddbrGiZI0ln2Q3Trvvoz
	 klTa8E91rId2bpA5MdsjevZm3IG3sduM9Nau99wjoOGU2MIF10glL69fjjEd26ILtp+5t
	 KCp9IrVso69tfT14sDmWVZfH4KHcyNbCuYVUe8GFNwLNhLShSdejsEjQCyIbfxdl71hXw
	 2TI5xSwfdNUPdwGsw9zY68/jq5QrglHJZu6BFT6EeCOJV8xl102IJkSGBLEgqvm9rnhnl
	 yREXBHMbZr0D4KHnvPf4JzNzyD9GxeutV38ZkK/0XvAhJIztG6rL+Y6D7G6kaQE6imw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VRbPjF3AV6ADlggTxHcSxYdZ/C5ymE6666i+BQH1oV0=;
	b=Npt9F76F9cvq/quLLLV91irzHSRmDT++P8X6HBRiIZxd0euTYpPhhY5a3qOC4aQ2zveD
	 o3gsZTPS1Jlw/4VwqhtVaPaouGQk6d9JpFphbR7w3c2sXqO7uyYPDC8CN7sew7jAp75dW
	 2MB5ub+HAi8xA7A0V4cgiq+bmpbbI/ilylylHTSmsX34pmfzMtiFMO5n5rn/o1/DVYWXC
	 Vfw5rAo3kSm/KOyo+eGTPDQ9Ppm4rNEwr2aoGXOs0LlgphrFO04pKmV3NSysD1k4q9saI
	 4jDfRzBY0XNh2Upo30q5S+aifqT7IyLgzLcsgq5kvuBN1/r0Ibz5F64Y5kDdJAe5jgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/mUVQTX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251CF606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/mUVQTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8861F00936;
	Wed, 16 Dec 2026 00:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379565;
	bh=VRbPjF3AV6ADlggTxHcSxYdZ/C5ymE6666i+BQH1oV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I/mUVQTXJtX9sfqNESMTsjyQsyPCltCPqtHAsLdXcGuke0v1qd0A/0R+HCjhAbABU
	 jrWT4mnK7DcQhEvLQB1W2gDCz4hpcgbUxHGlGUSEymC9fZVT9y999NsV1Dj+s3TxhL
	 GlzAVVP9kgYAgzwbZQ9ogah7q0JK2qs7ZiuVQn8TGQO8BDQsFYjhkhUa+g2Sjq05jE
	 rtN1pX/cLso+gryGAhhV9bIp7Vq6sxd8gTPRZ3PxA7s8iXbuo5eWi+V9YLjwtNtbcw
	 FYBdayU7zb+7R0db9p0sAu+izxAzML+1u/JU0lIga9MkbVMD204dInGyV0+wBD1K5y
	 DBmE9LdfObRbQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] drm/msm/a6xx: Fix GMU shutdown idle check
Date: Tue, 15 Dec 2026 19:06:03 -0500
Message-ID: <20261216000532.617668-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121530-mammary-appraisal-e4fe@gregkh>
References: <2026121530-mammary-appraisal-e4fe@gregkh>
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

[ Upstream commit 575c09d24b6b3759c4a15e6130788ac3dd7ca509 ]

GPUBUSYIGNAHB only indicates GPU hardware busy status and does not cover
the whole GPU subsystem. Use CXGXCPUBUSYIGNAHB instead so GMU shutdown
waits until CX/GX/CPU busy activity is cleared.

Also, increase the timeout to 100ms to match the downstream driver.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762793/
Message-ID: <20261024-assorted-fixes-oct-v1-2-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
[ sashal: Defined CXGXCPUBUSYIGNAHB as a bitmask in the generated C header instead of an XML bitfield. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     | 4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 2b9171e8e2934..965d4fd49d1cd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1096,8 +1096,8 @@ static void a6xx_gmu_shutdown(struct a6xx_gmu *gmu)
 
 	ret = gmu_poll_timeout(gmu,
 		REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS, val,
-		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB),
-		100, 10000);
+		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB),
+		100, 100000);
 
 	/*
 	 * Let the user know we failed to slumber but don't worry too
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
index 4a3230978c0ea..437898fdc254f 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
@@ -416,6 +416,7 @@ static inline uint32_t A6XX_GMU_GPU_NAP_CTRL_SID(uint32_t val)
 
 #define REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS			0x0000930c
 #define A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB	0x00800000
+#define A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB	0x40000000
 
 #define REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS2			0x0000930d
 
-- 
2.53.0

