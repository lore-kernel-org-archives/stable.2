Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348810;
	b=ltbkWO2tERPFUowofj7G6COwcgknnVDPuSf7+0on4DPX3e4wdwiFruqNguiajAZ2JeZh
	 lGlYRVuxIi35Y9/mwNlQ5ApDQCeG8+1M2gCrE/xqytdz5/Yl9Krsekl516A7+xuhAapjy
	 YuiB2gibptDUX59S5UAYdsRvUDOJjBkKnZQSuRB0CuLhR26pgTUX26FYcbM8arwoVhH3R
	 WCLp8IDn0r2onKcTKkfSJeq3xBPwP3/OU3EcQyPoSqsYYowiU4R6GJyxjHJGR7o19H2ZR
	 3l0/69F/cB5bDa4fimVTAEtmto3Xf3anGxbLXgk3NHavmpnuzCx1bPlECWVnxo4SLfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348810;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JXwUEVLHgRjxozK+/JBYRJ5Zaims0UuXfS/TNtZtLk0=;
	b=3i9xbiZCerQbSC9Xr9SCF+J0dEgUazLKqMcwRmE8N4GpkrYxvvz6LFMkFqGcLShnt2ZE
	 WDwJfhdpByShRgBbpFCfFdmtb4REt96FTXaXnIBJ3BmNR/Q0xZ5Medyu+pGpto2SD8qnN
	 N+Z9juD/qS5j30od9/DzCZG4XReRuqqNaUO/Wa/l9b1KQW8d0P8BjAkneNGRjI6DO9UV5
	 TIRuWaevCEff/8S/oPD5IexlhKM/uz00B75RS70s6X5ForNrgnTmhHxLCfEv/akqh1SbR
	 Y9/VTmrp/1hPVf8R4HU8xmVMuYXDhEo3oIfEzyeyvNbqBaww4LIBY6Y04+dhFtutp0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V83hoGVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F0A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V83hoGVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04B91F01564;
	Tue, 15 Dec 2026 15:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348810;
	bh=JXwUEVLHgRjxozK+/JBYRJ5Zaims0UuXfS/TNtZtLk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V83hoGVoLUHH/FfLxlS8CgAAQ0InkZC0R2DilbN2lMg+52MA7/JI71XlY0xUkcT5l
	 oHeQ05zjkinKbH7OcOwh4mOhP8gIBUx9e01dSWKWQV/R5WSbg+ZvY06AyKBNyh5HVi
	 OhPRT8EHw/KK6+XTl0njex6TUmCRDcS77AZ6E7dG2qNZF9TIdjn2rRzYjTATKOFto6
	 62GsA1tAfZXb5tyTbBR/9AVSd58fvqEypjOEbN0OMV6bl0oxjmzKOqt8krGx0437sO
	 EcJndLfde+JtTvwxE/iivYZI7duH9m9T6nMZI9lcuBg9oI0EjNDEd4zdai11EB2ztW
	 dpVsc3Y8U97eQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Joseph Qi <joseph.qi@linux.alibaba.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] btrfs: don't wait for ordered extents in nowait buffered writes
Date: Tue, 15 Dec 2026 10:33:28 -0500
Message-ID: <20261215153244.3811663-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121558-untangled-jailer-41f0@gregkh>
References: <2026121558-untangled-jailer-41f0@gregkh>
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
[ sashal: Adjusted context in lock_and_cleanup_extent() to account for an array of pages instead of a single folio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index 87b8e4a2f9ac9..8580e43cc50e7 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1018,7 +1018,14 @@ lock_and_cleanup_extent(struct btrfs_inode *inode, struct page **pages,
 			unlock_page(pages[i]);
 			put_page(pages[i]);
 		}
-		btrfs_start_ordered_extent(ordered);
+		/*
+		 * Waiting for the ordered extent blocks uninterruptibly, which
+		 * a nowait caller must not do.  Leave it alone and let the
+		 * caller retry where blocking is acceptable, like
+		 * btrfs_try_lock_ordered_range() does.
+		 */
+		if (!nowait)
+			btrfs_start_ordered_extent(ordered);
 		btrfs_put_ordered_extent(ordered);
 		return -EAGAIN;
 	}
-- 
2.53.0

