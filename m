Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904271;
	b=f1JSAP5j89aXSYkJArlfIq4c095eyBwl42rpXQ7remXeoiW9a6dHRIpXZtZ85FLMo5SD
	 fsukjNYeSMVtbJOCWo4pKwz8fQbXONKYGFwQ+udDurLpSgr8k1BAGgLghQHEQxAib2zmt
	 9TvzZiiKcQCFHgGGG7t987q0w4Igu6rc5lnABRtyjhYOa9V6a7r9A6p6snz3AXkQCkQA2
	 qnWxfbX1ALmu76IwXHw0X4Kjy/woR2Wb/NDTzVQkxaG3KDHHoM0ZXmwF4HqXy46NDFMhr
	 rUx5PWUZN+8OUdK+1INXkbNuIcL9P24qvrXH4/pwhRmCg/i+r2NVG7BDUgAWDEGZtfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z8BBAIsiJhk1J1zqdaas7cpgJoxI072PNInZ6XqFw50=;
	b=plTuxuEVwaQ75E9SpdkkRvCRlNhdW2WS/CKzM4t2zGo3CZjR81EA1y/WUbBAGDqWGN69
	 7gy3eq+rh/95qfiXGT0xQTODxy35P7MeZlRrBVXXV0g0nXB4LCWVoDcJZIlYPgUc4qlPC
	 YJ4yB/2sb+9MhrPYFqKGkSiAmgQO8dbFEF8vrwwBVjoffpIKhoXxX8m1z8BiA8WgQpJnH
	 0ihW0+BXnkU4Vkb6qNmc4ytBk5slnDeTizNlb2zS6uPgmRzhGHPUX8WgfoOUxz67s4wPD
	 OruaKFFCvSD1+M1xJsZi5ogxvYZkYuor2iE50iWUp8nuxfhtFdWHC27rlt1Riif3Mmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfSdvxLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B9B3606A330;
	Thu, 10 Dec 2026 12:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZfSdvxLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773AE1F0092B;
	Thu, 10 Dec 2026 12:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904271;
	bh=Z8BBAIsiJhk1J1zqdaas7cpgJoxI072PNInZ6XqFw50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZfSdvxLgaG5SZ794oqYhF2IBcjt7F7E93s3dH7TEEO+2kXtpIihPJdqv7C0/XlBw2
	 uburKlHkEqnKJxlDyX+l50iUvwv0pf5F3LxTpZ5/phGhK/e4ZDHX48WGF8feG0WmjW
	 CeD/CaxAyOvcPaAaGcMadUSXxx/4TmCwidy8eNEADSZqF52IQS8cH/rdhf5sgUL8gu
	 vnlQEWjAixptaqHpGIu+vF3+C3CVfUhOlUBUE7ZoSgE2fYhvPkQh8441NP2+15Jq79
	 sPMz0VucQUFJfQO+f5CpD1jvj096LsSO6Gu1ig3+DH7EvDX+p4Gv4Rs0Ih1hSG1RjX
	 neQb0JdCLo5iQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Cercueil <paul@crapouillou.net>,
	Harvey Hunt <harveyhuntnexus@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mips@vger.kernel.org,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 01/10] mtd: rawnand: ingenic: Fix BCH_BHERRn register offset in jz4725b_correct()
Date: Thu, 10 Dec 2026 12:03:25 +0000
Message-ID: <20261210120417.2190495-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210120417.2190495-1-lee@kernel.org>
References: <20261210120417.2190495-1-lee@kernel.org>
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
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Paul Cercueil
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
2.56.1.987.g2ec0ab4260-goog

