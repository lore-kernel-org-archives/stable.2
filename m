Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650802;
	b=GW7ULPUITGJi0GZu6/6qkcAvt9xmDijAEHurvbpS9tbrRlCfCt5ykYvMsSEFyOgng6sA
	 mv3sdciO0q/+FB9MCDVqFgohMMb7eZt+aiJI32wFMYy1GnKMSbC1mg/nYt3xXS9KXXrZk
	 SdxiPu5mR+Yr18zpnIpv3xfjtKw1RnpJl0PQRMQ0B1+LIh+rx5nHBVon9AoMvIdTVVIgQ
	 30WzsjgwnYr0d6BFQc9Eh6+33lcX8Q7+IrxYQmRiQhhN2gEABLFwU8+B9jdoeE0S8M7JW
	 ndmQcSgFkHVWy/FsPuf9C98esu6r2J7bvRV77QDwgh0CgyOxXOETebhaL7qeow3Xu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uwcjz3Bmz7b54GFkQpO9jxUh28aWX7bIPh6Gqc1yDk8=;
	b=huerTipUAH6FJ+oSY/S3O3KZ39T6rFVXPpJWIoA0wbMrbK0z9FnNvEQdbsuVxr2QX98r
	 E4STVY5MPFxZ3oQoPqiZVKO56O/spEiStsQ5SHBSZ9RTRKNq6Ge6b4kZzdjEScDhw7VwC
	 Fzlp1AwtCR85TDh8BP5UlGkCUTFIeUzdPoMdOY4/YTE8ii5hadC2CmoDCSCTvBHoUMu03
	 WpRmKs9YsHK35LtaQK/f/0QELdNk8ad0W7Ycdi+pvZHPintYYzsMmqwSe++ERUsh11fsH
	 9J/dLc3lDCcpZGVA1Jmrf3mi9ev3wS6FyRxgU4poflb182yF0wkI34bhMkLG+7D/3Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQeCBv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79DB9606A31F;
	Mon,  7 Dec 2026 13:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxQeCBv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 508C01F00A07;
	Mon,  7 Dec 2026 13:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650802;
	bh=uwcjz3Bmz7b54GFkQpO9jxUh28aWX7bIPh6Gqc1yDk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AxQeCBv3fcO3ZsaRVp//EZeAXcZBu6ZZE4svmofrfo4Vgf43WOfxyD1FBiBrvgISQ
	 dGrlKHbXQsJyREO10VKqipW7h+eu4vW0DZl0HMGRwj3P4/nxzqnZBX8XDyZ+yggkqk
	 KKxrCM0B8X7ZEc8YcMftBWMRPMxKa9/2vdK2svBqPnOAh3y7YKSvdItJq7CWU5t4AS
	 oepG4pGgeiqR8bIhopKQxvRaBnLV4NdvExO+5p7C4p8OG5Av4ggEdmT5g9TP9JGCPg
	 G8kZ9w9GPB8lcfW8RQJjVaeKzAMuVIVCD17pQlMhh5vWdxv/jQgFtbsAKWT6zoKIzh
	 qhIAhpYUIKzyw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-mips@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
Date: Mon,  7 Dec 2026 13:38:54 +0000
Message-ID: <20261207133948.3527519-2-lee@kernel.org>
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

Each 32-bit BCH_BHERRn register holds two 13-bit bitflip indices, so
the even-iteration branch in jz4725b_correct() reads one register per
two errors.  Using BCH_BHERR0 + (i * 4) advances by 8 bytes per register
instead of 4, reading the wrong BCH_BHERRn and adjacent interrupt
registers for i >= 2 and corrupting NAND data.

Index the error register at BCH_BHERR0 + (i / 2) * 4.

Fixes: 3e6ac2ad90b3 ("mtd: rawnand: ingenic: Add support for the JZ4725B")
Closes: https://sashiko.dev/#/bug/linux-b26b7ca0-2e90-4e2c-8a1d-90642d1ffb85
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/ingenic/jz4725b_bch.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
index f2e048efe91c..7e0e4c9c43b0 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4725b_bch.c
@@ -255,7 +255,7 @@ static int jz4725b_correct(struct ingenic_ecc *bch,
 		if (i & 1) {
 			bit = (reg & BCH_BHERR_INDEX1_MASK) >> BCH_BHERR_INDEX1_SHIFT;
 		} else {
-			reg = readl(bch->base + BCH_BHERR0 + (i * 4));
+			reg = readl(bch->base + BCH_BHERR0 + (i / 2) * 4);
 			bit = (reg & BCH_BHERR_INDEX0_MASK) >> BCH_BHERR_INDEX0_SHIFT;
 		}
 
-- 
2.56.1.915.g69d5ec7298-goog

