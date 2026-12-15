Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297159;
	b=Kv4vbiEDf7yBExrFiPffPrS4yROljrbj29sJb+9Nx0nCNg/XWQuGTg4AE9ia27mmDppJ
	 fcfX+0+0KQgySDYcsgmgrAJZOkg3r2dzW+ksqtaZj9e8pG0pAkQJW92ccTXz0PcFHxZ0Y
	 ECrpnneFmcVXBWnCmGfPhNEDgbJ2DY0P/iqhKWHooPgApDmjFIo/SKTlv0Z84EPEjWUls
	 eAwcB2vUe4fphpE6Eepcvcd43S5IY93tDjrOjeCJXIEvR0qmE99yMnDl5HikFExL9JHYx
	 pq9yTqXG03mMMO8Rq10XWyJCHuvLu/3OMcV6HAqiYI11JFfC19SNvabYLFGRm++8vcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7LBYKYDIU8qTQyLIeIBSOPgRGH4IY0XSNWFp+swLhQ=;
	b=sWIZE2aHwuv79SAS/9eMoHfd9N4W6/BRw7UgKT0Bh+AxBiu7Z27/lxVRQ+T5j7msGsOo
	 /IlEabiCSO1LwiOqeVpJdxvmWiu5I3j8sVfp79zffbdUNnVKIPCt8lhlDAVhEZlUl4rHv
	 b6QeEAPAAciDbH86knnhmUfbgpQogBT/38g6iHgZbkUX3tnOhQ9Enp8rQbEJ/M7oR5LJb
	 PE5lmsSWT9YW5vg7fhIO7Mpob8db2SwV9yEOQFwIIYcfV5nv0gaKb1eAbFXZPeYBJNSH1
	 05JxCCFd4Y6QLrczcWWFF8gOXWncYECSWMx1QlOgFipaJSamyYr7WtzTCPT98Qvop3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiWLIRXq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF87606A31D;
	Tue, 15 Dec 2026 01:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiWLIRXq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297159;
	b=SoIoMhFxeSEH5q35Uf7Erke2zzDPgIQsyxgXmwTlwRiO5DDXmJXw/Bd/sHbxts14QpfJ
	 bkygsEfy4HGkYDaf2IxjRdrxTpuMLGpCWts6NOKxivNqtQEMone8DoObYPn+5JbqQl6VT
	 y6YE39KRP8TqmeUhgYvzwlcB81+hkKrdpAI/RxVIWGQDnvYXXQ0weRvSjZTHNAcO/pHDe
	 NlPft2wMAlksBQMoL6MmEku5aFr0Hm6bYHqDn3J1q2z3i+YAuxxvUUg0S5ltBZDJl7Heo
	 9Yb3nAgPEpj9atTXy5KAvj26oUfMS2j/G/+lRxKRqr2Se8YFH5EMJZiXsGqjaJbrcrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7LBYKYDIU8qTQyLIeIBSOPgRGH4IY0XSNWFp+swLhQ=;
	b=RSveMEsj3wnAc1T2Ap29iG4OCFN372bWe4fwsDDnEXFEi5eMYVSQVUWTKmks19rV7Iba
	 mholA6qCuUyVOmRD4Dcna97hUxPUA+nV1e2OJPD6ANszlAu+fAa2b+pZZdZ+QcVZ43M3r
	 fE/tHidt3bKnCpWfxLI4HP4lbEOaV5QzOtfW34EFNiX86vmg5ot1rrPNqd86Sdy9ySm0E
	 hVlll5QANcX4zUj+P0EpZhQ2su1+iHAnYVNAO/WAWcjGFdT4oTxn0TAsffuNbRRp7v3MD
	 89E52ZA/+MVTAt5qeuuLdO+8tqJ9WMObKw9Jb3rTMI0L6gEGd8TjK1PzMqKLBd/rR8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 815891F01564;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297159;
	bh=i7LBYKYDIU8qTQyLIeIBSOPgRGH4IY0XSNWFp+swLhQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NiWLIRXqFSjkw/x7eISXZo/c0B/M6m8deSQf3vq+EEyGPt/bKWXblRqsPNnxqlOlS
	 wb6w0PBNKpa6u5lk1s8wpWdPa+7eRrHpZEGPzEllU93LMlE1k//bw0C6Gp52eMK/ub
	 kCU6LnwdabBkUH+Cm4YnBUUIlmSeq4nCbaXADl1b5zcnIIxfDbtiojXHfL3yaQQux6
	 4LF8amnJ8uAfa0k/Pygrn8QbA7KKllZxaJ19hiQkIu9HvfvuC0Ds+HZz/JESUtv351
	 Ulxxqko8HOr0hwtagHhaBBpMankrjXyz2O6pTIEO7yIIkjps4N4JQGnmBGLPTp2wCK
	 cNZaEs9pqq01Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12EF253E76;
	Tue, 15 Dec 2026 01:12:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:12:35 +0100
