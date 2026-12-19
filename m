Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718955;
	b=xc+AfIpEIqCKR766isAFylei49cPTaIefu1wx73kShm9s31q020GJh3Lop3+pQupoMGh
	 a8Yr+WNRdyp48a1GeqZ3CiN5CvFAuUpQ5pzEWbDIe0Xt4Lojptl1zHbM50rCFxLBQ+zK3
	 c6X0otvNJlCOQGEsd6lXXYArPEjfQP4k9ptZiogXy+td7HPYIOc8Hl5cv5bwsOL7v0e7d
	 Ag/ge7dbaeJIl9Il4ho/U40lJCF9m1KgdDCyzfurM/i2rLEFhpdxzn+Cn6Wh4cSulEzZ/
	 kRFYxNKGF93qezq2wXcyxi/GzQDmNOXnDClLTEp77JTGMmskeLvD2EmoYp9Wq6GtbGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zvfbPocRWoXdy99Cj92w2qsL/6hNI5a/WY3x3UfJ6xg=;
	b=QXTKNFqkU6O0QJFOjtBu2XJ/nj/eblq4H8qYEW9nqifJaYbMJtLbg/Zn/rApHGMq+4xb
	 cdBwVrufJjSI+vCIxLi9yfI1IFX0Yuw/aElSKdgjcbvkytDIpADoLohWP69J7opQPwWS5
	 kHYgGR/MAxcoe14P3At2CJyFLU0xsCj2j0PBjYufyvM5M6x06nOdLy6aUNBZabqWrrlZW
	 5mUVR/s0T1Tfn33sbWWhZDe0kjbkCxD5RNfRDEdDMA3bVV8vK8gtwL4tyfJJS7AeXLvpu
	 BcGgJB0vkzMFc2fY6rDtoXKcbAVSRHObiaqgYZz/S4basMTXxbZ8GkEXZ7CPKi1raYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQyoUP1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F7606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQyoUP1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8201F000D9;
	Sat, 19 Dec 2026 22:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718955;
	bh=zvfbPocRWoXdy99Cj92w2qsL/6hNI5a/WY3x3UfJ6xg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RQyoUP1ATianXuIxk9hCItRu2VW4vvMtDSjMKkbXUHN8yD0pB0RHGE+MwrNsYNhi4
	 y1sPDNUO/68TTOTjIIfQACjlbSywaHg9mfnlFx4WKQlp7Il8HQcoZvigQWpQzqk7hN
	 hgi+UVHRc7kwfiRucFh7x6Ax2nNt5lrgKMJc6Aa+si+a9yl67Efban+XTf+WHTDTuN
	 mSXED51XZkTvptQRSOgF9dKzu5fH6uHVlNxsk16ZdWcdSk16b0N1+xoVSO/VkG0IQb
	 ukjGl6sqFaE05+nAZhoq2LYpMgrMt7blH6NtqhpCEpBYh5GVs8zZ/3NFSUSxxouQYn
	 KdVDkLP5pfBdw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] iomap: only poll direct I/O that is a single bio
Date: Sat, 19 Dec 2026 17:22:33 -0500
Message-ID: <20261219222203.3040052-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121900-hazing-existing-c7d1@gregkh>
References: <2026121900-hazing-existing-c7d1@gregkh>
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

From: Fengnan Chang <changfengnan@bytedance.com>

[ Upstream commit c71970a5af4a3fb8fb233a802215dc6da023663b ]

An io_uring IOPOLL ring sets IOCB_HIPRI, and iomap marks a bio
REQ_POLLED and stores it in iocb->private. A polled bio raises no
interrupt, and the caller can only poll it after __iomap_dio_rw()
returns. If __iomap_dio_rw() instead waits for the dio itself, nothing
polls the bio and the I/O stalls until the request times out. NVMe then
reaps the completion from its timeout handler, after 30 seconds by
default.

