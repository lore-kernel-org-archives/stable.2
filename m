Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910465;
	b=bHDYfeb0RoBgOca+Edjvih2FNKOluRGLaN3KG4fWQYarEq5gT8NIAOa6gxjHk8cFYDBB
	 IaiPXP+qpjOXnIIqkwAx1O7znf6xqg+NY8SNOGMugakYvo72cZroo+TdHXACL3/eliKZl
	 APZeuz/qTTnHeZlYPeIy8xkJ6rkUHKBbTv1CVIiyBuO4Db/a9CmtrlUaSCE3BMh1oHCbv
	 /lkWZlInhHmLF+Wk9J4maiD04POcQ3zKc/wMD77xXB/igehjeRZSOIKdAR6f0J3bC9m5O
	 3/bOE0ZII1d345t0ivicV3OVsvflFSHqvLBSZqLauBY/lAnCjclsIybwCxNfAL2FoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FSo/3hNXJOCQC9gIkG87C6YigWr2pM7WBirZqE1MCKo=;
	b=iu4mNpb4DDvlhT7z0xx2GADV1LsI2P4lfe+ddh63AZ1932hh4gPeWkE0JzJPLMtcgY6D
	 GCHudfye57NSBQTafMniM6UasZVPWWMcGBaJkoL+m8hsffIoUYwx6ggwnM+nR/rWpXu6V
	 NUZimvE9QVtQUImXEnzftR8HcrRmbODPQ46pRTrxqW/n1sXtFynr1S5IGIxZWb4xHpM1r
	 WDBrnX0UnezQguKH+iOuWFPycwAkFiTK98RooJQ4TTp3aZJxfqbPapLphuLiRdVCfL6yg
	 dWOpo68+eYIx8Hm+TWr5CdjngkEMJTIhmrrO+FBpBZB4NH9zuH9LEWrQ7qOvb6f1TEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzoMUH6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0C9606A31D;
	Thu, 10 Dec 2026 13:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzoMUH6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285901F00A07;
	Thu, 10 Dec 2026 13:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910465;
	bh=FSo/3hNXJOCQC9gIkG87C6YigWr2pM7WBirZqE1MCKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JzoMUH6A8yTyXrY8EALBuajrtWB2A43YwL7V8h0nHyHEEvKnb8/D0+95pu8ERTiJF
	 oxgpDlU8mvz85qyxwsvGpzB93nlmLVJxZpHD/2NEdegZKSyCmdLFj94YNRjZT9ErJV
	 xQONgWHlT+onqRqfU5W/V1+oSE+hVwNa+HfbcvY2T8BpzjGCq5Mk36MB5g1uIOiT3Q
	 DL6S0kAjtMMK+LZ+Xb9FLd8HSUT3USQmsL1iFjECMqQ8PkqON9dSFgQwqt/xF4WtYm
	 5tHdZ3cHJhoWynNQARWc0wILgWeFQ2MKa6lJBjCY0SSmfG/NnYPZoAZT7nUjn+s3r9
	 ZNAbm5rmE8qgg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>,
	Freeman Liu <freeman.liu@spreadtrum.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 3/9] nvmem: sprd: Avoid out-of-bounds read on partial writes in sprd_efuse_raw_prog()
Date: Thu, 10 Dec 2026 13:46:23 +0000
Message-ID: <20261210134717.2443039-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210134717.2443039-1-lee@kernel.org>
References: <20261210134717.2443039-1-lee@kernel.org>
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
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Baolin Wang
 drivers/nvmem/sprd-efuse.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/nvmem/sprd-efuse.c b/drivers/nvmem/sprd-efuse.c
index c4d242326808..7eebbcaf2527 100644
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
2.56.1.987.g2ec0ab4260-goog

