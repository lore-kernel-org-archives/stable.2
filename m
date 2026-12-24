Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138173;
	b=AitoTGGl8hK4K2JZXk6m693x/6XOuDfDMPofFJ1lgUc8o8EQ/FIwO0g99pP8+/zINPBx
	 R4XaQSj7yiCj0DMILuQwLKH2BalkgdNWjAtriELqRt5QzTUROOKj88rGQh6KbhGLtJJoM
	 3ntsujiBMb6XQ9gAAZq9tK4BGxmn1NfUCv0wixKpNwfl/fS29ZEuoO0QeUh6z6FxUKU6K
	 M+cbXshxtrykbrciEzws20xQqN9imrqc5BWoMz6UN847MBKsZQ7vxLkJYdQErf1ZYYHoz
	 HzoT4LqRDvG4BEC6sg3KrwYaIBFcCbv6zQFHX2VBROEs8fRWZsqSwyZnK1heTUHiDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OGB6S+VEUpLUjpO3yEJIpeohyyVJ30MyOfMR/SLQjfk=;
	b=wTitTPbK6GhFh8vcJigSieGXovpvE418M2qiZ1s5oDdXHmVRrabsm4UrMdwlQRZmlcwA
	 41/rTDp3AO3Ugf3Uwua1OJ+fb6Gh4HEtqoo043obxThXc8dfA+jhQfYrdp614lO4nXX5j
	 sRWlm/+apxgweUhuicvVrgt4nHywqJ0kvaiS5skgdI3pjtZedYQJ0sxnHv2ccJQI1axVm
	 2TWP7SulSAnoa9lHNcPbAiFhx433H7XM7rLjAlR8H+wOlESZvHjlripxCJgepMlIf5VcX
	 X5nzln7BjbBXvspaDTjhs59G9ZF76vowmB+o8M9lNg/Szd6aGwYamCv4a7HakpAXxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.unc.edu;
	spf=pass smtp.mailfrom=cs.unc.edu;
	dkim=pass header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=hgliKPmy;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6E8606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B6E8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cs.unc.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.unc.edu header.i=@cs.unc.edu header.a=rsa-sha256 header.s=google header.b=hgliKPmy
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681e52d248bso2172482d50.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.unc.edu; s=google; t=1798138171; x=1798742971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OGB6S+VEUpLUjpO3yEJIpeohyyVJ30MyOfMR/SLQjfk=;
        b=hgliKPmyy8ZsLxrudd8/zLbm70bDet4ZXPE6BtDusf8leZXT3mUpIfBLC8wTJ3WMXx
         54pM1TDmVOyNt8x2WKejncKgOHidZQSeDPIp9nYRxMCfjs2xW1sfB3AClt7cRU0za4NI
         IpWg9po9XH5JHtt7gTjG9rVwzxIRsNOvcVpdgf7TaEr7aypG63bmJnYxln2FS15ApB5e
         inPvXOO/fVaD8Zmuaty1i9BZ8O/G6tr76AawVfxMFrav3AIEWpN1OPXtpk2b2IA2MsCb
         Ok9KTPFjiAFarwFtky55meNiCjwQxLT6Z8pBc9pF9abvUMkToj59SIHpRItQ1TVb++A+
         MK/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138171; x=1798742971;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OGB6S+VEUpLUjpO3yEJIpeohyyVJ30MyOfMR/SLQjfk=;
        b=CxzLld1imiYSu6Bzh7Ue3VFebvTotQbw353RosWIvmDiEpLcZRMFPrs2s06gsOzizr
         e4QnGF7etjM2rUnJKsFWZjiDUnaH/AE1JzU6FTTUUopT+4In011qNHNH2XkqHSaljodx
         8bQ76+rr62eYWc8+eM5Xanidx8OUBfcaw0sGLJQ0QJz4cXKoqEzFitMuOx3ZtjlpANNU
         XgEm08CPgNq2qgi+Zmxq4dtcIMV6Defy/qwtKCwZCpJpsS6x+dB7/U8gKgQfRkBrRH2B
         KgM3AkV8suO1hcjYLZKDaJK5F5Zdt+nXm2ey0eFvbDqNDqjn80DUixcpW/1HwHsTHS4J
         /dLA==
