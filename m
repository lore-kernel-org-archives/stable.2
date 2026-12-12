Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072106;
	b=eI/ZcBp5EDha7wTQ7s9eMd8RJJcwu4rpWIUswoIZ+qVJhdc2HlNTvuzh7LtaXbXyW7Zm
	 9oZgv7TIV/bZyRYRgKgHVBTOo5rdZI0JUvWF1KThRuxom3Ee1PoUx+aDeCbRvEikhv/IC
	 AIY0CETCy+pP9hVMKrVOQHaG0SK0JZzgcKhTrpjYRvoandGusIgJ+ha2RlyKqO/fDZT0J
	 deq40fv6oCCB6JmTldtpS5NqbFJxmekYoeRVjOnY5L8pVeEjgVrW+Whr1WS5PkDCN+/RY
	 irc8BQ6tbjU16jUPvsIsO+mFNvD8+yAMcm84FlulSNdWVXPXenUlUk4xQ8h6p08CMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
	b=iysRQSB0bCQ4r78Pxh2W0hSpKQihfwntW/shHc9iuXxSOlegxoVBJPpXrsIXm07a+uSN
	 bNzB4815W8YPSUyLIUJS4JHVG4a9jYIKuUaEoC1NMyxUy4AlZhiCrxcEqlZMieRC8/UvA
	 rDlp7Hmr9VJwkUBV46nV7vuY77MOpvFNf1PSGEJ1qUCfktCamcKDpplhUAbB7Xip6WLkn
	 kAsYPh+5qxNBtMEaFJurgM7j/1Dc1Ce4iAwkxAMjFOw/gsu5+TEzdW+7BO1X//ZoEgj5h
	 o13/lrdHSGD7FlECmbpzYLHbD1j58CR2/jrK5o+pDMycyMSvTPhusmOOiQoPxyAKw+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1W4rdn9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FE5606A68A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FE5606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I1W4rdn9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so10095295e9.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072104; x=1797676904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
        b=I1W4rdn9y7IW1Joyv0R0+JhCEKdcztZYzw+aimzUN7mfZIcbOhLKMmsomCMfiigQNr
         SVtWtHr1IRM1j9t/RTxVs0s7mGfTuKqdmSZ7lf4cHPIff+db+1Bepl23Wxz2I/a96K4w
         DuNxPu/bHeW5Vpp8jvnSX+ShFwTvyKdYuukaDBFx4f04UXyRqnU30x0ZpJswkwmMl7oh
         qRL6VAtkkjjmFtkU+YmeQiFGelQ5xKRZudVTYU5QS4nzAyrExE4I4UQjzUraY/HIkHUg
         1xZLaP6izNms46o03TU4R+vV8UP6pyk27Nlfu172JhDu3wfHhChNf/AAdn+NC03ZACcS
         XyUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072104; x=1797676904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTKEenNo4vmw/c4zCML0heXr/36wHjANJtIl36GoR9o=;
        b=1lHeeNrtPmqe7TppMDRH2lnqmTeyNKjNQp+4kni9wkDfswpLqTgfG4kjcSphyjX7ST
         eAjxM/LITbzQbDoJ5ogrIuwE4LeDLzGEr0m//zh5zGJz0qHIQZv5b3/W1f5BFhDTX4A1
         k/PelVQwdvRZongBu3KcxdhRkYZA8oFYFZF3Vxd6cV/qBV2xlmdIq1/5BlohF3xrWrzj
         Dlx7D4lSo7YbpxgDKFpx5G18cqP/HreEmHjHT5cVC/uHwbprsasiNLeIMavwVG1DRm7U
         iKghTWcePT893dzE8ski1/E2nEZUpB1IdoKN5H6l+Wamu5yzwHsX3NOoUu6Zd3QufqT6
         2iaw==
X-Forwarded-Encrypted: i=1; AL+hErHK82kA5G/L3goEjl289e9KZlVWlJS+z4Gb3SYYd7cdpS4xvNN0rxZOzGh/vNQXfjdPD2BUtrg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/T5lxQc5cfkVT3CyMfbTTAF5wlHnP0jVI2L1MoTV0lEkX3D8oT
	vkv2/DlPfV1vZWRGEZbqa3HL/jtwAG7oiX7FiNM+/xWtE3PsXKWP7Nfz
