Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297160;
	b=TOrAMjtUiBKddqO4n5/2mB9wlCFkGZMcMSe2xPvBtukWoAsgenOvyW/M+lUyJIpgM2pK
	 veQyIEJ0mrc/oKirOaAVqxIpvVytEGZ20xDMhsi90ygxtS2LvXsooQjSyB7xwiPvv5P+K
	 LPZx1LvXRu0nIVFqtzP3FynP5EJxiWwXAEzpVN+6/lLT39Z9dPAN27TFhY4rIFTavzR5f
	 xD7KMZg9j4bWjNnpJemCgHn9Wif6YtieXdNkkyM+PWs0Fgc225lXcHNf0PXUPthSd/znZ
	 CRO8ZmET0I8E5z0RjFgcu4aXMbVORxXFJwlM/NsMjtMZmja72i9bQbSjcziP1JFyzYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxJpYN7IhWTFQzVkWt0yCVeUPhmPmdRZnQMv1vRIfMo=;
	b=rBCR+y4J2qQSprRjm8UdeMsFCko7/Neqcc+qRjc5+elRjBgQ/fzsUbffFoqfc0zfp9N8
	 MMKt7cnj1/QY96p9VIZrivj89XMcXdeeM74zHyLq6Ca4P33oBN/SmGs+NYuD2pi3moQHW
	 v1xJh76X4V/LOTrP4wSTrlwO23/KmYf9TOGd7hjozv5PyrUp5nJGIGklKaPI+j3ahC9Tp
	 xes6tqIJZpRxNNrZP3Ay/KiODqGBygS1fb//N08xznUID+zau+JM6Z9MRRFEN0YbCmwO/
	 NgEfTIEyrgy971j6E77X/GJmpjuQuOYDDAmmqAUoEffP09zzuSlnoDnfYApeEg2kAKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPZds9o7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA399606A321;
	Tue, 15 Dec 2026 01:12:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPZds9o7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297160;
	b=KBmcsLxPMb/7TDU553BrBQ0aHBZjejfRy79VLWDniv8hVN2+UK0iMcj8HBQuSxdDfLkz
	 Skt4VLupp4H185XKLLPMDVgMfxBKYiApPk3Yhw9DQNhNKL58PQ7uAXl5GOxqTTXG5PhVH
	 co2lerLyOH8wv0q9SWexuA/X7uh3V5SHUwrfEL3MAfMCIa0NYMTOIilKOnueZX8qUSDwB
	 AoDkdKt+fs0ixteJLrXyD6nCfdSyaK4sY2S4kjAg0MLTj72i0/A/T19NZR9jAfGeqKM7o
	 uRcuWTYIr0tNP0vEDQWP3hV0rcAWQux1TY2QTV3YpEx1CnjpK//FoSJfWh1HWvMQwBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxJpYN7IhWTFQzVkWt0yCVeUPhmPmdRZnQMv1vRIfMo=;
	b=HyzivyLpH9hdJCkDcYHC4uiWfcoD9a6uzMExpKtVQigNYHIIDLoW5q0WRM2lkXS6lr3T
	 pIhIsUsX9myUTSdN24zJHlbuywkac6EYlnB1CSVUCZlgL+qtwOHm6TMhMUAxZ4LPGkqtl
	 vmyaIEqDx1pzDoRfO7oh0agrzTDxviXhbM7pw+dHGeDMFr1GgHn9GkRULimq3D0tHiYB+
	 IeZxd0KGX8T4cDA3w0nMYNNQOwcECChAZC4hzpgd2laC/9dbzwpIr2v9s3Kgp8L5Kxs36
	 k4lfjKUarZdZCVyz1FLpjbTtSD3fRUU2fNDitXesFQK7ATsC/S3A1F4p2xq7v/0VQ6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B503C1F01565;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297160;
	bh=HxJpYN7IhWTFQzVkWt0yCVeUPhmPmdRZnQMv1vRIfMo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XPZds9o78/XPcjKsuadBpTL+Mt9HHnQBOCpDl7IPnY5xNxDpY/nfPXTu33zIBWP04
	 wMVFnShBuk1/VvHjsfwWfxhKpDp85hX0xuT2Nz+6cMl/jEhJIDxIZyfUqHxWQdtIta
	 8l1R08ONyeF6prhz+eUtd9RnMv3NndoK/TPf58OOK3+NnflKcT0ib0XdxtztiRyQzJ
	 md5kRL4ob70PUxIm6Yjs0p8sH0SDfqYaPdzgbQA0VuFFpBmxi65QhOVUHKBEC61tll
	 aCZlriFT8TpfpY/dEKFxHu+hSP6wub5MDwgsProwQFiHErntuBzclKAKZbEknBTF2S
	 i1+SOQfwJL4kA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4675B53E77;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:36 +0100
