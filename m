Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650863;
	b=q7GpEK0vYEBGY5cT1uNCukKQZnI2QCrbj1y1iG9GoJ1iRNTTMBJq4U272uV5J5OcMsPa
	 fbw9GiYATkS18H/N2TXD+vk8m8guu/LtqPLc7kDN1l4eVynkLJk4wFArhFat2jEutW5Ig
	 XC0GRzeon/4J0WESHTlFFgdCXRPGpeT8qLHo2ZfTBLxvEhWBG12Vx87mSKqvpXp1IATfZ
	 r+rlejtYCrnxIeAjNzBelkXRGvFujqem8RGQCRHEDm1rkYZam1T2rCZFChTZlvBte4YZC
	 5buq7hTJvS6XGG2dZeAkzxUrjfHI3tU9cHu13p2fZkJfilM/54v4nyqDk6H7OobMa4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eFZ1XT/ySDxbHYHCVY2sFSAiex1EyFsVb5WFHHM7R/0=;
	b=kx84ERz4JS1bFd9aOTlHy17pZZxQ6lWsONNK2BCUFNXH3tyP1Q3OPmYtZnydeaXutdLH
	 qCNkHcopIH47F7Ml2vp6/+AHh/gh28znV7AQF/CCGT6TMXgTZdAt/mpgX6TjWdvRjUeAX
	 opynhFrfF1iVv4PANlArWmoYAVhzYINxGs47YR92WG38qgsOqHleWot5rFi+pmWq5aV22
	 rOdR1T+iocPXhEbrRfloO39t9Ykg1Z193TPOJCn+K6Y9aFX7P2zZLVC3gEku8ncE1qZAG
	 ptpqS8zzRrLhkGbXaB7ERm0iBomznaJhUFRB7OOlwhk6HGs+sTWIEuIcxT0EohmhPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX1EElxb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7FC606A68D;
	Mon,  7 Dec 2026 13:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hX1EElxb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D78961F00936;
	Mon,  7 Dec 2026 13:41:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650862;
	bh=eFZ1XT/ySDxbHYHCVY2sFSAiex1EyFsVb5WFHHM7R/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hX1EElxb8VWXTO5fc+fz0xut8h0Ye+o3yZxzMGK4UitndleQE6QBqgqK8X1PpGkod
	 vLwqff9JQt078UY/of9TeJZ7RVq8tku64Oyx3b2PLn4kz0Td3UI1TLcCcx2omB8iS5
	 siJRkHY6LkkHmqYmGKbk4Kp57vmxYfsGLdEdVZUg1T3VRP4jIV82ouEE2oTWW92pcE
	 pUygRKPIDtTm6ueBP8q5dq+aJbqS6UtSRr14AJgS+2seGTcJBV4IOGimAlbm2uubCv
	 U3bNXcFauB1bCS7RoS/XRN+OmqNknqienvEQhSAKaZqonkgjhOjclOEDF+8uaPa3rN
	 h/VYj+fRzqg6g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] mtd: rawnand: nuvoton: Store subpage buffer per NAND chip
Date: Mon,  7 Dec 2026 13:39:03 +0000
Message-ID: <20261207133948.3527519-11-lee@kernel.org>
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

ma35_nand_hwecc_init() allocates a page buffer sized for each chip's
mtd->writesize and stores it in the single controller-wide nand->buffer
pointer.  When multiple chips with different page sizes are attached,
the later allocation overwrites nand->buffer, causing subpage writes on
a larger-page chip to overflow the smaller buffer.

Move the buffer pointer from struct ma35_nand_info to struct
ma35_nand_chip so each attached chip owns its own writesize buffer.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Closes: https://sashiko.dev/#/bug/linux-b893bc37-348b-47ad-9a7e-400a372c6968
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a36b227ddeb..a15c0c046474 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -87,6 +87,7 @@ struct ma35_nand_chip {
 	struct list_head node;
 	struct nand_chip chip;
 
+	u8 *buffer;
 	u32 eccstatus;
 	u8 nsels;
 	u8 sels[] __counted_by(nsels);
@@ -101,7 +102,6 @@ struct ma35_nand_info {
 	struct completion complete;
 	struct list_head chips;
 
-	u8 *buffer;
 	unsigned long assigned_cs;
 };
 
@@ -238,8 +238,8 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 	struct device *dev = mtd->dev.parent;
 	u32 reg;
 
-	nand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
-	if (!nand->buffer)
+	nvtnand->buffer = devm_kzalloc(dev, mtd->writesize, GFP_KERNEL);
+	if (!nvtnand->buffer)
 		return -ENOMEM;
 
 	/* Redundant area size */
@@ -527,6 +527,7 @@ static int ma35_nand_do_read(struct nand_chip *chip, u8 *addr, u32 len)
 static int ma35_nand_format_subpage(struct nand_chip *chip, u32 offset,
 				    u32 len, const u8 *buf)
 {
+	struct ma35_nand_chip *nvtnand = to_ma35_nand(chip);
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	u32 page_off = round_down(offset, chip->ecc.size);
@@ -536,9 +537,9 @@ static int ma35_nand_format_subpage(struct nand_chip *chip, u32 offset,
 	int i;
 
 	reg = readl(nand->regs + MA35_NFI_REG_NANDRACTL) | 0xffff0000;
-	memset(nand->buffer, 0xff, mtd->writesize);
+	memset(nvtnand->buffer, 0xff, mtd->writesize);
 	for (i = start; i < end; i++) {
-		memcpy(nand->buffer + i * chip->ecc.size,
+		memcpy(nvtnand->buffer + i * chip->ecc.size,
 		       buf + i * chip->ecc.size, chip->ecc.size);
 		reg &= ~(1 << (i + 16));
 	}
@@ -551,6 +552,7 @@ static int ma35_nand_write_subpage_hwecc(struct nand_chip *chip, u32 offset,
 					 u32 data_len, const u8 *buf,
 					 int oob_required, int page)
 {
+	struct ma35_nand_chip *nvtnand = to_ma35_nand(chip);
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	struct mtd_info *mtd = nand_to_mtd(chip);
 	u32 reg, oobpoi, index;
@@ -568,7 +570,7 @@ static int ma35_nand_write_subpage_hwecc(struct nand_chip *chip, u32 offset,
 
 	ma35_nand_format_subpage(chip, offset, data_len, buf);
 	nand_prog_page_begin_op(chip, page, 0, NULL, 0);
-	ma35_nand_do_write(chip, nand->buffer, mtd->writesize);
+	ma35_nand_do_write(chip, nvtnand->buffer, mtd->writesize);
 	nand_prog_page_end_op(chip);
 
 	oobpoi = mtd->oobsize - chip->ecc.total;
-- 
2.56.1.915.g69d5ec7298-goog

