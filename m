Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385172;
	b=Lim781y1Ewq9pvbB0C7bJVHzAwPqR7SqsxzSGoH+Vibb2Szu5bxlF2KNmL/z2UCPX2dv
	 wrmr7JaIRwiGQWade3dQPeda/vxe0+3vA6wcPN09aNB004tKtV50cv7d5Na9C5y9aZJF2
	 /JcJO1IqglSDrDFNfjkqPYQ7b49QiHK5S2PnCMG5xo+4CGXCnpp3mN9gxL/0SNi1HelYR
	 vU+zjJdLp5e+/42AaNsgOBnyYq+nOJJGmVyQ+qjEn5M36OFs4Ned91HpuqGkYio8svumD
	 EEIp4sWd2O+AjjbLffaDBdjlLwJ0BElIwA7tj3E4+vgO/OaaMT93oVn1Cukh0dtBw8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fsmGCSKxLAKcokbijIsksSL+MWD7u8OjI9K06LZi6UM=;
	b=YP2a9Z4RFfcWMTJMG1FJpG/Kdhqn6yN7LWq4qJf5zlXQCxk7KXTtqJus8qeDiiCyxWVI
	 ZRr8Dc9B5i75no4b5p7xvI8WwGRY5FqnxMM/x8NQlYeBWc2nW0UGGed4D1jv+BXvXJSc+
	 /dn+IF7NeLKz+ZPzkF+KCWA/bFFAtPoV8yR6c5QTl51rZMBD6aU1VsWoomZwGbkJSuPV0
	 h72GcqfYQfbP07F4hZqvBlcplGsXYuhj4yQ6wOmVghrgBKUalzStdx+9Y7vnKBf/KJkYm
	 5AhA95jVypxMtfRddo9ahOHYjMrZvgwXBNlStusT8V7Ab0Wu9JMczm5U5qV5ADCSlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsFGbgnS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB06606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LsFGbgnS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5856B1F000C2;
	Fri,  4 Dec 2026 11:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385172;
	bh=fsmGCSKxLAKcokbijIsksSL+MWD7u8OjI9K06LZi6UM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LsFGbgnSaCXZn1s9uK0Gvk3QxB/4msArLbYtB2bobSWhCXaLWheE2wv+AtuTUQG5V
	 cpRumY/7DBM8aAimPaqG3IKtKMc29eYaKN/HgKrTdGNVX7Y/hKDiVBlc5pftxnsFQh
	 7Y57S1I+9JWXUyv/PYW1G1mxH++VZEUKySO/5shYYFBRBg07ciNGPrQCJoWDxK5ZSn
	 tumFk35o+N1Gr1AJ/u3Ct1ed7+VvJM8hJcYmj9fhJX2HgCLDYtg7vZkFYJxO6e92Fi
	 SDk7dRL3d5eb31zUKiiEvISBgizMMs75n5qFm4qZKOw+SNYA2jojmFiqOZcvoH0CPh
	 ARXV1bF9hMv9A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Adam Kim <adamkim@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] smb: client: fix busy dentry and inode on unmount from late oplock break
Date: Fri,  4 Dec 2026 06:52:50 -0500
Message-ID: <20261204115213.2855681-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120247-cold-satirical-d9d9@gregkh>
References: <2026120247-cold-satirical-d9d9@gregkh>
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
[ sashal: Renamed outstanding_rreq to outstanding_aio, used CIFS_SB(cfile->dentry->d_sb) and CIFS_SB(inode->i_sb) for this tree's API, and kept the local cifs_kill_sb() comment wording with a small addition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsfs.c | 8 ++++----
 fs/smb/client/file.c   | 3 +++
 fs/smb/client/misc.c   | 6 +++++-
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index fb7ae74bf0d51..aadd026462636 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -302,10 +302,10 @@ static void cifs_kill_sb(struct super_block *sb)
 		flush_workqueue(deferredclose_wq);
 
 		/*
-		 * Wait for all in-flight AIO contexts to finish cleanup so
-		 * that their cifsFileInfo final puts have been queued, then
-		 * drain the workqueues so the dentry refs are dropped before
-		 * kill_anon_super().
+		 * Wait for all in-flight AIO contexts and oplock breaks to
+		 * finish cleanup so that their cifsFileInfo final puts have
+		 * been queued, then drain the workqueues so the dentry refs
+		 * are dropped before kill_anon_super().
 		 */
 		wait_var_event(&cifs_sb->outstanding_aio,
 			       !atomic_read(&cifs_sb->outstanding_aio));
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 6fb4578eb0e0b..ee5576db43370 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -5274,6 +5274,7 @@ void cifs_oplock_break(struct work_struct *work)
 	struct cifsFileInfo *cfile = container_of(work, struct cifsFileInfo,
 						  oplock_break);
 	struct inode *inode = d_inode(cfile->dentry);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
 	struct cifsInodeInfo *cinode = CIFS_I(inode);
 	struct cifs_tcon *tcon;
 	struct TCP_Server_Info *server;
@@ -5367,6 +5368,8 @@ void cifs_oplock_break(struct work_struct *work)
 out:
 	cifs_done_oplock_break(cinode);
 	iput(inode);
+	if (atomic_dec_and_test(&cifs_sb->outstanding_aio))
+		wake_up_var(&cifs_sb->outstanding_aio);
 }
 
 /*
diff --git a/fs/smb/client/misc.c b/fs/smb/client/misc.c
index 48197d47ee821..9b0d727319bf8 100644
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
+		atomic_inc(&cifs_sb->outstanding_aio);
+	}
 }
 
 void cifs_done_oplock_break(struct cifsInodeInfo *cinode)
-- 
2.53.0

