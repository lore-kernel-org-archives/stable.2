Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722633;
	b=le5ghvQc8QaDlED2Zsn1yImgTRipTl+2G/yAvT+HXqsRwowDQFkjtC4St4Q2wPkLKufT
	 EclbHWQeegVOcbeRqN5trpzUf2OWLcXe67DXWEjWRef/XXQ1cREERq7OU5CytnF74vZTz
	 3oV+mo87C5aJ5rfpS0WwqPrNsLjVWqtrfIYiKRGIc3FjCoUIVNprjcMWqzrqPNTLIeJVt
	 N2UvkmoVEfIzqxn1WgZv3bdJCF/D/hdZB2rVvHk8f6yQZXuQRyWnaV+W3UTuU/VwN0bc3
	 HXvr3NkMC9/aPBViCbtS4vueBmZiaEIf9AHtMzHQxpPQn4eziUnb1Ye4syfs0GSfRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i+tHolZ0aAtj44p0FzL1Y0ZSmdjC/PYIB3x7W24gppU=;
	b=tkCarxsKwLT95gbTrtrEznlFHnhgKOcxbBri/284XV3qe85Sr1hWB9rtienhHO5giI3V
	 65ebC0BdCh0l43A4+sc3SWydfg5aK3OsMj8l/X36SUMhQLuADtjqH3UxfhkvY4IC7z5j4
	 IPzlukEQrA7TbS/eKGtD8j5TxMEHKEirHKPPGcapNISJP/uBusjvfQKI7xk9JmnjSXrtP
	 KEz7Ybi2exnnk1gOMyFnWweN9cjaEKhwo/71zZroLN5j+zGfShqKFPM5BA3Y++U7vnox1
	 7I3Hjfy//6W05Iq4OXfyK0zcxy3LN5lX9MZgkMmB/WzvhrK9nbfc8QZXMcKv6xd0zSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJMub5Or;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DA6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJMub5Or
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E979A1F000D9;
	Sat, 19 Dec 2026 23:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722633;
	bh=i+tHolZ0aAtj44p0FzL1Y0ZSmdjC/PYIB3x7W24gppU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bJMub5OrEntSMvmRVFuNHcULPoxLYu5TDyHkPWeSAPZKdlSf/oquMNECYqvoquXds
	 Q1wn4XakJN8bokT/Jp8+tLPnOsT8W0a7nCF/o2Uyp1P7G8b+PWHGPWc8TUoiVtBsP+
	 pSg8WPxfQDy0+AESYbEuz2AzzbP6Ax83NNl3aa8KElcO0IKYaXMBMpmBa+8sOo/zGP
	 b4u6InAOD6RkCbFyAiSUxGmItHbdSMGeW3EKis4DiPzco7DlnoZ8ewoOwS7+MlaOE8
	 qWMAPSSVd8DU9U4fjLGUNwnQ+SSQa6DWDnKZz2LjRVAyQXZhPMop7xi2IGo5b8L+Pp
	 gfo6EzanfNJLA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] iomap: only poll direct I/O that is a single bio
Date: Sat, 19 Dec 2026 18:23:51 -0500
Message-ID: <20261219232322.3344262-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121902-unveiling-canister-2803@gregkh>
References: <2026121902-unveiling-canister-2803@gregkh>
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
[ sashal: Moved the polling checks into the existing iomap_dio_bio_iter() loop because iomap_dio_bio_iter_one() is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 40 ++++++++++++++++++++--------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 3af470bac673c..b1b25bc463481 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -65,12 +65,6 @@ static void iomap_dio_submit_bio(const struct iomap_iter *iter,
 {
 	atomic_inc(&dio->ref);
 
-	/* Sync dio can't be polled reliably */
-	if ((dio->iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(dio->iocb)) {
-		bio_set_polled(bio, dio->iocb);
-		dio->submit.poll_bio = bio;
-	}
-
 	if (dio->dops && dio->dops->submit_io)
 		dio->dops->submit_io(iter, bio, pos);
 	else
@@ -230,6 +224,7 @@ static inline blk_opf_t iomap_dio_bio_opflags(struct iomap_dio *dio,
 static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 		struct iomap_dio *dio)
 {
+	struct kiocb *iocb = dio->iocb;
 	const struct iomap *iomap = &iter->iomap;
 	struct inode *inode = iter->inode;
 	unsigned int blkbits = blksize_bits(bdev_logical_block_size(iomap->bdev));
@@ -283,11 +278,15 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 		goto out;
 
 	/*
-	 * We can only poll for single bio I/Os.
+	 * A sub-block write ending at or beyond EOF will submit a
+	 * tail-zeroing bio (matching the check below).
 	 */
 	if (need_zeroout ||
-	    ((dio->flags & IOMAP_DIO_WRITE) && pos >= i_size_read(inode)))
-		dio->iocb->ki_flags &= ~IOCB_HIPRI;
+	    ((dio->flags & IOMAP_DIO_WRITE) && pos >= i_size_read(inode)) ||
+	    ((dio->flags & IOMAP_DIO_WRITE) &&
+	     ((pos + length) & (fs_block_size - 1)) &&
+	     pos + length >= i_size_read(inode)))
+		iocb->ki_flags &= ~IOCB_HIPRI;
 
 	if (need_zeroout) {
 		/* zero out from the start of the block to the write offset */
@@ -320,7 +319,7 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
 		fscrypt_set_bio_crypt_ctx(bio, inode, pos >> inode->i_blkbits,
 					  GFP_KERNEL);
 		bio->bi_iter.bi_sector = iomap_sector(iomap, pos);
-		bio->bi_ioprio = dio->iocb->ki_ioprio;
+		bio->bi_ioprio = iocb->ki_ioprio;
 		bio->bi_private = dio;
 		bio->bi_end_io = iomap_dio_bio_end_io;
 
@@ -350,10 +349,16 @@ static loff_t iomap_dio_bio_iter(const struct iomap_iter *iter,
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
+		    pos == iocb->ki_pos && n == iter->len) {
+			bio_set_polled(bio, iocb);
+			dio->submit.poll_bio = bio;
+		}
 		iomap_dio_submit_bio(iter, dio, bio, pos);
 		pos += n;
 	} while (nr_pages);
@@ -511,6 +516,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->error = 0;
 	dio->flags = 0;
 	dio->done_before = done_before;
+	dio->wait_for_completion = wait_for_completion;
 
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
@@ -597,15 +603,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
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

