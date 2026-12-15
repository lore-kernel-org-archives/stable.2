Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376931;
	b=bkMdxekW9bvs+a56GD2xvjM7iDp2IkMSFQ8l7BXZs1hmhXnKjmbtrle+5QjgWN4PVokJ
	 ZjNmgSYLEYDRAwirV/r0NMIg164aINhDA2/DlRF90RFqLpNpx7oesa4bhiDG23M75vqrd
	 m6R+oyGpBNFygUgjuY4KOXa4zEpbd5YxrE7l/8Xz/qY3QQe+N4Tbq+e+6LWx9qof9GcUB
	 2jFF7xPYAdERj6r9nP5L879WAbbdrrpvxDWZ7NzulFT/mzX3WAgX9KuYRdzv/3daFMfc4
	 EoE1NlZkpHEuRug1vStT04ek6GW8fbyQrT41wtjzUdaqP/fz6VKZi3HMJBvM1JQlTNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+qfRbiIW8wH9CylSfOxjyN8s1FwJ2DGWoYjyUMByYYQ=;
	b=SEwINDSg3X8Ae41z7PFgKDcCKQYnQj4V+7meGRRmvk2M7RGWNO8lmuCg2/AzE/hOHEmJ
	 TjFfn3NTVHEbj0bfev9gpUYSnPdFZ2Nx08qTaN/oJNJH8kiiHPe/H2m6Qp49leeXnRCOV
	 jKuIGPnV7YbDB0w0Rd0cCOEXkmciUfgtVm7echhWrKhSNCH/Fu0k7UnVvk4kaO+4xNZSP
	 oDWndLcybpQymtzUhIzxhTf7+BxD31Zq/TCyGGMxPcZ/WAXpO88+EE1znsHve8ndPtgZE
	 /3m8jwm5K7SkCoEcNSUCC+se50rE3hlK+kJ+hZNBuoWrxNvEGbqPo+cJcbFomI9i6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/hgAHCs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A96D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/hgAHCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4591F01565;
	Tue, 15 Dec 2026 23:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376930;
	bh=+qfRbiIW8wH9CylSfOxjyN8s1FwJ2DGWoYjyUMByYYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B/hgAHCsU4Ntc/PgqtA1XdUJNXfM95DvVFjNe/9X7Uo74HO6dRgK1aS/1CScLdAB7
	 ywDZQvjFasWaVbLm5GBofb7Ypp0Wzn/L60sa6dHCM+HbmTc74ifNuMx0isKFMy9m/9
	 zTDZdfqIqWSVcyMCcMH34EzEhHwuxvCkNvx+ZnnWD13/a6+zaY5mW/bWSs2t8vLsau
	 H1cA7qon4Ojmu3A2HY9jDFOfIDSSoK7vZqdpAcA1AJBY/K7keISND0avnOq1YNnRWz
	 gtUQwLCiNZRPUQ+BBBOW1f6ic2N4uWpAb4q1W838DU+3z85qbweomC9mvEB7XWz27l
	 728SjQlpl33Dg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
	Prike Liang <Prike.Liang@amd.com>,
	=?UTF-8?q?Jakub=20Oko=C5=84ski?= <jakub@okonski.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] drm/amdgpu: allow dispatch tunneling on GFX12.1
Date: Tue, 15 Dec 2026 18:22:08 -0500
Message-ID: <20261215232108.118252-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215232108.118252-1-sashal@kernel.org>
References: <2026121539-chirping-singing-4f6c@gregkh>
 <20261215232108.118252-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Alex Deucher <alexander.deucher@amd.com>

[ Upstream commit ac1e6e46944777ee58037b3be1dfe993318eba31 ]

Was implemented for older gfx generations, but got missed
on gfx12.1.

Reviewed-by: Prike Liang <Prike.Liang@amd.com>
Suggested-by: Jakub Okoński <jakub@okonski.org>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 88c07946435c6277416e6cf9e6dfa6d2902eac38)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index 27da8a4479496..0bd61081221b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2511,7 +2511,8 @@ static int gfx_v12_1_compute_mqd_init(struct amdgpu_device *adev, void *m,
 			    (order_base_2(AMDGPU_GPU_PAGE_SIZE / 4) - 1));
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, UNORD_DISPATCH, 0);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, SCOPE, 3);
-	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH, 0);
+	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, TUNNEL_DISPATCH,
+			    prop->allow_tunneling);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, PRIV_STATE, 1);
 	tmp = REG_SET_FIELD(tmp, CP_HQD_PQ_CONTROL, KMD_QUEUE, 1);
 	mqd->cp_hqd_pq_control = tmp;
-- 
2.53.0