__iomap_dio_rw() already does not poll sync kiocbs, and a mapping that
needs completion work clears IOCB_HIPRI. But it can still wait for a
dio that has a polled bio:

- IOMAP_DIO_FORCE_WAIT: for example, an XFS unaligned write ending at
  or past i_size (such as 512 bytes at offset 7680 of an 8 KiB file,
  which needs neither completion work nor tail zeroing), or an ext4
  unaligned write over a written block followed by an unwritten block.
  The first bio is submitted as polled before the dio waits for it.

- A short I/O that sets wait_for_completion after submission: -EFAULT
  with IOMAP_DIO_PARTIAL (gfs2) and -ENOTBLK (gfs2 and f2fs direct
  writes to a hole). The bio for the first mapping may already be
  polled.

In addition, a non-extending sub-block write ending at an unaligned
i_size does not set IOMAP_DIO_COMP_WORK, so iomap_dio_bio_iter()
submits a second tail-zeroing bio via iomap_dio_zero() after the data
bio. Clearing IOCB_HIPRI before the loop in that case keeps the rule
simple and strict: a polled dio never submits more than one bio.

Move the single-bio polling check into iomap_dio_bio_iter_one(), keeping
iomap_dio_zero() out of the polling path completely: only poll a bio
that starts at iocb->ki_pos and carries all of iter->len, and only if
!dio->wait_for_completion. Once that bio is submitted the iteration is
done, so nothing can make __iomap_dio_rw() wait for it. Clear
IOCB_HIPRI in iomap_dio_bio_iter() when a sub-block write at or beyond
i_size will emit a tail-zeroing bio, initialize dio->wait_for_completion
up front, and drop the now-redundant IOCB_HIPRI clears.

Normal single-bio I/Os remain polled. Multi-mapping I/Os (such as
fragmented files or reads whose initial mapped extent is followed by a
hole or unmapped space past EOF) are no longer partially polled.

Reproduced with io_uring IOPOLL on null_blk with poll queues and on
NVMe:
- XFS: a 512-byte write at offset 7680 of an 8 KiB file
  (IOMAP_DIO_FORCE_WAIT, single bio).
- gfs2: an 8 KiB read of a file whose second block is a hole, into a
  buffer whose second page is not faulted in (-EFAULT with
  IOMAP_DIO_PARTIAL), and an 8 KiB write over a mapped block followed
  by a hole (-ENOTBLK).
- ext4: a 4 KiB write at offset 2 KiB over a written block followed by
  an unwritten one (IOMAP_DIO_FORCE_WAIT), and a 512-byte overwrite at
  offset 512 ending at an unaligned 1024-byte i_size (verified via
  submit_bio kprobe that neither data nor tail-zeroing bio sets
  REQ_POLLED).
Each case completes in sub-millisecond latency without timeouts and
reads back correctly. 4 KiB random read and write with io_uring IOPOLL
on ext4 stay polled with unchanged IOPS, and xfstests (-g aio -g rw
-g io_uring) shows no regressions on ext4, XFS, or gfs2.

