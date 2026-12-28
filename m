Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798472850;
	b=OxZBotZmmk8hEureptZH7qF5UK+WGp4hvJDfjy8pyTaegiCqGrVqE3TD/wQ+57RJqpfn
	 rlRU00Wbf6LeBmIu1ghsHfHDrgw3pI4EttA630dzoJ1rNbNS2tmksfDXgFcTGZ8mFNYcX
	 Me9ffUraJY8w1Y+w3PCfp73K59dlmIGBcWKvOg0sJ0/g5tyAVIwsOV8hk4xB05sNbLSMt
	 SMVfrChld21U3jKjMvNW8lfCjJzCBaESHtXJoG3GjzMPyiAt+eNLGafvapx0WCg6GQ/6s
	 w1MFDJgft0DhjG/dTFtuB+A3D+W8xNg/A5jY98dn9FXjg5RGIIhkAhOTjJ5BT2jZOZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472850;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKsku0eTVhR5KgWaLayUye9P7tttptZ9bXpBRdZc+BM=;
	b=3zcqqkmwh6S9UnsDDZ2NenNUaOyuvAMRKZ5PeJoGKx9UbK1AXumg0Z5oW+GcWvYkNr9B
	 0H0cSKfVtM11swZb5R5uRsYLYGjfe2GCRk8N1VgYqlXuDlX+1r1Kg2TBYeIIgsoir4V8B
	 BkkttYMPXQvStUw1sY7AjnfWGn7Y6OJ3dUEkru2Du71fwR9xnZf3A30V1OxIe8nlKexuG
	 CeaAFrg3U8zRA8c4jWReRBMfYEAjS2AuT1UgTqw93GxjpFfn1habtIBMvsrvG8r02+/VS
	 g+wCnNPgFC6MBP7Df3SJQX83+71lJuKVEVVsC+LrFEEPzBVyR/xwNYxfia6wGiQoW7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXSJd9nM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B794C606A692;
	Mon, 28 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXSJd9nM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472850;
	b=Q8SXte/4AbUBbIw4wNKglifvAM4XPxQfkQWr0AUBCqqUZMLqDhoZW8oqTCIYmod88v5L
	 ztNF99i9Ug6nNJsHg208eWE1nCEhc/erDYWSGh21UTk1NFe2r3SVazIr2o4nmexo00uur
	 Kf8z+E6Lz1JTZDhtWvWBUCBxMuUqUOEaFp5/kTsmE2MFF/5ymriQf9ebYJg4Ji+KTxd5a
	 09FqPbi5jReZtzk40CYty55cjLOVU4RthpLLRG5SlX/3GGk84UztnnWXH43KXb5NDG477
	 rGgMO2wxn1BjX0viH8iU85ty8Nc87gSBE5/jtBVkKrJ60GYkFV0Ud/62pcOkHmv90PA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472850;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eKsku0eTVhR5KgWaLayUye9P7tttptZ9bXpBRdZc+BM=;
	b=SR6jf3wYCOXRTUPWq6vLIC6CzmPx9xNBxEQaqh3N0CVzRzD2Zx8oWJtZTd0Z1T85qy1u
	 KOHTvnfGxsxh7qXCNXoa5xPOAb5jhQOGvyQGXr791YMrTAA9K4PIT95TAtJ2oDQ/HkLFE
	 2yz1oCcqa73bjKQHMnlfSxNNO4Xu/NYaFNtSADnHQ8KMpNpDWpyB7iPVPPs1c7vDJws1q
	 3pHYWC0R5fQJxMq0IBIQ6ojSOco2Ysxe+diHVsopqlLVYjEUXk2WpWu5YCmMpN0AF4Ast
	 u3Ys5XZF4Kk2MzMqTH3ba9ykJQeYJ5M3Zkgy9KiUyG1K6RS3ueL1bl+CUVZJcXuhwBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E7B01F000DC;
	Mon, 28 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472850;
	bh=eKsku0eTVhR5KgWaLayUye9P7tttptZ9bXpBRdZc+BM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BXSJd9nMa2aT/slNQgvozERcLvEPVJgbLyvYauMtdckdvUs70ND/7e4wa+hNf8ld9
	 8XOKys+kXnUq3P48tcUppysspEb9p6khmdEVCp4OiFSfXTS57rVbCpl0xOVU1S2ioN
	 Sx7ezbYj92axbOyvuSUuQCtq04aVJJalkS2Jox9PS7fiqB2otG7UKsRW8hZkZX1MJr
	 oEkYneqEkpC7QVxgV7eBpn+HFmIffdWG0BzZ7eHc6fa6l3QGM/shTSUauNN1hx9jQr
	 LJkQqq9krt0ZzQ4Y4BIB8UHFCyxXTu2mxX/nyQ4b0ctEHYS1xkSvPV5QlTg9i6D846
	 bWtNzc/YYhhtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6081583C2;
	Mon, 28 Dec 2026 15:47:28 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:47:29 -0600
