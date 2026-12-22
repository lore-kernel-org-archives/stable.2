Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957453;
	b=0Cg0E46m+8BEY1vZFVWV/SdIUt+m5FuAXG9OjofKaAlHCRFNSGxwisXGQXOi5zSwGShg
	 YXLi1iRKYNGjrY5VROLvNE/uX2oXu6afAurJUn59itHeStuUnf7igBcWC92xuDQq+tCDH
	 1XKyiJsKQZ8++P2EGDYmGDpIY4DyCV5YZs1aWvxuB4JGTO3fyP5zo7K01eAXFRlVh9O5u
	 WkFbHMuBKSY89wG3UQxsws0f/mUpyaoy7YFODL3wkoo7wABcBbP3GHqVOkaNmk9dH2o5l
	 gn05YGsuFgcV1A0slhddvwWfYcN54MGtnIzXaNB0wbKgI6pA4CSP37PP3iPL1uhlAww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=ggnYQWQansruVSV4d1YmRhcdrCrOnshkqpW44VBxwf0qWQw7M5Yy2ms903thqed75mBd
	 Ylj50q8xM6+WF2J7s8wfTJOoKvzzYZ7XF57/Hy2LL2a5LaGqflxCwbO9GjJ4zpU33qsoh
	 M6LuAZA4LEN4bfARTrfJawG+d0WxiUpgMYtnzWVkQKUOZ8LoMxIvoaGbn5YRUNnGdkqLL
	 NsiBnvxbOrsq3i8laiu2btZtukOvIoEIkzUqAy7flK0zGHA4yTuKcZIvumpMKUbAB1ilw
	 aabAKRIs7QSmKy31NcrPeRCMHHJtrV/9v5vTL9I/U3cgOefs7auwt2e0TL9zT/tMb9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBZXLWWb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61FF9606A333;
	Tue, 22 Dec 2026 16:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eBZXLWWb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957453;
	b=RPvu/OtecKALA4MdlbYBUCcE0l3Zx3pl3UGNcf5KO2IwPjHWeE2ZhcFECa22Ves64CAk
	 aemB3sI7F1o+Xcla283qzN4M3slqUlOsmCFzozaPNxzhoWoz7+qea/erLtY85BNyUuvOV
	 HmKT0Zl71zc3XXeM0SLQWg57ci5Qa+AIMpqpjQ2Vp668usctcezUfpPjS4drPSllnIqBo
	 K4oKCuTSCyCBZICr7oE9WUg7JH4uHBQmBwXM0vvwG/pOtKcE57xFVFnSK48SGRU9J6+Al
	 H6pdxO+c1KlSFvB90T6tf0kb8y7iOwPdE7t3mWuJ8vrvv90KR42VzFii3GYf+wvlemw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957453;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	b=IJZaUd5LM74SzwFqyTZQ/uHwPJ79YnDSum4lHEU7JeO4oc4o0ZcxYA6HYunGy7UxKJc0
	 A/AQbe1kCpm5b19OYDSnF9QUF7XkX61MDhNimMGvcFQTfb5jl77EPU8iPZep7VLl4QAiu
	 GFG0BPY6cqn/ECaPTeTq0n/EC+ggPUCOs1FJkwPn15uFGG4+4Btvjr+AnkUFrXkmLZxOp
	 1NKfrVT6d1z1gUZneVDaSRdwIqukXNVDo1/1o7Gu8H96A8em1kCnaj7Z/KzcNmhc8mAzi
	 wwtLcEQVGfUzYoHnmYRazZQR5wsRGSO9gHsQnSJCYsAFcE+3ryrF6Q1BBQQObrX8XQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F86C1F000DE;
	Tue, 22 Dec 2026 16:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957453;
	bh=4mhGzWGBhLS6WZDoSUPca7Aw3Sggx8KkLByMiXURgoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eBZXLWWbxgyxh7lY8JE5zYpzywuMBhffbanmFonYxQj5TZwy7bXzm5OOQeG738Esn
	 5p/faWBHDwX5zliPaz12aPf4/E4IpjHiTEV2soVwFkjc02nE+1+lkFA4JZDzKhraQG
	 WnThw7Fj6UT61qJJb50uQyCRObYLqFj8gl61BDCGt4BnASwpWEjA3Lr3nQx47vBYFt
	 pBiQqyOR77eSw5oQwJ/tAy89+ZcKLyGHkbROyTuDQelAXaPoSPZQqYyrtQft/RalGR
	 ueDFQGQWsmRhv63kD1oT+U/t4fMaTXjavu6Y0sPLQaEbYe0XyMm32Ft8jrv4GX3kTV
	 rp5KFhpSxcRFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E141C5690B;
	Tue, 22 Dec 2026 16:37:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:30 +0100
Subject: [PATCH v8 04/16] ntfs: allow index root resizes in compressed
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
Message-Id: <20261222-b4-ntfs-compress-fix-v8-4-5d8186590318@proton.me>
References: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v8-0-5d8186590318@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2854;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=b2cbxbtl+pjhw2AZODPjOjz7ciCe5A7WYn3jv19uT1U=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5R7fxQLbHFgfpe0/YGgotO2tVlVR6+m15RMNqti+3
 ORJy+jvKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwETcNzIyfO3asMNhlcOnhL8x
 HR3XV3IrTFvMcOnbGtY9DsdOP30iu53hf7hCiOXH8pi6klWLfe+aSgjfnCBj1nR3XtXcvYLBpcd
 b2QA=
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
index 6ab27cc1dc7..3ba1b9f87e8 100644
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