X-Gm-Gg: AZFdTZd48eaTqMrHBZeJyd7sEDDUvPnk7Ifhz2sMWIUe+V2EztMGDM76yIuRugkYdE2
	NHyKJbeQ8/L9qwJsNKxN3UqjSV28f/f0k7c+PsUFUA97jOKQZt4I3ggmm9vtijFssKJog6XYP3t
	5osTaACiaTR6cu4LAUEF0XfCrDJOkXIWQ/SwVpbkkaNg4mtG3AVzC0qzG2ySiisi908UIrOG0uy
	dURa1DOFsPGRt7G52eq0tywQ8ZUiHjiQ63Pk6u75Xg/oFOGkx0bY3RfxdMr8EJKqy5U+oQnpuvy
	cYsM3S0nU/IByiavaN2mUJ2tuIUWsC8kdL+hWMNLtkdVggr9gpWt5CcishhuanBbV+802ZjLZQa
	Y3/NiVpkK4Falbmprj0oqlDHuIgmn2WVgC+KtCroXqSsAvVvuCWtKdaUjrnl1fGYvryf0G0HZ62
	EdFx2i8AK7VlAUA1FP3fuv+HwmFKda1Bzc28hcDC6W4qBmxYBY8wtJyBZWBNnKLQG3zwILLYW61
	k0KJf6ZNTwTKzcd/Jpgf5j1/eTKNNihec4ghLJvKq7yfUs7AHMQ+9NFrUfr2ahJvoBhdWd2mMjp
	ygwXlP4qG/gcVsEDTCK1+s+8T7Gg45qAMlV45wgwpWf8xyOzDZ5GPboR9zJ/Dp+CP9vjWp/ETzu
	018Ik7wmxwRc9qDSkmVYxMpx4wa+8/4PEb23yyXKtWtlhYUxaMWxu6h7G5UGB0V5CTuS2s9q9RL
	kEls7i4Ld0
X-Received: by 2002:a05:600d:82d0:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc34d1a350mr29344095e9.8.1797072104256;
        Sat, 12 Dec 2026 02:41:44 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47d8e8sm104968655e9.7.2026.12.12.02.41.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:43 -0800 (PST)
From: Ozgun Kultekin <ozgunkultekin@gmail.com>
To: slava@dubeyko.com,
	glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	yangguikun19@qq.com,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kovalev@altlinux.org,
	brauner@kernel.org,
	cengiz.can@canonical.com,
	Ozgun Kultekin <ozgunkultekin@gmail.com>
Subject: [PATCH v6 1/4] hfsplus: pass the key buffer size to hfs_bnode_read_key()
Date: Sat, 12 Dec 2026 13:41:34 +0300
Message-ID: <20261212104137.78568-2-ozgunkultekin@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212104137.78568-1-ozgunkultekin@gmail.com>
References: <20261127045416.1160-1-ozgunkultekin@gmail.com>
 <20261212104137.78568-1-ozgunkultekin@gmail.com>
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

hfs_bnode_read_key() reads the key length of leaf records (and of all
records of variable-key and attributes trees) from disk and only checks
it against sizeof(hfsplus_btree_key), 518 bytes. The destination is
always one of the two key buffers hfs_find_init() allocates, each
tree->max_key_len + 2 bytes long: max_key_len in the b-tree header
record does not count the __be16 key_len field, as hfs_btree_open()
checks (HFSPLUS_EXT_KEYLEN - sizeof(u16) and so on). For the extents
tree max_key_len is fixed at 10, so the whole allocation is 24 bytes and
a crafted leaf key writes up to 516 bytes from the image into
kmalloc-32. The error path clears 518 bytes of the same buffer.

hfs_brec_insert() reaches this with a key that was never validated:
when the tree root is 0 it reads the key of record 0 of the leaf it
inserts into, and after a split it reads the first key of the new node.
A read-write mount that extends the catalog, or an append to a file
whose extents spill into the extents tree, is enough.

Do not let hfs_bnode_read_key() assume the size of the buffer. Store
the capacity of each key buffer in struct hfs_find_data as key_capacity
in hfs_find_init(), allocate the two buffers from it, and pass it to
every hfs_bnode_read_key() call. Keys longer than the buffer are
rejected as before, and the error path clears only the buffer.

