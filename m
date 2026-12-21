Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818955;
	b=2Z7kFFmjLN2vlrmXEdHXz416YYuZgGPk6Xqua1N/DBcANp2SDiJfFNH09ObigZufrnml
	 qf8xfgDm1nv3l0cCfUVIti3fpZnHZ6B/1ppP7X+BqKDV9I6nGt4DVbddL+ardY+v+zTuJ
	 +BcaAKB6TmLxwpDdjH6+JKi4bSuyu8iGWA2NvfUn71d4PO1ID509LsZsjRsPMk3fdYI6Z
	 U6Z27E/+JgScOcQqZa/krCZ7TQ9GCu4EQZ5aMRJru39b246qM9ZECRo6MASt5djfhaUDu
	 OCLYNTYUrChHvLkU3Ybe0eY4zhNmAeq9tcg9Bybx7neC+2KK41sSd89JlcbcVxynoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ajpOKeXbl/Xp9Sk+X6ze2Bf+d+3MtOduuK8SyaWjYhE=;
	b=O3R84lclR5lk3Gf3ldndv5XYJlJqC5H+x5GcYfTEsUXq4mHZmxQ3iKySSc/3p5mRa1/P
	 ASdzEseYD7vAkSAGdQaO2h7IdNG5qswQoZ9ZIgFXrQ80bLn+C3dWd8n079OLBmoWzZRmh
	 fOKhWV3jncJgSi/DaSvzaEbkggQUw8FL88Y7pOfH6p2eMAXNvuRdc3fxlA7xm/95QFPUT
	 tLJw8ckslngU0UGyUtxgcIiD1LFPc7L5IghkWK+3bVkEYXjchTgcv5Pl6g2BIoBfcJH0Q
	 KH5VqDRBj+eggPRHRtTJo43iPhplu6FTLMS8jO1H6VLi1VhYjne3kxNvBDqkTPAlgEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXmJ1mjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B39606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXmJ1mjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C958E1F008B3;
	Mon, 21 Dec 2026 02:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818955;
	bh=ajpOKeXbl/Xp9Sk+X6ze2Bf+d+3MtOduuK8SyaWjYhE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DXmJ1mjqmrt+RPciSytuWk7KwiYVkzMPF3i3YpR/t9PRJvgPZyTHULjonE37+Vomk
	 RcfZ6LSWnkVFwJN+ND4wFjRvc4TQTOMRL0oEGE/+mELBL4zqW/nDKCLjYYUqKjwmvw
	 Xb0dhCMGNVk+Pp8xjFXYEzoqfMGda05rA58pbWt+v+44Mz661JoBlE6toPAiUiFSvl
	 oD+pOsbqrY1iL3hkc9iMMTD0JloYN2+2P8MWDGZ0325nn9tZAvGRGg8CNb7Bx7OY4C
	 9Sw0KwytqMO7YntJ9C6Q2o/+lLboWybDSe6+ESUan1Uq6mfm4+fiIs5TFExd++PLad
	 B5byfZLnYDhHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
Date: Sun, 20 Dec 2026 21:09:13 -0500
Message-ID: <20261221020845.1020664-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122005-shortwave-corner-dbbf@gregkh>
References: <2026122005-shortwave-corner-dbbf@gregkh>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

[ Upstream commit 41f000256e9545e9a06aa412cc62e796953ce694 ]

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Fixes: 5bf0257136a2 ("drm/nouveau/mmu/r535: initial support")
Link: https://lore.kernel.org/r/20261215193227.60877-4-mohamedahmedegypt2001@gmail.com
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adjusted context for the older BAR implementation, which lacks the upstream resume check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/r535.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/r535.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/r535.c
index 3a30bea30e366..fe7145da558c8 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/r535.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/r535.c
@@ -35,6 +35,10 @@
 static void
 r535_bar_flush(struct nvkm_bar *bar)
 {
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
-- 
2.53.0

