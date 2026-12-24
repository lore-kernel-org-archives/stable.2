Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798109317;
	b=XsyCCZCGz2k0cSXf0TM9K/iW/Bz564dLrhppet5Vg4cj3PYP0SDr2oFAwg9CUsXTeh19
	 GydsRharzoqILkHHgahEP3ozi1SVSsmbuoacEOUZ/8ZyrZIcJvh3et/J7kFrh0TahATAN
	 yEUCa8H9J0F9wuvWSm6bWVZ2SPzO92ljV56SuGG1V3jGPcm8uFg+7Lnu7FXMyS4VMWTEL
	 jDQ2ZN1LbdXHR2nJWKTZnNpnmV0QsAg+/vIUlDTh+POj1MggAu7nhHVWwHN/gfsiJb94G
	 wkYnO4Gf2BzHG9nY9tjFyUmQNCcA5PvrucrQIr/1RkCsypjWm2NstMeEETjp9J4hiTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=;
	b=oTsgDPEEjerIdJYA0udhqgnERJxstP7JQ5ynIDf4BVJ1SAM5M6AAFxOAmqxZ+jUm2HFB
	 iJxP1ttUfR2J6FxNaocnTwp38P1zTzQAGxTy1+j6HYkpQfpMUjXQJBMuXRTPy2RhAB+dV
	 p7ViZZvXQk7VyCRWuFLCriGAdWN7IT8sbdZntnGbCEf/2niJYKpVNeaG6lfQ2RWu/xYeV
	 lg+qoR8KRflJJzex79r5mXE0ZzA2eiaove2yBDbsPkYp49fbgH6nZiTT67oanaP4WpBnM
	 hXUh9bZMiMw5hNLoaHpcf6HJhq4ZvZSp1eRjom0s2uRrgcme8h5hY4H8EIGN3XrzG3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDrfGcEP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEC72606A32A;
	Thu, 24 Dec 2026 10:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aDrfGcEP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798109317;
	b=luT1OlZ5GEgzoC2bQYCjq//Pqc6F4RvJ6MZtTudItE6ylwzB9el5ABcqiKrKPYBSy+Q2
	 VYf3gDicJ1ikrwOHOxKOGJZmY30urcey79ExhWCf+rd2idCa/RGkscHzMSmd93PGB5t+H
	 BW6Dsg9Y3Kw4QM9jaByxeMPlG4stbTZJwYcKkvG+4SxFgIf9sLV/5j3CabSO9ImFODTKL
	 V3jbdEj0rDX2oEfNhVsoibzXA3biLKcZYKWtkI7p485c3r/Z9okarRdoCGPsoQMUZBhWu
	 1FA8f7oBAQkp3p3kchFQcXZLUjntnauCFknZ+nXCo/9KS8P+S6edYDPNa6KP/IujE+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=;
	b=mdCdNeCKHD6a9mf3RZn8OooW8/uKeMmn9+97ZYsjyGnP1zlSHZsLf6flOirBX5SUoylM
	 Z6Ualx4vY9YxUyl7XqX+2OHDUCD8AUX1hcEWnqedge4laFo9wkLB8C9YXsp1otflNvNd+
	 aQb80wUzbm8SfqNVUnBgIHXG8vVQBayiAaljDqfdbBAgNGdCQyhJ60xSH/FzFhmL+R6Ue
	 rmYiAOVcqQ0Lmzge52fe2IWBJwJTPoS/rNuL0RdU63OFsqPJ5hqWj6kOgjUUjsZXB17cQ
	 G6SNr5bB2TrDNKhajzW9DhONFM3MM6uKJ9cIYYcXxcrpjZV+dxeTF51RC/5TxttL8Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3F5F1F000DB;
	Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109317;
	bh=basAuYdpOrf2koIPZegv9W1o+9gEtzEodIPGMnwWAKM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aDrfGcEPMF9pPHx6dUVVgjBfBKwAkCf4kVTrVsd8w3vENMZL/dfnNVFhC4ddb6fC9
	 /yggbZiJSdDQwHROYDgYACVMRNPeiE4lTWZTpKPlKIoFGAT1fEJ4Dlx8dbxNwI1s3k
	 jiV7lm2EmkIhiYTU7I/eVb6r4a6EMgOVNRCjritfVH2xuanN6K3SIA1hLq9jOG8gad
	 aGgZYmCUlpR/4osaz+QMyagh/XzJ3DHd9K90YHF6IQV2AzU71VXJte846bd3hI1XeN
	 UpFgwHg8YkrwEJhBfA/zco8zxAfhJesV0LWJN3KCtjV/ozJeYWxpg4Kx3z1oUqWGyM
	 cde7YGxxZ4IRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F3AB574CD;
	Thu, 24 Dec 2026 10:48:36 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 19:48:36 +0900
Subject: [PATCH 2/3] f2fs: flush all devices before a strict fsync of new
 blocks
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
In-Reply-To: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Jingbo Fan <fanjingbo1@gmail.com>, Daeho Jeong <daeho43@gmail.com>, 
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798109314; l=5007;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=WuxPnnw1JmHPvNHTAOsJDv8lz9SadCoUAS7ka9eQpFs=;
 b=Ks+EMZj4efrwMovTXoHbIda4lrDn/X4iE5HsB0m+Z3QtpYIzzNjWHb2ChaKCf9D6Tb6+q6076
 DTXlEG7LbjMDWrDQE8Xk7qQlScm3nAJa4KMzH+we9gHiFpxH6TzXFVm
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