Subject: [PATCH v4 1/8] ntfs: allocate and write a compression block run by
 run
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
Message-Id: <20261215-b4-ntfs-compress-fix-v4-1-e1a889d07151@proton.me>
References: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
In-Reply-To: <20261215-b4-ntfs-compress-fix-v4-0-e1a889d07151@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8157;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bViwPsRymfwwS5Echk+t8Qu+LesGYXWiZgdnzh0Ej9g=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKcyrTaYGLbvu9YZLbOrjDz38191tmBnj4p/fOrm4R
 a779pxPHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIoheMDD9c9U2Y20N3ntvC
 HWQ/59sNr03xRxSiBEQKFQJ0NnYtv8PIcPTSLumN7po3Oi5yqF94fsRgjp6mluPtV4V3tD1e7WK
 /zAwA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_cb() allocates the clusters for a compression block with
a contiguous request and then writes the whole block in one bio starting
at the first allocated cluster. A contiguous request returns a single
run, but that run can be shorter than requested: ntfs_cluster_alloc()
stops at the first cluster in use. On a volume whose free space is split
into holes smaller than the block, the bio runs past the allocated
clusters and overwrites whatever follows them, including data of other
files, directory index blocks and MFT records. Only the short run
is mapped into the file, so reading the block back fails too.

With 512-byte clusters a compression block needs up to 16 clusters,
so writing a few hundred kilobytes to a compressed file on such a volume
is enough to corrupt other files. ntfsck then reports corrupted index
blocks, and other compressed files fail to read with -EIO in ntfs-3g and
-EOVERFLOW in this driver.

Keep asking for the rest of the clusters until the block is covered, and
write the block run by run, each part to the clusters that were
allocated for it. A single non-contiguous request is not an option:
on a fragmented volume ntfs_cluster_alloc() takes only one run from each
bitmap page per pass and fails with -ENOSPC long before the free space
runs out. Each run gets its own bio. Each bio is submitted before
the next one is allocated, as block/bio.c requires of callers that need
several bios from the same pool, and a single wait covers all of them,
so the runs are written together and not one after another.

Reproduced in QEMU on a 32 MiB volume with 512-byte clusters whose free
space consists of 2-cluster holes: writing 256 KiB of text to an empty
file marked compressed changed the contents of other files
on the volume.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/compress.c | 153 ++++++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 128 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a8..3de81d92b53 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -17,6 +17,7 @@
 
 #include <linux/fs.h>
 #include <linux/blkdev.h>
+#include <linux/completion.h>
 #include <linux/vmalloc.h>
 #include <linux/slab.h>
 
@@ -1339,6 +1340,129 @@ static void ntfs_copy_cb(struct page **pages, int pages_per_cb,
 	}
 }
 
