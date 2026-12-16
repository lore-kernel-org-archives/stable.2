Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379377;
	b=LkVdjG0vzKsQYRX5FzRn1JAx6Ivg6l4a+L3NmLwtuhKfPajI1Rvlw6/TytQOJyL1Ridf
	 o9/Nghd5G9ZSHC01OF5lP7/jVgA91u5n6ZPO4TRcZXfdAfpvGpcJeMsCVQONqyUZgn1Bx
	 XR8J7holF+Fc8JtuBbD4BEnDHIPStXQttMDJtnpryWRg09XZw8lilVxsKqWfmwxGDstT0
	 cCkCRJYLaIJEC0IKNLFMXncX8PZs1G9+CmuUfklPQQkDEFwnKTL79z4h10sUDoeCh5/EE
	 RQN+vmnwOzymBFHSop9gXwJ2QX99eevKWGz29ix47Z+orp40vcpZwwHXdwDTS6LWfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aSUbcX/pGCgCrRBCmEqq5Avg1Q8SitCTNILY8NusiPk=;
	b=uFmn8vty+WTc68Q14Uw2pjP6ttLeAPfBi1EAx7FCEZA8veBie5Yoqz4WnfEJUqAc2Qu/
	 /7fJyyBrHAPYakwsLwiRlfh35IQOuzBeMPg25sw4VPXqbS2TMuslsEo3+n5qYJUaFhS6G
	 c0RPkcC1o/b2K/X8OUB/QMtDgyuiD6crhCVH0QlopI0U/dppRb7Ng+f9a0ll8sQSZSKZb
	 wAqPd9vif1ICT2BpS/xF7hF3Ge5S1kkrq6UX+0/6flTGBvO44NQnQNucjDb8lpzMOmzIV
	 hT7KLku4imrKeWrNO4Em00xAbZ2HQn6v22OLmvI8tURMi5SPbX5ffPMwJiJDn8Ki3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZynQaFSz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6800606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZynQaFSz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B871F00936;
	Wed, 16 Dec 2026 00:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379377;
	bh=aSUbcX/pGCgCrRBCmEqq5Avg1Q8SitCTNILY8NusiPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZynQaFSz5k/wTb1a3jqi8ajhsYxlnqASlkHf27IQniG06jqZN77CfBQBkLMrePFRT
	 1esvm401EFUw9kCbNWDc69dxe2d4XuPrMknjshO28WgAK5Ay1tE3szuBSO3X8RGs/H
	 Y5zbR9ig+zi4GamUe3WowZrhaL+cqyv1dlzMnUY5jZe1sP9P7aRhVIaE49TjRMe/Hn
	 /ifLrEGsSLNrG1467Ba++DeM8JQUMBmcxTksk3QGiRF5kOKasZibTw4bT9ACCxipxY
	 j/fT027/q+6AJa6+6g7FiK29+rr+W9t2Fa90BAorHKoYb0M7tvcOBuhlfl4lf/Bp90
	 qCXv3uSevp6ZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] drm/msm/a6xx: Fix GMU shutdown idle check
Date: Tue, 15 Dec 2026 19:02:55 -0500
Message-ID: <20261216000233.518810-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121530-gender-switch-b5c4@gregkh>
References: <2026121530-gender-switch-b5c4@gregkh>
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
[ sashal: Added the CXGXCPUBUSYIGNAHB bit definition directly to the register header because the XML source was missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     | 4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index b9c0a757e76f5..7b5e9ef17a4db 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1078,8 +1078,8 @@ static void a6xx_gmu_shutdown(struct a6xx_gmu *gmu)
 
 	ret = gmu_poll_timeout(gmu,
 		REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS, val,
-		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB),
-		100, 10000);
+		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB),
+		100, 100000);
 
 	/*
 	 * Let the user know we failed to slumber but don't worry too
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
index fcd9eb53baf8d..3065607c81c6d 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.xml.h
@@ -416,6 +416,7 @@ static inline uint32_t A6XX_GMU_GPU_NAP_CTRL_SID(uint32_t val)
 
 #define REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS			0x0000930c
 #define A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB	0x00800000
+#define A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB	0x40000000
 
 #define REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS2			0x0000930d
 
-- 
2.53.0