The allocation size does not change: max_key_len * 2 + 4 is now
key_capacity * 2, where key_capacity is max_key_len plus the size of the
key_len field. key_capacity goes after bnode, where it pairs with
record, so struct hfs_find_data stays 56 bytes on 64-bit.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: bb5e07cb9277 ("hfs/hfsplus: fix slab-out-of-bounds in hfs_bnode_read_key")
Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_F85118A9AFDF9B230D4E8FA672510A3E2F08@qq.com/
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfsplus/bfind.c      | 11 +++++++++--
 fs/hfsplus/bnode.c      |  7 ++++---
 fs/hfsplus/brec.c       | 12 ++++++++----
 fs/hfsplus/hfsplus_fs.h | 11 +++++++----
 4 files changed, 28 insertions(+), 13 deletions(-)

diff --git a/fs/hfsplus/bfind.c b/fs/hfsplus/bfind.c
index ca9813f58a..657f22df1a 100644
--- a/fs/hfsplus/bfind.c
+++ b/fs/hfsplus/bfind.c
@@ -14,16 +14,23 @@
 
 int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd)
 {
+	const size_t key_len_size = sizeof_field(hfsplus_btree_key, key_len);
 	void *ptr;
 
 	fd->tree = tree;
 	fd->bnode = NULL;
 	hfs_find_result_init(fd);
-	ptr = kzalloc(tree->max_key_len * 2 + 4, GFP_KERNEL);
+	/*
+	 * max_key_len does not count the key_len field at the start of
+	 * every key, so each key buffer needs max_key_len + key_len_size
+	 * bytes. search_key and key share one allocation of two buffers.
+	 */
+	fd->key_capacity = tree->max_key_len + key_len_size;
+	ptr = kzalloc(fd->key_capacity * 2, GFP_KERNEL);
 	if (!ptr)
 		return -ENOMEM;
 	fd->search_key = ptr;
-	fd->key = ptr + tree->max_key_len + 2;
+	fd->key = ptr + fd->key_capacity;
 	hfs_dbg("cnid %d, caller %ps\n",
 		tree->cnid, __builtin_return_address(0));
 	mutex_lock_nested(&tree->tree_lock,
diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index 3a1a1fa6f2..144348bdbf 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,7 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			u32 key_capacity)
 {
 	struct hfs_btree *tree;
 	u32 key_len;
@@ -84,8 +85,8 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off)
 	else
 		key_len = tree->max_key_len + 2;
 
-	if (key_len > sizeof(hfsplus_btree_key) || key_len < 1) {
-		memset(key, 0, sizeof(hfsplus_btree_key));
+	if (key_len > key_capacity || key_len < 1) {
+		memset(key, 0, key_capacity);
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
 		return;
 	}
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index f416e562d4..c9fb6873ac 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -148,7 +148,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size);
+		hfs_bnode_read_key(node, fd->search_key, data_off + size,
+				   fd->key_capacity);
 		hfs_brec_update_parent(fd);
 	}
 
@@ -166,7 +167,8 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -464,7 +466,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key, 14);
+		hfs_bnode_read_key(new_node, fd->search_key, 14,
+				   fd->key_capacity);
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
@@ -476,7 +479,8 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key, 14);
+			hfs_bnode_read_key(node, fd->search_key, 14,
+					   fd->key_capacity);
 		}
 		new_node = NULL;
 	}
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index dd8f717943..3d33f2df0b 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -286,13 +286,15 @@ static inline void hfsplus_mark_inode_dirty(struct inode *inode,
 }
 
 struct hfs_find_data {
-	/* filled by caller */
+	/* set by hfs_find_init() */
 	hfsplus_btree_key *search_key;
 	hfsplus_btree_key *key;
-	/* filled by find */
 	struct hfs_btree *tree;
+	/* filled by find */
 	struct hfs_bnode *bnode;
-	/* filled by findrec */
+	/* set by hfs_find_init(): size of each of search_key and key */
+	u32 key_capacity;
+	/* filled by findrec, reset by hfs_find_result_init() */
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
@@ -403,7 +405,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off);
+void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+			u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
-- 
2.39.5

