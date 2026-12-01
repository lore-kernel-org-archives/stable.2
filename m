Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167633;
	b=LqgIoeHk96nLYhIV70UuyE5nokneqZpzb7Y+D9NXG+rd5ePwnp8ZBkL0424rsyWULvMM
	 j7utCNKh2J7oqOSIKIe2stGWDsZ7UASeAAUoBIB4vKlTQVsf2VXYQUfC+MF2lVAIhfagQ
	 2IQCbYvhX2YhpTZoLj8EEdbgmoG/3LTrEWyONpFEeCujPfzlPxSbzT9q/9pCvQloRTKpo
	 n25RKZK0X7eB0Y/dXwPy+DjeCoBqXZi7vyp+fobpu6JyEmttJ9EQAcRNC834xLSmuvqmf
	 43TFYBvuEa7Oc0cdo/NFbjnA9HriLH3Pdi8saijsY+tsOGz5mAhHanxjrLaoilMiv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cw2XFEpzcXxdOkK5iWPcJ/izs7YZI7FdApxZ+Pm0QZc=;
	b=qnHOz62eGhvjaIHCWC6UxmbqzOUkW9Sr7UNap54KxPiNG7UyOWuxmTNA3HN0FFAQn5f/
	 itqxrs+Glc/V+ODLj+M5898TQNuyq4Kv2rJ/cjsaOEI6mbG3JWi3yMVbHk1V2hFVaznRM
	 NVsMgTfvh+EExyxmAuO1iiohNSq3vB8p5pk/l6xBP/6NYWR5jlowUQLFUU2+oMQ3lmEZt
	 ckhMSk+aAUvHDYyUP4TypUfSoU5VAS/LQZm+uVVT45o099vcm9r2/vFjz8kKIZnHJYVQV
	 MtimfYwegWknmN4oxuhfWeYqPMTvWtP8gQYuNK2hQJxXMr8T+KcEhWT4ZXl1X5cecQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnMLOIHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3F2606A329;
	Tue,  1 Dec 2026 23:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RnMLOIHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285D31F000C1;
	Tue,  1 Dec 2026 23:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167632;
	bh=Cw2XFEpzcXxdOkK5iWPcJ/izs7YZI7FdApxZ+Pm0QZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RnMLOIHMz9qLHR0UjI4W9mRuCHQx1DpdKg8x8hwJWBxacxxlJ7nPfjO1cunQlMZnZ
	 6F6sZkVjRUpJKdspXcz2cufBahPq2SnLGy3i3sGksb6Z3J3VJWbbl7dEQz6dHU0K39
	 /DkXdt6Wlc+Z5Q4ukutQdmeHl/AWyR34a6az3p8gnYQzTP1473zUv1dmZOMU/8k8BN
	 nVds3X7QAiG6oCZ4GobWscDuWOlzEgGiuD5Bs9ol3lrwpnKZ5Cai+no5k/NKCD5vW9
	 roGq22y09kZ/4AX0dWXpn8fNslIoMuSmWh2lezPf/ruj7mHYGuASFu7PIrkKC9T2vH
	 G1hkJy7pbRTiw==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	James Hilliard <james.hilliard1@gmail.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 02/10] nvmem: core: validate DT cell bits before allocating the name
Date: Tue,  1 Dec 2026 23:26:49 +0000
Message-ID: <20261201232657.537736-3-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

An invalid bits property makes nvmem_add_cells_from_dt() return before
it frees the cell name. Allocate the name after validating the property,
and fail before invoking the provider fixup if allocation fails.

Fixes: def3173d4f17 ("nvmem: core: Print error on wrong bits DT property")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/sashiko-outbox-219531@kernel.org/
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index d976c0d6603b..c54d57e4bb4a 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -818,7 +818,6 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 
 		info.offset = be32_to_cpup(addr++);
 		info.bytes = be32_to_cpup(addr);
-		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
 
 		addr = of_get_property(child, "bits", &len);
 		if (addr && len == (2 * sizeof(u32))) {
@@ -832,6 +831,9 @@ int nvmem_add_cells_from_dt(struct nvmem_device *nvmem, struct device_node *np)
 			}
 		}
 
+		info.name = kasprintf(GFP_KERNEL, "%pOFn", child);
+		if (!info.name)
+			return -ENOMEM;
 		info.np = of_node_get(child);
 
 		if (nvmem->fixup_dt_cell_info)
-- 
2.53.0

