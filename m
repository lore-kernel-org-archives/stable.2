Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650843;
	b=F7Rk6Q1FT6UTFjtd09AyFQfDLz45/AOopweBfw2F7DeEPSgGs9dNwPtgW2arn2ozEUR2
	 huIosvMQbu3H9yqvD/q4kKg662OnLhIBnTFoXyw8grdLa4FH8UQVtfZWc7oOBRXfAS8el
	 uod6DutKvLtpSyQKTtUElQAQ26clunGGQCwEwTAXYxDpYr132EG+9oVUfiCaf2/8Lo68t
	 0b0xhM/xEmjrRAhG7a4j9vkkCsR/ip9EKcdYSE/efeAzSdNs0AaIIsoAP+KORNnsqEwnq
	 9pr9o0kRgKdAMzKg+3KU0pV41wGlhwuWE/LH2vhfZ3sOU1i3KneC3PPr4ClQiSTyppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wGd7R8kjlAQmF+NsjiG/OW8VcIXkOlDl/iQxdTqTF6c=;
	b=RjGR/2jfv8zVgI8xI5g2W90SfjET++sFOOa7ecRyxj+CdDilseKqU7UkcWY2aUub+tQQ
	 fEr/rq5fr9seKscS9e2nKX/MkLpU2edAcLuP1INkHsN2z6CBBHndPrR8VLLUSxb1/gPuL
	 Eer0eMrVhoWpuZsmnRKTsw0opWGIklw314okvPVmJBneb2WLSPn3JpRxrPcUR0w1gxW4Z
	 qlCcxe3t1kNxKwFPT7LIYEL+drS0cOmG7eKS2vgDeyWyd+x+OkzoomixgTcFMDxN6gYTb
	 Vw1jlRpCfCaqBurDi5W5n9UOWvPJZxevmYrSZaLwIEzbLrkx85DG1ct66jj82d8WdWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf+4Us4y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F822606A690;
	Mon,  7 Dec 2026 13:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf+4Us4y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1791F00A07;
	Mon,  7 Dec 2026 13:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650843;
	bh=wGd7R8kjlAQmF+NsjiG/OW8VcIXkOlDl/iQxdTqTF6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jf+4Us4ygUrvnHUIClQjgH+TK1+sbL0SZsxZHjT4qqY//ri6T1yZUz5B6tDsgOWl/
	 /bcZdXnO6e3aELca1nGUSUANAJ5dhgUFKA6iI4Y2EO0cBy/TdviITe5qZ8/bNObjE0
	 VX0dEY5M5fFZCKzUGhpFhjwvvrg9sX+/fHAyuaaJGIp4EFpnbjOb5/yBM9QSCnN8gp
	 R9TUz7GVRqjqx5jFBgCgfiv3glsxIUoy+vduGuHgSCFmiqrfYLf94/a+KUfQm13J+e
	 dcAZi43pzXxfBDZKGg9yEdj01zgIzQU4/wh3c3z/0qy1Eoc6q9I6PgEkhPCZDSFCYV
	 EOcbO17DDBL4w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Guennadi Liakhovetski <g.liakhovetski@gmx.de>,
	Bastian Hecht <hechtb@googlemail.com>,
	Artem Bityutskiy <artem.bityutskiy@linux.intel.com>,
	linux-mtd@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] mtd: rawnand: sh_flctl: Reinitialise dma_complete before DMA submission
Date: Mon,  7 Dec 2026 13:39:00 +0000
Message-ID: <20261207133948.3527519-8-lee@kernel.org>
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
2.56.1.915.g69d5ec7298-goog

