Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384813;
	b=EfHokbDbT5NtjhaHKHtQGHELZvfEdESb8WtT/6NnbmPm2w6bc2hRyvNzHEfH4mbGrUvV
	 2Y4ezw/551ui95A9/7het1KL8+f2Tasmbx61UOPhOhdspRFK6i09ri9rPsPFJ/9lGVjw5
	 dX5aymwvqXEUfbshz+KIc4fPobdTiqXpIeRVdbp+G11rVXgat8SQuEFH87gvU56XUfzeI
	 hBkzr1jI+JEYBHwR+CzCpVozceR2Q+6xzvlYYHpCbbi3R61pEKL+TZK8i3iLMzER5zVkm
	 qPM6v3VQcgUz7FvUixJz+sATGIHzoCs8qRLweEsQ1bZEiCeu7EMdhIrQGO5HMk11sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384813;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TgFgRbDjLILcaBF9BeLcnB5vWakERjTlqoZDvRldO10=;
	b=TsykSkckg0wByyo4iJwA3hiDYQzJ/2qedWyP/sWWOU3cO05/CjB0wvuDThjq5CKQDKnw
	 1kmmY/jAg5kjyVOLyHERvGAAqtdcvQZdEJ3lxdRSv6XdSNZduCX/fF0EQ7ENN5u2V/XCl
	 ns18GlbFq7VgnqaL0u13903E1MDsNeDLy0JNsjtrOdzbuhrA3DRuQb4cCWtoufV7XvCXN
	 DJPw8FM543ZJxJSvyJOoVyteHSuYBue0OW3yUbbbGRATb9vRSd+mNqwjKXAqXaQa+/w4Y
	 EenXU/Wm4c9CZRoUe0bKLNgl7eZewD2yRC6aJSVAr1KJdnMnqry2Gv0V4volt68hxRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhiRrBeq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5F4606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AhiRrBeq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19A21F00897;
	Fri,  4 Dec 2026 11:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796384813;
	bh=TgFgRbDjLILcaBF9BeLcnB5vWakERjTlqoZDvRldO10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AhiRrBeqJ0awUqXK2XTNnOlnCarXbPmaBZCp1CskeiZQS3ozOJQ49HkPm/COZr9fm
	 /ezQu4pvUlx/zGIiDB4SE21um3qd80hXY5xlJO7+M59ULtOjUbDsbNXrt/bGkI95+n
	 VX0QM/KFavJHuAleRAD6a8L3R9w1bkbEq228Gydq+I/HyqoyeORO0UrXuf9vCrxofp
	 ERpuba5FITxrF6SRErmGe8RjWfha/4AtAU8WS5SavCS3gsmP9PdOCBCa6HuCxop5I5
	 42Rg83frfTanAvQb75CkE/IlAdZCVk5ZNYq7k7oTfMHwygWNH/9PyWhlzuW2mLgdab
	 6Qb1PVCvl0gpw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Adam Kim <adamkim@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] smb: client: fix busy dentry and inode on unmount from late oplock break
Date: Fri,  4 Dec 2026 06:46:51 -0500
Message-ID: <20261204114605.2803561-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120235-supermom-idiocy-8294@gregkh>
References: <2026120235-supermom-idiocy-8294@gregkh>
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

From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>

[ Upstream commit a10ec8dba77799a0460a4b3dfcac040ac452a325 ]

During unmount, cifs_kill_sb() flushes cifsoplockd_wq and deferredclose_wq
before waiting on cifs_sb->outstanding_rreq for in-flight netfs I/O
requests to finish their cleanup_work in cifs_free_request().

While cifs_kill_sb() is waiting on outstanding_rreq, any cifsFileInfo
referenced by an in-flight request (req->cfile) still has cfile->count >= 1
and remains on tcon->openFileList. If the SMB server sends a lease or
oplock break for that file during this window, the demultiplex thread
(cifsd) finds cfile on tcon->openFileList and calls
cifs_queue_oplock_break(cfile), which takes a new reference on cfile and
queues cfile->oplock_break onto cifsoplockd_wq after cifsoplockd_wq was
already flushed:

  Thread 1 (umount)      Thread 2 (cifsd)       Thread 3 (workers)
  -----------------      ----------------       ------------------
  cifs_kill_sb()
  flush(cifsoplockd_wq)
  flush(deferredclose_wq)
  wait(outstanding_rreq)
    [blocks: rreq == 1]
                         SMB2 Lease Break
                         finds cfile on list
                         cifs_queue_oplock_break()
                           queue(cifsoplockd_wq)
                           cifsFileInfo_get(cfile)
                           [cfile->count: 1 -> 2]
                                                cifs_oplock_break()
                                                  ihold(inode)
                                                cifs_free_request()
                                                  cifsFileInfo_put()
                                                  [cfile->count: 2 -> 1]
                                                  dec(outstanding_rreq)
    [wakes: rreq == 0]
  flush(serverclose_wq)
  flush(fileinfo_put_wq)
  kill_anon_super(sb)
    -> generic_shutdown_super()
       BUG: Dentry still in use (1)
       VFS: Busy inodes after unmount!

