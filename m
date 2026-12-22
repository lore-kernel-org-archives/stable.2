Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899134;
	b=Uh7bubzMrmCyvz0TJQzEiaLXaIX3btXwOQlS/+3UikCqtTm8V8RK5+dElPrQ8p8SyZLM
	 RuYHidvgOP8Pi0f5uXf92YoONJuaC43/2BfiKXIxdM1t00UfJQFHv1X5eEeO+4b0bjjfH
	 OuReBBuC+rkXpC59gz0LswY91ZWAAkhW04Yh6scBUWElmSn9t/hO34sYmJoBB/CDb2+Y4
	 UmdSWtc1k//kNM96dBk8fmPN5qe55GxKxjiW/M6MvGTyvBL+R0C/dt/eT8foJHhZjZMoS
	 U01Ybsw2Rx8CjGjce0LvRcusoaoQQt+2k2EVcMuG8eErh14LRabXEL7FMF3Awn/6PVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899134;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSEOwOafUDUeZXz8Cc8Iernk4ZS2iqYqafmVtJmOHuo=;
	b=UDQLXXQOPHkKa7RrkVpRzCuxESXM/wuWU1XiXRPH0QCoaSn6sGZ83sGcWiLFbD4xkFdU
	 4vXIAzvgkJz1KENMTnznRP3OXL+kIXhkt4deJf1m3gpwEsD1GrQYgrVi4Qu3ZJ9tUw6Ap
	 oqP20LCYMB72HqJsT/2qSCvEAvVWxH+zum62OjJjihGVc4/MZ3ijBkGtIOlKYqhlgNU/N
	 gVgqv+LB6PcJxuY7FKMpa4ZWLviT/Kc7X9WSLEhraEUooaUJmEvr38TpXw7cKcxsIV4Ce
	 40QByKdYs4qh0WDmhGwre9AetvymndQ80RrG1OsJW6751bkWHzVwI8NvGMCTroYy0vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rs8/jiM3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D43606A31A;
	Tue, 22 Dec 2026 00:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rs8/jiM3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899134;
	b=pDl/+6UOZ5irl+boU7J1QhAD3HfXZ0G72AtKwFY11y2u7mZ7Z6gJK2xtK10FByOav6ge
	 zzrzKfXz2muzClSgi2yBUL5T8pb7wCnh1XJytdy3kZZHdVixqE3jF6WU69OJujdainiyH
	 rnhMUpVlg+JKn70Hd3k7QMeQE1Y96aaN4kHzEzya4MrJn0ArGc0hrD7eA4WdgOdrdrihb
	 FBEBAGGHH2URyTwqefltkVokVA7zQsNFa52wE4wvzLBfp5IliEewtcI7ENQWubfLxyPj9
	 jrQ/CQZGcVrIqP8e30iCt2D2Cjlc/iWkasBF+3WvpbQKm8+hvIwl2kKs9/gbepL7nvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSEOwOafUDUeZXz8Cc8Iernk4ZS2iqYqafmVtJmOHuo=;
	b=ZLsQrTYk4fD8z+vE3Js0rz77KD4C3fHELfbgmmU/y2+NhsxA391eqlZQ+Y7wAlxNqrxd
	 hlVOjvmUFEYjMDssn8tg0tCUdBA6g4RYzlCtD7CGhn7NFC02AK+V8t460NMyQAFnbs+i9
	 SHoA0nFwPJMpgycIOjMTexSev7t0Sk3n3xFg/gjtvouzxDobN/HyCFmjhHKd1rz3cHn9+
	 UQP6f+PE/Hpj4ZV7iN1l/uC0sostGEgSkhucWDQ/3NstpOsYd8VzUfWLPHdkGVtOnwupw
	 fW7+tFtsb0/FgBgIZfjPZO0Biok69IAU9QzDidrqNU7MZr1NSUjh8Jt+Exh9335OmOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF16A1F000D9;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899134;
	bh=XSEOwOafUDUeZXz8Cc8Iernk4ZS2iqYqafmVtJmOHuo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rs8/jiM3tWz+Ej+elB5lpK1ydVN56M1N0zHzrNynaUPRd6VRdAm2D7DAybDBZq4kz
	 agVKSk7VtetEdUVrF51PQtxveJ75f/5jFLyVJTtjMvuaugmTVW+2ynmAuBWm6pwZkp
	 mWfLORBxvPjyiDxQhTdqH7ZGvPgY7sdSShz4JyHUsgAEcj+5RY274cJVS8I+riRCiy
	 yItiVbULG9KIbn8oh5HoVpCfxWfQHelX1DYjeDhrlNEdGQ5piuzqtoTp8wtkauzJNT
	 2Z3R2Q+zk1UwoO/GmYhEdr46aH2Ta78BUDfpUg2Ke4jRLowbHbzDGdAi44VAWtD5pg
	 ucOZIgWz6tLPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B24856508;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:30 +0100
Subject: [PATCH v6 01/11] ntfs: allocate and write a compression block run
 by run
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
Message-Id: <20261222-b4-ntfs-compress-fix-v6-1-3390e58438d8@proton.me>
References: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8251;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=E66SJKws0fFW5ziuDRLNQ73FWGGEhy2AKanHwBFG3n0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw1U22vGf5y97u3rFla93b//g3ru1T2nutkT2QptJj
 9evm/J5R0cpC4MYF4OsmCJLx/8bIT4h3z4ti9Pqg5nDygQyhIGLUwAm8vg9w/90DqfODQYrPl6L
 z/qzqZhBLqPoZtAdLduJ6scsZ+TO2OnCyNDGFlpzn1dn8fsn/8peOz2qnLbiYtO6g+tXKxkufTD
 N1Z8ZAA==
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
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Tested-by: Baolin Liu <liubaolin@kylinos.cn>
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


