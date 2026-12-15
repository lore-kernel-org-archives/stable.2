Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349671;
	b=r8eY+6PIt5bfBTDDDsZOJK1lsL9YbhNu0oj8E5Q8Nz4KKRPiWGHF88gEx06uDtq17oER
	 BEPHmJ86pQhOEfO3t4O1WPkvRgm9c2P/xzzlU6DwCX1/5c8D69dGpt/e+nfGoHrBcNMe2
	 LFjn++RIn5FgQtRh2qNkURuWH8WQ60cu0t0xQRR4epB63amCh6tMoDqSoRkW64j8lTVtm
	 zVap7P/nzpi+t2g8RRdfwuEM6m1qY432hbDrykf/H8J3fVBdSUZmTlGeP5byZmhR+Fuse
	 UMMsD7SNhJVrrIrmAs03oAlcCL34mO1J2qUQsTKfaG6svryw+yEhSpqV4f0bcHUiQQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349671;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QjE7ONIlw2XpIffhCvUZ6MAXw6HwOwjPlwIqFIAk130=;
	b=Xvi+UJoxT8bHt8JT+akZx4RgQsZKcg0vnMl0gAIvQeK+7mtHweHu0ipOWzlk3qLRiMIO
	 9StBPTZW3vm8iUl/q568w1TqNZSZX7nNbYwp4AbiW3gt9tp2dhSBBG0etm9pGrWtnXnkf
	 sYCdgeJNHGYS/+gbAAhh1i0H5ALRzNf1qxhla5O3QCWIufR9ZczIP4MhPLyNn0jtb8T6S
	 R8ycHvvxsk2xLZLcKiQ1I2yXzipz6dni0OiJYDnbEyyQjfnMfUXuRY9hy9EqXW7Eb7Z6m
	 TvI26i3FeObxC0K0TlDfIKuVlhvv0Q/eBrMoR9p0qeTkxdq66M29uHtIwx1gjaOlCuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S75oW9rY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12839606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S75oW9rY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C2D1F01565;
	Tue, 15 Dec 2026 15:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349670;
	bh=QjE7ONIlw2XpIffhCvUZ6MAXw6HwOwjPlwIqFIAk130=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S75oW9rYhKSSYZj8UDxXvUUMSxRTmzt4NgcYW5qNXwbax5sj2Rx0ISIQqMy6uS/56
	 0zEhcfGA5cxU3JcgSfMeS10uttMrIU9MiGKW78lyyUo2v7jqPobPq6phlSsoB7Jsg9
	 wdERgtV7ThB97r9rhRLuAMkXKVzvvkz+4N2LXXBTDCtYqKC72rJrtMhOeHryMMG/Us
	 kuNuINGVKwS+Au62SDn8YfeIFeKQM0ss2y+2iSIiKEMV4ejcs/gJm43hHGOO1H7ox5
	 6BjtZVhhR8II2JSFMzXLj8Bnk6hczq6KBThvZdB20+2UsQPM0sXvv+djpYpQ7IvqdQ
	 PtkwX0K/5HtFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Boris Burkov <boris@bur.io>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] btrfs: fix double release of data space on failed direct IO COW write
Date: Tue, 15 Dec 2026 10:47:49 -0500
Message-ID: <20261215154725.4127124-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121527-impulsive-retake-045f@gregkh>
References: <2026121527-impulsive-retake-045f@gregkh>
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

From: Boris Burkov <boris@bur.io>

[ Upstream commit 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3 ]

btrfs_dio_iomap_begin() reserves data space for the whole range
(data_alloc_len) before locking it. For a COW write,
btrfs_new_extent_direct() then converts len of that reservation into a
reserved extent: btrfs_reserve_extent() -> btrfs_add_reserved_bytes()
moves it from bytes_may_use to bytes_reserved. If
btrfs_create_dio_extent() fails after that (ENOMEM allocating the extent
map or the ordered extent), btrfs_new_extent_direct() frees the reserved
extent, which only drops bytes_reserved, and the error propagates to the
err label of btrfs_dio_iomap_begin(), which releases all of
data_alloc_len from bytes_may_use. The len the extent consumed is
released twice.

