Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904297;
	b=hUZWTnW61jmklzv6jw/JNgAkapZOQ8kLnF1QdDRurjDKZ7OKNjS9yMrvXh6LvqjnA00t
	 nBJ6Z8rywBqtz44Sb0jkjBxmTnZeLMbDCP3oHFz87gQHFtY6qdTZQOx/G+0/+p0aLjqNB
	 z7O9rKjHvX0TxYVPFyAfiSv54HftR+dSJCHY04g865lB62Raegq1CVxs8rX0GQzF138pf
	 fXlLk/SzjM6msNdjrSQSE7fLZVMI79tJnTnxLbyPQXYGIyMP/s3TzTvskIlvNxFWrpHih
	 H36aFny/uZ3vvPZ1IVNJusSSYqilUZeErzPRIOhGp3QGvvS61oNleE4b69mgPERyfEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/FuniZrtfUtUbA45Sc52L3tIJVfhj9YCeQMM6qdpzFI=;
	b=QF7vxMIJfLpTyTp+NA50tQNUcBmmez1Pwvz9mn2lAaFp8VCPIUy6uy2uTRPrXIJHwoGI
	 HnSe6t2eH2gtZlyHgosMUngHJ/fBFjs26JSMyG1cqA+WdpzS4MyEK8BWqDeUPNsuzzNfe
	 hc8MptyipAIhMUImAb5IPWh1ZHq2nvVfJsnGbkZpYv94x/GBHT5kA0l/I+wL3fh8iKgho
	 dSkAQqXV195SE3vdwN6u62LsvYp1i3BPLBjL8bq4EdSpQIAjEbtUjvhmIEAtxm9WhsYHh
	 RI5p3LLqEfYzQFOGf1ksJi2JYwzLQ4b24e4L1k9AfDztXlYwK8i/cKX8Vfa0wCKsMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvsaRREi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8692606A31A;
	Thu, 10 Dec 2026 12:04:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvsaRREi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1AD1F00A1B;
	Thu, 10 Dec 2026 12:04:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904297;
	bh=/FuniZrtfUtUbA45Sc52L3tIJVfhj9YCeQMM6qdpzFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IvsaRREid6axt3fpzS6cDkSygzgPQaUgPDAQJMmM/G4JN8SWJD2hzd9iIglLB7Rpp
	 ZzS59/uvvaR2EHm/zNOhnr5qHnuS7zcslh9EZ3PTzejjadgU6n/sY0QZi58wl4mUWw
	 +X2U0+5ANoppLOyCa2CISIqCvArLdbEPX44Jta0+aVcCUc2LmNw0YSQGfVMiyVJvJC
	 ieMs+07RJFjZj3aWwXO59Vwdc2H7LNXIHtxVClo8Ed8KpuEBft8WEiZEHXGVZin67C
	 vgpTcr7w2kNMIQdJY73Ob5tqEJhdAjO/n4rueJiaoCw6C7FbZ0F9N6Lo68PaPI3tJP
	 aczvXqV6ho7Eg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Archit Taneja <architt@codeaurora.org>,
	Boris Brezillon <bbrezillon@kernel.org>,
	Brian Norris <computersforpeace@gmail.com>,
	Andy Gross <agross@codeaurora.org>,
	Stephen Boyd <sboyd@codeaurora.org>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 05/10] mtd: rawnand: qcom: Propagate read errors in qcom_nandc_block_bad()
Date: Thu, 10 Dec 2026 12:03:29 +0000
Message-ID: <20261210120417.2190495-6-lee@kernel.org>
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
index cc8ceb2ed1d9..21c8479fb910 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -1032,7 +1032,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 	struct qcom_nand_host *host = to_qcom_nand_host(chip);
 	struct qcom_nand_controller *nandc = get_qcom_nand_controller(chip);
 	struct nand_ecc_ctrl *ecc = &chip->ecc;
-	int page, ret, bbpos, bad = 0;
+	int page, ret, bbpos, bad;
 
 	page = (int)(ofs >> chip->page_shift) & chip->pagemask;
 
@@ -1047,11 +1047,12 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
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
@@ -1060,7 +1061,7 @@ static int qcom_nandc_block_bad(struct nand_chip *chip, loff_t ofs)
 
 	if (chip->options & NAND_BUSWIDTH_16)
 		bad = bad || (nandc->data_buffer[bbpos + 1] != 0xff);
-err:
+
 	return bad;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

