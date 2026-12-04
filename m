Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362177;
	b=t2GO175X3ZOzKi2ZgYtgwCko3m1Ql68/JTKX824CyDHh51KiDW3afoWpy+8JdgU4HMdt
	 A+0FHrQwiVaqPwu9LsiFzbdNPR5OFeYsAoqT8sTHjDHMmFCujM4WLlDio6sWI0dfSa5eM
	 FMrM0oMwzUjn9kcoghXjwSWmbCqjKO1mPKCDXGXMVEG9P97DDTDseWl8RxMgthtFUBghM
	 33REcwY/8HGqraWt4wucbHDl5n/OytLxIrWbDKO5pbVips1soULyrXtrxqv/jMMjMxK8v
	 +tYIVEhdpRm0mpp/qiFcAHcjrR1ybc7i4/5ylS+AgZeAvYhU9EUwaGZ6zb6DjLVhRsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Wi7keCIcB7xFh5ANPVmJHZOMJ2MGuv13l0OF7EUNIDY=;
	b=WE9wCSjtbXPmqfp9b89HCwjPAicCyc9R9kBC9aWZSyyDWOjQkqbqAracmFtSzAQPaeGz
	 bLsFoWQtz8WK+MvdIlAMZnNktkp/4OkfKNmCuRbW16J9ol25FSxSyypLx9ffUzATk5DXR
	 Pok1DgUTCdhrW3CPAgA6XmZqY8UyUkID8UQF7SSLd1to+9kKfY7E/P0fwMyh4Uniw+Uj9
	 2r4HdjPtUbdkoOpngJOhEPCjns/4Zc/3gL6484UKCFJ1q2ZAbaXerCkHHSskQcpX29B0K
	 ga0yOa61nKJqo1TFDdlSb0m4zBApQ+94jIj3/ko7ccVVVTryAmu8Ah3ZwMiH/1RIbIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IEV4/h5O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8245D606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEV4/h5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EC41F000C2;
	Fri,  4 Dec 2026 05:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796362177;
	bh=Wi7keCIcB7xFh5ANPVmJHZOMJ2MGuv13l0OF7EUNIDY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IEV4/h5O6usxnAyooJarZrskcP2PAszziSw0Vhq5l1AYeCzQ1bqk7RP2/Z3HNLAq5
	 CwA5Apbk7xfeqQGeRxMxca/DgBebxTIudzjcEg75eKwE80uBEM2lEoviWTkiH1PYiM
	 9Swv1NkM8egaQ4yHdpvP6HUwuDO3yHT0ta0FPEJp6ER1aDRiRE5IyKYCf8BuQ0vu+K
	 6YDSkYeC3eyEWMkD/8+aFFXue68769POc8SXLHeLNgJoYwug5HHQfsHU7SFJC7oZrK
	 /wqHluTLWXNaPuTDAjRtkwSsCC+M2wSCqN6YJ9PbNtNK/OMTMRZt4Aq92P2+XIU7P7
	 OE3ytJuERlSaA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Adam Kim <adamkim@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] smb: client: fix busy dentry and inode on unmount from late oplock break
Date: Fri,  4 Dec 2026 00:29:35 -0500
Message-ID: <20261204052914.2776433-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120234-axis-lining-1251@gregkh>
References: <2026120234-axis-lining-1251@gregkh>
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
[ sashal: adjusted CIFS_SB(cfile->dentry) to CIFS_SB(cfile->dentry->d_sb) and added a local cifs_sb variable in cifs_oplock_break(), which lacks one in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsfs.c | 10 +++++-----
 fs/smb/client/file.c   |  3 +++
 fs/smb/client/misc.c   |  6 +++++-
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 2c60e30796663..9055306a62f6e 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -344,11 +344,11 @@ static void cifs_kill_sb(struct super_block *sb)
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
index 0ede5a94d93cf..1ffb675575268 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3334,6 +3334,7 @@ void cifs_oplock_break(struct work_struct *work)
 						  oplock_break);
 	struct inode *inode = d_inode(cfile->dentry);
 	struct cifsInodeInfo *cinode = CIFS_I(inode);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 	struct cifs_tcon *tcon;
 	struct TCP_Server_Info *server;
 	struct tcon_link *tlink;
@@ -3426,6 +3427,8 @@ void cifs_oplock_break(struct work_struct *work)
 out:
 	cifs_done_oplock_break(cinode);
 	iput(inode);
+	if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+		wake_up_var(&cifs_sb->outstanding_rreq);
 }
 
 static int cifs_swap_activate(struct swap_info_struct *sis,
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 3bb9e60c0ea49..0dda0a8a63b03 100644
--- a/fs/smb/client/misc.c
+++ b/fs/smb/client/misc.c
@@ -653,6 +653,8 @@ void cifs_put_writer(struct cifsInodeInfo *cinode)
  */
 void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
 {
+	struct cifs_sb_info *cifs_sb = CIFS_SB(cfile->dentry->d_sb);
+
 	/*
 	 * Bump the handle refcount now while we hold the
 	 * open_file_lock to enforce the validity of it for the oplock
@@ -661,8 +663,10 @@ void cifs_queue_oplock_break(struct cifsFileInfo *cfile)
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

