Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650808;
	b=JGb9JBxQgTdFbW0bZL+CByLLIb8nqHnSdTTsoZhYK+lviOnuI5cbFOqO6BrW+3aN51h/
	 48uXKL+yht+qugGGmenCxwPbk9gaJffmNYvYPoDSSZbcF92SDIy+ZUQvC6hRQzeLcWA0q
	 OWK8w5LgiORR/7zhL2x9l2aDasIxkWaBwCPN46iGqmA5IjzbyfyU980GLrkwr404FfPfA
	 /hHNAKeKbeQrUDWavxB/Sbyh/5kdeMnHurSwBal398xOllsHRbJ6KH2JzWoPd+SIfGs4k
	 /x8G1sEIVb1Hy0tajfd6foRiMxpK3y8ULqeIaWj3JhE9yCPYdYhMl9gr6du9y6T9aQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3qWo7PoukdayVdUQlBPapDabBkZ12SJ48tH6bnPsZuQ=;
	b=p5S9pLYo+Rd8vs1IAByrfT56kNF4eleA9r0FAKDtOtnqQwAUyKUaLcVsaiwUhwo5cfO0
	 2UNcu7AGE54eKuwJdV21i4H+Bksh9IEvck66g+l+xN0VaMR0hQBIOQdxOqEgWYCmp80gQ
	 mkhiAS5W8FZP7ujXUgOG4QhR83jPyov35DfWX3PZYqAQpof30oTwP0j+G2pzTT4kvIr4W
	 N8hMJAwaqdvR4U9t34Az55L8Z0QNFRU7d3JWVktGNXEg6+ZSq2jMOTqeTbTPRF/GhJgys
	 RBnjMoVeFTwIQQHTe9yKLw1gPzG65j0Oj63kmVBwnkFXdVPqWObepCDsaTq3luVY2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOKndukZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65BA606A33F;
	Mon,  7 Dec 2026 13:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOKndukZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9121F0093B;
	Mon,  7 Dec 2026 13:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650808;
	bh=3qWo7PoukdayVdUQlBPapDabBkZ12SJ48tH6bnPsZuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AOKndukZ+FotAfURcdo+nafcdMhgxSws90WajrxnI8bySF6/Dpqm4d+aFXhR5Oray
	 1+P64FBgeiffI8MImHMF1otmK9+C34BdcxRCqMyL2qm9zYMfbMDANUe4igWb0AqlVv
	 xS3nLGt3Sv3kdrRrJNfwcu5YN7RfG9wzm/KZI8oBbF9C1cXnzuq60UvSbN9favmp6V
	 IkHogd+AzI6/WGXHjAsSmKp1q6X4WWRoTXAMWYPMTX/hcVwFF3Ub4HxyGyxsAN6r3t
	 i3ONVbWldzYWuq7/8Mn+L/lBi/3MUWi5evZkfzPQUPvt60WvM9Mk99Vu+Tuz77D7R4
	 wsHSu8uAoJaOw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] mtd: rawnand: ingenic: Return corrected bitflip count in jz4725b_correct()
Date: Mon,  7 Dec 2026 13:38:55 +0000
Message-ID: <20261207133948.3527519-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207133948.3527519-1-lee@kernel.org>
References: <20261207133948.3527519-1-lee@kernel.org>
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

After correcting bitflips in jz4725b_correct(), ret still holds the 0
returned by jz4725b_bch_wait_complete(), so the function always returns
0 instead of the number of corrected bitflips.  This prevents the MTD
core and UBI from tracking corrected bitflips and scrubbing degrading
blocks.

Assign ret = errors after completing the correction loop, matching
jz4780_correct().

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-5dc2808f-fde8-49c6-bb9d-c4a5661ec11e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
index 7e0e4c9c43b0..d8a1305426e2 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
@@ -266,6 +266,8 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
 		buf[(bit >> 3)] ^= BIT(bit & 0x7);
 	}
 
+	ret = errors;
+
 out:
 	jz4725b_bch_disable(bch);
 	mutex_unlock(&bch->lock);
-- 
2.56.1.915.g69d5ec7298-goog