X-Forwarded-Encrypted: i=1; AL+hErF+hOzg22oY7m9lIFqMW0nTcRZBs1R6alu+71Ng3MfVMDlBvx2nI13RnEup1keUbPXCIoota2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF59FGCHDwkeP3N+B08gCjRj82auRL9+S1ASSe4ZWoDlEKbyTH/
	oMr8T56vOrCmYHjxzWrGuKWc7+a8iva22+/WW7qmFH5Wkq1KX5t7pdWcc1HQpMZu4nTrqEyeVK5
	GfXw=
X-Gm-Gg: AZFdTZdKGUP4mWXbJ5ED0i86PrtCJlXnt+0eNxcGrXwDuF1v2xm+wqoiKLIXXno2UFW
	M0CtNmyLh29nVAudur7fb18E+76PdUwW7MeIHhtQ+xBBcKdNjN11Uvf4tYBXUZY8BEIXZeXxmQm
	R9Ct5Pw6QqEDHJ6VKKD1LSworeISPpQMMr8qhMcf5KaIFkEzbGWGHYpxVSP3zcqo/QYltNbV6P6
	KBHgxresHBfqQSGv5oV1b5yhoy3woxrCMT9Us4Lx4LgvmI0v7yvulKSRPGrqYIWCXoOPQnf27KG
	+1CCFdlinzeufNNdnPH/QeHdVaMC/7naRueqFab+Hd82sQO3cGcqweU/Vr/n0+JOhvve1ESz9T0
	RdFVd3suI5BrfH4ANlGu7mZvVi+FLAiAcGHbqZJ9z1wC1xFOoXvhofBhXoTPXOIdeurM1KOMumk
	ChXQZE3vLh4eP3kvAfGxEsVhfAGL6X+2pRtLKCVg9y48NrwFgg9NkI7roShXX+5/ZRXL3tvF2cf
	TWjF++agj55yGgi+GxaJ/AeoaoEtsk7l9AuCnd8vh23r//3RXp3/946rWk1AgejFoEBiroyLp+d
	6rPru2t3Or6q+YcJHnWMIV2qe4PbOWSm1NKINHwUo29ReGZORMJPQPPBzl33f9Jw8VcSk/Qs
X-Received: by 2002:a05:690e:144a:b0:680:b18b:a197 with SMTP id 956f58d0204a3-6820eb91c30mr2527970d50.132.1798138171209;
        Thu, 24 Dec 2026 10:49:31 -0800 (PST)
Received: from cobra01.cs.unc.edu (cobra01.cs.unc.edu. [152.2.130.143])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a5551sm7348417d50.6.2026.12.24.10.49.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:49:30 -0800 (PST)
From: Hengyu Liang <hengyul@cs.unc.edu>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] hfs: avoid reusing occupied CNIDs after deletion
Date: Thu, 24 Dec 2026 13:49:21 -0500
Message-ID: <20261224184921.772709-1-hengyul@cs.unc.edu>
X-Mailer: git-send-email 2.53.0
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

Commit a06ec283e125 ("hfs: add logic of correcting a next unused CNID")
made hfs_correct_next_unused_CNID() lower the next CNID after the
newest file or directory is deleted. It takes the CNID of the last
file or directory record in the catalog as the largest CNID in use.

