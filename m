Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933328;
	b=A9YnhBDsv0Ru+2potG/dOLkKRJFkTrv9c9XAy6FN8JDPSsORxscJKQZt+6z3JFKBpi0m
	 kCw8PViCmHtX5pgRW4C0SRwj1sjOb1BOk8ZUQBsIOlhpCj13qNdq/2ymhYaetvCy7ccHU
	 HCUYMiD4nSw4hrTwlGM+gn8XUp2eNrVu8si/y7Ip6Lm8ak6g3A9UGStHtR1ZQUXYJ0vBN
	 a9E9t8VF0+QDWqDX47WRoYE4PV9vDDYFbbl4Z7nynw5rh9Ulfx6NEUxa8y3QCPo1WwMJ4
	 T9RolY7Pm4Nq2nqofMlMKqW3kgQjwq0ikDzRpUwPXyGvJMlNefHXJLETfcrs0orYQrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933328;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aRO2Uomuaw6CnWg8SHnBJFxUdRd5K6jti7R/WkTANRM=;
	b=pK35Gfcx8+6P0/30vQPZH9O1lsekgGSmEsi4YsIbQ8JpJIifglvbhl0cKf+UC3NGbaYq
	 tiREHyZNaXVG7K0pI89rajPVFf6mMRbT0d3EWRYMWFsX28MzIECTWciB8q/ysKHNghiyB
	 +BkC670lW4Z9kSYaoyn+DtbqBoPBHy/Bc8CUbGhbRHjP8vKqinJdis2GDgRV04Aaw+UlL
	 OJcA03aF33xW3hi87SKw7/sSprhjK3p1kRrvsYj1hnkKsJy/allSj20j3Wo7tvrIraRw9
	 gaKOXrjoja1g13OVwhcmW1+zCoEYzLngk2QhYXm7I1J4hdh3F2JqPrlnCY8+BYvIaPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK6t4eOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABF5606A327;
	Thu, 10 Dec 2026 20:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK6t4eOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466981F00A04;
	Thu, 10 Dec 2026 20:08:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933328;
	bh=aRO2Uomuaw6CnWg8SHnBJFxUdRd5K6jti7R/WkTANRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EK6t4eOm3OyouRa/KqT/mXhkudk+ti/7Bqm0QDxyejVOBtTxIHPxuRBWWUe2Gzwya
	 qezW634jSoUb0oZXXi+2b5FqLi4IKFpwwSpwlnDlmEe1dkxVWNP9E/Xt2A/5mQGMCq
	 AVSuK+5A3P9RkD7ZCJyKUaryd4Hzr4oF3yOl3PWyyBKIJNgOemoprwLVudqImLFCu8
	 FUJqjItJZyZBbMcrSk0VhO9AurPshS1pB1hxHqb18ywvq9zF/kQyv/s99LmIzxwzkQ
	 BpvL8BiPaL9qmPOelhDr8GID6NWL3n3rZLUphBPaDekmQetFaD0SfCEI094i/QDI0G
	 H8wDD+J6CL3BQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Alex Smith <alex@alex-smith.me.uk>,
	Colin Ian King <colin.i.king@gmail.com>,
	linux-mips@vger.kernel.org,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: [RESEND v2 10/11] dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
Date: Thu, 10 Dec 2026 20:06:12 +0000
Message-ID: <20261210200719.3541000-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210200719.3541000-1-lee@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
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

When jz4780_dma_setup_hwdesc() fails in jz4780_dma_prep_slave_sg() or
jz4780_dma_prep_dma_cyclic(), the error paths pass &jzchan->desc->vdesc
to jz4780_dma_desc_free() instead of the newly allocated &desc->vdesc.
This leaks the newly allocated descriptor and either dereferences NULL
when jzchan->desc is NULL or frees the currently active descriptor while
it is still in flight.  Furthermore, jz4780_dma_desc_free() derives
jzchan from vdesc->tx.chan, which is not yet initialised before
vchan_tx_prep() is called.

Initialise desc->vdesc.tx.chan in jz4780_dma_desc_alloc() and pass
&desc->vdesc to jz4780_dma_desc_free() in the preparation error paths.

Fixes: fc878efe84c3 ("dmaengine: jz4780: fix resource leaks on error exit return")
Closes: https://sashiko.dev/#/bug/linux-b39121ef-5ffb-401a-9d04-0afccd467bde
Cc: stable@vger.kernel.org
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

RESEND:
 - Collect Reviewed-by from Paul Cercueil and Frank Li
 drivers/dma/dma-jz4780.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/dma-jz4780.c b/drivers/dma/dma-jz4780.c
index e610aba09418..31c054836313 100644
--- a/drivers/dma/dma-jz4780.c
+++ b/drivers/dma/dma-jz4780.c
@@ -248,6 +248,7 @@ jz4780_dma_desc_alloc(struct jz4780_dma_chan *jzchan, unsigned int count,
 		return NULL;
 	}
 
+	desc->vdesc.tx.chan = &jzchan->vchan.chan;
 	desc->count = count;
 	desc->type = type;
 
@@ -379,7 +380,7 @@ static struct dma_async_tx_descriptor *jz4780_dma_prep_slave_sg(
 					      sg_dma_len(&sgl[i]),
 					      direction);
 		if (err < 0) {
-			jz4780_dma_desc_free(&jzchan->desc->vdesc);
+			jz4780_dma_desc_free(&desc->vdesc);
 			return NULL;
 		}
 
@@ -426,7 +427,7 @@ static struct dma_async_tx_descriptor *jz4780_dma_prep_dma_cyclic(
 		err = jz4780_dma_setup_hwdesc(jzchan, &desc->desc[i], buf_addr,
 					      period_len, direction);
 		if (err < 0) {
-			jz4780_dma_desc_free(&jzchan->desc->vdesc);
+			jz4780_dma_desc_free(&desc->vdesc);
 			return NULL;
 		}
 
-- 
2.56.1.987.g2ec0ab4260-goog

