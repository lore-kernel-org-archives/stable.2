Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072114;
	b=kpy9TGtXS8vD7mCF3K1DSX2O/WjKzd6WS+j5FES8zWipBpvUyYTDHpblor7Crfj95eW/
	 lOehi38bX+el8MLZZ7TmpmjraDmjI8XS7C9yHAI2CXPUWCvuM9Oqz89mAxFU1Z4w3nKk5
	 zFw8HiUtnOjLeSEvI4lzghGKNTyH8jtks5KVP4J8SncjSW9jEadvb6BoyisqiJYYLxgA0
	 XhoX9yvyPf50WJ4cW+n51Bt0Foj3KxshnpFZz62MK7jQt6nMvr9pKlWEMRr2nXQ7cK53V
	 0a+tivjlonw/+o3LHfewKgBi0L4hAJ8oNb2Mmxtpu0stvLEJIoegYeFEE8UaKFsxTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
	b=XW5VlESJ52ru6ZiNe+mPrCK66vIzrY//q89ilcFYXe/jY6z0jaKzNBTEPPkkxSh/dcty
	 TiSo3nXwEQlVTP8uLV87VFJSKQ3lnwGEDo03yFtqFwbJWDJZTZMZITIifDaN0vbezlf3f
	 A10u1I7CQkIaI3iyag33Xes4lvJq6CdrgsASbuYKDvi1734KU7xfTdEUBiPMkj0gLoTKm
	 f7Qj6alxfCCgrFIpS/MEx5hRzaFK3qCNk/hJ6u8iTA3E3/AwtUr1ta3he4VQjWHtuubI+
	 Pj5w53XXtGXpQeDG6dASwmwfbSfd9/ZheamEbMD5uTjewCnENgXuX3CWziM9LlTDBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joKjFRT2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC31606A680
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC31606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joKjFRT2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so979346f8f.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072113; x=1797676913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
        b=joKjFRT26AxNB3fYi2n+nJ+mKAYMQrjzvJFHKDm8Kk6ejH0vh48N1YgP+25Q2Zj1vr
         asv7QLZ7LeDpEAoB1gCDfH4IBtydqbGGuz0TwVnb9+Uyft8fN5bcawRggY/jkFScJ1tH
         hrQ+0v5VHK7rwI2bY3CaGxkEJSuXJqwyDf+38lolnDx3527bKCAJKYtnmccL5A2yhETe
         a1xf3Vy7g/GXOHHSvo1vfvKIlXkOCpMzgWQBkcfHpX7+s/XPQGc5d94DFO5efdPzxVyO
         SUE3fDD/NMjGuKHdFVvi7XmZ13r3OSBGAuTL/4PDYzZsEzBszKvKbf3UOYqWL3+DIZfx
         IAmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072113; x=1797676913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VuoYTJBRgQUIqIq6b8QX2NL6k6kpH79u6SqXcuJoIt0=;
        b=PEwAR7QDmhdcLXDPID+UH/jaUtagrxjbhJ53ZTLWzHTfX0/z6MU98O3xLBB6InhgKY
         9ThWE7KlLe+RQ12Gv/elqTi7vq0fkud7aym2QkhaCFB2ApwvKGYnO59P6xlvahOQuZqp
         liD8CAnWXNZoyk//7T58/MvxxlKRCrtD8kty7mUNIN/XSLbvxGjdgm2jj7eCjRfpklNI
         lJi6zq7RjY7fuzBWJ/C4usyTKjnGuEnVi5qzLBq97FCPh3peEr5JFMD4I10T+M99P+sg
         +verhXmXBLPAR2MuqyUy46ECEbWk/jFF4GNjF4Ivs+k4Ma24KQahKZR5TcMHsfpIqQy/
         JTAQ==
X-Forwarded-Encrypted: i=1; AL+hErFvzNT1Jrk0KvnJDyX7Iwq7oXPxgwT3YnjUbPihg7UQdLRdBJUgPcj+bc0GxVB0tsnu5wEtgD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlXRe1gxSNYqU5sdXcxNY7QhzMHcnQeDwWWROmGbXjtZR62HIT
	cYXD4VBQmAIDVu4ORSBpzey89g8Iuh3XznpHbc9GNz0jAnMGAxR2i+eW