However, catalog records are sorted by parent ID and name, not by
CNID. The last record may not have the largest CNID, so the next CNID
can be one that is still in use. As of now, creating a file after
deleting the newest one can fail with EEXIST.
Commit 6592287869bf ("hfs: fix incorrect inode ID assignment in
hfs_new_inode()") exposed this issue.

The issue can be reproduced on a freshly formatted HFS volume with:

    mkdir z
    touch a b
    rm b
    touch c

Without this change, the result is:

    touch: cannot touch 'c': File exists

With it, c is created.

For each catalog node, keep in memory the largest CNID of the records
in and below this node. The value of the root node is then the largest
CNID in use. Adding a record raises the values of the nodes above it
if needed. Removing a record can make these values invalid. An invalid
value is computed again when it is needed.

So the order of the records does not matter. No CNID in use is larger
than the value of the root node, so this value + 1 is free.

Fixes: a06ec283e125 ("hfs: add logic of correcting a next unused CNID")
Cc: stable@vger.kernel.org
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
---
Changes in v4, from Viacheslav's review of v3:
- Add struct hfs_btree_level, and an array levels[] of it in struct
  hfs_find_data. hfs_brec_find() saves the path from the root node to
  the leaf node in levels[]. hfs_btree_max_cnid() uses levels[] for its
  own walk, so the uncomputed argument is removed.
- hfs_brec_update_max_cnid() takes the parents of the leaf node from
  levels[] and not from node->parent, so hfs_btree_drop_max_cnid() is
  removed.
- hfs_brec_update_max_cnid() returns an error now. If max_cnid of the
  leaf node cannot be computed, only the nodes of this path are set to
  HFS_INVALID_CNID. hfs_brec_insert() returns this error.
  hfs_brec_remove() ignores it, because the record is already removed.
- hfs_brec_calc_max_cnid() uses switch (node->type), with one function
  for leaf nodes and one for index nodes. Other node types are an
  error.
- The length of leaf records is checked as in
  hfs_cat_validate_found_cnid(). Thread records are skipped. Other
  record types are an error.
- hfs_btree_max_cnid() returns the value, or HFS_INVALID_CNID on error.
- Smaller changes: check the pointers in hfs_bnode_is_catalog_leaf(),
  rename data to node_id, use keylen == 0, add a comment on why
  max_cnid of a parent is set to HFS_INVALID_CNID, remove the function
  name from the comment of hfs_btree_max_cnid().
- v3: https://lore.kernel.org/r/20261211174312.2170864-1-hengyul@cs.unc.edu

Tested in KVM with KASAN on hfs for-next. Deleting 8000 files, newest
first, takes 11.5 s without the patch and 0.34 s with it. A debug build
compared every max_cnid in memory with the records after each change
and found no mismatch.

 fs/hfs/bfind.c             |   6 +
 fs/hfs/brec.c              | 329 ++++++++++++++++++++++++++++++++++++-
 fs/hfs/btree.h             |  50 +++++-
 fs/hfs/catalog.c           |  98 ++---------
 include/linux/hfs_common.h |   1 +
 5 files changed, 394 insertions(+), 90 deletions(-)

diff --git a/fs/hfs/bfind.c b/fs/hfs/bfind.c
index 78c67b3205b8..14e28d53827f 100644
--- a/fs/hfs/bfind.c
+++ b/fs/hfs/bfind.c
@@ -135,6 +135,10 @@ int hfs_brec_find(struct hfs_find_data *fd)
 	nidx = tree->root;
 	if (!nidx)
 		return -ENOENT;
+	if (!is_hfs_btree_depth_valid(tree)) {
+		pr_err("unexpected depth of B*Tree: %u\n", tree->depth);
+		return -EIO;
+	}
 	height = tree->depth;
 	res = 0;
 	parent = 0;
@@ -150,6 +154,8 @@ int hfs_brec_find(struct hfs_find_data *fd)
 		if (bnode->type != (--height ? HFS_NODE_INDEX : HFS_NODE_LEAF))
 			goto invalid;
 		bnode->parent = parent;
+		hfs_btree_level_init(&fd->levels[bnode->height - 1], nidx,
+				     bnode->height);
 
 		res = __hfs_brec_find(bnode, fd);
 		if (!height)
diff --git a/fs/hfs/brec.c b/fs/hfs/brec.c
index b8d68209fdb8..6f108cfecc0c 100644
--- a/fs/hfs/brec.c
+++ b/fs/hfs/brec.c
@@ -62,6 +62,308 @@ u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec)
 	return retval;
 }
 
