Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606327;
	b=xoZxdojMHxl67lorwSGUge3kXxjjNxJaKbd/WFDAwK8HYWBN1leJBEW1Rqn3gpvqFKoS
	 1sY42pU/BZ+4/RGaeVJkw2Yqr/cAy9tnbBCuA+sgmjAOHJkbMR2W5WXjR31fxbnAPHcOn
	 w5VCb6rfOnkbJpDp1Ds4JzZNn0jLZ1EsWZT6k35IzffSvcuWyO7UQ5CO7jLspDDGvZOcw
	 vIefPeH99dm51zt6MeDXUVSS6BDgzhUbuC14DYb0w9AY10+EC9nOcZRKx9enqz+gJck4I
	 c+FEsRFgvkTOogWx0YWOpjxYLMmEO8QJybiDMwtHvDnnaKx9QOVSsJ/z3mog50KQb/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jBrgGeM99Wec70MrJnAUNeM3gGw8AUbd4ewI66L6GTA=;
	b=nXKfJD8wV79gNYWt4gzHaa8mSZ2LAj5m6xrLS52gn7BNfkCpygxtEY0yxuMzuKyer/PF
	 ubLKqK7nnjmwOjzsA3O454usO5S93QBdsEQXvqJvZ1tY8kVDgQNOZ1CNoZuX/2wUaXCc9
	 EdwwBkxDkqEdkZQLJW6BHtcoSEOMOc1sKYxt9Y9HlxP75q+9Au59/24vZuXMMezPn61lv
	 TV7apao7a2NzBuOhN3/wRqrlZJ1LF48lKCH6C5lficZwBA+L2ShWDIgvk7STEj5NXsPCi
	 +WYFU7M9EUQT8qNrEX9J3FfkPIIUQFjbZ4zVAyExx9LYA3KE3z2fIQzhtVvqt4XZQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=SqYoSN8a;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55DB606A682
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:05:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55DB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=SqYoSN8a
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1469580f8f.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:05:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797606325; x=1798211125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jBrgGeM99Wec70MrJnAUNeM3gGw8AUbd4ewI66L6GTA=;
        b=SqYoSN8aVrGEft43/K02k8g9U73CsxAMp7TZuVLsKrTIK+tlllzxdVfjnH006h0aKc
         ezTAU5fyywMyKFuDIXJc03l8PXX3NCr0FsLU2AIjcMYlFAOXCJYERI3FV5kU4WCLYPV3
         jJRayWN1Q2hQs8QJK3EMFwEsSJgCJI9RSDiA9ABo5Wo7T99MW/qS+yQauFdkrxgXheYh
         8DTPFATZu0+4XAx2Ht21jyKnKIR/6syAT7NW6a9lYCB83dtEAE1MfWg7VbKiTSIJ1FR2
         f7a2QxhEVLwYtSpjAhtT975HyTagX1oGCGniRSzXIQ4gfFpVcnafTTIdhkdxYIoCnjZz
         DCeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606325; x=1798211125;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jBrgGeM99Wec70MrJnAUNeM3gGw8AUbd4ewI66L6GTA=;
        b=cXHpIGwp6kd11UmioohgPWjJcEbuRj4MD4WKu0aqi6rEOg3XPnlLyfDTdwGF11/sR+
         w5sYxmwcV2b+tmpOFNMunF5s7pMafwZcG3fsp7rw8lSnCIqADgsBCxi3jWIAMpDXpslh
         zkAzqXIGDw4w1a0BNIVM1yi7MZUMtFn/ChBf0vQu/5aO3G2O2FARyKrZ4an9pVLZFSwQ
         MKvhDTOXEJGpYnJPy9m4qiJlkeQl4ukXukomADdd6hvXXW2FZ7YJkIGTfG+uWHrhc6uF
         J0kcTWPPk5hZUTvLkIOtPpOlKv1Qms7Z7qJ2hCvMV1PpdFx5r8FXv7S52we+y5WuMFGH
         8z4A==
