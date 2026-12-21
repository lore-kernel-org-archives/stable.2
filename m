Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821070;
	b=0aoIU+SBxXWArJfUTxkieBgjQsCrbebzaGfUlqBlL8qo9WjmNp0kmMWD+sbYeQSZtibK
	 Cw2GzjWMvGRbNaPRGS0bG5n1bwBY6cCKIR0Zhrsu6LpP88nBfWeamVxz7+WqC3nNjUeRU
	 m5oeHV54WuLrhH6zTXKSEMnaN8RY3SXbiuHnWKfNnvhG2ZhdvBGuL3TVnZ4IgX5d9BiOz
	 ii1I6LZv+2C7e+Zp2h0ggXMK3Iws2g54TYhPbBzz+HL5CxHdSMarDlrMXKf1jpGbr0moT
	 yzPchDOZgEgzXEXZdwgip/FK0SrX3Cxw60XZyJ7feW12+TJBDOK1tRdO04OApTvslww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IV2QbL7e8ULm1D1HeFTSnVlHITB1zCCDQXlJtkgs9vE=;
	b=I/2HiiT9Hf56yDxLa1GtG2zmPdTVampq6ILvphj5m0vHdQRg3ngnuORoqSoaHTqz0Fn0
	 SYPqPdWT3NKIpCmyPvVonkjme3m6IDCM6biaV5OzG+/XISCggrNy2CSFhmX/r84CR1F3b
	 iKDM+s5siJwLCqYj6xAKXyr5WN7qBWPofQ8OcCCOuo+mNVML5Sk0qWFLwC4i4cvIxKSWn
	 jOBuVhUY11apy72uM1OdKntWu8x+bkbrwrdPKDb1B8dqnI/JKPX4kxH4zq9x254R97lml
	 GEyBrn0+umeSuqX++fqktYf2lKHC/PdYLErotEEvwLBEFhq2mmHKiZpkV6ndu6oF/Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmoK4d6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAFB606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmoK4d6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3FD1F000DB;
	Mon, 21 Dec 2026 02:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821069;
	bh=IV2QbL7e8ULm1D1HeFTSnVlHITB1zCCDQXlJtkgs9vE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmoK4d6bf9SLooC9npS8G+V9kjDkDaTOKmh9tYxk14e9HhDH1p/JW40Z3PK4rZbPz
	 +9m0MqP+aHzgCjoC45pLavZgvE0Z/Pec7lwOoxMYe5rBg067yzVkSz+yIgcUuySgsG
	 /BVjO1GVSUcfsZPw+W3cg9wHsbNjy9lGkFnqy9qAwjvSYtsFDgYUT8K3p8dMtpNlMO
	 Q/8gJC/PHRCxnpEkfbUp1CiSyKMcnUQHNPuGx3bkLh1rcDK4utqmy98FrpKCW9Wb48
	 C2kqIEYBhdGmhUCGqrHztdKyPsvSqXzUibfkvyJFFx4CGJ3A5pdc/g1K2RcMFAgewT
	 dGa51dK29sykA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jesse Zhang <Jesse.Zhang@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] drm/amdkfd: Report the full SDMA firmware version
Date: Sun, 20 Dec 2026 21:44:26 -0500
Message-ID: <20261221024344.1518265-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024344.1518265-1-sashal@kernel.org>
References: <2026122010-proclaim-faceplate-8b90@gregkh>
 <20261221024344.1518265-1-sashal@kernel.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 0241bc6db2207b2998b1d0b8a17e2f327dace167 ]

On Navi48, KFD topology truncates the SDMA firmware version from
0x00798e96 to 0x8e96. Store the full 32-bit value returned by
amdgpu_amdkfd_get_fw_version(). Use the same width for MEC and MEC2,
which KFD reads through the same getter.

v3: Also widen the MEC and MEC2 firmware version fields to 32 bits
v4: Print firmware versions as unsigned in the PCI atomics diagnostic.

Fixes: 5ade6c9c35a8 ("drm/amdkfd: Report SDMA firmware version in the topology")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9bf16f80de2226e6d797c6603fc9fc69e7fb1b05)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index c32be99bd74f5..7cd9bc376493d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -539,7 +539,7 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 	    (!kfd->device_info.no_atomic_fw_version ||
 	     kfd->mec_fw_version < kfd->device_info.no_atomic_fw_version)) {
 		dev_info(kfd_device,
-			 "skipped device %x:%x, PCI rejects atomics %d<%d\n",
+			 "skipped device %x:%x, PCI rejects atomics %u<%u\n",
 			 kfd->adev->pdev->vendor, kfd->adev->pdev->device,
 			 kfd->mec_fw_version,
 			 kfd->device_info.no_atomic_fw_version);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 4656bc02a8d2d..f3832f1ab9b01 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -311,9 +311,9 @@ struct kfd_dev {
 	bool interrupts_active;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* Maximum process number mapped to HW scheduler */
 	unsigned int max_proc_per_quantum;
-- 
2.53.0

