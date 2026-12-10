Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910473;
	b=TR9Nr2GuVn9WI/RB9vfuhCNIy745fBIzoKdx4avxWJoB0sJN3tH1O2pWiphLUNw3AMCg
	 JUC3qhtn/HYed46vgJnLJD8+m8WN8bOeiCU7XMOpfSxvlKdnoj4HqUzJb0l7lU8xHPI23
	 B1qLrer40ExBhHvQQGL1Vpw03CmE28+QSuW0J470cEaDC+1VmnFWXVv5oJ96EKKxz6HJK
	 N+cQ7lM9hHCCYWxUyYXSMTsr5hRiaRdza/EcTLAVP8Tjtbsk5F04wNyLKfyfasaVQnJH3
	 toUawrhVb7rb5UIN57YbxuYbJ2+n2WI8fhgqIh3m0m8MV5ywzWGmV5YDqRZaE3LL+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1TKILGPSPtntJBuWtr0tGUIkcRb8UJ74NuKM++5zMm0=;
	b=JVwQx289GBh/vOhSGpEscSKWohMyzesPF8w7aIlQUeMXBirMFE+xlntaVvMmkHKM7XxC
	 p67oQXMrxVaMOr01KJZG5bCsTw0rrAUHldTsv6t+M/rzLOApZfvdx6my7VF+gaFXJ0PeM
	 jCAhecDiD72vgjH5SpnmaW8aM3TzK6OaeKgIdCT4OfAxiV2gMBPtUyZMhkO9hjYmn9X3C
	 ldN/T5+yznWYUGoTy/IpwvP/E8rzmEIMA3SK2leBt7d3jJ7Ub4IyzpnYUi9JVvde7XAVb
	 mBXe+DqKEBe1WRskF/9vZFUAttnk6+K3k5InDNoRzrJVMXpYWTBIq8CYtyqA1AqkzjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/393m/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E665A606A331;
	Thu, 10 Dec 2026 13:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/393m/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78D8E1F0092B;
	Thu, 10 Dec 2026 13:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796910472;
	bh=1TKILGPSPtntJBuWtr0tGUIkcRb8UJ74NuKM++5zMm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/393m/zqble1KT7r/vHvYT1EoHdVOjnckOUcljui9QzD9mQZ35Q0Kyf2zRCZSOpO
	 Q0Ly8rhNx3berBkxQ5rsOhwzc77KUq3+Nrx9EyE/Z9e2MCCkQQ/5phKE1yMlGkUTEd
	 Hp7sQnZDI/2vLXbXAOn4lV8yALWqOpOT1mOpoU0wcommcUIpU9s411cg3knqYKOER6
	 jAcex8FYsVhRndJGIXaZoAEJb3Mx4KxI4mrOd3RmnP7AUC+JSlJVB67u3k56sxlaUm
	 ZFlWgalV22L6SiG117OL2oDgTjSsxJJtX7A4Ve5kdHXhHLIPLsnmm/NO74kchtVlTl
	 18pj49EArDqGQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Srinivas Kandagatla <srini@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 4/9] nvmem: core: Handle multi-byte bit offsets in nvmem_cell_prepare_write_buffer()
Date: Thu, 10 Dec 2026 13:46:24 +0000
Message-ID: <20261210134717.2443039-5-lee@kernel.org>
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

nvmem_cell_prepare_write_buffer() assumes cell->bit_offset is less than
BITS_PER_BYTE.  When cell->bit_offset is 8 or greater, the carry right
shift (BITS_PER_BYTE - 1 - bit_offset) uses a negative shift count,
left-shifting byte 0 discards all payload bits (and triggers undefined
behaviour for bit_offset >= 32), GENMASK(bit_offset - 1, 0) produces an
oversized mask that clobbers byte 0, leading bytes are left zeroed, and
the payload is written at byte 0 instead of bit_offset / BITS_PER_BYTE.
In addition, the carry shift was off by one (BITS_PER_BYTE - 1 -
bit_offset instead of BITS_PER_BYTE - bit_offset), the trailing-byte
pointer p was left at byte 0 when bit_offset was zero, and unaligned
1-byte reads or sub-word writes break providers with word_size > 1.

Validate cell geometry, split cell->bit_offset into bytes_offset and
bit_offset modulo BITS_PER_BYTE, allocate cell->raw_len bytes and
perform a single word-aligned cell->raw_len read from cell->offset
(matching nvmem_cell_read()) to preserve leading and trailing bits,
zero the payload range before copying, fix the carry shift and trailing
byte pointer, and mask the trailing byte before preserving its upper
bits.  Also prepare and write cell->raw_len bytes in
__nvmem_cell_entry_write() whenever a cell uses bit offsets, nbits, or
word-aligned padding (cell->raw_len > cell->bytes).