Subject: [PATCH 1/3] mtd: parsers: qcom: Check the length of the partition
 table
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mtd-qcomsmem-80-v1-1-2c7aaee8ff16@gmail.com>
References: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
In-Reply-To: <20261228-mtd-qcomsmem-80-v1-0-2c7aaee8ff16@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-mtd@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472848; l=3391;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=SJiSWHeuy5AxMkOZiPwzb4hHRlKcYdsdCpi3XuhK2Ig=;
 b=+eb0XWOwbOtcoSsymLDxqF4B2SwiVDvn2AQHO4aEVJ9K0U2ALrfG/BDJ84IaLfzT/b2FqbNn6
 F4lVQUt5NTZBRfRH0szaUF6TrATa65bM9N1bmiLPmzPSPqVQtaQIrv7
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

The parser reads as many entries as the header of the table announces,
but never checks that the SMEM item is that long. qcom_smem_get() does
not take a length: it returns the size of the item, which overwrites the
length calculated from the table version. That size is then ignored.

The first call has already returned the whole item and its size. Use that
size to check the header and the entries, and drop the calculation and
the second call.

Fixes: 803eb124e1a6 ("mtd: parsers: Add Qcom SMEM parser")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
 drivers/mtd/parsers/qcomsmempart.c | 32 ++++++++++++--------------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/mtd/parsers/qcomsmempart.c b/drivers/mtd/parsers/qcomsmempart.c
index 5856d2c91..6d4461707 100644
--- a/drivers/mtd/parsers/qcomsmempart.c
+++ b/drivers/mtd/parsers/qcomsmempart.c
@@ -17,9 +17,7 @@
 
 #define SMEM_FLASH_PART_MAGIC1		0x55ee73aa
 #define SMEM_FLASH_PART_MAGIC2		0xe35ebddb
-#define SMEM_FLASH_PTABLE_V3		3
 #define SMEM_FLASH_PTABLE_V4		4
-#define SMEM_FLASH_PTABLE_MAX_PARTS_V3	16
 #define SMEM_FLASH_PTABLE_MAX_PARTS_V4	48
 #define SMEM_FLASH_PTABLE_HDR_LEN	(4 * sizeof(u32))
 #define SMEM_FLASH_PTABLE_NAME_SIZE	16
@@ -58,7 +56,7 @@ static int parse_qcomsmem_part(struct mtd_info *mtd,
 			       const struct mtd_partition **pparts,
 			       struct mtd_part_parser_data *data)
 {
-	size_t len = SMEM_FLASH_PTABLE_HDR_LEN;
+	size_t len;
 	int ret, i, j, tmpparts, numparts = 0;
 	struct smem_flash_pentry *pentry;
 	struct smem_flash_ptable *ptable;
@@ -80,6 +78,11 @@ static int parse_qcomsmem_part(struct mtd_info *mtd,
 		return PTR_ERR(ptable);
 	}
 
+	if (len < SMEM_FLASH_PTABLE_HDR_LEN) {
+		pr_err("Partition table header is truncated\n");
+		return -EINVAL;
+	}
+
 	/* Verify ptable magic */
 	if (le32_to_cpu(ptable->magic1) != SMEM_FLASH_PART_MAGIC1 ||
 	    le32_to_cpu(ptable->magic2) != SMEM_FLASH_PART_MAGIC2) {
@@ -94,27 +97,16 @@ static int parse_qcomsmem_part(struct mtd_info *mtd,
 		return -EINVAL;
 	}
 
-	/* Find out length of partition data based on table version */
-	if (le32_to_cpu(ptable->version) <= SMEM_FLASH_PTABLE_V3) {
-		len = SMEM_FLASH_PTABLE_HDR_LEN + SMEM_FLASH_PTABLE_MAX_PARTS_V3 *
-			sizeof(struct smem_flash_pentry);
-	} else if (le32_to_cpu(ptable->version) == SMEM_FLASH_PTABLE_V4) {
-		len = SMEM_FLASH_PTABLE_HDR_LEN + SMEM_FLASH_PTABLE_MAX_PARTS_V4 *
-			sizeof(struct smem_flash_pentry);
-	} else {
+	if (le32_to_cpu(ptable->version) > SMEM_FLASH_PTABLE_V4) {
 		pr_err("Unknown ptable version (%d)", le32_to_cpu(ptable->version));
 		return -EINVAL;
 	}
 
-	/*
-	 * Now that the partition table header has been parsed, verified
-	 * and the length of the partition table calculated, read the
-	 * complete partition table
-	 */
-	ptable = qcom_smem_get(SMEM_APPS, SMEM_AARM_PARTITION_TABLE, &len);
-	if (IS_ERR(ptable)) {
-		pr_err("Error reading partition table\n");
-		return PTR_ERR(ptable);
+	/* The boot loader sizes the item: make sure that it holds all entries */
+	if (len < SMEM_FLASH_PTABLE_HDR_LEN +
+		  tmpparts * sizeof(struct smem_flash_pentry)) {
+		pr_err("Partition table is truncated\n");
+		return -EINVAL;
 	}
 
 	for (i = 0; i < tmpparts; i++) {

-- 
2.43.0