Subject: [PATCH v4 2/8] ntfs: allow index root resizes in compressed
 directories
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-2-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ze7Es/20/KQUzRf94RmYd4AygqZzoN6klTkGN2g335I=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKczrV8t3HJh3nM/0j8PcPrPpCtfe7a+67eQfUaKT4
 8rAf+pPRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYSUc3wz4zfqiX72iXONS0C
 zz3WTasKVJz1493EhkdX1jxLnWGmJczw3zHxcbVa23GH2e6XktTbJ7yZs2SmR+beerFJJxYJb8r
 6xQsA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A directory marked compressed has ATTR_IS_COMPRESSED set
on its $INDEX_ROOT, which on NTFS only means that new files
in the directory should be compressed. ntfs_read_locked_inode() turns
it into NInoCompressed() on the directory inode, whose attribute is that
$INDEX_ROOT, and ntfs_attr_truncate_i_locked() refuses to resize any
attribute of a compressed inode. Adding or removing an index entry
resizes the index root, so creating a file in such a directory fails
with -EOPNOTSUPP and logs:

  ntfs: Failed to truncate compressed attribute
  ntfs: (device loop0): ntfs_ir_truncate(): Failed to truncate INDEX_ROOT

Windows, ntfs-3g and ntfs3 allow it.

Refuse the resize only for a compressed $DATA attribute. With only that
change, ntfs_resident_attr_resize() stores the new size
in attr_ni->itype.compressed.size for the compressed directory inode.
For a directory itype holds the index geometry instead, so that store
overwrites the index block size, and the next lookup
in the directory fails:

  ntfs_index_block_inconsistent(): Corrupt index block : s64 (0) of
  inode 64 has a size (4096) differing from the index specified size (528)

Update the compressed size only for $DATA as well. New files
in the directory are created uncompressed for now.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 33ce9b81ffc..607caca193a 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5082,7 +5082,9 @@ static int ntfs_resident_attr_resize(struct ntfs_inode *attr_ni, const s64 newsi
 			/* Update attribute size everywhere. */
 			attr_ni->data_size = attr_ni->initialized_size = newsize;
 			attr_ni->allocated_size = (newsize + 7) & ~7;
-			if (NInoCompressed(attr_ni) || NInoSparse(attr_ni))
+			/* itype holds the index geometry of a directory. */
+			if (attr_ni->type == AT_DATA &&
+			    (NInoCompressed(attr_ni) || NInoSparse(attr_ni)))
 				attr_ni->itype.compressed.size = attr_ni->allocated_size;
 			if (attr_ni->type == AT_DATA && attr_ni->name == AT_UNNAMED)
 				NInoSetFileNameDirty(attr_ni);
@@ -5455,7 +5457,11 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 		return -EACCES;
 	}
 
-	if (NInoCompressed(ni)) {
+	/*
+	 * On a directory the compression flag of $INDEX_ROOT only marks new
+	 * files for compression; the index itself is not compressed.
+	 */
+	if (NInoCompressed(ni) && ni->type == AT_DATA) {
 		pr_err("Failed to truncate compressed attribute\n");
 		return -EOPNOTSUPP;
 	}

-- 
2.56.1


