Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380526;
	b=yiJb+wSUfKOZbmLRCwVAt8snMXNDUv0KWt9akmQ9uJvP04e+2KL2FVKlxmduqjTvZaQU
	 ithPfGrQ4/WKaJrPlL6L2h+2gvAbJ2JDVzRK/fEdV0p4RZjUJUAZZUHzF7RvTiIvxJuKi
	 hXJ+vckJalGuSeu/NMhIb6yCv80Yl7QrcMrklLIQYb27gWSAUAXnoUA8pC+VSWuITTayA
	 gfMsNJMHxTetZXdiYtJ/aoHmer4GBfY5iu+sa+snPLua9WhUC0seVm/VSKFew64ThvT8G
	 RRLztN7lhdal/A+ehL/8NS9EB2/Fjz0ZQq8GKS+L6UWsN/RG7rMKgbd79xpWl/R9ADA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DVX3bjdfi97cs2kzYHHrUtmDlzmJFKqpq2rWpAh4FFg=;
	b=IAXk5NpImCJ+K7wOZ0KtEv2GjLh4ARUtwEn27IElq1BOuC4jfroHLvJXGefyy3v8QEDZ
	 m3ARdapRTUEsQBUrcnLmA3uWdzyVpRFaP9wZP2O6L+LAQmBg8Ju6cJkJkz9AVeeWUg3xO
	 setYqQFTvmynEofFZCr/5sd+uyYdCAccHE2gkiWvRLMPyRL0e2r/aeu50btYCxOEm3OhW
	 XVoDCl7ALS2BCmafPtIU2Cp9tAdq3FqI+DaNbODLb1gfLnYoRqtD8xV8b8T2490fkuSPQ
	 V372J8w8whYiW0TD3no9ak9RIPepWOkkt91XeHJS+fZPFeOp8rFBkIyPBN3nfkLCOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4+zewXL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92E7606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4+zewXL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349D91F00936;
	Wed, 16 Dec 2026 00:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380526;
	bh=DVX3bjdfi97cs2kzYHHrUtmDlzmJFKqpq2rWpAh4FFg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h4+zewXLKQdlD5OOSC1AGaFf3TY4xyEJQPhh2HIhPQyRnFpoAL2SR3R7MjMoA2AVi
	 cI22SrOS+zuY8sjn+YpZEzF4H1R5oGb/4/xTyabIdhtuokiokHQ/NYRBoqOWO4k368
	 +g4Sf/ndFqLBj6eZIa5Yithu3JVvU+WalcJ/y6nSrLn8S8xdotCOAZ+YunDQBDtqUz
	 2COr9GhqwNiAZDjMNet1IkAAWgnr4Z6bc9gQCsHaFt0f3KAdSFNF7ndoCKGEUb/tls
	 RD4tmmRZ3KVu2vHIw3Q6Nls3Pf0AWa/f7D4mW/eTV0nAfktYKeDVuEyDmWTZ1PFQrG
	 yk/aRbM6/y+Yw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Matt Roper <matthew.d.roper@intel.com>,
	Gustavo Sousa <gustavo.sousa@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] drm/xe/bo: Use scope-based runtime PM
Date: Tue, 15 Dec 2026 19:22:04 -0500
Message-ID: <20261216002129.847106-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121531-frenzy-stardust-b5ae@gregkh>
References: <2026121531-frenzy-stardust-b5ae@gregkh>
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

From: Matt Roper <matthew.d.roper@intel.com>

[ Upstream commit faa4b73bf75003ad89ed4d1afd3e9e59a48a63fd ]

Use scope-based runtime power management in the BO code for consistency
with other parts of the driver.

v2:
 - Drop unnecessary 'ret' variable.  (Gustavo)

Reviewed-by: Gustavo Sousa <gustavo.sousa@intel.com>
Link: https://patch.msgid.link/20251118164338.3572146-50-matthew.d.roper@intel.com
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
Stable-dep-of: 62279a76302a ("drm/xe: Reject vm_ops->access on BO mappings of an unplugged device")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_bo.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index 91aa4add821de..5e687ce6e5ee3 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -2102,13 +2102,9 @@ static int xe_bo_vm_access(struct vm_area_struct *vma, unsigned long addr,
 	struct ttm_buffer_object *ttm_bo = vma->vm_private_data;
 	struct xe_bo *bo = ttm_to_xe_bo(ttm_bo);
 	struct xe_device *xe = xe_bo_device(bo);
-	int ret;
-
-	xe_pm_runtime_get(xe);
-	ret = ttm_bo_vm_access(vma, addr, buf, len, write);
-	xe_pm_runtime_put(xe);
 
-	return ret;
+	guard(xe_pm_runtime)(xe);
+	return ttm_bo_vm_access(vma, addr, buf, len, write);
 }
 
 /**
-- 
2.53.0

