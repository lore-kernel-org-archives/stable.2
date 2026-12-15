Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340187;
	b=5Fupv98bCSgwk3U/ubzwVWf2SWSc5Bg7hrLzLaMxXPJ+RsUmYn5Taef+SyDkeq9NAZ1u
	 LIn2VT0LSz6mIAbCnzoIOqI2YUh9V2jR0TgKsW0+JL21dzkITUz727KG9pAR+h1MhoCfe
	 oxI/JhSRi0q/SUZShBoRmROf7s1FSt82U8URNgAUqKKE7UC1iqgFScy7AsEo7pUxl4Qf0
	 m+0/eczijGz7EzTRsY1jUcvS0S14aXLH2YyroKYXU6krRdYmN89C2icTPcU44MxnLmpmX
	 P7XZj5Xxlr5zTktnXYYX5VF2f3QJQ+xW4gzXFTB3s1hWrFj5T/AgSTR9b6KKOty8riw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340187;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wyJuHfrqqASW0kW+JE/F59yyxtedufZUc+VZju0aw1Y=;
	b=hGl2XqFQ7azy7hq2sv2V061ufxt0cZIUFmjd7wdQoiX1veDo4s58Qyd4dovNnua6PqNm
	 Iau3UniXDb0w6lYagjqcdegyrSPB0HDGocfB0fYasJWH4GGcYZk/XRAIuyzZ5qoCvwdVw
	 /UaYQPxACCaQQb/m3QbYR48vmgwFbLRGmCjMumLbXlhDURr7JqjrMixife8p1s2ekve8R
	 cbJB4hVpMePkLfu1haUv59b4TPOwe/CoLY5SlnxWexIL8HBgMJ1sJVlArxjN4src3tB9J
	 KWZ21szuGJe6iEf1xuruDKoB0kM3CJkiXtvZ5CPlslvlfDbA6E2XpK9Z8Gb0Pipa19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q6fRlB0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9207606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q6fRlB0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8011F00936;
	Tue, 15 Dec 2026 13:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340187;
	bh=wyJuHfrqqASW0kW+JE/F59yyxtedufZUc+VZju0aw1Y=;
	h=Subject:To:Cc:From:Date;
	b=Q6fRlB0hkz59r0iIL4TgVdDFASTnkNAuJjobS76JHL80UvYiT/if+Gx0v2Mk6ihkA
	 T+pcwyXVRCaMSkBojMZllAWlEFT2lplqS8Zu7MGZHRwdFumisPZs3Vwy8nGx2V0tZF
	 9++1mKGE4Mdw2SP5c31WlMcrci0atW46bzJDQ4dM=
Subject: FAILED: patch "[PATCH] btrfs: don't wait for ordered extents in nowait buffered" failed to apply to 6.12-stable tree
To: joseph.qi@linux.alibaba.com,dsterba@suse.com,fdmanana@suse.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:56:58 +0100
Message-ID: <2026121558-untangled-jailer-41f0@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 0dbdb81da6fb510c0ea24c6e19d65f24e9e8a21e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121558-untangled-jailer-41f0@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0dbdb81da6fb510c0ea24c6e19d65f24e9e8a21e Mon Sep 17 00:00:00 2001
From: Joseph Qi <joseph.qi@linux.alibaba.com>
Date: Wed, 11 Nov 2026 20:41:52 +0800
Subject: [PATCH] btrfs: don't wait for ordered extents in nowait buffered
 writes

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

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index f978c6524aa0..e84e9e129169 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -916,7 +916,14 @@ lock_and_cleanup_extent(struct btrfs_inode *inode, struct folio *folio,
 				    cached_state);
 		folio_unlock(folio);
 		folio_put(folio);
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

