Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650815;
	b=LwHtkHIY6rfEOmLZvPjcndxn8Co3uBrSv0u20YnIOg4ETKX1trBpVemRawDEoXkJwNQC
	 jekN7yrFzhFAX13lef2xHgAa2F0O51zV87RFtUEsRz/lJYmRzo94qRSgk2OtjrfgUozj6
	 zuNoVXVAJMl9kKQ6IrgQLB47RgUAdF4gQiDut9P58EKztC2y1v1OIE3atGfY94uqsuD8Y
	 mDkcaNqTAuexmXZfVgHn9Ky5M8c0QHEMoz1R9Ba4Aplr1+jfbgiqFA/FTbkLpIJEv1p43
	 SsQBhT/2Ry6oQ/zAorzPwshY3pDsQUscDIgqSfTWRFWw7abBlYe71jVHlGTmvr9suGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qwtvrv4CbJrQvD3PY3zL3/XuxbVvuB6P3z/43bXlbRc=;
	b=4TYWnbZXbB9CscCgbjQ4TMzbh+yHq68QWp4xY3UtBym6lhdtQX+FC1DfEhgoEKhLJJeL
	 S1ydQ2eM72THiRK0c4WQLc7CEfQtGvb55/4YB4JdNGSDZMcSfbYnNQo/+Tmekk1ZANzwh
	 4iHU700ZQxTkj4p0KWChnHojNSbmRjbmCvDJ38X2l4c1Kv1F/HR3wxcjt2bEsksmPJsWm
	 B9SEZrvrwS6mKAzdcyBWX6ByRfRFcsfGPcNfC7dOM6MyXWH2F+zNDmInd8T1n2ya7zk6B
	 fkNcYA90D6wniy5+T9wu4qowQNQPshpDBgs6CxIH90SVFe2dbhhca6a286dFXgDG4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRslgBep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756B6606A69F;
	Mon,  7 Dec 2026 13:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TRslgBep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A2FA1F0093B;
	Mon,  7 Dec 2026 13:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650815;
	bh=Qwtvrv4CbJrQvD3PY3zL3/XuxbVvuB6P3z/43bXlbRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TRslgBepYyxUddEVVAfZbYUqKIAcjTbVAq7YpUhprxN/8scn91FkOM+AZsi8D7C+b
	 bHSfN3CE1RqZ3LXuDjKCiY0D4luTjbKBMKzSE3C/rylHNa1F8NYFImeBuwyFyXieg8
	 Eg1tSmN0EO7h2v3Kyl22Zm18ULNs0uBzKIhLZ5+7jEPC838jN5vxUu3/JKDfZp9gXT
	 C8iVltqiem44H9Il4L8N4TxDK+vIXv5De2JPmcbn+/b/QneC0oU6nj7E2waFczQeZS
	 aCLdX7aMK08WSfZkPUiv7bHiZp32NU7rh2U5uz/TioyYi0hjvHSwehuT0lPOn0cBQy
	 VU3IXL+Kr5H6Q==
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
Subject: [PATCH 03/10] mtd: rawnand: ingenic: Bound byte offset in jz_nand_correct_data()
Date: Mon,  7 Dec 2026 13:38:56 +0000
Message-ID: <20261207133948.3527519-4-lee@kernel.org>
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

jz4740_ecc_correct() compares the 9-bit Reed-Solomon symbol index
against params->size before jz_nand_correct_data() converts the symbol
index into a byte offset via index += (index >> 3) and accesses both
buf[index] and buf[index + 1].  For symbol indices 455..510, the scaled
byte offset reaches or exceeds params->size and reads and writes past
the end of buf.

Pass params->size into jz_nand_correct_data() and validate both index
and index + 1 after computing the byte offset.

Fixes: a0ac778eb82c ("mtd: rawnand: ingenic: Add support for the JZ4740")
Closes: https://sashiko.dev/#/bug/linux-69d03736-6f5e-4da8-ae81-27eab029e783
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/mtd/nand/raw/ingenic/jz4740_ecc.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c b/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
index 54e377754a6c..9f91ac150945 100644
--- a/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
+++ b/drivers/mtd/nand/raw/ingenic/jz4740_ecc.c
@@ -96,22 +96,26 @@ static int jz4740_ecc_calculate(struct ingenic_ecc *ecc,
 	return 0;
 }
 
-static void jz_nand_correct_data(uint8_t *buf, int index, int mask)
+static void jz_nand_correct_data(u8 *buf, int size, int index, int mask)
 {
 	int offset = index & 0x7;
 	uint16_t data;
 
 	index += (index >> 3);
+	if (index >= size)
+		return;
 
 	data = buf[index];
-	data |= buf[index + 1] << 8;
+	if (index + 1 < size)
+		data |= buf[index + 1] << 8;
 
 	mask ^= (data >> offset) & 0x1ff;
 	data &= ~(0x1ff << offset);
 	data |= (mask << offset);
 
 	buf[index] = data & 0xff;
-	buf[index + 1] = (data >> 8) & 0xff;
+	if (index + 1 < size)
+		buf[index + 1] = (data >> 8) & 0xff;
 }
 
 static int jz4740_ecc_correct(struct ingenic_ecc *ecc,
@@ -151,8 +155,9 @@ static int jz4740_ecc_correct(struct ingenic_ecc *ecc,
 		for (i = 0; i < error_count; ++i) {
 			error = readl(ecc->base + JZ_REG_NAND_ERR(i));
 			index = ((error >> 16) & 0x1ff) - 1;
-			if (index >= 0 && index < params->size)
-				jz_nand_correct_data(buf, index, error & 0x1ff);
+			if (index >= 0)
+				jz_nand_correct_data(buf, params->size, index,
+						     error & 0x1ff);
 		}
 
 		return error_count;
-- 
2.56.1.915.g69d5ec7298-goog

