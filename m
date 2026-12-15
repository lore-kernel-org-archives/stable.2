Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376930;
	b=rkjZM1wFI6YCsTLyBzQVobnQR39uht2egNdf0uujoTo96uLg2ih7PNAEOL1XBhuntO3e
	 aa6udoAarBDJLHDGGW8iinZ0V9UjUpLx6gxKeFz9GeNKrfBg/f7LpwXcPkoE05hlKLaQt
	 pWuAN0I9sNp9amQiocvB9s+A9RzYi9JlSuMwfG+2gKTNb0f366+yblVEe7aniEpBzgLVc
	 vDy3IfTuxRh/XoyyAhrxsisWjXibqQbuh70Op7VnBgdVeQS/tArGbLG0dGwinPO41raLW
	 Y62FbHe5SAamhSoaTCPInTNhlWHCs8FB1IJD/9P0lmdy3PvuJKhkp6rkP1DCyEd+OWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Gx8y9kWMw3IE1ke7vACSIzI13Pzly4UVp2o3+358faY=;
	b=ZnIifMLRWacVP2bwAu6a+UJ8YKQJgd/FWe5E1HBuZhRlsBLlxg2JczuwBZyI+QQ5gMxR
	 O665G4wdtq5Y5GNaClnfcpkMe4m0Pkul2IBYm2lr1Nd77gJrhXuKZKw7eKT2Y2EDH+VIK
	 ogW17yjjZJZJwClAWU0oq5gP+CcWLjZWCvSZwoji8F4nQVLotkMZY6sKXLTX35Y5K8si3
	 1FRAPGeRsLnmtWsQUSph0cHIzVfSN0X3wGeaQ6GW8qcnNzPUeG7N73Ye1xD8OBFOTaL+P
	 BFsOhNmxQtkEnMn+fERXgsJMif1v/W7KXeiaqyP+jjerPEAYqFL9sOC9wYOOStYro1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMy1azkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACE1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMy1azkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E9511F00936;
	Tue, 15 Dec 2026 23:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376930;
	bh=Gx8y9kWMw3IE1ke7vACSIzI13Pzly4UVp2o3+358faY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UMy1azkJoNY45Ww4EN8HiU2HGpEuCyfPkY8q3UtDKVhSA4OYzEdS1dl+O2vG4qjic
	 UNaNSqgMn9+D0uNC9IHI/16k69B+naZYPcrKvEDm+eLRMmkWrNRgrFOiggfsH5xikN
	 burRUoW51R2wUY+IORCHas83RMx80ij8ubbP5HX9MoL1wpuLIRW31ch9+V+r+H8q/q
	 wKyHnXcYViteB7dAGVv6VRKavbxUxYJcdzRiwQ9MO6FD32A29ooXBiGE2WcG11Ch1j
	 SAWQ44uvLDEpZ6I3qXj3u2tjlKSBZm1xTpZ5oWLLblzBUka2dBDhFac1C25mcwnoR0
	 hLSmOdne+yUSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] drm/amd: set CP_HQD_PQ_CONTROL.SCOPE for PM4 and KCQs on GFX 12.1
Date: Tue, 15 Dec 2026 18:22:07 -0500
Message-ID: <20261215232108.118252-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121539-chirping-singing-4f6c@gregkh>
References: <2026121539-chirping-singing-4f6c@gregkh>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 977b7437170ee6903db83a0c32decd028f98076b ]

The previous change set CP_HQD_PQ_CONTROL.SCOPE=3 (SYSTEM) only for KFD
AQL queues, but PM4 queues and the kernel-managed compute (KCQ) queues
can also use non-coherently cached ring buffers and hit the same
stale-packet problem.

Set the scope for both PM4 queues and KCQs as well.

Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: ac1e6e469447 ("drm/amdgpu: allow dispatch tunneling on GFX12.1")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c             | 1 +
 drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 254bb40db5dc2..27da8a4479496 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2510,6 +2510,7 @@ static int gfx_v12_1_compute_mqd_init(struct amdgpu_device *adev, void *m,
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, RPTR_BLOCK_SIZE,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
index 3c335d24492a3..864d9963d31c1 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12_1.c
@@ -248,6 +248,7 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	m->cp_hqd_pq_control |=
 			ffs(q->queue_size / sizeof(unsigned int)) - 1 - 1;
 	m->cp_hqd_pq_control |= CP_HQD_PQ_CONTROL__UNORD_DISPATCH_MASK;
+	m->cp_hqd_pq_control |= 3 << CP_HQD_PQ_CONTROL__SCOPE__SHIFT;
 	pr_debug("cp_hqd_pq_control 0x%x\n", m->cp_hqd_pq_control);
 
 	m->cp_hqd_pq_base_lo = lower_32_bits((uint64_t)q->queue_address >> 8);
-- 
2.53.0