The success path knows the extent consumed len and releases only
data_alloc_len - len. Make the error path do the same: record in
dio_data how much btrfs_reserve_extent() consumed and release only the
rest from bytes_may_use. The qgroup reservation is still freed for the
whole range: alloc_ordered_extent() either had not released it yet, or
released it and freed it on its own error path, and
btrfs_qgroup_free_data() frees only what is still reserved.

On an otherwise idle filesystem the second release underflows
bytes_may_use at once and btrfs_space_info_update_bytes_may_use() warns
and clamps it to zero. With other reservations outstanding nothing
underflows; the extra release takes len out of another reservation and
the deficit surfaces only when that one is released.

Reproduced with fail_function injecting -ENOMEM into
btrfs_alloc_ordered_extent() for one O_DIRECT 1M write to a new file on
a fresh filesystem, where data bytes_may_use is 0 before the write:

  WARNING: fs/btrfs/space-info.h:282 at btrfs_free_reserved_data_space_noquota+0x218/0x290 [btrfs]
  Call Trace:
   btrfs_free_reserved_data_space+0x47/0x70 [btrfs]
   btrfs_dio_iomap_next+0x7f7/0xd80 [btrfs]
   iomap_iter+0x57/0x3f0
   __iomap_dio_rw+0x24b/0x930
   btrfs_direct_write+0x258/0x530 [btrfs]

The error path this patch changes was rewritten in v5.19 by
commit f5585f4f0ef5 ("btrfs: fix deadlock between concurrent dio writes when low on free data space")
so this patch can apply to stable kernels later than that.

I was inspired to notice this by:
Link: https://lore.kernel.org/linux-btrfs/20261113170926.1468850-1-vlad.wing@gmail.com/T/#u

Fixes: 18513091af94 ("btrfs: update btrfs_space_info's bytes_may_use timely")
CC: stable@vger.kernel.org # 6.1+
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Passed fs_info to btrfs_free_reserved_data_space_noquota() to match the older API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/inode.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 1c0486591c44f..68178d306cbdf 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -65,6 +65,7 @@ struct btrfs_dio_data {
 	ssize_t submitted;
 	loff_t old_isize;
 	struct extent_changeset *data_reserved;
+	u64 data_space_consumed;
 	bool data_space_reserved;
 	bool nocow_done;
 	bool updated_isize;
@@ -7330,6 +7331,7 @@ static struct extent_map *btrfs_create_dio_extent(struct btrfs_inode *inode,
 }
 
 static struct extent_map *btrfs_new_extent_direct(struct btrfs_inode *inode,
+						  struct btrfs_dio_data *dio_data,
 						  u64 start, u64 len)
 {
 	struct btrfs_root *root = inode->root;
@@ -7351,6 +7353,7 @@ static struct extent_map *btrfs_new_extent_direct(struct btrfs_inode *inode,
 	}
 	if (ret)
 		return ERR_PTR(ret);
+	dio_data->data_space_consumed = ins.offset;
 
 	em = btrfs_create_dio_extent(inode, start, ins.offset, start,
 				     ins.objectid, ins.offset, ins.offset,
@@ -7751,7 +7754,7 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
 			goto out;
 		space_reserved = true;
 
-		em = btrfs_new_extent_direct(BTRFS_I(inode), start, len);
+		em = btrfs_new_extent_direct(BTRFS_I(inode), dio_data, start, len);
 		if (IS_ERR(em)) {
 			ret = PTR_ERR(em);
 			goto out;
@@ -8032,9 +8035,13 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		      &cached_state);
 err:
 	if (dio_data->data_space_reserved) {
-		btrfs_free_reserved_data_space(BTRFS_I(inode),
-					       dio_data->data_reserved,
-					       start, data_alloc_len);
+		const u64 consumed = dio_data->data_space_consumed;
+
+		if (consumed < data_alloc_len)
+			btrfs_free_reserved_data_space_noquota(fs_info,
+						data_alloc_len - consumed);
+		btrfs_qgroup_free_data(BTRFS_I(inode), dio_data->data_reserved,
+				       start, data_alloc_len, NULL);
 		extent_changeset_free(dio_data->data_reserved);
 	}
 
-- 
2.53.0

