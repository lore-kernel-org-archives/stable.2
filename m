Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340215;
	b=vaY2kNcWlB+mnzVDz50cRcpRcRS+7B5iuaIlGwukruZzgCJHqwSblEtTn3Q8HNQiLJSV
	 o1Mrmy+EbFh/GuVCnEC9QgVPRbv+qTc/r3Qb1SD3dmm6BnAIUsbtgxEBGyWlvrpzBPstg
	 Ouk/3DgPgKzwjX0fyEcIrVbz4DX2F5+oYK8HyQCWWXQYdVr1BITjxx2nxicpYB12u0y91
	 rAYr8knqX5O/A82UxA+ZkN2bteElPGza6ghg02RDwFPmIb0are4fhspvQrumURulcleWh
	 Yc0oKv7ZlAhSgGua9glwvjqvvRJIqptBKYWHW1VyCUTlQtIx2I1AxxUt2fp4h+YBYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340215;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aQi1iIq02w6PWrPvoWHLTJQPAF4HvwAbq0TDchIZ+WU=;
	b=IuIh5GWpIDaG4Yu/V0CEl+oV0l0UJxVgpbbK7U76zSO36Z8EX8Unft5Lbp1PiRNza3G+
	 w8DcxcVCqMVLl2P1szSeoeuyWmqnoAZi6qpNVUS81NXNujm/nHPd04pdfpPO6oTc56+q2
	 uHl6oW5YyyDmtnVNV9pZ+Rpc4/WHlN/EvJjHGSvn7FnLPbVzdBvM8xkBgzywUMyHXW2Eb
	 3PkChHROBYZf/ggdWWGNzHPkWjxxjsKNp2sv5Jao1LxMR9a0k9EQAs7fT6i8sCabiFT7G
	 kRrpotiJG0AaFvgnD5Amt5NJnEif92Sg4qNBQEqRwILgufJOH+Tzy2MEEcVExUU2YiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S386WwKZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B27606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S386WwKZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EEB1F00936;
	Tue, 15 Dec 2026 13:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340214;
	bh=aQi1iIq02w6PWrPvoWHLTJQPAF4HvwAbq0TDchIZ+WU=;
	h=Subject:To:Cc:From:Date;
	b=S386WwKZJvvERGmtJzKGlUfwKKPicqWh9TgcTdYvq+BYAssZf3NQh2mEo+6Z0VMHy
	 KqCNpe/L0+lP0nVVcyHw27ftqBARSlP0+62B2+vcP2NhFRCbg48rll/IBVfSQUGAxl
	 n4ChcrDbkUNEE6yrTAfJYCVoIwhSJeVidGM5Fe6w=
Subject: FAILED: patch "[PATCH] btrfs: fix double release of data space on failed direct IO" failed to apply to 6.12-stable tree
To: boris@bur.io,dsterba@suse.com,fdmanana@suse.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:57:25 +0100
Message-ID: <2026121525-frostily-trustful-4725@gregkh>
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
git cherry-pick -x 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121525-frostily-trustful-4725@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 71d71bd5f9d025dca5c885cb0044b20a9c70f6e3 Mon Sep 17 00:00:00 2001
From: Boris Burkov <boris@bur.io>
Date: Fri, 13 Nov 2026 15:09:19 -0800
Subject: [PATCH] btrfs: fix double release of data space on failed direct IO
 COW write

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

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index d77a96cf0ee3..f354c0a5b5e9 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -12,11 +12,13 @@
 #include "volumes.h"
 #include "bio.h"
 #include "ordered-data.h"
+#include "qgroup.h"
 
 struct btrfs_dio_data {
 	loff_t old_isize;
 	struct extent_changeset *data_reserved;
 	struct btrfs_ordered_extent *ordered;
+	u64 data_space_consumed;
 	bool data_space_reserved;
 	bool nocow_done;
 	bool updated_isize;
@@ -195,6 +197,7 @@ static struct extent_map *btrfs_new_extent_direct(struct btrfs_inode *inode,
 	}
 	if (ret)
 		return ERR_PTR(ret);
+	dio_data->data_space_consumed = ins.offset;
 
 	file_extent.disk_bytenr = ins.objectid;
 	file_extent.disk_num_bytes = ins.offset;
@@ -610,9 +613,13 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 			       EXTENT_LOCKED | EXTENT_DIO_LOCKED, &cached_state);
 err:
 	if (dio_data->data_space_reserved) {
-		btrfs_free_reserved_data_space(BTRFS_I(inode),
-					       dio_data->data_reserved,
-					       start, data_alloc_len);
+		const u64 consumed = dio_data->data_space_consumed;
+
+		if (consumed < data_alloc_len)
+			btrfs_free_reserved_data_space_noquota(BTRFS_I(inode),
+						data_alloc_len - consumed);
+		btrfs_qgroup_free_data(BTRFS_I(inode), dio_data->data_reserved,
+				       start, data_alloc_len, NULL);
 		extent_changeset_free(dio_data->data_reserved);
 	}
 

