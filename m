Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167634;
	b=DqEGICF5W9ZuNfcEN2L8J79bBmni0Gq1mGZP1o9C50SUyJ/2A2LLWrL7FV7XtC0YetYK
	 D5DZTfgQJRHQzgwJ8ymT2gOYI40dCdcf2BhnHxEo/bWEbVMJOqLEuI9l0encQmJg3CRH7
	 QpDEGo/U/76HeM/u3ipE05ZhaSUvmH4QpwlQtkhNQOXGaZoW9X6e8Jrei2iTjZEl/pvXq
	 KaYoKkDGpAO71UGFCttvJNmmCW0293BYsZ1sUt36RsySBIMBcJYOPwxeQhl7IsOc3O8yX
	 bXqg2utllJjtoj0wKKmqFtGlBrx8oaMBM/Xijh41TgltI0N7znnD2oxJsOFewpzVUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Q6zNh91O7dJUtgkZN+vuyvDB6EUZ2tmjYENqQNSTN8E=;
	b=sUrwSc+YLGyPHaWLonmdyAtNwQHNwECzhcnkBUmwWiqAvWneQ9IuLpSfcvpy52KuIVFD
	 mJBwpfD6RCjXXRks0Tu4dmW6JFcr7h5l3ftIhX+16BUnu6seUnInlJSw+CLwCV2860qNi
	 GyWObgKysgM11Rlam52nB85n48vR9uwJtvovJriyK+5EBf/tRjmcn3UqA3DzgjHZbKrJi
	 Sz0qTYdJBL6PB1F9RQ62yac0u1qmtbC76ygeuQ+7aUXFoFOvuwbGS2OASiG3S/zDrdY9w
	 6yzf9KgsHFKwEwvmU1M94wKrT0Xq8Ojktk5KB9GcBjBxnLd5diB5hu0AcmgFf0CGy3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI5GT08I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EF7606A320;
	Tue,  1 Dec 2026 23:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VI5GT08I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0719D1F00893;
	Tue,  1 Dec 2026 23:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167634;
	bh=Q6zNh91O7dJUtgkZN+vuyvDB6EUZ2tmjYENqQNSTN8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VI5GT08IdYERIWimM9OVWKfWt9BUjdcFpDABX5jWxRdFfn2SRd5z7xFIB4mu/2Dp1
	 CClHdY9/peLYTatYsBPe4G+R9H+PyOjMjDMx3nOe02RaUdF7000L218nZCiCTp6Che
	 x1esM+abqDUCHEfdRJxCUWMV51vT74ZRCTAe5nF03kYDn2halrYVyyDceY2TBdP+9q
	 BPzX7IsPi2DTc0M3qlAFgdTm0UEPDaOL13gHEfjJr8ZdUC27GZvpeaZoDXuN5k2HsC
	 tyWvNe2L6kzZIvcLmyXxaMo33TEQsMs6sAghHT8VB55rIMFb/3R2bk4fDZ2ard4Z5c
	 SB1+Ind+0Fieg==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	James Hilliard <james.hilliard1@gmail.com>,
	stable@vger.kernel.org,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 03/10] nvmem: retain the provider node until device release
Date: Tue,  1 Dec 2026 23:26:50 +0000
Message-ID: <20261201232657.537736-4-srini@kernel.org>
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

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c54d57e4bb4a..be7c046b703d 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -569,6 +569,7 @@ static void nvmem_release(struct device *dev)
 	gpiod_put(nvmem->wp_gpio);
 	nvmem_device_remove_all_cells(nvmem);
 	ida_free(&nvmem_ida, nvmem->id);
+	of_node_put(nvmem->dev.of_node);
 	cleanup_srcu_struct(&nvmem->srcu);
 	kfree(nvmem);
 }
@@ -974,9 +975,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0