Furthermore, cifs_oplock_break() itself holds the inode via ihold() after
dropping cfile and may initiate writeback via filemap_fdatawrite(),
spawning new netfs I/O requests.

Fix this by counting queued oplock breaks in cifs_sb->outstanding_rreq
from when cifs_queue_oplock_break() queues the work until
cifs_oplock_break() finishes, so wait_var_event() in cifs_kill_sb() waits
for both in-flight I/O requests and any late oplock breaks to complete.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Cc: stable@vger.kernel.org
Reported-by: Adam Kim <adamkim@microsoft.com>
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Added a local cifs_sb via CIFS_SB(inode->i_sb) in cifs_oplock_break() and changed CIFS_SB(cfile->dentry) to CIFS_SB(cfile->dentry->d_sb) in cifs_queue_oplock_break(), since CIFS_SB() takes a superblock here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsfs.c | 10 +++++-----
 fs/smb/client/file.c   |  3 +++
 fs/smb/client/misc.c   |  6 +++++-
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3834241b79935..1d3f7eae3ec1c 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -304,11 +304,11 @@ static void cifs_kill_sb(struct super_block *sb)
 		flush_workqueue(deferredclose_wq);
 
 		/*
-		 * Wait for all in-flight netfs I/O requests to finish their
-		 * cleanup_work so that any cifsFileInfo final puts they queue
-		 * to fileinfo_put_wq/serverclose_wq have been queued, then
-		 * drain the workqueue so the cfile dentry refs are dropped to
-		 * avoid the busy dentry warning.
+		 * Wait for all in-flight netfs I/O requests and oplock breaks
+		 * to finish so that any cifsFileInfo final puts they queue to
+		 * fileinfo_put_wq/serverclose_wq have been queued, then drain
+		 * the workqueue so the cfile dentry refs are dropped to avoid
+		 * the busy dentry warning.
 		 */
 		wait_var_event(&cifs_sb->outstanding_rreq,
 			       !atomic_read(&cifs_sb->outstanding_rreq));
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 5c24f05d53fd0..c18205d82e096 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3236,6 +3236,7 @@ void cifs_oplock_break(struct work_struct *work)
 						  oplock_break);
 	struct inode *inode = d_inode(cfile->dentry);
 	struct cifsInodeInfo *cinode = CIFS_I(inode);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 	struct cifs_tcon *tcon;
 	struct TCP_Server_Info *server;
 	struct tcon_link *tlink;
@@ -3328,6 +3329,8 @@ void cifs_oplock_break(struct work_struct *work)
 out:
 	cifs_done_oplock_break(cinode);
 	iput(inode);
+	if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+		wake_up_var(&cifs_sb->outstanding_rreq);
 }
 
 static int cifs_swap_activate(struct swap_info_struct *sis,
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 41c1c18fb0f17..7f3d98394fa2b 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -649,6 +649,8 @@ void cifs_put_writer(struct cifsInodeInfo *cinode)
  */
 void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 {
+	struct cifs_sb_info *cifs_sb = CIFS_SB(cfile->dentry->d_sb);
+
 	/*
 	 * Bump the handle refcount now while we hold the
 	 * open_file_lock to enforce the validity of it for the oplock
@@ -657,8 +659,10 @@ void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 	 *
 	 * Only take a reference if the work is actually queued.
 	 */
-	if (queue_work(cifsoplockd_wq, &cfile->oplock_break))
+	if (queue_work(cifsoplockd_wq, &cfile->oplock_break)) {
 		cifsFileInfo_get(cfile);
+		atomic_inc(&cifs_sb->outstanding_rreq);
+	}
 }
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
-- 
2.53.0

