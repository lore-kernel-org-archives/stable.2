Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581054;
	b=SiJFa5/qaUR/brPuLD2RDAvZsQ74A7YEph8xuPuhelLRLp6jZBVg8ms5mbwqYwtuwDmi
	 vpNqxOzpzwAnpCLPg3xhgkkon+IAqlmXmszJOXoXw89+Jfs1Vg9uhv6VHAa/3PBWcJ8MJ
	 QqKAKjSxxGB2WPdfRqpRFhfbXlSh7629Qbu+EoaA5ht7ODApdqa7qNNKm8+fESZ8dnyJg
	 DOki/RpvNgGr6i1w6Qtk+SPcLgBbYleXfgyjeEf+rbk5/yjyFGb3iCOD/pK7JSBI5FWHZ
	 3NE86PZ4feJiHuLhIIf/BbO0Vp1OH5xBkHsuU4MCBg/Ywqwc/3b81pCaeM9Vzvql3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
	b=K6S6XStbn62E2GeCnGIWwrzeXKc1nvaVRe8b1RmCy5xOuB1PFLGQ9sR2WMWqWLvL/yU9
	 xA9SNIwL8HCwovIWwkdMSpV244u+Oc6SY5BSo6aab7w+mhb1WQYsXpyL71nfnLOofqbC4
	 iaNDPfxdQIxJii/Lhu/TVV//BHnWMpPEx9QR/Mq47RGlB0CSEJio0LEUqn4gGnzt2tLH3
	 G0GMAT8ZJ4lK7JNx9XIGbIXGAFB6a4XM4rFKTo0Kb9VcaZyWmp82uEwpWXQALVW9IIYGF
	 81zEBa/nUWczHAtZFKrTQmmCBRlOS67nj0LbJ0NLF5YR4K6khtbEQBE0o135isXWGRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zhywg4SU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E6E606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E6E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zhywg4SU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so3604195e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797581051; x=1798185851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=Zhywg4SUmNDb4+pQiSr7TN7xLYZoMXmmjLSoUdtKOvJ4n0tQdRzMQIB9S2E41HoHuV
         98hxphiSsoeoY0Dw6d1NcEPZbwGesL7V7j7W9nEir+cdn1f2tqsttJ8GZ2N4DKHq/RHi
         lssfi6quObCYPnZXuuWrmhpqkvgLSNqwkK5359RDduzKrU4XlDRCGKy3PUawwGp0a9FC
         JvoET8Zj8aoWQQ7w+0UOQOAQOsM1uJMIIz74j/bSBnCrEhHtbyulVtRYPbsveQjYGfvq
         +viJZx4z/GJAaTcCZ7Bmc87T0SH/fENaTY0+03DDyGa3vTHuEzcB49XuBFKKm6pQyTZk
         z0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581051; x=1798185851;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=PK6i43HVUCCpX67kE2Hv1Z+6ES5tEK4+oLE+gyFK+XXFYJKWwIzVwHXmi+vOIbqpt9
         X/VaMrkD0ebllbF5ZKhJWKm8El2IOKQMZp7mYm9qYYQ5ZDSYf5eE1ELL9vkP4sdvSvZm
         ujk11rNR+z0RTnbH2iFJBzrKFvzrIB7k/w/ugRd7inVD1tyQdWAC9mvOQAx5pGC6C7lx
         Cp44CbCIYq9COvTCgccj0TEW4tKQd08XYbOgA2mWzCb6hAtrMbT5JDtAwr03D3UxZi7K
         1zyR5YitRwjNyS/LXOUNr65lRfPxRtjTVO5PflIz6cyP91b3Brx7T5YKjoCVb3bw2U50
         atPQ==
X-Forwarded-Encrypted: i=1; AL+hErFB51/bLCixCBPw/c7pYkqqzmiNi7x91+A15fGAkwF39TZ/V0jEcU2iu39hel6iZHmFKCO5B54=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqVvb7I5Ce4brFdX86jyzV6hyHpw9slErdI9VZ38tII/LOC41v
	8851mErnEIcFbxME2TIr48IkPUEyQYbp4FG4R1hD8bl3no4+sY8pFUeVujhWwJLYB6k=
X-Gm-Gg: AZFdTZeD8Fq9aHoEXl/5Hs/4WdDOe+Pm5v9kg2nReY9bxkprEB3Gg39BooiFPXhEUCM
	UQy6ZYkgxKZ/HKdcobSEhXuvVC9cEsbKSDUGb2jhVG3lRCcQBnehW+aAavd6R+M9ZZT+/t7NX1g
	erXB9ZQD+7kKOZcEyMEKtUy4bb+MxniPns4ZtJpr5kGYZhsxN4s0Tejd4yHmW4AT9PZLR76x2C3
	XEcZ5bJ+Vby7dbhJkJ4vwi77uxNX1VM2tU1M1u5/3Wc/HzqN+2wt87T+/PTbjyeC1b5uyoLxgNZ
	x08bnFw2YMB5b1vQrTxR3f09chEh+Pp5CHuY0KQQzZqdaIU4t5Vf8G2Ywqh96ctOQfc/w6tVE9E
	BuyC5UJ5RY5mbDntUpCEKqfLy50WYZIxkN0TCRvVTOnTXRJzOkPe/5rh6CHKWyMN+/49+V7KjGv
	pgayq77L02QClnlATwKPYEpemRwK3egr0pQmwzyurUasuDmR0WvaSf/6Y4ly/dPy51Mk/zqv59O
	R/YIcBwsqgn9u9fRgsknS1mNvAv/v2oQ5qCzY+Y9wsiQd2DUEiDnHgZR+PsfOtOE+kNANISsKOT
	BH9unnF2elhurbbuAceBXxUeZSGMIG5r/jPkc+dKW00Y4BXNAlVbbWEctCOywf7MlCn3tpLrlt6
	04+N9R2RU6Scy1HSJzgS1M0M6HkmyaD9mHt3L+b6QXZIic/wC/Sa19C5fWTDyxGweL+G8ApDd71
	blEqiZG36Joc5bRu+vpP+B/kn268cEmqBfSOe0qK8=
X-Received: by 2002:a05:600c:4e8a:b0:4bd:95ad:c44a with SMTP id 5b1f17b1804b1-4bd9e0f30a4mr73156615e9.5.1797581049375;
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
Received: from localhost.localdomain (90.52.65.37.rev.sfr.net. [37.65.52.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7332785f8f.57.2026.12.18.00.04.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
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
Subject: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Date: Fri, 18 Dec 2026 09:03:59 +0100
Message-ID: <20261218080359.19123-1-frederic.nass@clyso.com>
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
The file position is handled by generic_file_llseek_size(), which takes
f_lock for SEEK_CUR where needed.  The lock is a leftover from the time
block_llseek() open coded the f_pos update under i_mutex: commit
5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") removed the
open coded update but kept the mutex.

Remove it.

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
This is the formal submission of the diff from the regression report
linked above, as Ming asked there.  The code change is the same.  Ming's
Reviewed-by was given in that thread.  Ng Tian Xun also reported testing
it there on x86-64 and arm64.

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

