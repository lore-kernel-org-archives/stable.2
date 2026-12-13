Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181020;
	b=5AJClAqZtZddWFR/bsWisiuRvCmMsxjXlzCfgjNrz8H9vJFHyCd9RUAJoLiqS9+Yg4ER
	 /5gH5Cg1l0grL2fnGYv1ZOzz7TE5EkgssSE8tifomZ9PQP+b4uJmkpHMX763pWmS5ABJN
	 qw3au0vr8p4ikjxIh0C6ov22nSgzPRP++4d3te5U+JXLwp2WVOb5ffkFSz6Hmf432SKu4
	 RFgkMG1/a0WPFPY80edRToapDLCErnDJHg/JjCFYFvTksPbKFY3ynh1tTmCdoKO73TTG1
	 w6++WMrJglI0D06wCCj+g2b1+Ms02ztspQuhURxODdwpzqAvE+hxdmdLrYb8M87Q3lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yceND8OuGKBnjF08vKrXwgjOliUgdfpT27mwF/SBFXY=;
	b=aOIVhHJQCkRvx7PJm6LniAW4L3kpFrIiMZVZBokQ3tavLyV7Ldq4qOll3gDqAxvsN+Wq
	 f4J+m6z84ygQXJ0/lc4NRQkrdPSDC2iGqQwJnXMtUPleTiJHlqYivdwAWDtzeXS3dqzMr
	 3qbTD8X70mKtIZuo6ZXybGCmUhjtCUuI8nmjJzhw9WYZmCOjvJruhzjOYnLu0/C7mZRKQ
	 T6utgZnz97D9WOICSWXFydAp9Uo0wnUn3fZLeVJQrY1oFcXEPku7Y3WFaMs6NJ6GL4hWv
	 gdFxuIIEruJdB/1UnpFFRr3oBYdtRIOvThomtu9ajN6poRe5P+CFHgn7Uq6Rf/AII1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tm4vB3ZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478B3606A330;
	Sun, 13 Dec 2026 16:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tm4vB3ZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CBF1F00936;
	Sun, 13 Dec 2026 16:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181019;
	bh=yceND8OuGKBnjF08vKrXwgjOliUgdfpT27mwF/SBFXY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tm4vB3ZROpTb7f18UsE5G++RRne/a1rWZWDAVXvUtB/GwYfvD3mnQB/qTxPwcXqPm
	 wIv7hY4Rnsm7jUkiUXd9NcYPlw1BQd7T2tjH6Rz6dflEW+6COV6Ugcj9kibA0NhnFX
	 ZhYMYuryRj4iTP4pNBp/+/qGyuf/gsDnDpM84zExa1lNqNMyDTxb+DC7ziXioda9XU
	 c8eiVvRx8EFcJ+ne6++2asxF+VXoeA8m05kYIR3E/bCSrBI2tNSKt4fGD0oml+eG5o
	 WkJFdZ5QJJ4SKNG71wJS+Ii+y/5PDpGuU1VmqhD2Eryx7wpnqYN+xXGMP8AzyoZLZZ
	 hxP6ixl3vJ4Xg==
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
Subject: [PATCH v3 8/9] dmaengine: jz4780: Fix descriptor cleanup on hwdesc setup failure
Date: Sun, 13 Dec 2026 16:54:48 +0000
Message-ID: <20261213165545.3432049-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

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

