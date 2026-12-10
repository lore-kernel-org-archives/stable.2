Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904329;
	b=rdw4lAvRs2jpPSlWAeZJFG1Z1an3pt9wK8hLggtWxQrRuaw4KgRyBbitkXrv3QNjzvub
	 GXbs6mog/d08uEB2WXlfWGGY923pVr/M5+5rR56/nEAehbYVuqIh0tLJdexf5owPN5aZi
	 W773smCjR5xr4lnapsQvE06RpP/lFEZ/m1onSObSojUKihtjOOqDofZiN52RuMdPXEW3g
	 3LzQjVO1v/QYX+BUZSwCyoI27/u3gL6KG5Kl7cGJN84oLYqb3bDfCwM/PSNJamfOvoUYl
	 VV3OZUEOI63Vtfac9Mab9RFkBf6Vf/lptiWgLct+bZT9VM8sPr3KfI/UKLdO+7j69Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vIaT8j+fS7OPbSzGRpc93zNf2P2+TjEFraPbu2U1YUE=;
	b=kJtNeqPGpavNe0LCZGJ4rIY8/APBCmxAUT2VyC0js1qlfRe9fqKDhO9r4isWxx/3K8jU
	 DsnxfvgPYV0mjiBHkytHR51ZK+V/X3ONtmO7JrPGRzyDhLH4ZSi2pVtpXuydXnyH08cWR
	 omvBRk7qm/FXNqXBYEDVeSssN2tinzVa8WtZpmAov4mQcViI5DoM5kBtQSxsQQGELcZI7
	 gORxPzxS0Z0UHWmk1ffSgC8cVw9EyxaMZ1/ltpS3u3vrkIFRaFyWwhRewD4noOVfTfrXQ
	 6a4lm+yAxse6iSW7pRaaV2AtfEXnedWlN30ZCokDsY3zL/CHYvq9vhgVFVz23Ttv4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZ0YPNS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E46F606A334;
	Thu, 10 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPZ0YPNS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EC411F00A15;
	Thu, 10 Dec 2026 12:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904329;
	bh=vIaT8j+fS7OPbSzGRpc93zNf2P2+TjEFraPbu2U1YUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPZ0YPNSHJm8xIxkqGTBaFayl2R2v3LT5sD7MFybql6XFCVBMzwAP4wO4LymBB01X
	 +GgPCaQ3qXk5Xkf/DWK/TxD+khaHiMKJ1fVjb4/teAbkpWdZcaXe61qt5+8Rjs1ilE
	 N88i7dNAeg1jowny3aHJ4V9qOdA8/gL+FczL5pnXBoaZlcvsP9btHXYdIQ0slHoy+L
	 ecDaxylRC1W2tx4szLy9HVe2vcziU1FEvnTwhROF5zXSuQFhmFXUtkQm505kXrYJfc
	 WPjecWs5vs1w+mWcExkzdtRAjJlaqn/8Pfkf+4Q++fp4T1OYnGsHLOVsIW+5ircLnC
	 N15/cq2PMqSHA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 10/10] mtd: rawnand: nuvoton: Grow controller subpage buffer for larger chips
Date: Thu, 10 Dec 2026 12:03:34 +0000
Message-ID: <20261210120417.2190495-11-lee@kernel.org>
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

ma35_nand_hwecc_init() unconditionally allocates a new page buffer sized
for each chip's mtd->writesize and overwrites the single controller-wide
nand->buffer pointer.  When multiple chips with different page sizes are
attached, a smaller later chip replaces nand->buffer with a smaller
allocation, causing subpage writes on a larger-page chip to overflow the
buffer.

Since only one chip uses the controller at a time, retain the single
controller buffer, track its allocated size in nand->buffer_size, and
grow it via devm_krealloc() under nand->controller.lock during
ma35_nand_hwecc_init() only when an attached chip requires a larger
mtd->writesize (serialising reallocation against any already-registered
sibling chip).

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6968
Cc: stable@vger.kernel.org
Suggested-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Keep a single shared controller buffer grown via devm_krealloc()
   under nand->controller.lock instead of per-chip buffers as
   suggested by Miquel Raynal
 .../nand/raw/nuvoton-ma35d1-nand-controller.c   | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..b11833638e9d 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -102,6 +102,7 @@ struct ma35_nand_info {
 	struct list_head chips;
 
 	u8 *buffer;
+	u32 buffer_size;
 	unsigned long assigned_cs;
 };
 
@@ -238,9 +239,19 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 	struct device *dev = mtd->dev.parent;
 	u32 reg;
 
-	nand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
-	if (!nand->buffer)
-		return -ENOMEM;
+	mutex_lock(&nand->controller.lock);
+	if (mtd->writesize > nand->buffer_size) {
+		u8 *buf;
+
+		buf = devm_krealloc(dev, nand->buffer, mtd->writesize, GFP_KERNEL);
+		if (!buf) {
+			mutex_unlock(&nand->controller.lock);
+			return -ENOMEM;
+		}
+		nand->buffer = buf;
+		nand->buffer_size = mtd->writesize;
+	}
+	mutex_unlock(&nand->controller.lock);
 
 	/* Redundant area size */
 	writel(mtd->oobsize, nand->regs + MA35_NFI_REG_NANDRACTL);
-- 
2.56.1.987.g2ec0ab4260-goog

