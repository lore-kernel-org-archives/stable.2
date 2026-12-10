Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904290;
	b=jA3ZG004u4sa0Q5LOYIgRhGO2p4ss9v4T8Cf9Qu2O0hGSu2hjEjEabfv85DNIfixAVk9
	 aj3LvOxUu77P/g1V/SxiZa22p9xIs0wtFimn9j4cFhm2in9gMaWQ+EyD05v7iweV4VWte
	 rirsAILwJHD4qE+WgMBVwXRWBXmIEMfvTOfd2D+ETTzorSVb082IuY/l1U6eo16imKpcy
	 UsILFlFUq0lL4oCDCPMHHuLy1W3kYCiN5RZ40S83wO2GJ/744yTwDuEa72w2IckI8heEh
	 lKxIl2uJVt3Agy8lhnJXq2fpTtqHSiJM7ArISm4sRjNrrkfwrm/lzJ4/mMqdd45VTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CayQsdBQaW4JwLN9N1t4mQYuRCS8GD4dBxZqK1B9bgQ=;
	b=E29FfErl0xrWZoujkm8PE1nd3Q72U1kR+15wNEjudsl1jYGtdRWYXqBK7MgkBQd6i0JG
	 ZvgE9GfDBY5eK9e/Jpdby197Vfy+oSBql3ytZJ7Gth3hitYR+FZXg+l/5EqlfbXSRnJkS
	 sd6taoD+slSLZogY7LYGDPc4Gg7/s+TYX+RYKktByLzm/lZnwcIxX4FS9tD1k/s+Z2oM5
	 JqXzJR2xKBZH4hpxtaXTQH07OQrdWG03xGavDZDXFg0EOdgegXPNZYVPJKhn5igyV/E0/
	 4Gke7OdnVOAWGy0eWpojM4m+0FrZIhcBYZyy3fTaOS8SolCU1aDNYMhSjLaq2mZktOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNUYemgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B636606A31D;
	Thu, 10 Dec 2026 12:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNUYemgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B75D1F00936;
	Thu, 10 Dec 2026 12:04:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904290;
	bh=CayQsdBQaW4JwLN9N1t4mQYuRCS8GD4dBxZqK1B9bgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bNUYemgb7cZI7YNcRlAaMsOpXvkmYkP/nlfYCzjj1v5wsd4Lpvhf+PbzoxcX7r/jA
	 3X8gPFC0emHUvYxsF+Ah6Pjb/RxSUr38Htb+eHT6/MCIzFaG0hnCJDh1SfJ+onffp7
	 yqxB7XTgONoPtoM0Vo0vjnyuj0oDhlG5Wk5wPRQfYK9lF8WJS6gRCmTYSSe2mKgKJH
	 emgP9bsHiYYxVOVU2DcCFXtayY0rv/7aDRxDKitz4jv3LqDRPJ5pFWedOuURJ6nD05
	 9GvFcfnRfjLexphIPnBUOhP3FgYnif378RFVltMPM3ik2sVMRAREE6/+Zu1xIgWiwf
	 gPrjqUpzgmtzw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Archit Taneja <architt@codeaurora.org>,
	Md Sadre Alam <quic_mdalam@quicinc.com>,
	linux-mtd@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 04/10] mtd: rawnand: qcom: Pass raw_cw to nandc_set_read_loc() on raw reads
Date: Thu, 10 Dec 2026 12:03:28 +0000
Message-ID: <20261210120417.2190495-5-lee@kernel.org>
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

On QPIC v2 controllers, qcom_nandc_read_cw_raw() overrides raw_cw to
ecc->steps - 1 and passes raw_cw to update_rw_regs() and
config_nand_cw_read() so the BAM DMA engine reads from
NAND_READ_LOCATION_LAST_CW_0..3.  However, nandc_set_read_loc() is still
called with cw, populating read_location0..3 instead of
read_location_last0..3 for non-last codewords and leaving stale last-CW
location registers programmed for BAM DMA.

Pass raw_cw to all four nandc_set_read_loc() calls in
qcom_nandc_read_cw_raw().

Fixes: f60f5741002b ("mtd: rawnand: qcom: Update code word value for raw read")
Closes: https://sashiko.dev/#/bug/linux-1421b1a7-4ab3-4baa-b487-1c580db141ae
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/qcom_nandc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/qcom_nandc.c b/drivers/mtd/nand/raw/qcom_nandc.c
index ec561fb07d1e..cc8ceb2ed1d9 100644
--- a/drivers/mtd/nand/raw/qcom_nandc.c
+++ b/drivers/mtd/nand/raw/qcom_nandc.c
@@ -375,16 +375,16 @@ qcom_nandc_read_cw_raw(struct mtd_info *mtd, struct nand_chip *chip,
 	}
 
 	if (nandc->props->supports_bam) {
-		nandc_set_read_loc(chip, cw, 0, read_loc, data_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 0, read_loc, data_size1, 0);
 		read_loc += data_size1;
 
-		nandc_set_read_loc(chip, cw, 1, read_loc, oob_size1, 0);
+		nandc_set_read_loc(chip, raw_cw, 1, read_loc, oob_size1, 0);
 		read_loc += oob_size1;
 
-		nandc_set_read_loc(chip, cw, 2, read_loc, data_size2, 0);
+		nandc_set_read_loc(chip, raw_cw, 2, read_loc, data_size2, 0);
 		read_loc += data_size2;
 
-		nandc_set_read_loc(chip, cw, 3, read_loc, oob_size2, 1);
+		nandc_set_read_loc(chip, raw_cw, 3, read_loc, oob_size2, 1);
 	}
 
 	config_nand_cw_read(chip, false, raw_cw);
-- 
2.56.1.987.g2ec0ab4260-goog

