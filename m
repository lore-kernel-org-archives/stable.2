Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286384;
	b=jRilZQUjAms1vaDiZrkcZylLcKeVp8Jn9I2Nzs4biidgxYQE0CyBAe/KzgqescM2nRHO
	 Rr4/+mtd1QSU94uv/77MRqhdoN1OrRmDWW/8ir7Mb6mzEOrECDBWSSCa98HQTOocX7gb1
	 gfmJSFG7SDtM1BlWtL0il0uI7gOJoBq8W4e8jNJB/9wyaV3efRiQH/Smd5uoNvq2Welm3
	 xo2OuK7WM7mNEhwUZ1nwEPRa66FV++jj0xIKVHm0gBCEgLK1r4sfzqAEKced4dSWwP5UT
	 mJNUyyr0/JIfH2nfA39+kyPVeu/lrhg5MU8+MxmNhgzam3PV+vsR4zETKAcNsPY8fTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kKW92O1fJFnSaHS/PPeKcNoRmfiP5yMqp0VfuHlorDo=;
	b=qgkv3c8j05zKB7PFpatVgbmela3xulMhYwnjkUiVxpb55Nr+gd1Hb8gmqVXYHnTj3rUW
	 fyRsp0dIf/XmIeaVIo01bEQanuSFskTUD0NncvxiobfFjoag1xTDoCiFCNvLemjbLr04m
	 mliYL7e3+QQKYmjRlotkAaHsgdTQPlKulGv8JZjUC0NljApAs4uySioIW506WYZt+y/3l
	 R1wdw9lYlhnqDGBv4Mvjl3MTqwQY8u9EFeRN/tYtz8GIpibA7P6LJRpaOjpmj7XDdHTYg
	 Rhk3jOxtSWAZO8XEJydbdCwah0Gj2uN7IXEv7g3jRg4jon9XaRvIsgPCRWKWmngSaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+ZIJpZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AD9606A33E;
	Thu,  3 Dec 2026 08:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+ZIJpZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C24AD1F00898;
	Thu,  3 Dec 2026 08:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286384;
	bh=kKW92O1fJFnSaHS/PPeKcNoRmfiP5yMqp0VfuHlorDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+ZIJpZwrAEvXLGCyW3W9muwUsGF+gAPJNb8eAFn18M3by2vr8BcxAxGuhBR3kNY1
	 e6ZNYUrLmldhgADAbF3akxP7Az0Zt4m3ilyvjJLkuV4I0mBUGymaSGKLb1vEo5SO6P
	 08hwioPfZ1oC/bdo5e6pUPL/SczySkg6HbSkVhlv0xANLcb7zwtd4xDpTlEXS5cK+b
	 ++mumnHHrwNvC8g013whwGpm9D167bioHHY62ZD4m6TxaK86lAjb3YEhmvef7TrGwc
	 +wfmO+P2OXyabjVIlMVCHyCd30lU9h3m6/z6xBg1axNzA/jP5XzcBj+R3+85kTDDyn
	 62aczIj2KkfLA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Freeman Liu <freeman.liu@unisoc.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 03/10] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
Date: Thu,  3 Dec 2026 08:26:04 +0000
Message-ID: <ad902fb6d65b617d55dd5819275b60e05be82ee9.1796286324.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796286324.git.lee@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sprd_efuse_write() allows partial-block writes smaller than
SPRD_EFUSE_BLOCK_WIDTH (4 bytes) because the device registers with
word_size and stride set to 1.  Passing val directly to
sprd_efuse_raw_prog() as u32 * and dereferencing *data performs a 4-byte
out-of-bounds heap read past short buffers and burns slab contents into
hardware eFuses, while writes larger than 4 bytes are silently
truncated.

Validate that bytes is in [1, SPRD_EFUSE_BLOCK_WIDTH], copy bytes into a
zero-initialised __le32 local variable, and pass the converted u32 value
to sprd_efuse_raw_prog() by value.

Fixes: 096030e7f449 ("nvmem: sprd: Add Spreadtrum SoCs eFuse support")
Closes: https://sashiko.dev/#/bug/linux-7e0bb49f-4129-4a8d-a023-a0dbab6773f6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Freeman Liu <freeman.liu@unisoc.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>

 drivers/nvmem/sprd-efuse.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/nvmem/sprd-efuse.c b/drivers/nvmem/sprd-efuse.c
index 82995f8bce47..6b764c510d94 100644
--- a/drivers/nvmem/sprd-efuse.c
+++ b/drivers/nvmem/sprd-efuse.c
@@ -193,7 +193,7 @@ static void sprd_efuse_set_prog_en(struct sprd_efuse *efuse, bool en)
 }
 
 static int sprd_efuse_raw_prog(struct sprd_efuse *efuse, u32 blk, bool doub,
-			       bool lock, u32 *data)
+			       bool lock, u32 data)
 {
 	u32 status;
 	int ret = 0;
@@ -221,7 +221,7 @@ static int sprd_efuse_raw_prog(struct sprd_efuse *efuse, u32 blk, bool doub,
 	if (lock)
 		sprd_efuse_set_auto_check(efuse, true);
 
-	writel(*data, efuse->base + SPRD_EFUSE_MEM(blk));
+	writel(data, efuse->base + SPRD_EFUSE_MEM(blk));
 
 	/* Disable auto-check and data double after programming */
 	if (lock)
@@ -336,9 +336,15 @@ static int sprd_efuse_write(void *context, u32 offset, void *val, size_t bytes)
 {
 	struct sprd_efuse *efuse = context;
 	bool blk_double = efuse->data->blk_double;
+	__le32 data = 0;
 	bool lock;
 	int ret;
 
+	if (!bytes || bytes > SPRD_EFUSE_BLOCK_WIDTH)
+		return -EINVAL;
+
+	memcpy(&data, val, bytes);
+
 	ret = sprd_efuse_lock(efuse);
 	if (ret)
 		return ret;
@@ -360,7 +366,8 @@ static int sprd_efuse_write(void *context, u32 offset, void *val, size_t bytes)
 	else
 		lock = true;
 
-	ret = sprd_efuse_raw_prog(efuse, offset, blk_double, lock, val);
+	ret = sprd_efuse_raw_prog(efuse, offset, blk_double, lock,
+				  le32_to_cpu(data));
 
 	clk_disable_unprepare(efuse->clk);
 
-- 
2.56.1.911.g883d8bcb20-goog