X-Forwarded-Encrypted: i=1; AL+hErEuQ7soiUwy4FFgsE13+D1pTCE0e4Iv4+v2V8mDxlSwWun0SIZhdIKVt8WW0vTv5XemEzzYi/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywiBLH+EgaVT16MwW/MvaTTRGqgY9xyYfb39pLWOLBio3icIn
	/NH6vwQwWJ06Vpy5jZy4WtL/zEtWOaWuXgF6q1O0BYaUJk87FXbyQ25MurMGHN9o9bA=
X-Gm-Gg: AZFdTZfDw09OFY6v7k6nNK72Bf2Zd2xX7WAP9TG5qHxTa6txFgsgmRucNI+78g00+o4
	PYRW1EKXJQlO7Gwy3La4WZR8fzzoK4Ms2+qVnIVeUm9AnO+T/mvWVfzfNQzs8zA6oaHQCQKIM0i
	1ZQIYDygP+YZcRqIO3G+FtBG5WNp3xEGmzazYmuWDPwfF6vWsHfK1RvMNiPadb2qj9Oe9Yu2H+z
	UZS7Jrm4rGhhFBw+gDhhdi/c8TOQlPvoW7D6ralo8RMpuyZNDv3RQ+lpBmqmTxADRyQf8RY927j
	wSFL+GQRtEP0cNFlefKejb7zczc/khN8esCT1/JhSS/ngQRO4FDmR8wCFGbmfzxjl9uwXpfVvbz
	6L5kiixAccxpfnO0815s4y4TsSBLEg/E0pAzl5ZLtsUhnpjbZiVA8hLBWieDbpxFjHQoYgRujd0
	Go31v6LpWp+2gBexZi5MNGqg3nDyUYVbrpA6Xj6f1cj6F7wSqrEOC5dlzplYU5VPaUQavNOpSn2
	lRKhGhPtjvJgEd7fhrhVgSC6+M8BpuNcp+JSDgnoGt/X+28XQFDJDJBG3q5DiJbbGhfDqc0OHQK
	vR4vNJ19k7tYFgAPcxbowfRbdcWD7pwA+oNJlUXbx0MgxA+FpkHGSjDIz7MzryxvwOHwGD/GewS
	SQgWpB3JPYsxcP76LjUWPzi63BioQur58aZduxiHJpj6Shd6jutQK3Abfk9bF+pC6nlAb7sxOtk
	C3u18JbMZ28fFRW0/G1laXSIIww3L6pTNZBK5P8NlJOpwSJ3bI0D/JV4ZTsc98
X-Received: by 2002:a05:6000:144c:b0:4ec:d913:46cc with SMTP id ffacd0b85a97d-4ecd9134909mr6834770f8f.28.1797606324892;
        Fri, 18 Dec 2026 07:05:24 -0800 (PST)