Fixes: 9650b453a3d4 ("block: ignore RWF_HIPRI hint for sync dio")
Cc: stable@vger.kernel.org
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
Link: https://patch.msgid.link/20261202121922.1633960-1-changfengnan@bytedance.com
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ sashal: Placed the polling check in the iomap_dio_bio_iter() loop because iomap_dio_bio_iter_one() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 43 +++++++++++++++++++++----------------------
 1 file changed, 21 insertions(+), 22 deletions(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index a26369fda873b..5736a08056817 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -71,16 +71,8 @@ static struct bio *iomap_dio_alloc_bio(const struct iomap_iter *iter,
 static void iomap_dio_submit_bio(const struct iomap_iter *iter,
 		struct iomap_dio *dio, struct bio *bio, loff_t pos)
 {
-	struct kiocb *iocb = dio->iocb;
-
 	atomic_inc(&dio->ref);
 
-	/* Sync dio can't be polled reliably */
-	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
-		bio->bi_opf |= REQ_POLLED;
-		WRITE_ONCE(iocb->private, bio);
-	}
-
 	if (dio->dops && dio->dops->submit_io)
 		dio->dops->submit_io(iter, bio, pos);
 	else
@@ -302,6 +294,7 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 {
 	const struct iomap *iomap = &iter->iomap;
 	struct inode *inode = iter->inode;
+	struct kiocb *iocb = dio->iocb;
 	unsigned int fs_block_size = i_blocksize(inode), pad;
 	loff_t length = iomap_length(iter);
 	loff_t pos = iter->pos;
@@ -373,10 +366,15 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 	/*
 	 * The rules for polled IO completions follow the guidelines as the
 	 * ones we set for inline and deferred completions. If none of those
-	 * are available for this IO, clear the polled flag.
+	 * are available for this IO, or if a sub-block write at or beyond EOF
+	 * will submit a tail-zeroing bio (matching the check below), clear the
+	 * polled flag.
 	 */
-	if (!(dio->flags & (IOMAP_DIO_INLINE_COMP|IOMAP_DIO_CALLER_COMP)))
-		dio->iocb->ki_flags &= ~IOCB_HIPRI;
+	if (!(dio->flags & (IOMAP_DIO_INLINE_COMP | IOMAP_DIO_CALLER_COMP)) ||
+	    ((dio->flags & IOMAP_DIO_WRITE) &&
+	     ((pos + length) & (fs_block_size - 1)) &&
+	     pos + length >= i_size_read(inode)))
+		iocb->ki_flags &= ~IOCB_HIPRI;
 
 	if (need_zeroout) {
 		/* zero out from the start of the block to the write offset */
@@ -409,7 +407,7 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 					  GFP_KERNEL);
 		bio->bi_iter.bi_sector = iomap_sector(iomap, pos);
 		bio->bi_write_hint = inode->i_write_hint;
-		bio->bi_ioprio = dio->iocb->ki_ioprio;
+		bio->bi_ioprio = iocb->ki_ioprio;
 		bio->bi_private = dio;
 		bio->bi_end_io = iomap_dio_bio_end_io;
 
@@ -439,10 +437,16 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 		nr_pages = bio_iov_vecs_to_alloc(dio->submit.iter,
 						 BIO_MAX_VECS);
 		/*
-		 * We can only poll for single bio I/Os.
+		 * Only async bios can be polled, and polling is only supported
+		 * for a single bio covering the entire request.  Once that bio
+		 * is submitted the iteration is done, so a short I/O can't make
+		 * __iomap_dio_rw() wait for it later.
 		 */
-		if (nr_pages)
-			dio->iocb->ki_flags &= ~IOCB_HIPRI;
+		if ((iocb->ki_flags & IOCB_HIPRI) && !dio->wait_for_completion &&
+		    pos == iocb->ki_pos && bio->bi_iter.bi_size == iter->len) {
+			bio->bi_opf |= REQ_POLLED;
+			WRITE_ONCE(iocb->private, bio);
+		}
 		iomap_dio_submit_bio(iter, dio, bio, pos);
 		pos += n;
 	} while (nr_pages);
@@ -601,6 +605,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->error = 0;
 	dio->flags = 0;
 	dio->done_before = done_before;
+	dio->wait_for_completion = wait_for_completion;
 
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
@@ -687,15 +692,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	inode_dio_begin(inode);
 
 	blk_start_plug(&plug);
-	while ((ret = iomap_iter(&iomi, ops)) > 0) {
+	while ((ret = iomap_iter(&iomi, ops)) > 0)
 		iomi.processed = iomap_dio_iter(&iomi, dio);
 
-		/*
-		 * We can only poll for single bio I/Os.
-		 */
-		iocb->ki_flags &= ~IOCB_HIPRI;
-	}
-
 	blk_finish_plug(&plug);
 
 	/*
-- 
2.53.0

