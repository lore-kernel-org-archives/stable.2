Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349414;
	b=i2b2c26QHeBjBVF4+32oZZnOnIOzmaH3Uh02m4mb+55GjWjQKSROU83dv78QVAR7p4U/
	 rfmINmozBt0RiMkbzAXw1R86cqCZoJH/3pKPTAwAyxNvzAP55MoB+1pn1gQKu2tQTXme2
	 b9wIKphisZdjPGNu2CCuHj9KIMBloJmE+rg3PNp/X0lXMZtry9rUIrDdvKoimm/EkS8zN
	 8TsJ2q38BcCrQkqoDxY2ipHWBdIOqhqC5HEqsjnh/JTYHm8FOjJaK4gy62xiWFDPKOUxQ
	 G3MJGIVmJNNVomyIXkRIY9TUXl9S1iXLUKCqaLjNmTjvjn00uTjK1cXG8cZufry3+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FYlPGrOQOT1YXexKnKUNb1u4hXVTmt+dL9Znt4Uoea4=;
	b=o7yJh0j8+iEXwT6B5DhhmTN1i4bKAeeA7NZj3IeiXAseYJQBDp4ditKlTgG2w24nq3na
	 K01trMuNsxWkpA08WQusq8qBI79d2CekU90zyDsMc+7x7UC3MDWLmEpm/frRsQwv5LGwk
	 RdS6PIZwu++H3PC4uuA9+iK4UpknqKCRtqLnRAnKOG0RSaSx2J7hp25P5tZGpU9OpP2mq
	 HP8lkGarVLKipKNbvbR3z4OtOvnnCLW19wCqGvXXtKAhmDpxvX0YzCBXGtZl+wSL+YwGq
	 qczCDIR4J1IpIR1Vk/gYPjvpEgJIbnCknIC4aQw6xWFIFOrwNBtLgWtOukHWLBfcGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1wMhWaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01D5606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:43:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I1wMhWaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9211F00936;
	Tue, 15 Dec 2026 15:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349413;
	bh=FYlPGrOQOT1YXexKnKUNb1u4hXVTmt+dL9Znt4Uoea4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I1wMhWajqJ/ekijldcz/H247pHlQt5Oqe7dhUgCJCOmFSbMTsVXdf9wYpJf9Mcr3P
	 +k+oLPmO76rb4VOIEvUKwatV+4TTJVRGnH+SrDyvxsoxHB3mnEQqZLy5mlR7O4mPRL
	 FPMMDn1gO4g83Gs/6mqr/Ld55rED6GhWj12feN0qjwnwT+eMVlyJ+KRm9+PLN+hRNf
	 16baQfznni1PwQyoUwEZQfG4gpkfHRRgJZ3nLzLkq84LSVVdMvWlkRw7a/hUXypYlq
	 UwyIvvtq8YAb8eVQqGBw4y6OFlCk6nOvLy7JNd4r2m6VTrr48z+N/a/TcT3TCgnVis
	 CoqZBZMaDBaRg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Joseph Qi <joseph.qi@linux.alibaba.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] btrfs: don't wait for ordered extents in nowait buffered writes
Date: Tue, 15 Dec 2026 10:43:31 -0500
Message-ID: <20261215154258.3983277-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121500-upper-primal-1be9@gregkh>
References: <2026121500-upper-primal-1be9@gregkh>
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

From: Joseph Qi <joseph.qi@linux.alibaba.com>

[ Upstream commit 0dbdb81da6fb510c0ea24c6e19d65f24e9e8a21e ]

lock_and_cleanup_extent() honours @nowait when taking the extent lock,
but then waits for an overlapping ordered extent regardless of it:

  btrfs_start_ordered_extent()
    wait_event(entry->wait, BTRFS_ORDERED_COMPLETE)

BTRFS_ORDERED_COMPLETE is only set by btrfs_remove_ordered_extent(),
which runs from the ordered extent completion work, so this sleeps
uninterruptibly until that work gets to run, and it starts a
transaction.  A pwritev2(RWF_NOWAIT) buffered write must not block like
that.

