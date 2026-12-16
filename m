Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430434;
	b=MNopTlHVkW8oNlxfdn+Dl+Dv5fh+KcaJV1AQHws+yX/tb2md1ria9EufOPy5CxTl5w/Z
	 vZHRd41ArKfyLQUrFTfdh1XsZe/ulzgbknpe7IX+CHaSDnksjydSdivDFwr3laZMMesXe
	 WhFiU8ziYSKvMlQhCJ1YifDPqfrNpnk8uOZ/4FIowo+FGZRLVfVGJlnbAWRlOSAeIcV4S
	 wdpxBTnxO9gqMNi5baPVV+ZjTdDociiig+XLSXJkZ8T0ZGadOMrWwKNhDOQeyAqtxfBIF
	 4cU4wDVy4xb/T9EqDzvPiUfL4gkPbiueT2m97q10QwIpo2Gyjc/n1R4KDJnz98AYIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430434;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xTLIFFHSVkrA5mPDU1n2DaaYeUM16m/R3Zri/r7Y2ug=;
	b=g8JvZxEdr5o9K5Urv5cFq4v/Lpif3WplVhjBV0pU/uhuSRwtbvVi/xWEUKCkVn3Jqurw
	 1tnLsc+xV/lSf7+m813FkrcFuEokT0ZycSUYi2kGLDjvYldA40gX5+lojPb28VNIUbqHF
	 mfhp+ZsHWv6EMES3tgrhi0A1WDuPw1riDbgsO1vlMLOBlbibjtsdL//8PFsjXRh64pLoM
	 bJFHBheAdSrwGNMjjXPZsvrJKLAfKedY95p8gpUxZ2OemvxBjcDCfP3ysabUULVodlj5K
	 zWvqMK8hTdZU9Bxj9T6BAugvcQgXzs+7e/0rR5B2jqLv1Xo9uiQXG53C+QzxSbSrDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CP3LfhkX;
	arc=none smtp.remote-ip=91.218.175.17
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33716606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33716606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CP3LfhkX
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gbQ2H5onWgVhwzJbqQQT331F/78M9o8rJNhETXAOWR4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797430431; v=1; x=1798035231;
 b=CP3LfhkXptIITezj6spk3jYUxk+vQ1E/cPHOna+sPk1deqQPrlgrSKAr6UrgyLJGrD7Us248
 p9ssI0DqfMsxzkAYpd1RxlTXa1WFdvTLADRUU7YmFtOV105WJ//g7q3uHDcsjGGZ8QgtT+1KFqy
 Ck4xejulLgcvRNtDlybAG0fs=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 9f3856a82d0b0b2a;
	Wed, 16 Dec 2026 14:13:51 +0000
X-Mizu-Trace-ID: 9f3856a82d0b0b2a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: dsterba@suse.com,
	linux-btrfs@vger.kernel.org
Cc: mason@kernel.org,
	wqu@suse.com,
	johannes.thumshirn@wdc.com,
	boris@bur.io,
	josef@toxicpanda.com,
	tj@kernel.org,
	loemra.dev@gmail.com,
	Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: keep the blkcg association of mirrored write clones
Date: Wed, 16 Dec 2026 06:13:43 -0800
Message-ID: <20261216141343.1552280-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

btrfs_submit_mirrored_bio() writes the last mirror with the original bio
and every other mirror with a clone from bio_alloc_clone(NULL, ...).
__bio_clone() copies the blkcg association only to a clone that has a
bdev, so bio_set_dev() later associates these clones with the blkcg of
the submitting task instead of the one wbc_init_bio() gave the original.

The copies of one write are thus charged to different cgroups whenever
the data is written back from outside the cgroup that owns it.  When the
flusher writes back a cgroup's data on DUP, RAID1* or RAID10, only the
last copy is charged to that cgroup and the others go to the root
cgroup.  On DUP the cgroup pays for half of its writes, and io.max,
io.latency and iocost on a device holding one of the other copies of a
RAID1* or RAID10 chunk do not see them at all.  Data submitted by the
async compression workers is not affected, as they attach themselves to
the owner's blkcg.

Tree blocks are split the other way round: they belong to the root
cgroup, but when a task writes them from fsync or a transaction commit,
the copies other than the last are charged to that task.

Pass the bdev of the target device, as was done before the clone lost
it, so that every copy inherits the association of the original bio.
stripes[].dev is never NULL, and btrfs_submit_dev_bio() still fails the
clone when the device is missing.  All copies of a tree block now go to
the root cgroup, as with single-copy metadata: 2000 4 KiB fsyncs from
one cgroup on -m dup were charged 151 MiB before and 16 MiB after.

In a VM with mkfs.btrfs -d dup and io.max wbps=32MiB/s on the writer's
cgroup, syncing 64 MiB of its dirty data from the root cgroup (128 MiB
on the device) took 2.0 s before and 4.0 s after.

Fixes: c3a62baf21ad ("btrfs: use chained bios when cloning")
CC: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 fs/btrfs/bio.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index afff5811c8fc58..9928d203772f68 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -507,6 +507,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
 {
 	struct bio *orig_bio = bioc->orig_bio, *bio;
 	struct btrfs_bio *orig_bbio = btrfs_bio(orig_bio);
+	struct btrfs_device *dev = bioc->stripes[dev_nr].dev;
 
 	ASSERT(bio_op(orig_bio) != REQ_OP_READ);
 
@@ -515,11 +516,13 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
 		bio = orig_bio;
 		bio->bi_end_io = btrfs_orig_write_end_io;
 	} else {
-		/* We need to use endio_work to run end_io in task context. */
-		bio = bio_alloc_clone(NULL, orig_bio, GFP_NOFS, &btrfs_bioset);
+		/* Only a clone with a bdev inherits the blkcg of orig_bio. */
+		bio = bio_alloc_clone(dev->bdev, orig_bio, GFP_NOFS,
+				      &btrfs_bioset);
 		bio_inc_remaining(orig_bio);
 		btrfs_bio_init(btrfs_bio(bio), orig_bbio->inode,
 			       orig_bbio->file_offset, NULL, NULL);
+		/* We need to use endio_work to run end_io in task context. */
 		bio->bi_end_io = btrfs_clone_write_end_io;
 	}
 
@@ -527,7 +530,7 @@ static void btrfs_submit_mirrored_bio(struct btrfs_io_context *bioc, int dev_nr)
 	bio->bi_iter.bi_sector = bioc->stripes[dev_nr].physical >> SECTOR_SHIFT;
 	bioc->stripes[dev_nr].bioc = bioc;
 	bioc->size = bio->bi_iter.bi_size;
-	btrfs_submit_dev_bio(bioc->stripes[dev_nr].dev, bio);
+	btrfs_submit_dev_bio(dev, bio);
 }
 
 static void btrfs_submit_bio(struct bio *bio, struct btrfs_io_context *bioc,
-- 
2.53.1-Meta