X-Gm-Gg: AZFdTZeUgeJuqv7di2wOWMMnWH6OPSPtZwXKFMuwhckCjppjr9j87rZ/90yCmx2t8Au
	expJQ4tlqbhKEAmWlL5Md6EHxYyN3B7/ahtkfIAG9dfsUpe94cNZ9nq2k1pAOyPMvMfMuC47Wjp
	DqszAuFSm9nF2e0OCbS8QDPvbJ2dEE5h/cZXLKG9y9PgU3mp3JJLlojyhkZG1X5KtBNM6RDrIO+
	sSz8Ft9U3usfIx6EFhk8shyVWztQyriYQ1peHkuYWJz+R1NreC8A46akbq4Myc0vepJIH+Hoc3u
	xi4hNAjhRX1HWask51FF+1jcI4SR4HFjfiww/GCFClAg2GCvButgjVxZGumBplb7RiiW1EvyyTd
	dTjHSvSmGjxOI5SpEjqwQNqqzTZyZ1cMGR+zPbgzANmwbqSReipbIlCEWzrqvKGLi+1VvXsSXqA
	YEXHxJxIRx481XwgcZyWcpLG/H1Ug9c6IMbPgHZpPjLSeCDJjLyyOR+IUiJ6z8IYgiKdcjgZl87
	QvggseUOGNmulWIdpr/hzUOthSyq9LzVbGdXs5vxTwxqt6t5eRaQW+NuwnPcDOU+hUnjjlBB+bh
	c8VKrbNeP7lOllcDGyKudorewn3sS753dyYRmiTHD6gfIKBAmeByU12gA39d9BGxG+Tclxtz2H5
	Kv8/AvfzlIALEJ81Kuz0VMff60e4kID3jjDf1tOn2m3ZbD459NqvFTpVR6R0pYUR3iMLrummtx/
	adX9eJSVOz
X-Received: by 2002:a05:6000:200f:b0:4a6:60b2:afed with SMTP id ffacd0b85a97d-4e4e472a3ddmr2437585f8f.11.1797072112711;
        Sat, 12 Dec 2026 02:41:52 -0800 (PST)
Received: from localhost ([212.253.221.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm11946575f8f.28.2026.12.12.02.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:41:52 -0800 (PST)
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
Subject: [PATCH v6 4/4] hfsplus: stop after rejecting an invalid B-tree key
Date: Sat, 12 Dec 2026 13:41:37 +0300
Message-ID: <20261212104137.78568-5-ozgunkultekin@gmail.com>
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

hfs_bnode_read_key() still zeroes the destination and returns void
after rejecting a bad length. Its callers then search with that invalid
key and can update a parent node with it.

Return -EINVAL instead, and leave the key buffer untouched. Remove the
ineffective key_len < 1 check: key_len includes the two-byte key_len
field, so it is at least 2. Short keys are valid in index nodes, so this
common helper cannot impose a catalog-key minimum. Propagate the error
through hfs_brec_insert(), hfs_brec_remove(), and
hfs_brec_update_parent(). Also propagate hfs_brec_insert() failure when
writing overflow extents.

Restore the original comments in struct hfs_find_data and do not add a
comment to key_capacity.

Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Ozgun Kultekin <ozgunkultekin@gmail.com>
---
 fs/hfsplus/bnode.c      | 10 ++++-----
 fs/hfsplus/brec.c       | 50 ++++++++++++++++++++++++++++++-----------
 fs/hfsplus/extents.c    |  6 +++--
 fs/hfsplus/hfsplus_fs.h | 11 +++++----
 4 files changed, 51 insertions(+), 26 deletions(-)

diff --git a/fs/hfsplus/bnode.c b/fs/hfsplus/bnode.c
index d91714e97b..fd7f5da65a 100644
--- a/fs/hfsplus/bnode.c
+++ b/fs/hfsplus/bnode.c
@@ -71,8 +71,8 @@ u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off)
 	return data;
 }
 
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity)
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+		       u32 key_capacity)
 {
 	struct hfs_btree *tree;
 	u32 key_len;
@@ -85,13 +85,13 @@ void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
 	else
 		key_len = tree->max_key_len + 2;
 
-	if (key_len > key_capacity || key_len < 1) {
-		memset(key, 0, key_capacity);
+	if (key_len > key_capacity) {
 		pr_err("hfsplus: Invalid key length: %u\n", key_len);
-		return;
+		return -EINVAL;
 	}
 
 	hfs_bnode_read(node, key, off, key_len);
+	return 0;
 }
 
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len)
diff --git a/fs/hfsplus/brec.c b/fs/hfsplus/brec.c
index c56ca7a852..634023eddb 100644
--- a/fs/hfsplus/brec.c
+++ b/fs/hfsplus/brec.c
@@ -74,7 +74,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 {
 	struct hfs_btree *tree;
 	struct hfs_bnode *node, *new_node;
-	int size, key_len, rec;
+	int size, key_len, rec, res;
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
@@ -148,9 +148,14 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	 * at the start of the node and it is not the new node
 	 */
 	if (!rec && new_node != node) {
-		hfs_bnode_read_key(node, fd->search_key, data_off + size,
-				   fd->key_capacity);
-		hfs_brec_update_parent(fd);
+		res = hfs_bnode_read_key(node, fd->search_key, data_off + size,
+					 fd->key_capacity);
+		if (!res)
+			res = hfs_brec_update_parent(fd);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 	}
 
 	if (new_node) {
@@ -167,8 +172,13 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		entry_len = sizeof(cnid);
 
 		/* get index key */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC_OFF,
+					 fd->key_capacity);
+		if (res) {
+			hfs_bnode_put(new_node);
+			return res;
+		}
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
 
 		hfs_bnode_put(new_node);
@@ -248,7 +258,7 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 skip:
 	hfs_bnode_dump(node);
 	if (!fd->record)
-		hfs_brec_update_parent(fd);
+		return hfs_brec_update_parent(fd);
 	return 0;
 }
 
