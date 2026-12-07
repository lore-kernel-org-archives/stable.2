Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650830;
	b=1aKbzObDQm566Ln8GfASOyWbg8zdSk6tAIB1YM08RgPsimFF2UhGRaRYTDrf8xIHxpqE
	 5mQnMG/jWPkJXsMzcY9fDdwypEyrelBaDatpWh2PptpWHJ4bFWKImoSyoHCWT8ckQUr1p
	 2lnrFJ6DQzFPAHVIIrKARtxY5FwuK0g5AQAAiloOUPaTYu0AXSPs0+hzzAx0/23VFh1Ge
	 lPvLmukDbr6FE8qDxOcyKsEkQZffCVE5Q6UorjmFHEcQpwqSnhHUtPZ2te7t9ZDic/l9w
	 dLiJGXWdaDLvDs5bhqCruOaSJ895SW4jPD3c0zRgJBRJMifpC+r4Bo0gbg8JlGa/5rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+GMLPyjeThfcOStxVHQR7j1NXBarNlf60btdGutVz9Q=;
	b=N42Y1CUwhdo4l7DBWe7a/bOHfH5Gg3/rMsxDup6JWFeoHNpvAEyDSKvBh94Tf2kiBN7G
	 43mRkB2IOnVLElZV5Q4vMvMdH7nCvUEgceQPMlJfGc7Q9CrdF5jWvhLnocuKe/AbXtSZr
	 YXyYWTF62rueO4BHuenwyF5I0ZgU/TOlRnLuEZca+gUh2DCTukyjFsKl8pOv/nhoFqBdS
	 dE69MRym0K9SV7hT/1LcVgablviEiS6LbnL9LbYwl5vbbyf5djcUeUCaeYXaqvCGudqJX
	 /Gn5dijjOx+vQIaiDmR96B0UnGNTOuqHDK1RM6q/fAkL0Fcnr2lK9oBblTC82AHgFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaJcgjHC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2394606A330;
	Mon,  7 Dec 2026 13:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaJcgjHC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DE31F00A11;
	Mon,  7 Dec 2026 13:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650829;
	bh=+GMLPyjeThfcOStxVHQR7j1NXBarNlf60btdGutVz9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VaJcgjHCwL0XlXMFrrEe35aodeQqO9nl+3Ff8k0iFuqWJe8G3ei0y/IMgiTdiz2CL
	 zUVXZ00cwm+NOh9dMNY8vvnPT/XKLNZvI8XFwjmB65MV4//HP+La+0pHwKlngH4YzH
	 pACk2yZsBkSBF1gAyZ0TYlRHqqSwe2YzE0vvAQaozmpbdgGZvkLNUGhgWh44+u93eL
	 7bibRFXoBvGUDvm8fXzT/bi/5TT6CYDFGxO+R2bjInikMjZbeMdZstohAOZezHt1AT
	 ZS3iuAVyCbAWIFVpyZF+L8YJXsI6FWmljjO596X9tRGEZlkFEAUpwV9nbZwsQCEAf/
	 YZn6D0GKjFkOg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Gabor Juhos <j4g8y7@gmail.com>,
	Archit Taneja <architt@codeaurora.org>,
	Brian Norris <computersforpeace@gmail.com>,
	Stephen Boyd <sboyd@codeaurora.org>,
	Andy Gross <agross@codeaurora.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
Date: Mon,  7 Dec 2026 13:38:58 +0000
Message-ID: <20261207133948.3527519-6-lee@kernel.org>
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

When copy_last_cw() or qcom_nandc_check_flash_errors() fails in
qcom_nandc_block_bad(), the error path jumps to err and returns bad
(initialised to 0), silently masking I/O failures and reporting
unreadable blocks as good.

Return the error code directly from both failure paths.

Fixes: c76b78d8ec05 ("mtd: nand: Qualcomm NAND controller driver")
Closes: https://sashiko.dev/#/bug/linux-5c98cd9b-9ee0-4378-82b8-df32f8eeaf66
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/qcom_nandc.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/qcom_nandc.c b/drivers/mtd/nand/raw/qcom_nandc.c
index e3e5fcec8166..cf6409280f6a 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -1030,7 +1030,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	struct qcom_nand_host *host = to_qcom_nand_host(chip);
 	struct qcom_nand_controller *nandc = get_qcom_nand_controller(chip);
 	struct nand_ecc_ctrl *ecc = &chip->ecc;
-	int page, ret, bbpos, bad = 0;
+	int page, ret, bbpos, bad;
 
 	page = (int)(ofs >> chip->page_shift) & chip->pagemask;
 
@@ -1045,11 +1045,12 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	qcom_clear_bam_transaction(nandc);
 	ret = copy_last_cw(host, page);
 	if (ret)
-		goto err;
+		return ret;
 
-	if (qcom_nandc_check_flash_errors(nandc, 1)) {
+	ret = qcom_nandc_check_flash_errors(nandc, 1);
+	if (ret) {
 		dev_warn(nandc->dev, "error when trying to read BBM\n");
-		goto err;
+		return ret;
 	}
 
 	bbpos = mtd->writesize - host->cw_size * (ecc->steps - 1);
@@ -1058,7 +1059,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 
 	if (chip->options & NAND_BUSWIDTH_16)
 		bad = bad || (nandc->data_buffer[bbpos + 1] != 0xff);
-err:
+
 	return bad;
 }
 
-- 
2.56.1.915.g69d5ec7298-goog