This used to be limited to writes starting below i_size, because the
ordered extent lookup was guarded by a start_pos < i_size test.  Commit
ec78575dde99 ("btrfs: always wait for ordered extents to avoid OE races")
dropped that guard so that appends also wait for the ordered extent left
behind by a short direct write whose i_size was reverted, which made the
wait, and the blocking with it, unconditional.

btrfs_write_check() rejects a NOWAIT write with -EAGAIN unless the inode
has BTRFS_INODE_NODATACOW or BTRFS_INODE_PREALLOC, so the inode has to
have one of those: a chattr +C file, a preallocated file, or a nodatacow
mount.  Those are the usual setups for database files and VM images,
which is also where NOWAIT writes get used.

Given such an inode, an append write does reach the wait.  With i_size S
and a direct write of L bytes of which only W get submitted:

  task A: O_DIRECT append, short write  task B: pwritev2(RWF_NOWAIT) append
  ------------------------------------  -----------------------------------
  btrfs_split_ordered_extent() gives
  the submitted part [S, S+W) its own
  OE, so dio_data->ordered is left
  covering [S+W, S+L)
  btrfs_dio_iomap_end():
    i_size_write(max(S, S+W))
      <- i_size reverted
    btrfs_mark_ordered_extent_truncated()
    btrfs_finish_ordered_extent()
      btrfs_queue_ordered_fn()
        -> endio_write_workers
      <- the OE is still in the tree
  iomap_dio_complete()
  btrfs_inode_unlock()
                                        btrfs_buffered_write() at S+W
                                          btrfs_inode_lock(BTRFS_ILOCK_TRY)
                                            <- succeeds, A dropped it
                                          btrfs_write_check()
                                            <- passes
                                          copy_one_range()
                                            lock_and_cleanup_extent()
                                              btrfs_try_lock_extent()
                                                <- succeeds
                                              btrfs_lookup_ordered_range()
                                                <- finds A's [S+W, S+L)
                                              btrfs_start_ordered_extent()
                                                wait_event()
                                                  <- blocks here
  endio_write_workers eventually runs
  finish_ordered_fn()
    btrfs_finish_ordered_io()
      btrfs_remove_ordered_extent()
        <- sets BTRFS_ORDERED_COMPLETE,
           B finally wakes up
                                        -EAGAIN propagates back through
                                        copy_one_range() to userspace

Because i_size was reverted to S+W, start_pos equals i_size, which is
exactly the case the dropped start_pos < i_size guard used to skip.

Return -EAGAIN without starting the ordered extent instead.
copy_one_range() passes that straight back and btrfs_buffered_write()
returns it to userspace when nothing was written yet, so a nowait caller
retries from a blocking context without IOCB_NOWAIT and takes the
waiting branch then.  btrfs_try_lock_ordered_range(), which
btrfs_check_nocow_lock() uses for the same purpose, already behaves this
way.

Fixes: ec78575dde99 ("btrfs: always wait for ordered extents to avoid OE races")
CC: stable@vger.kernel.org
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Adapted the single-folio code to the page-array cleanup path using btrfs_start_ordered_extent(ordered, 1). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 2433ea97fb850..f4e3520762c23 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -997,7 +997,14 @@ lock_and_cleanup_extent(struct btrfs_inode *inode, struct page **pages,
 			unlock_page(pages[i]);
 			put_page(pages[i]);
 		}
-		btrfs_start_ordered_extent(ordered, 1);
+		/*
+		 * Waiting for the ordered extent blocks uninterruptibly, which
+		 * a nowait caller must not do.  Leave it alone and let the
+		 * caller retry where blocking is acceptable, like
+		 * btrfs_try_lock_ordered_range() does.
+		 */
+		if (!nowait)
+			btrfs_start_ordered_extent(ordered, 1);
 		btrfs_put_ordered_extent(ordered);
 		return -EAGAIN;
 	}
-- 
2.53.0

