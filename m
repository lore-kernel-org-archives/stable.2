Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904309;
	b=PFKXk9I3A1odg8DMBRWGbgg+CuJs/s3zr4YeWzF9JKkge/iWlaevwJIxqLJfrhHbqKPD
	 tM/7S9i8QDK49sobwMDgYUszW2/LdaAyY1NUK5SR9Kc+TI1lrU1hy+MQtDj7/Jaw8wHf9
	 UjMzppLuBFrNrQD+NA6o0d9P9rCPmK3JH35cO7HkBl94uuXdVCI9Hkd+5JKpNYSwvbb+g
	 gkkmicpKds6ME2NA93qUJFjWODbSnwbHYBLoYCZ9Iz5OX38upsmReGdXctf9QYgggRvUj
	 rCB5+5oy/tRuz1uPFzf96CYy58gWdQ1upEHc4SVOZXk+TlFsP1CKJPTPIHRh/1ygdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wzMvtjc5u6vKDKRNe85/MVYgL3sBzVlvJZHbzWr+BLI=;
	b=gmtuRa6/RlYkuR92NTcZaVJVL80O64QdmE3Bm6mdXpId9xO5G3aAB/DEP4QmHEfxTolr
	 Wz140MdV6RKoydxfgGYnuiET4Q6RJQVByuFx0OoB2U3jtqzk1gLI6o+rRMavnUtEn/dKR
	 JNYYmOmNoYHlHshhcuU636i154JQrx48FCY8MSrsEODSD1LlT8ppMzP9R0+4gmUOXRfMM
	 p/ADveat7MQB/xwKBMpuXUTTZdeeD+IOjNcB4WYYt9sr8MYGDEQWdL83ZxY5kOBB4aX0o
	 85swNF94za2JvBMIEvKsX/H8MK75gtUbIpNAuRJsOpZtXLHQLPHb6v8arFtDt4wZwhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0rm732T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1E5606A32E;
	Thu, 10 Dec 2026 12:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0rm732T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0F01F00A07;
	Thu, 10 Dec 2026 12:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904309;
	bh=wzMvtjc5u6vKDKRNe85/MVYgL3sBzVlvJZHbzWr+BLI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0rm732T389SqVdO9TYwHj1IYEMxTdODAODz8gFsEocwILMKIgT6ZVs+cGhDHKIq4
	 bbkNsTlEnCvrhAo5QUYX14vKAneMcf7wlMtQRkuuAEwLnh0BJX/GEJ4983wrGAVtX6
	 vWZrZHH7F3Wpmv77YuTtTmLpEZV3dWX1fGNT+rZf8D5g/Qr3kfNt9gI6J1S7GzQNM5
	 w4+lxATp4XzW58OOdHyLxdRKZF0JwszObfOsO1JKc3gh2HvOsJAbXTZ/Fq/6/mnE4P
	 Ju+CaNf0DPRU59J+MQINnxMhDukc3y1tlYlFIhx+SZqtLR/lCYhQaqmbPC2S9yoj9N
	 VNTMhMP1CXLHw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
Date: Thu, 10 Dec 2026 12:03:31 +0000
Message-ID: <20261210120417.2190495-8-lee@kernel.org>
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

flctl->dma_complete is initialised only once during DMA setup.  If a
previous transfer times out and its completion callback fires before
dmaengine_terminate_sync() finishes, dma_complete stays signalled and
the next flctl_dma_fifo0_transfer() returns immediately from
wait_for_completion_timeout() and unmaps the buffer while DMA is still
running.

Call reinit_completion(&flctl->dma_complete) before starting each DMA
transfer.

Fixes: 83738d87e3a0 ("mtd: sh_flctl: Add DMA capabilty")
Closes: https://sashiko.dev/#/bug/linux-af05e78f-d662-464c-aa59-1fcd5d53564a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/sh_flctl.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mtd/nand/raw/sh_flctl.c b/drivers/mtd/nand/raw/sh_flctl.c
index a6f1b2129b7f..9e209ae8c25c 100644
--- a/drivers/mtd/nand/raw/sh_flctl.c
+++ b/drivers/mtd/nand/raw/sh_flctl.c
@@ -403,6 +403,8 @@ static int flctl_dma_fifo0_transfer(struct sh_flctl *flctl, unsigned long *buf,
 			tr_dir, DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (desc) {
+		reinit_completion(&flctl->dma_complete);
+
 		reg = readl(FLINTDMACR(flctl));
 		reg |= DREQ0EN;
 		writel(reg, FLINTDMACR(flctl));
-- 
2.56.1.987.g2ec0ab4260-goog

