Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339751;
	b=AYPWP9sULE3nrfEUcHSjczSQqP+76FtDOfneA1MTy9qDG3vkhY8GKwCHxfYLX4V6YMRN
	 BDszhmAIcEo44geUsUumHyXyw5ZXz5b2KpfnUFXrI4FKHyj7zNnWbVWGCEzicSRdd7oY6
	 tK9eskKo5wJ4P8+lRxgw2fuWZVYkrF3T3MuIbU5uLDVNNBbRhmhPqKFcBtqohJLOl8z/S
	 fB/Y0gOoLgnOisOEdt/wXP5VdOHB9zBDj3nsBCU64a2ZkRtIQFZ8rGJxs0D33BGo++crg
	 A7RC4vZG2/hrCGGGu7Jv9DWOnUEg1561IcR29ibvlzbNS5EPfB3ZppwuVGUNgbZWTUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339751;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l7hk+tmER5r6Ci88ogxkbQVONbNjLcPoFnjWveAWSqM=;
	b=FzUHOouNGltKNPTdPpH0VGmFOCuaAQCK9Maz7YYB/EQ86LnxfGc/MGSbCgdmkTPcR+bO
	 vVmKKI+k3X0niBK7N2k+sFeVGoJlJCxsabPLoGOAZ3XPh0TZQYVsiTp6A68ofsXRzdpB8
	 dpdHt5GPaBuu3ROJ37ZTLjeuEEEc8xj9AUZ2nVAOshrtyAF1EihauRY3yDDbjA0Lk7/qt
	 vQt7UwrKte5Hz8YeeXnpvrIRfHXrwQyXDpEIv3I0GHAzP0xYBEaJQQmqGMb5wXx4x3h00
	 wRuqa/mQ/gZi1qAaU2P4GufVFS8mvc/xaWUGk/JupoBF0rLlLETrnqQ937OHsq9gZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w5E7w72H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2BC606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w5E7w72H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03DE21F00936;
	Tue, 15 Dec 2026 13:02:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339751;
	bh=l7hk+tmER5r6Ci88ogxkbQVONbNjLcPoFnjWveAWSqM=;
	h=Subject:To:Cc:From:Date;
	b=w5E7w72HPMTqNDCa0lXspVN2TKoAwLnuE/+DbsvRDJcMPDlIucpcaw9Z6Q/uQJfja
	 zW1SjEu7wEc4GAKs12ItUd+IB7S19O/8t/SboSwSwEbcWOXKE67zdyB4mOkREAuKM+
	 Mrtf/q/5kQeojP6ZAKUh2LkY5nuMcFA56uDH/YRM=
Subject: FAILED: patch "[PATCH] ext4: drop extra ea_inode ref in cached-block reuse path" failed to apply to 6.18-stable tree
To: matthias.goergens@gmail.com,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:50:38 +0100
Message-ID: <2026121538-upgrade-hazard-b52a@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 180354ab292fae2d0448df3ea61ba9ebf1e9f3bc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121538-upgrade-hazard-b52a@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 180354ab292fae2d0448df3ea61ba9ebf1e9f3bc Mon Sep 17 00:00:00 2001
From: Matthias Goergens <matthias.goergens@gmail.com>
Date: Wed, 16 Sep 2026 15:10:46 +0800
Subject: [PATCH] ext4: drop extra ea_inode ref in cached-block reuse path

ext4_xattr_block_set() takes a reference on the ea_inode via
ext4_xattr_inode_lookup_create() before it builds the new xattr block.
The new-block path drops that reference once
ext4_xattr_inode_inc_ref_all() has counted every entry in the block.
When a separately built block is discarded in favour of an identical
cached block, the cached block already counts its entries and the
lookup reference is left unbalanced.

Each affected reuse leaks one on-disk reference, and the ea_inode and
its data blocks stay allocated after the last xattr referring to them
is gone.  Setting the same xattr on two files is enough when the value
needs an EA inode and the entry does not fit in the inode body: the
second set reuses the first file's block and leaves the ea_inode at
refcount 2, and removing the xattr from both files leaves it at 1.

Drop the reference when the entry was not written into the old block in
place.  new_bh != bs->bh is not the right test: the in-place path can
reach 'inserted' and match a different cached block, and there the
reference belongs to the old block and ext4_xattr_release_block() drops
it, so dropping it here too would under-count.  Conversely, new_bh ==
bs->bh with a cloned s->base (re-setting an unchanged external value on
a shared block) leaks the reference as well, so the check follows both
branches.

If the decrement fails the filesystem is already broken: report the
error and return it without rolling back, putting and clearing ea_inode
first so that cleanup does not retry the decrement.  The reused block
keeps its incremented refcount and its block quota charge; e2fsck
corrects the refcount.

Found by the Sashiko AI review bot while reviewing commit 54b6bd40898d
("ext4: stop retrying saturated xattr cache entries"):
https://sashiko.dev/#/patchset/20260802065941.1726052-1-matthias.goergens@gmail.com?part=1

Fixes: 0a46ef234756 ("ext4: do not create EA inode under buffer lock")
Cc: stable@vger.kernel.org
Signed-off-by: Matthias Goergens <matthias.goergens@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20260916071046.2182813-1-matthias.goergens@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 5c310747b965..d9e60b5952d2 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -2113,6 +2113,24 @@ ext4_xattr_block_set(handle_t *handle, struct inode *inode,
 			mb_cache_entry_touch(ea_block_cache, ce);
 			mb_cache_entry_put(ea_block_cache, ce);
 			ce = NULL;
+			if (ea_inode && !(bs->bh && s->base == bs->bh->b_data)) {
+				/*
+				 * The cached block already owns its EA inode
+				 * references.  For an in-place update the lookup
+				 * reference belongs to the old block and is
+				 * dropped when that block is released.
+				 */
+				error = ext4_xattr_inode_dec_ref(handle,
+								 ea_inode);
+				if (error) {
+					EXT4_ERROR_INODE(inode,
+							 "dec ref error=%d",
+							 error);
+					ext4_put_ea_inode(ea_inode);
+					ea_inode = NULL;
+					goto cleanup;
+				}
+			}
 		} else if (bs->bh && s->base == bs->bh->b_data) {
 			/* We were modifying this block in-place. */
 			ea_bdebug(bs->bh, "keeping this block");