@@ -467,22 +477,36 @@ static int hfs_brec_update_parent(struct hfs_find_data *fd)
 		}
 		fd->bnode = hfs_bnode_find(tree, new_node->parent);
 		/* create index key and entry */
-		hfs_bnode_read_key(new_node, fd->search_key,
-				   HFS_BNODE_FIRST_REC_OFF, fd->key_capacity);
+		res = hfs_bnode_read_key(new_node, fd->search_key,
+					 HFS_BNODE_FIRST_REC_OFF,
+					 fd->key_capacity);
+		if (res) {
+			hfs_bnode_put(new_node);
+			fd->bnode = node;
+			return res;
+		}
 		cnid = cpu_to_be32(new_node->this);
 
 		__hfs_brec_find(fd->bnode, fd, hfs_find_rec_by_key);
-		hfs_brec_insert(fd, &cnid, sizeof(cnid));
+		res = hfs_brec_insert(fd, &cnid, sizeof(cnid));
 		hfs_bnode_put(fd->bnode);
 		hfs_bnode_put(new_node);
+		if (res) {
+			fd->bnode = node;
+			return res;
+		}
 
 		if (!rec) {
 			if (new_node == node)
 				goto out;
 			/* restore search_key */
-			hfs_bnode_read_key(node, fd->search_key,
-					   HFS_BNODE_FIRST_REC_OFF,
-					   fd->key_capacity);
+			res = hfs_bnode_read_key(node, fd->search_key,
+						 HFS_BNODE_FIRST_REC_OFF,
+						 fd->key_capacity);
+			if (res) {
+				fd->bnode = node;
+				return res;
+			}
 		}
 		new_node = NULL;
 	}
diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index f910699338..73c4107f82 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -105,8 +105,10 @@ static int __hfsplus_ext_write_extent(struct inode *inode,
 		res = hfs_bmap_reserve(fd->tree, fd->tree->depth + 1);
 		if (res)
 			return res;
-		hfs_brec_insert(fd, hip->cached_extents,
-				sizeof(hfsplus_extent_rec));
+		res = hfs_brec_insert(fd, hip->cached_extents,
+				      sizeof(hfsplus_extent_rec));
+		if (res)
+			return res;
 		hip->extent_state &= ~(HFSPLUS_EXT_DIRTY | HFSPLUS_EXT_NEW);
 	} else {
 		if (res)
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index 43062f056f..12e1481566 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -286,15 +286,14 @@ static inline void hfsplus_mark_inode_dirty(struct inode *inode,
 }
 
 struct hfs_find_data {
-	/* set by hfs_find_init() */
+	/* filled by caller */
 	hfsplus_btree_key *search_key;
 	hfsplus_btree_key *key;
-	struct hfs_btree *tree;
 	/* filled by find */
+	struct hfs_btree *tree;
 	struct hfs_bnode *bnode;
-	/* set by hfs_find_init(): size of each of search_key and key */
 	u32 key_capacity;
-	/* filled by findrec, reset by hfs_find_result_init() */
+	/* filled by findrec */
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
@@ -405,8 +404,8 @@ void hfs_bmap_free(struct hfs_bnode *node);
 void hfs_bnode_read(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 u16 hfs_bnode_read_u16(struct hfs_bnode *node, u32 off);
 u8 hfs_bnode_read_u8(struct hfs_bnode *node, u32 off);
-void hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
-			u32 key_capacity);
+int hfs_bnode_read_key(struct hfs_bnode *node, void *key, u32 off,
+		       u32 key_capacity);
 void hfs_bnode_write(struct hfs_bnode *node, void *buf, u32 off, u32 len);
 void hfs_bnode_write_u16(struct hfs_bnode *node, u32 off, u16 data);
 void hfs_bnode_clear(struct hfs_bnode *node, u32 off, u32 len);
-- 
2.39.5