+static inline bool hfs_bnode_is_catalog_leaf(struct hfs_bnode *node)
+{
+	if (!node || !node->tree)
+		return false;
+
+	return node->tree->cnid == HFS_CAT_CNID && node->type == HFS_NODE_LEAF;
+}
+
+/*
+ * Compute max_cnid of a catalog leaf node: the largest CNID of its file and
+ * folder records, starting from HFS_FIRSTUSER_CNID - 1.
+ */
+static int hfs_brec_leaf_max_cnid(struct hfs_bnode *node)
+{
+	u32 max_cnid = HFS_FIRSTUSER_CNID - 1;
+	hfs_cat_rec rec;
+	u16 off, len, keylen;
+	int entryoffset;
+	int entrylength;
+	u32 found_cnid;
+	int i;
+
+	for (i = 0; i < node->num_recs; i++) {
+		len = hfs_brec_lenoff(node, i, &off);
+		keylen = hfs_brec_keylen(node, i);
+		if (keylen == 0) {
+			pr_err("fail to get the keylen: node_id %u, record index %d\n",
+			       node->this, i);
+			return -EFSCORRUPTED;
+		}
+
+		entryoffset = off + keylen;
+		entrylength = len - keylen;
+
+		if (entrylength <= 0 || (size_t)entrylength > sizeof(rec)) {
+			pr_err("unexpected record length: entrylength %d\n",
+			       entrylength);
+			return -EFSCORRUPTED;
+		}
+
+		hfs_bnode_read(node, &rec, entryoffset, entrylength);
+
+		switch (rec.type) {
+		case HFS_CDR_DIR:
+			if ((size_t)entrylength != sizeof(struct hfs_cat_dir))
+				return -EFSCORRUPTED;
+			found_cnid = be32_to_cpu(rec.dir.DirID);
+			break;
+		case HFS_CDR_FIL:
+			if ((size_t)entrylength != sizeof(struct hfs_cat_file))
+				return -EFSCORRUPTED;
+			found_cnid = be32_to_cpu(rec.file.FlNum);
+			break;
+		case HFS_CDR_THD:
+		case HFS_CDR_FTH:
+			/* a thread record has no CNID of its own */
+			continue;
+		default:
+			return -EFSCORRUPTED;
+		}
+
+		max_cnid = max(max_cnid, found_cnid);
+	}
+
+	node->max_cnid = max_cnid;
+	return 0;
+}
+
+/*
+ * An index record holds the node number of a child node, not a CNID, so
+ * max_cnid of a catalog index node is the largest max_cnid of its child
+ * nodes. The level of @node in @fd keeps the next record to look at and the
+ * largest max_cnid of the child nodes before it.
+ *
+ * If a record is left, set up the level below for its child node. The caller
+ * computes max_cnid of this child node first. If no record is left, max_cnid
+ * of @node is known.
+ */
+static int hfs_brec_index_max_cnid(struct hfs_find_data *fd,
+				   struct hfs_bnode *node)
+{
+	struct hfs_btree_level *level;
+	u16 off, len, keylen;
+	__be32 node_id;
+
+	if (node->height < 2)
+		return -EFSCORRUPTED;
+
+	level = &fd->levels[node->height - 1];
+
+	if (level->rec >= node->num_recs) {
+		node->max_cnid = level->max_cnid;
+		return 0;
+	}
+
+	len = hfs_brec_lenoff(node, level->rec, &off);
+	keylen = hfs_brec_keylen(node, level->rec);
+	if (keylen == 0 || keylen + sizeof(node_id) > len)
+		return -EFSCORRUPTED;
+
+	hfs_bnode_read(node, &node_id, off + keylen, sizeof(node_id));
+
+	hfs_btree_level_init(&fd->levels[node->height - 2],
+			     be32_to_cpu(node_id), node->height - 1);
+	return 0;
+}
+
+static int hfs_brec_calc_max_cnid(struct hfs_find_data *fd,
+				  struct hfs_bnode *node)
+{
+	switch (node->type) {
+	case HFS_NODE_LEAF:
+		return hfs_brec_leaf_max_cnid(node);
+
+	case HFS_NODE_INDEX:
+		return hfs_brec_index_max_cnid(fd, node);
+
+	default:
+		return -EFSCORRUPTED;
+	}
+}
+
+/*
+ * A record has been added to or removed from the node of @fd. If it is a
+ * catalog leaf node, compute its max_cnid again and update max_cnid of the
+ * nodes above it. hfs_brec_find() has saved these nodes in the levels of @fd.
+ */
+static int hfs_brec_update_max_cnid(struct hfs_find_data *fd)
+{
+	struct hfs_btree *tree = fd->tree;
+	struct hfs_bnode *node = fd->bnode;
+	struct hfs_bnode *parent;
+	u32 old_max, new_max;
+	unsigned int height;
+	bool more;
+	int res;
+
+	if (!hfs_bnode_is_catalog_leaf(node))
+		return 0;
+
+	old_max = node->max_cnid;
+
+	res = hfs_brec_leaf_max_cnid(node);
+	if (res) {
+		/* max_cnid of this path is not known anymore */
+		node->max_cnid = HFS_INVALID_CNID;
+		old_max = HFS_INVALID_CNID;
+	}
+
+	new_max = node->max_cnid;
+	if (!res && new_max == old_max)
+		return 0;
+
+	for (height = node->height + 1; height <= tree->depth; height++) {
+		parent = hfs_bnode_find(tree, fd->levels[height - 1].node_id);
+		if (IS_ERR(parent)) {
+			/*
+			 * This node is not in memory, so it has no max_cnid.
+			 * The nodes above it still have to be updated.
+			 */
+			res = PTR_ERR(parent);
+			continue;
+		}
+
+		more = true;
+		if (parent->max_cnid == HFS_INVALID_CNID) {
+			/* computed when it is needed */
+		} else if (new_max > parent->max_cnid) {
+			parent->max_cnid = new_max;
+		} else if (old_max == HFS_INVALID_CNID ||
+			   (new_max < old_max && parent->max_cnid <= old_max)) {
+			/*
+			 * The largest CNID of the parent may have been in
+			 * the leaf node. The right value is the largest
+			 * max_cnid of all child nodes of the parent; it is
+			 * computed when it is needed.
+			 */
+			parent->max_cnid = HFS_INVALID_CNID;
+		} else {
+			/* the parents do not change */
+			more = false;
+		}
+
+		hfs_bnode_put(parent);
+
+		if (!more)
+			break;
+	}
+
+	return res;
+}
+
+/*
+ * Find the largest CNID of the file and folder records of the catalog tree.
+ * It is max_cnid of the root node. max_cnid is not stored on disk, so walk
+ * down to the nodes that do not have it and compute it from the bottom up.
+ * The levels of @fd keep the state of this walk; the path that
+ * hfs_brec_find() has saved there is overwritten.
+ *
+ * Return HFS_INVALID_CNID if the largest CNID cannot be found.
+ */
+u32 hfs_btree_max_cnid(struct hfs_find_data *fd)
+{
+	struct hfs_btree *tree = fd->tree;
+	struct hfs_btree_level *level;
+	struct hfs_bnode *node;
+	u32 max_cnid = HFS_FIRSTUSER_CNID - 1;
+	unsigned int height = tree->depth;
+	int res;
+
+	if (!tree->root)
+		return max_cnid;
+
+	if (!is_hfs_btree_depth_valid(tree))
+		return HFS_INVALID_CNID;
+
+	hfs_btree_level_init(&fd->levels[height - 1], tree->root, height);
+
+	while (height <= tree->depth) {
+		level = &fd->levels[height - 1];
+
+		node = hfs_bnode_find(tree, level->node_id);
+		if (IS_ERR(node))
+			return HFS_INVALID_CNID;
+
+		res = 0;
+		if (node->height != level->height)
+			res = -EFSCORRUPTED;
+		else if (node->max_cnid == HFS_INVALID_CNID)
+			res = hfs_brec_calc_max_cnid(fd, node);
+
+		max_cnid = node->max_cnid;
+		hfs_bnode_put(node);
+
+		if (res)
+			return HFS_INVALID_CNID;
+
+		if (max_cnid == HFS_INVALID_CNID) {
+			/* a child node has to be computed first */
+			height--;
+			continue;
+		}
+
+		/* this node is done: its parent takes the value */
+		height++;
+		if (height <= tree->depth) {
+			level = &fd->levels[height - 1];
+			level->max_cnid = max(level->max_cnid, max_cnid);
+			level->rec++;
+		}
+	}
+
+	return max_cnid;
+}
+
+/*
+ * hfs_brec_find() has stopped at an index node, because the key is smaller
+ * than the first key of the tree. The record goes to the first leaf node:
+ * save the path from the root node to this leaf node in the levels of @fd.
+ */
+static int hfs_brec_first_leaf_path(struct hfs_find_data *fd)
+{
+	struct hfs_btree *tree = fd->tree;
+	struct hfs_bnode *node;
+	u32 nidx = tree->root;
+	unsigned int height;
+	u16 off, len, keylen;
+	__be32 node_id;
+
+	if (!is_hfs_btree_depth_valid(tree))
+		return -EIO;
+
+	for (height = tree->depth; height > 0; height--) {
+		hfs_btree_level_init(&fd->levels[height - 1], nidx, height);
+		if (height == 1)
+			break;
+
+		node = hfs_bnode_find(tree, nidx);
+		if (IS_ERR(node))
+			return PTR_ERR(node);
+
+		if (node->type != HFS_NODE_INDEX || node->height != height ||
+		    node->num_recs == 0) {
+			hfs_bnode_put(node);
+			return -EFSCORRUPTED;
+		}
+
+		len = hfs_brec_lenoff(node, 0, &off);
+		keylen = hfs_brec_keylen(node, 0);
+		if (keylen == 0 || keylen + sizeof(node_id) > len) {
+			hfs_bnode_put(node);
+			return -EFSCORRUPTED;
+		}
+
+		hfs_bnode_read(node, &node_id, off + keylen, sizeof(node_id));
+		nidx = be32_to_cpu(node_id);
+		hfs_bnode_put(node);
+	}
+
+	return 0;
+}
+
 int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 {
 	struct hfs_btree *tree;
@@ -70,7 +372,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 	int data_off, end_off;
 	int idx_rec_off, data_rec_off, end_rec_off;
 	__be32 cnid;
-	int res;
+	int res, err = 0;
 
 	tree = fd->tree;
 	if (!fd->bnode) {
@@ -81,6 +383,10 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 			return PTR_ERR(node);
 		fd->bnode = node;
 		fd->record = -1;
+
+		res = hfs_brec_first_leaf_path(fd);
+		if (res)
+			return res;
 	}
 	new_node = NULL;
 	key_len = (fd->search_key->key_len | 1) + 1;
@@ -132,6 +438,12 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 skip:
 	hfs_bnode_write(node, fd->search_key, data_off, key_len);
 	hfs_bnode_write(node, entry, data_off + key_len, entry_len);
+
+	/* finish the change of the tree before returning this error */
+	res = hfs_brec_update_max_cnid(fd);
+	if (res)
+		err = res;
+
 	hfs_bnode_dump(node);
 
 	/*
@@ -185,7 +497,7 @@ int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len)
 		goto again;
 	}
 
-	return 0;
+	return err;
 }
 
 int hfs_brec_remove(struct hfs_find_data *fd)
@@ -209,6 +521,14 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	hfs_dbg("rec %d, len %d\n",
 		fd->record, fd->keylength + fd->entrylength);
 	if (!--node->num_recs) {
+		/*
+		 * The record is already removed, so an error here must not
+		 * make the callers skip the rest of their work. A max_cnid
+		 * that cannot be updated is not known anymore; it is
+		 * computed again when it is needed.
+		 */
+		hfs_brec_update_max_cnid(fd);
+
 		hfs_bnode_unlink(node);
 		if (!node->parent)
 			return 0;
@@ -255,6 +575,9 @@ int hfs_brec_remove(struct hfs_find_data *fd)
 	 */
 	hfs_bnode_write_u16(node, end_off, 0);
 
+	/* the record is removed: ignore an error, as above */
+	hfs_brec_update_max_cnid(fd);
+
 	hfs_bnode_dump(node);
 	if (!fd->record)
 		hfs_brec_update_parent(fd);
@@ -335,6 +658,8 @@ static struct hfs_bnode *hfs_bnode_split(struct hfs_find_data *fd)
 	}
 	new_node->num_recs = node->num_recs - num_recs;
 	node->num_recs = num_recs;
