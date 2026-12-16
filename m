Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413778;
	b=37p/5gM1G8QRN9CXCP5vpv8sjz5M3IRcjqN9uYdpoi3fEU3XAncxtl1fOBblwfX4MwtS
	 HKOF9qhGitxOG1OkfjUTdDuEWEwEn7ZEJ0GjxrWoOy539kqQ1o7TwkhT0wWJisZ4RH4TI
	 ttBenbKXLAvPp6Z5TbkGfnuGbcQjNj6TWiwnQpE87YT38CB05zAK3jSYIdN/fTk+IVZEe
	 XUq7LHYMNA7sZtbrKz7AW/BCEJ4Ma/iFH2JWXSqoDjIZM8U1CHFhLFM4PRto0udJ7CSYc
	 3QsThFPvGCz0jXIecS1dJ/9SxfQuB/5cT9p/NXxEh+gvBK17XoCRI9wkOk2OxHcfayA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FQv1fPGZsyK1ajywhUyeAtWGm8tBQzLIKRAeFuYf+zk=;
	b=NHQHIFpesPHm0/Psp/6qe1koqiF7cvwX4Uzexgdln0a6Dq9Xixm8/w00fVKLYeAgXv4y
	 up2ZZGyrxeX4PQpIz2mNS/DuBbn5eorKPqNJ18sqFKGXn5UNeeGgj6QG+Cd+TZDJ3EP+8
	 DBwcrIyHg+8hf+uCcyUA54dUXa2bQDeLozY+2xTilXpEtiL2YnxEZkjKf73qIK9Pu5H/3
	 /OJ6aK3aP7GStSZ7odt5yD6h0KzlYpyk9LPyAjq/FSdzDmIJD3yyQBfcHsVvoqpL6BYMv
	 2MqX2//XBV+F3MF3tga2imvRakjMeFopq7wmdUCQDZuUUKxTHlnYcfLD4M5LfFt89uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkmhYLfW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE148606A324;
	Wed, 16 Dec 2026 09:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XkmhYLfW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2A01F00936;
	Wed, 16 Dec 2026 09:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797413777;
	bh=FQv1fPGZsyK1ajywhUyeAtWGm8tBQzLIKRAeFuYf+zk=;
	h=From:To:Cc:Subject:Date;
	b=XkmhYLfWLa8xOzHWvZEB7qCnVhJn4kY3i2R6EjXBHGByxEdPg/vuhMVMeNiGwwXOp
	 LwtbIWO2RIsbpJnnEHVoPB8/ONAWPH2UuJkPFWp5mCGXCwmZWPJnnoDJM37LzwM29/
	 5FBpl2duONez4+dSV5Tn4G1e3luN8BIdarTmLKB1tI3kZ2oT3gCnvA78N3A3U08K7E
	 +QL5QMUo9BA6PWMsFsWACsI/AB643XOEquO4cVo99dseLk2Ys70NODSgVn+/gYeJQw
	 M8wz36N5zxmKwWoCMFZAxnzfH6vC9y0eeq4Er/zzvbuonKk3rqL+WwB3csQdTVkfMf
	 JJzNH1r6Jsy9Q==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org,
	=?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>
Subject: [PATCH] f2fs: fix to validate blkaddr in f2fs_write_compressed_pages()
Date: Wed, 16 Dec 2026 09:36:11 +0000
Message-ID: <20261216093611.3963702-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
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

From: Chao Yu <chao@kernel.org>

In f2fs_write_compressed_pages(), old block addresses read from the dnode
are passed to f2fs_invalidate_blocks() and f2fs_outplace_write_data()
after checking only __is_valid_data_blkaddr(), which skips NULL_ADDR,
NEW_ADDR, and COMPRESS_ADDR but does not check whether the address lies
within the main area.

On a crafted image where a compressed cluster slot holds an out-of-range
block address, GET_SEGNO() indexes SIT_I(sbi)->sentries[] and segment
bitmaps out of bounds in update_segment_mtime() and update_sit_entry(),
leading to KASAN slab-out-of-bounds accesses, a general protection fault,
and a filesystem hang.

Validate every valid data block address of the cluster with
f2fs_is_valid_blkaddr(sbi, blkaddr, DATA_GENERIC_ENHANCE) alongside the
existing NULL_ADDR check before modifying any metadata. If an invalid
address is found, bail out with -EAGAIN so the caller falls back to
f2fs_write_raw_pages(), which rejects it with -EFSCORRUPTED.

Fixes: 4c8ff7095bef ("f2fs: support data compression")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/compress.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index 787fa3184c16..378718fc2a66 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -1484,8 +1484,14 @@ static int f2fs_write_compressed_pages(struct compress_ctx *cc,
 		goto out_unlock_op;
 
 	for (i = 0; i < cc->cluster_size; i++) {
-		if (data_blkaddr(dn.inode, dn.node_entry,
-					dn.ofs_in_node + i) == NULL_ADDR)
+		block_t blkaddr = data_blkaddr(dn.inode, dn.node_entry,
+						dn.ofs_in_node + i);
+
+		if (blkaddr == NULL_ADDR)
+			goto out_put_dnode;
+		/* old blocks are invalidated below, don't trust the dnode */
+		if (__is_valid_data_blkaddr(blkaddr) &&
+		    !f2fs_is_valid_blkaddr(sbi, blkaddr, DATA_GENERIC_ENHANCE))
 			goto out_put_dnode;
 	}
 
-- 
2.49.0