+/*
+ * ntfs_cb_cluster_alloc - allocate the clusters for a compression block
+ * @vol:	ntfs volume
+ * @vcn:	first vcn of the compression block
+ * @count:	number of clusters needed
+ *
+ * A contiguous request returns a single run, which can be shorter than asked
+ * for when the free space is fragmented.  Ask again for the rest until @count
+ * clusters are allocated, and return them as one runlist.
+ */
+static struct runlist_element *ntfs_cb_cluster_alloc(struct ntfs_volume *vol,
+						     s64 vcn, s64 count)
+{
+	struct runlist_element *rlc, *rl;
+	s64 got = 0;
+	int n = 0;
+
+	rlc = kvzalloc_objs(*rlc, count + 1, GFP_NOFS);
+	if (!rlc)
+		return ERR_PTR(-ENOMEM);
+
+	while (got < count) {
+		rl = ntfs_cluster_alloc(vol, vcn + got, count - got, -1,
+					DATA_ZONE, false, true, true);
+		if (IS_ERR(rl)) {
+			if (n && ntfs_cluster_free_from_rl(vol, rlc))
+				ntfs_error(vol->sb, "Failed to free hot clusters.");
+			kvfree(rlc);
+			return rl;
+		}
+		if (n && rlc[n - 1].lcn + rlc[n - 1].length == rl->lcn) {
+			rlc[n - 1].length += rl->length;
+		} else {
+			rlc[n].vcn = vcn + got;
+			rlc[n].lcn = rl->lcn;
+			rlc[n].length = rl->length;
+			n++;
+		}
+		got += rl->length;
+		kvfree(rl);
+		rlc[n].vcn = vcn + got;
+		rlc[n].lcn = LCN_RL_NOT_MAPPED;
+		rlc[n].length = 0;
+	}
+	return rlc;
+}
+
+/* The bios of one compression block, see ntfs_cb_write_runs(). */
+struct ntfs_cb_io {
+	atomic_t pending;
+	blk_status_t status;
+	struct completion done;
+};
+
+static void ntfs_cb_end_io(struct bio *bio)
+{
+	struct ntfs_cb_io *io = bio->bi_private;
+
+	if (bio->bi_status)
+		WRITE_ONCE(io->status, bio->bi_status);
+	bio_put(bio);
+	if (atomic_dec_and_test(&io->pending))
+		complete(&io->done);
+}
+
+/*
+ * Write @size bytes from @pages to the clusters of @rl, one bio per run, and
+ * wait for all of them.  Each bio is submitted before the next one is
+ * allocated: holding one back while waiting for another from the same pool
+ * can deadlock when memory is low.
+ */
+static int ntfs_cb_write_runs(struct ntfs_volume *vol, struct page **pages,
+			      const struct runlist_element *rl, u32 size)
+{
+	struct ntfs_cb_io io = { .pending = ATOMIC_INIT(1) };
+	struct blk_plug plug;
+	u32 done = 0;
+	int err = 0;
+
+	init_completion(&io.done);
+	blk_start_plug(&plug);
+	for (; rl->length && done < size; rl++) {
+		u32 run_size = min_t(s64, size - done,
+				     ntfs_cluster_to_bytes(vol, rl->length));
+		s64 pos = ntfs_cluster_to_bytes(vol, rl->lcn);
+		struct bio *bio;
+
+		bio = bio_alloc(vol->sb->s_bdev,
+				DIV_ROUND_UP(offset_in_page(done) + run_size,
+					     PAGE_SIZE),
+				REQ_OP_WRITE | REQ_SYNC, GFP_NOIO);
+		bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(pos);
+		bio->bi_private = &io;
+		bio->bi_end_io = ntfs_cb_end_io;
+
+		while (run_size) {
+			unsigned int off = offset_in_page(done);
+			unsigned int len = min_t(u32, run_size, PAGE_SIZE - off);
+
+			if (bio_add_page(bio, pages[done >> PAGE_SHIFT], len,
+					 off) != len) {
+				err = -EIO;
+				break;
+			}
+			done += len;
+			run_size -= len;
+		}
+		if (err) {
+			bio_put(bio);
+			break;
+		}
+		atomic_inc(&io.pending);
+		submit_bio(bio);
+	}
+	blk_finish_plug(&plug);
+
+	if (!atomic_dec_and_test(&io.pending))
+		wait_for_completion_io(&io.done);
+	if (!err && done != size)
+		err = -EIO;
+	return err ? err : blk_status_to_errno(io.status);
+}
+
 static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		int pages_per_cb, unsigned int page_offset,
 		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
@@ -1346,7 +1470,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	struct ntfs_volume *vol = ni->vol;
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
-	s32 rounded, bio_size;
+	u32 rounded, bio_size;
 	int sz;
 	unsigned int bsz;
 	bool fail = false, allzeroes;
@@ -1356,12 +1480,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
 	/* more compressed zeroes, to be followed by some count */
 	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
-	s64 bio_lcn, bio_pos;
 	struct runlist_element *rlc, *rl;
-	int i, err;
+	int err;
 	u32 cb_clusters = ni->itype.compressed.block_clusters;
 	size_t new_rl_count;
-	struct bio *bio = NULL;
 	loff_t cb_pos, new_length;
 	s64 new_vcn;
 
@@ -1431,32 +1553,13 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
-	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
-			false, true, true);
+	rlc = ntfs_cb_cluster_alloc(vol, new_vcn, new_length);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;
 	}
 
-	bio_lcn = rlc->lcn;
-	bio_pos = ntfs_cluster_to_bytes(vol, bio_lcn);
-	bio = bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
-			REQ_OP_WRITE, GFP_NOIO);
-	bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(bio_pos);
-
-	for (i = 0; bio_size; i++) {
-		unsigned int len = min_t(unsigned int, bio_size, PAGE_SIZE);
-
-		if (bio_add_page(bio, ws->pages[i], len, 0) != len) {
-			err = -EIO;
-			bio_put(bio);
-			goto free_rlc;
-		}
-		bio_size -= len;
-	}
-
-	err = submit_bio_wait(bio);
-	bio_put(bio);
+	err = ntfs_cb_write_runs(vol, ws->pages, rlc, bio_size);
 	if (err)
 		goto free_rlc;
 

-- 
2.56.1


