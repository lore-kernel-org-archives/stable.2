Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448269;
	b=g27tSuqm0z4fBtmEx1IrNIDvEIxzSfxGMhe1ycG8MSH3S1ln34OCg3jwOuCITPEdfwCJ
	 iKwwUp62+VBexXHeXRLRsI245dHxiJ/byUjLXcuXOVIERjhoFle0/xz4JXT6mGmjLuDbR
	 tXCwSYRq+2jM0h65S7/SOgXi+8nn1YB3/GH1FniY4shQorW+KeOrxQK8qkMGqAV5hn3DM
	 f88TRcQONWD7vvTxPtaJ1NjJ7abpxx/UzxwI+z7h6+oIiWBsqpfYVgL9fzjncRIz7BAiU
	 iSv/iV6Fd5YrlA0a8GZUk1Gbn7jIB2hyPi7ACxXdDmSMpkSGjhaThYRiDFRKQAosycQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nOHt55rlZV//gei6NIinzo3wGoVewKPUGitoOFqkUS0=;
	b=wif4zg2z7AU2VKNICkDMcKRacwpAamxl6VEuVy+Fn28Y4K3vgAIl85AWFEkNHoSGFOev
	 KFclUsm/ra9vI9P+TMI4K0imZ7gzviMNkg/MSHFUex/pfmOUubCSq6mlLCM3NLN1tv7DM
	 ud7woLqy52hRfMjKaVdxsJT3ud9F1OQZ+mdGVtRRR8LZNOT7Pzbrb8Mmoc0Mse3KzXmd/
	 RUPLzaZ9EmhyCqURJUa+0pxtZ1wtkXzEyNNdYYu8RsAWnZifUIOu//Vvci5lS4hI9LMMP
	 lQoVu6Z98RAVFxRJPNuhHCmfgml6dfuNRV25MUy8LnEK3i1k0HtcZz4AHOBbssQ8kxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgmpJDFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97CF606A339;
	Wed, 16 Dec 2026 19:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XgmpJDFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685191F0156C;
	Wed, 16 Dec 2026 19:11:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448269;
	bh=nOHt55rlZV//gei6NIinzo3wGoVewKPUGitoOFqkUS0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XgmpJDFMOsUlw5E6iIBlRhyzKxkm6RltSow49cyu2ZcE6sOSPUYz8T1MJMiQmsUeH
	 BFplROA6S99jb7Mj2pQDbP1jSGrDwwrdulVWvHEKynUlZ4I2cf5iGaYeSRUgJclctJ
	 FKwprq3/KsN7gqEEZtrovuP/5FImNFzLIWcsVmXeRir/57j9MCNHYoaCtXlZ0OwxzE
	 cktu3Af7Zn1iyCa5NYsAqagyyVxHJ94FANgQQiYNaSvCWUEvAKzKe/YQIpE8uuOey3
	 pPY5frZ4Njgj6uDSyYhw1r9VPkBF2EFzFa9UvM1jb6xBmp+Tx5kOnp3jGrMQC7J2UK
	 Vm07UYFYsWR9A==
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
Subject: [PATCH v4 7/8] dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
Date: Wed, 16 Dec 2026 19:09:10 +0000
Message-ID: <20261216191002.2963792-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216191002.2963792-1-lee@kernel.org>
References: <20261216191002.2963792-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Correct the Fixes tag to fc878efe84c3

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
2.98.0.rc1.278.g4ba0cf19fe-goog