On a volume with several devices, fsync() with fsync_mode=strict can lose
new blocks after it returned. REQ_PREFLUSH | REQ_FUA on its last node
block only reaches the device of that block.

Flush all devices before the node blocks are written, to keep the data
ahead of them. Then wait for the node blocks and flush all devices again,
as the last one can be on another device than the ones before it.

This needs "f2fs: flush all devices before an atomic commit".

Fixes: 278799151646 ("f2fs: fix to force keeping write barrier for strict fsync mode")
Cc: stable@vger.kernel.org
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
32 blocks appended on the second of two null_blk devices, power cut 1 s
after fsync() returned: all 32 read as zeros before in 3 of 3 runs, and all
were kept in 3 of 3 runs with this patch. The fsync() sent 1 and 0
flushes to the two devices before, 3 and 2 after.

In a QEMU guest, with both devices on one NVMe SSD, the median fsync() of
one new block took 0.07 ms before and 2.4 ms after with 20 ms between the
calls, against 1.0 to 1.4 ms with fsync_mode=posix. Before, it returned
without waiting for its node write. Back to back, the rate stayed at about
440 per second.

8 blocks whose node blocks were split over the two devices were lost in 3
of 3 runs when only the first flush was added, and kept in 3 of 3 runs with
this patch.

Several processes that fsync() one file can still lose a block: 3 of 108
power cuts 50 ms after the last fsync() of 4 processes, 35 of 60 before. An
fsync() clears FI_APPEND_WRITE after another process has set it again. An
fsync() also does not wait for a node block that another one is still
writing. Both happen in the default mode on one device too, and need their
own patches.

From reading the code, GC can still move a flushed block of an encrypted,
verity or compressed file before the node blocks are written. fsync() does
not wait for that write. This is not new.

This touches the same lines as Jingbo Fan's "f2fs: wait for node writeback
completion under FSYNC_MODE_STRICT". That patch skips the last flush after
a node write with PREFLUSH. On several devices it must not, as earlier node
blocks can be on another device.

In stable this needs commits a9a497935abc ("f2fs: fix to use atomic write
for strict fsync on the inode update path") and 4c9dc6e8b04f ("f2fs: wait
for node writeback on the first fsync after a checkpoint") first.
---
 fs/f2fs/file.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2b71917f1..6cf4fec4fd 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -409,6 +409,7 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	enum cp_reason_type cp_reason = 0;
 	unsigned int seq_id = 0;
 	bool has_append;
+	bool flush_all = false;
 
 	if (unlikely(f2fs_readonly(inode->i_sb)))
 		return 0;
@@ -441,8 +442,11 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 * avoid potential data corruption.
 	 */
 	if (!atomic && has_append &&
-	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT)
+	    F2FS_OPTION(sbi).fsync_mode == FSYNC_MODE_STRICT) {
 		atomic = true;
+		/* PREFLUSH on the last node block only reaches its device */
+		flush_all = f2fs_is_multi_device(sbi);
+	}
 
 	/* if the inode is dirty, let's recover all the time */
 	if (!f2fs_skip_inode_update(inode, datasync)) {
@@ -488,6 +492,13 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 		clear_inode_flag(inode, FI_UPDATE_WRITE);
 		goto out;
 	}
+
+	/* the data has to be on all devices before the node blocks */
+	if (flush_all) {
+		ret = f2fs_issue_flush(sbi, 0);
+		if (ret)
+			goto out;
+	}
 sync_nodes:
 	atomic_inc(&sbi->wb_sync_req[NODE]);
 	ret = f2fs_fsync_node_caches(sbi, inode, atomic, &seq_id);
@@ -522,8 +533,10 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	 * reordered, we can see simply broken chain, resulting in stopping
 	 * roll-forward recovery. It means we'll recover all or none node blocks
 	 * given fsync mark.
+	 * A strict fsync() on several devices waits, as the flush below has to
+	 * cover the node blocks on the other devices.
 	 */
-	if (!atomic) {
+	if (!atomic || flush_all) {
 		ret = f2fs_wait_on_node_caches_writeback(sbi, seq_id);
 		if (ret)
 			goto out;
@@ -533,7 +546,9 @@ static int f2fs_do_sync_file(struct file *file, loff_t start, loff_t end,
 	f2fs_remove_ino_entry(sbi, ino, APPEND_INO);
 	clear_inode_flag(inode, FI_APPEND_WRITE);
 flush_out:
-	if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
+	if (flush_all)
+		ret = f2fs_issue_flush(sbi, 0);
+	else if (!atomic && F2FS_OPTION(sbi).fsync_mode != FSYNC_MODE_NOBARRIER)
 		ret = f2fs_issue_flush(sbi, inode->i_ino);
 	if (!ret) {
 		f2fs_remove_ino_entry(sbi, ino, UPDATE_INO);

-- 
2.43.0


