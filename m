Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339520;
	b=ZYOAR8KUqzMddzVBrpyaEEPDMzupm2Wpj+OUwjsjE68p+sIOCzpjLGtwzRbFD28ybCIY
	 fszTaILl2FiC0VmX0c2Zf8Azsmux9pQnBfLOY9f81Cfafq/tdPssnTU/6j7nk/OfNbJkx
	 v/erC0J8JMEjQIM0D/AKZIQ3ieG79FtKP6tuEFyMJCNstEQ1PC89QXDg+094qzzZGS7Zn
	 kxqk5jlLkGV6UoqPqXs1HiCRJvFuZe9RWyBqgEk9qUmJE7LlzkJq/2ZZk0SsvnEyT2J0U
	 PoDUftgUg0LDNLtwq9gGTGp0/EHbb7kHPLO3F2hhzo2+Fh1JxVlR8bSjgKV9SfVpRCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339520;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0TmSJ8jmSqLRZBjcv1Q6kw/NDxHIawPREcmkV+wdizM=;
	b=BlbdFDdMvI0MZeGSEftgsq1G6BE0OilF6nN5YO+S7plGA057xmDaZiAlIchF450MV5kB
	 hzADB573K4nh0ufkbJ4RINz6oHB0bpczwdgbDFilUcPuu1HT/NPGJ1w5oLGynX0XXIYvE
	 TrtYmCYpAZrQM54zzIOa4mGLN882YHYmc9afsJpzuk4FOjZR96wZbb/kO8BwKfSt2EDj1
	 9SEDhGrx8pEx7oUGACdCQWjVe+fPrhCEF5wG96yM4lPUN8eeVrtNgNZUm0SQi+82KecGl
	 gvwsR7RombLf9aS0TvpjuM0siRv0CfhJAQV8qcLHGonKtkc4yzSuu6ttunfX0bEvZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxlSmycz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5050606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxlSmycz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07411F01564;
	Tue, 15 Dec 2026 12:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797339520;
	bh=0TmSJ8jmSqLRZBjcv1Q6kw/NDxHIawPREcmkV+wdizM=;
	h=Subject:To:Cc:From:Date;
	b=jxlSmyczkqQ7XPJrhOVb81sg7n7+8ckYe+o/ONrFCOcg5nG3+eXchT2WJ4l4AxbNT
	 qBdr2vTkDkzxohKAnVz7Ig0GgUK4rKOU5jExG4is06jo8xLtDWV0n5+h8RUqbTCFz+
	 /qxcP33XJNc9u1+wePzcqo+rJ7OAYSF9vx+9f25Y=
Subject: FAILED: patch "[PATCH] ext4: record writeback error when discarding pages on failed" failed to apply to 6.1-stable tree
To: guolingxing@tju.edu.cn,jack@suse.cz,tytso@mit.edu
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 13:40:39 +0100
Message-ID: <2026121539-unhappy-line-4b0e@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 8eb922c5c4672aa872d1459d74ce5d6fa8846031
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121539-unhappy-line-4b0e@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 8eb922c5c4672aa872d1459d74ce5d6fa8846031 Mon Sep 17 00:00:00 2001
From: guolingxing <guolingxing@tju.edu.cn>
Date: Fri, 16 Oct 2026 11:03:11 +0000
Subject: [PATCH] ext4: record writeback error when discarding pages on failed
 delalloc

When mpage_map_and_submit_extent() gives up on a failed block mapping,
it sets give_up_on_write so that mpage_release_unused_pages() discards
the remaining dirty folios. However, the error is not recorded in the
mapping's writeback error state.

If this happens during background writeback, a later fsync() may
report success even though the dirty data was discarded and never
written. Returning the error from ext4_writepages() is not sufficient
to notify a later fsync(). In addition, ext4_do_writepages() may clear
-ENOSPC when committing the journal and retrying, even after the
affected dirty folios have been discarded.

Call mapping_set_error() when deciding to give up on the write,
before the dirty folios are invalidated, so that fsync() can report
the writeback failure through the mapping's error state.

The give_up_on_write flag also persists across writeback loop
iterations. After a fatal -ENOSPC failure sets it, ext4_do_writepages()
may commit the journal and retry without clearing the flag. If a
subsequent iteration encounters a transient error and leaves dirty
folios pending, mpage_release_unused_pages() invalidates them instead
of preserving them for retry. Initialize give_up_on_write inside the
loop so that only a fatal failure in the current iteration causes
the remaining dirty folios to be discarded.

Fixes: c4a0c46ec92c ("ext4: invalidate pages if delalloc block allocation fails.")
Fixes: cb530541182b ("ext4: fix up error handling for mpage_map_and_submit_extent()")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261016110311.71391-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 95c18d6431b6..6408e159224d 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2648,6 +2648,12 @@ static int mpage_map_and_submit_extent(handle_t *handle,
 				ext4_print_free_blocks(inode);
 		invalidate_dirty_pages:
 			*give_up_on_write = true;
+			/*
+			 * Record the error so that a subsequent fsync()
+			 * / errseq check can observe the data loss that
+			 * discarding these dirty pages implies.
+			 */
+			mapping_set_error(inode->i_mapping, err);
 			return err;
 		}
 		progress = 1;
@@ -2917,7 +2923,6 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
 	int needed_blocks, rsv_blocks = 0, ret = 0;
 	struct ext4_sb_info *sbi = EXT4_SB(mapping->host->i_sb);
 	struct blk_plug plug;
-	bool give_up_on_write = false;
 
 	trace_ext4_writepages(inode, wbc);
 
@@ -3042,6 +3047,8 @@ static int ext4_do_writepages(struct mpage_da_data *mpd)
 		goto unplug;
 
 	while (!mpd->scanned_until_end && wbc->nr_to_write > 0) {
+		bool give_up_on_write = false;
+
 		/* For each extent of pages we use new io_end */
 		mpd->io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
 		if (!mpd->io_submit.io_end) {