Received: from localhost.localdomain (90.52.65.37.rev.sfr.net. [37.65.52.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0ebf1e36sm9549510f8f.59.2026.12.18.07.05.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 07:05:24 -0800 (PST)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Nass?= <frederic.nass@clyso.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ng Tian Xun <luckilystar08@gmail.com>,
	=?UTF-8?q?Th=C3=A9ophile=20Bastian?= <contact@tobast.fr>,
	Ilya Dryomov <idryomov@gmail.com>,
	ceph-devel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
Date: Fri, 18 Dec 2026 16:05:19 +0100
Message-ID: <20261218150519.74965-1-frederic.nass@clyso.com>
X-Mailer: git-send-email 2.49.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), buffered reads and writes on a block device hold the bdev
inode's i_rwsem in shared mode across the whole I/O, while
blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
therefore has to wait for the buffered reads in flight on that device
to complete, and readers arriving behind a waiting lseek() have to wait
in turn.  Processes doing lseek() + read() on the same block device end
up running one at a time.

This is visible on any device with noticeable read latency.  With a
dm-delay target adding 100ms to each read, and N processes each doing
20 times "dd bs=100k skip=<random> count=1" on it, each process takes:

  N    before this patch    after this patch
  1          2.1s                 2.1s
  4          8.3s                 2.1s
  8         17.3s                 2.2s

While this runs, all but one of the dd processes are blocked in:

  blkdev_llseek
  ksys_lseek
  do_syscall_64

pread() and O_DIRECT reads are not affected.  The problem was first
reported on an RBD device backed by a slow HDD cluster, after the
commit was backported to 6.1.y.

blkdev_llseek() does not need the lock.  It only passes the device size
to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
size of a block device is updated under bd_size_lock rather than
i_rwsem, so the lock never made the size stable in the first place.
The lock is a leftover from the time block_llseek() open coded the
f_pos update under i_mutex: commit 5d48f3a2de56 ("block_dev: switch to
fixed_size_llseek()") removed the open coded update but kept the mutex.

The file position is handled by generic_file_llseek_size(), and
relative seeks from threads sharing a file description stay serialized.
A block device file has neither FMODE_ATOMIC_POS nor ->iterate_shared,
so file_seek_cur_needs_f_lock() is true for it and SEEK_CUR updates
f_pos under f_lock.  This relies on commit 1448959fe3d0 ("fs: fix the
SEEK_CUR f_lock condition"), which is in v7.4-rc3 and was backported to
6.18.y and 7.3.y.  From v6.15 to that commit the condition was inverted
and i_rwsem was the only thing serializing SEEK_CUR on a block device,
so a tree in that range needs 1448959fe3d0 along with this patch.
Kernels before v6.15 take f_lock for SEEK_CUR unconditionally.

Remove the lock.

The regression was root-caused, and this patch and its tests were
prepared, with the help of an AI coding assistant (Claude Code).

Fixes: c0e473a0d226 ("block: fix race between set_blocksize and read paths")
Cc: stable@vger.kernel.org
Reported-by: Théophile Bastian <contact@tobast.fr>
Closes: https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27UQPQ7KREREY6OZUHWADOLIGFX/
Link: https://lore.kernel.org/linux-block/CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com/
Signed-off-by: Frédéric Nass <frederic.nass@clyso.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
---
Changes in v2:
- Commit message only.  It now says how SEEK_CUR stays serialized and
  names the commit this relies on, after the review Jens forwarded on
  v1.  The code is unchanged, so I kept Ming's Reviewed-by.

v1: https://lore.kernel.org/linux-block/20261218080359.19123-1-frederic.nass@clyso.com/

SEEK_CUR test: 8 threads each doing 1,000,000 lseek(fd, 1, SEEK_CUR) on
one shared fd of a loop device, three runs, final offset (8000000 means
no lost update):

	                                 before      after
	v7.4-rc7                         8000000 x3  8000000 x3
	v7.4-rc7, pre-1448959fe3d0 (*)   8000000 x3  4006557, 3887625, 3795021
	v6.1.187                         8000000 x3  8000000 x3

	(*) with file_seek_cur_needs_f_lock() as it was before that commit

Ming's Reviewed-by was given in the regression report thread linked
above, where Ng Tian Xun also reported testing the change on x86-64 and
arm64.

My own tests were done in a KVM guest on v7.4-rc7 (741be8d29b7e) and on
v6.1.187, the stable release the problem was reported against.

Reproducer (dm-delay adding 100ms to each read, over a sparse loop file):

	truncate -s 2400M /tmp/loop.img
	L=$(losetup -f --show /tmp/loop.img)
	dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 100"
	D=/dev/mapper/slow
	loop() {
		RANDOM=$1
		for _ in $(seq 20); do
			dd if=$D bs=100k skip=$((RANDOM % 22500)) count=1 \
				of=/dev/null 2>/dev/null
		done
	}
	time loop 1
	time (for i in 1 2 3 4; do loop $i & done; wait)

Time per process, before -> after:

	            1 process      4 processes     8 processes
	v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
	v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of the patched v7.4-rc7: no warning, no lockdep or KASAN
  report.
- The patch applies as is to linux-6.1.y, linux-6.6.y, linux-6.12.y and
  linux-6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

 block/fops.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops = {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
-	loff_t retval;
 
-	inode_lock(bd_inode);
-	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
-	inode_unlock(bd_inode);
-	return retval;
+	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.39.5