Fixes: 7a06ef751077 ("nvmem: core: fix bit offsets of more than one byte")
Closes: https://sashiko.dev/#/bug/linux-aad5e2e4-4b14-43ee-83a5-ed1a2760358e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Validate cell geometry (bytes, bit_offset, nbits, raw_len) and use size_t len
 - Allocate and perform a single word-aligned cell->raw_len read-modify-write
 - Prepare and write cell->raw_len bytes in __nvmem_cell_entry_write() when
   cell->bit_offset, cell->nbits, or word-aligned padding (raw_len > bytes) applies
 drivers/nvmem/core.c | 64 +++++++++++++++++++++++++++++---------------
 1 file changed, 42 insertions(+), 22 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index b68217c79700..0da4c509ad40 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -1790,36 +1790,56 @@ EXPORT_SYMBOL_GPL(nvmem_cell_read);
 
 static void *nvmem_cell_prepare_write_buffer(struct nvmem_cell_entry *cell,
 					     const struct nvmem_operations *ops,
-					     u8 *_buf, int len)
+					     u8 *_buf, size_t len)
 {
 	struct nvmem_device *nvmem = cell->nvmem;
-	int i, rc, nbits, bit_offset = cell->bit_offset;
-	u8 v, *p, *buf, *b, pbyte, pbits;
+	int i, rc, nbits, bytes_offset, bit_offset;
+	u8 v = 0, tail_v = 0, *p, *buf, *b, pbyte, pbits;
+	size_t copy_len;
+
+	if (cell->bytes <= 0 || cell->bit_offset < 0 || cell->nbits < 0 ||
+	    (cell->bit_offset && !cell->nbits) || cell->raw_len < cell->bytes)
+		return ERR_PTR(-EINVAL);
 
 	nbits = cell->nbits;
-	buf = kzalloc(cell->bytes, GFP_KERNEL);
+	bytes_offset = cell->bit_offset / BITS_PER_BYTE;
+	bit_offset = cell->bit_offset % BITS_PER_BYTE;
+	if (bytes_offset >= cell->bytes)
+		return ERR_PTR(-EINVAL);
+
+	buf = kzalloc(cell->raw_len, GFP_KERNEL);
 	if (!buf)
 		return ERR_PTR(-ENOMEM);
 
-	memcpy(buf, _buf, len);
-	p = b = buf;
+	if (bytes_offset || bit_offset ||
+	    ((nbits + bit_offset) % BITS_PER_BYTE) ||
+	    cell->raw_len > cell->bytes) {
+		rc = nvmem_access_locked(nvmem, ops, cell->offset, buf,
+					 cell->raw_len, false);
+		if (rc)
+			goto err;
+		v = buf[bytes_offset];
+		tail_v = buf[cell->bytes - 1];
+	}
+
+	memset(buf + bytes_offset, 0, cell->bytes - bytes_offset);
+	copy_len = min_t(size_t, len, cell->bytes - bytes_offset);
+	memcpy(buf + bytes_offset, _buf, copy_len);
+	b = buf + bytes_offset;
+	p = buf + cell->bytes - 1;
 
 	if (bit_offset) {
 		pbyte = *b;
 		*b <<= bit_offset;
 
 		/* setup the first byte with lsb bits from nvmem */
-		rc = nvmem_access_locked(nvmem, ops, cell->offset, &v, 1, false);
-		if (rc)
-			goto err;
 		*b++ |= GENMASK(bit_offset - 1, 0) & v;
 
 		/* setup rest of the byte if any */
-		for (i = 1; i < cell->bytes; i++) {
+		for (i = bytes_offset + 1; i < cell->bytes; i++) {
 			/* Get last byte bits and shift them towards lsb */
-			pbits = pbyte >> (BITS_PER_BYTE - 1 - bit_offset);
+			pbits = pbyte >> (BITS_PER_BYTE - bit_offset);
 			pbyte = *b;
-			p = b;
 			*b <<= bit_offset;
 			*b++ |= pbits;
 		}
@@ -1828,12 +1848,8 @@ static void *nvmem_cell_prepare_write_buffer(struct nvmem_cell_entry *cell,
 	/* if it's not end on byte boundary */
 	if ((nbits + bit_offset) % BITS_PER_BYTE) {
 		/* setup the last byte with msb bits from nvmem */
-		rc = nvmem_access_locked(nvmem, ops, cell->offset + cell->bytes - 1,
-					 &v, 1, false);
-		if (rc)
-			goto err;
-		*p |= GENMASK(7, (nbits + bit_offset) % BITS_PER_BYTE) & v;
-
+		*p &= GENMASK(((nbits + bit_offset) % BITS_PER_BYTE) - 1, 0);
+		*p |= GENMASK(7, (nbits + bit_offset) % BITS_PER_BYTE) & tail_v;
 	}
 
 	return buf;
@@ -1846,6 +1862,7 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 {
 	struct nvmem_device *nvmem = cell->nvmem;
 	const struct nvmem_operations *ops;
+	bool prepared = false;
 	int rc;
 
 	if (!nvmem)
@@ -1867,18 +1884,21 @@ static int __nvmem_cell_entry_write(struct nvmem_cell_entry *cell, void *buf, si
 	if (cell->read_post_process)
 		return -EINVAL;
 
-	if (cell->bit_offset || cell->nbits) {
-		if (len != BITS_TO_BYTES(cell->nbits) && len != cell->bytes)
+	if (cell->bit_offset || cell->nbits || cell->raw_len > cell->bytes) {
+		if ((cell->bit_offset || cell->nbits) &&
+		    len != BITS_TO_BYTES(cell->nbits) && len != cell->bytes)
 			return -EINVAL;
 		buf = nvmem_cell_prepare_write_buffer(cell, ops, buf, len);
 		if (IS_ERR(buf))
 			return PTR_ERR(buf);
+		prepared = true;
 	}
 
-	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf, cell->bytes, true);
+	rc = nvmem_access_locked(nvmem, ops, cell->offset, buf,
+				 prepared ? cell->raw_len : cell->bytes, true);
 
 	/* free the tmp buffer */
-	if (cell->bit_offset || cell->nbits)
+	if (prepared)
 		kfree(buf);
 
 	if (rc)
-- 
2.56.1.987.g2ec0ab4260-goog