+	/* the records that move to the new node may hold the largest CNID */
+	node->max_cnid = HFS_INVALID_CNID;
 
 	new_rec_off = tree->node_size - rec_size;
 	new_off = HFS_BNODE_FIRST_REC_OFF;
diff --git a/fs/hfs/btree.h b/fs/hfs/btree.h
index 0c51849b437a..3681aec621ee 100644
--- a/fs/hfs/btree.h
+++ b/fs/hfs/btree.h
@@ -49,7 +49,12 @@ struct hfs_btree {
 	int node_hash_cnt;
 };
 
-/* A HFS BTree node in memory */
+/*
+ * A HFS BTree node in memory
+ *
+ * @max_cnid: catalog tree: largest CNID in the records in and below the node,
+ *	HFS_INVALID_CNID if it has not been computed yet
+ */
 struct hfs_bnode {
 	struct hfs_btree *tree;
 
@@ -61,6 +66,7 @@ struct hfs_bnode {
 	u16 num_recs;
 	u8 type;
 	u8 height;
+	u32 max_cnid;
 
 	struct hfs_bnode *next_hash;
 	unsigned long flags;
@@ -74,6 +80,29 @@ struct hfs_bnode {
 #define HFS_BNODE_NEW		1
 #define HFS_BNODE_DELETED	2
 
+/* The largest depth of a b-tree that the levels of hfs_find_data can hold */
+#define HFS_BTREE_MAX_DEPTH	16
+
+/*
+ * One level of a walk through a b-tree
+ *
+ * @node_id: node of this level
+ * @max_cnid: largest max_cnid found in the child nodes of the node so far
+ * @height: height of the node (1 for a leaf node)
+ * @rec: next record of the node to look at
+ */
+struct hfs_btree_level {
+	u32 node_id;
+	u32 max_cnid;
+	u16 height;
+	u16 rec;
+};
+
+/*
+ * @levels: nodes of the path from the root node to @bnode, set up by
+ *	hfs_brec_find(). The level of a node is levels[height - 1].
+ *	hfs_btree_max_cnid() keeps the state of its walk here instead.
+ */
 struct hfs_find_data {
 	btree_key *key;
 	btree_key *search_key;
@@ -83,8 +112,26 @@ struct hfs_find_data {
 	int record;
 	int keyoffset, keylength;
 	int entryoffset, entrylength;
+	struct hfs_btree_level levels[HFS_BTREE_MAX_DEPTH];
 };
 
+static inline bool is_hfs_btree_depth_valid(struct hfs_btree *tree)
+{
+	if (!tree)
+		return false;
+
+	return tree->depth > 0 && tree->depth <= HFS_BTREE_MAX_DEPTH;
+}
+
+static inline void hfs_btree_level_init(struct hfs_btree_level *level,
+					u32 node_id, u16 height)
+{
+	level->node_id = node_id;
+	level->max_cnid = HFS_FIRSTUSER_CNID - 1;
+	level->height = height;
+	level->rec = 0;
+}
+
 static inline bool is_hfs_bnode_range_valid(struct hfs_find_data *fd,
 					    size_t expected_len)
 {
@@ -142,6 +189,7 @@ extern u16 hfs_brec_lenoff(struct hfs_bnode *node, u16 rec, u16 *off);
 extern u16 hfs_brec_keylen(struct hfs_bnode *node, u16 rec);
 extern int hfs_brec_insert(struct hfs_find_data *fd, void *entry, u32 entry_len);
 extern int hfs_brec_remove(struct hfs_find_data *fd);
+extern u32 hfs_btree_max_cnid(struct hfs_find_data *fd);
 
 /* bfind.c */
 extern int hfs_find_init(struct hfs_btree *tree, struct hfs_find_data *fd);
diff --git a/fs/hfs/catalog.c b/fs/hfs/catalog.c
index 5235189566bf..d14b4816699b 100644
--- a/fs/hfs/catalog.c
+++ b/fs/hfs/catalog.c
@@ -276,13 +276,10 @@ void hfs_set_next_unused_CNID(struct super_block *sb,
  * Correct the next unused CNID of Catalog Tree.
  */
 static
-int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
+int hfs_correct_next_unused_CNID(struct super_block *sb,
+				 struct hfs_find_data *fd, u32 cnid)
 {
-	struct hfs_btree *cat_tree;
-	struct hfs_bnode *node;
-	s64 leaf_head;
-	s64 leaf_tail;
-	s64 node_id;
+	u32 max_cnid;
 
 	hfs_dbg("cnid %u, next_id %lld\n",
 		cnid, atomic64_read(&HFS_SB(sb)->next_id));
@@ -292,88 +289,15 @@ int hfs_correct_next_unused_CNID(struct super_block *sb, u32 cnid)
 		return 0;
 	}
 
-	cat_tree = HFS_SB(sb)->cat_tree;
-	leaf_head = cat_tree->leaf_head;
-	leaf_tail = cat_tree->leaf_tail;
-
-	if (leaf_head > leaf_tail) {
-		pr_err("node is corrupted: leaf_head %lld, leaf_tail %lld\n",
-			leaf_head, leaf_tail);
-		return -ERANGE;
-	}
-
-	node = hfs_bnode_find(cat_tree, leaf_tail);
-	if (IS_ERR(node)) {
-		pr_err("fail to find leaf node: node ID %lld\n",
-			leaf_tail);
-		return -ENOENT;
+	max_cnid = hfs_btree_max_cnid(fd);
+	if (max_cnid == HFS_INVALID_CNID) {
+		pr_err("fail to find the max CNID\n");
+		return -EIO;
 	}
 
-	node_id = leaf_tail;
-
-	do {
-		int i;
-
-		if (node_id != leaf_tail) {
-			node = hfs_bnode_find(cat_tree, node_id);
-			if (IS_ERR(node))
-				return -ENOENT;
-		}
-
-		hfs_dbg("node %lld, leaf_tail %lld, leaf_head %lld\n",
-			node_id, leaf_tail, leaf_head);
-
-		hfs_bnode_dump(node);
-
-		for (i = node->num_recs - 1; i >= 0; i--) {
-			hfs_cat_rec rec;
-			u16 off, len, keylen;
-			int entryoffset;
-			int entrylength;
-			u32 found_cnid;
-
-			len = hfs_brec_lenoff(node, i, &off);
-			keylen = hfs_brec_keylen(node, i);
-			if (keylen == 0) {
-				pr_err("fail to get the keylen: "
-					"node_id %lld, record index %d\n",
-					node_id, i);
-				return -EINVAL;
-			}
-
-			entryoffset = off + keylen;
-			entrylength = len - keylen;
-
-			if (entrylength > sizeof(rec)) {
-				pr_err("unexpected record length: "
-					"entrylength %d\n",
-					entrylength);
-				return -EINVAL;
-			}
-
-			hfs_bnode_read(node, &rec, entryoffset, entrylength);
-
-			if (rec.type == HFS_CDR_DIR) {
-				found_cnid = be32_to_cpu(rec.dir.DirID);
-				hfs_dbg("found_cnid %u\n", found_cnid);
-				hfs_set_next_unused_CNID(sb, cnid, found_cnid);
-				hfs_bnode_put(node);
-				return 0;
-			} else if (rec.type == HFS_CDR_FIL) {
-				found_cnid = be32_to_cpu(rec.file.FlNum);
-				hfs_dbg("found_cnid %u\n", found_cnid);
-				hfs_set_next_unused_CNID(sb, cnid, found_cnid);
-				hfs_bnode_put(node);
-				return 0;
-			}
-		}
-
-		node_id = node->prev;
-		hfs_bnode_put(node);
-
-	} while (node_id >= leaf_head);
-
-	return -ENOENT;
+	hfs_dbg("max_cnid %u\n", max_cnid);
+	hfs_set_next_unused_CNID(sb, cnid, max_cnid);
+	return 0;
 }
 
 /*
@@ -427,7 +351,7 @@ int hfs_cat_delete(u32 cnid, struct inode *dir, const struct qstr *str)
 	inode_set_mtime_to_ts(dir, inode_set_ctime_current(dir));
 	mark_inode_dirty(dir);
 
-	res = hfs_correct_next_unused_CNID(sb, cnid);
+	res = hfs_correct_next_unused_CNID(sb, &fd, cnid);
 	if (res)
 		goto out;
 
diff --git a/include/linux/hfs_common.h b/include/linux/hfs_common.h
index 2e847d61f4b4..d9bf66481131 100644
--- a/include/linux/hfs_common.h
+++ b/include/linux/hfs_common.h
@@ -137,6 +137,7 @@
 #define HFS_FLG_INVISIBLE	0x4000
 
 /* Some special File ID numbers */
+#define HFS_INVALID_CNID	0	/* no valid CNID */
 #define HFS_POR_CNID		1	/* Parent Of the Root */
 #define HFSPLUS_POR_CNID	HFS_POR_CNID
 #define HFS_ROOT_CNID		2	/* ROOT directory */

base-commit: 2c73838e66db9c6fd50f85cda6d1b1fc26b7ae83
-- 
2.53.0

