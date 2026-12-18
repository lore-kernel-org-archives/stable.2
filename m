Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556545;
	b=jkw/35DMcz8dOTVdd32yBTkA+04w/2ykG/+0+8EDSlq9GWVMI+4v3dRGFz5pf4VsQlOU
	 82BBpMBXShv50KqXgcYF64ondpltF+P21YT7fsIrZPXVya9ulYVQBpYIoGGyneOLhIwwM
	 rMhaMXbSOsU1efztbBLakpwXRDmZ9wcD18xzHdfby+JFXK69VZh12vPrmgtNTJFF0lHQz
	 HOeKbRVE7vKBBZ/qzEumhgzD+KMnFVonuCwW9XIQrMA2AQgmIaAile2MtcRO716nR46BY
	 i2Y6q3Pye3h3+ERtdC2p5AunC6WZnZG9R612MPvkVqkMm4av8KAx4oYmj9LVx2UZ7aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ziMSM1b37/bsXwzBfQvUTuo7Qk8TzOjRBy62Dv7BRSA=;
	b=cJ3G4Hlqalapi8Rkg2Rq/79vjKtewgshgMWfamadRjbRngefGuPY8whP94WN47J3Set8
	 Nix9e4xsxCYIOD6bsy3IF2yub9/pSR6cIOVBCyU9FU+hpdib/Z2TDlyPPR7xD91r9krYO
	 6EjLtkoiv+B2t1G1x6XNnjOHia2B+SLsWC5LIU2AgZ1Y7gYbe6caS5/3xevAs3aGF35eu
	 kQWgcYSavOu9KUC9EbiJlul3pQ7cRE6hIYUrVhOfzCH9ScmW5V7Wm/Wujbm2Pw0qiW7NW
	 8mggpUv/iFBemmzpppqr46rrg0wNXmwhJJiN5Qiks81YOCjEwUwTkv+DUZtXvsV6+Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TjN/F0Hh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85547606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TjN/F0Hh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82F4F1F000D9;
	Fri, 18 Dec 2026 01:15:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797556545;
	bh=ziMSM1b37/bsXwzBfQvUTuo7Qk8TzOjRBy62Dv7BRSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjN/F0HhNipDtk4clmOxwkWcNjDLYPvmdgwioIHTRizL1XDhS5werBWt9Xi80Sqv6
	 8YiaPCX7wcW++OjkTSRBCcd1GwPowgDkvr9BGiKUMOPDOtNLTQmyhjCshmT9YNW68k
	 6Zobp0jiVWPvl0LAwcX/7R87wRptpMaDk3w4CUZTUrye9f0+wjIjGnJrioSto3N9ab
	 Le0Qp7dkbyYBk53/M5MWQhOd+1cehg7eytQsflux+sWW2T6QmtodrgfBxvT5rI/Hqd
	 v8Q8FDwYZ8Ma0P5WnL9fPfhyjeNtcF71sQvAW39BWdvte/G6a5VPp0adHpvffNtdYd
	 zOXFYL4H7h4Hg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Enzo Matsumiya <ematsumiya@suse.de>,
	Michael Brunner <michael.brunner@noel.gv.at>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] smb: client: fix -EACCES when creating read-only file without O_EXCL
Date: Thu, 17 Dec 2026 20:15:43 -0500
Message-ID: <20261218011421.1656986-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121635-favorable-fantastic-fa29@gregkh>
References: <2026121635-favorable-fantastic-fa29@gregkh>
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

From: Enzo Matsumiya <ematsumiya@suse.de>

[ Upstream commit d07b26fe7c1c253b04aa4df4f89f4f3fb416df9e ]

Non-root users get -EACCES when trying to create a read-only file,
without O_EXCL set.  An empty file still gets created on the server.

Fix this by setting FMODE_CREATED based on server CreateAction response,
not on open flags.

Reproducer:
  # mount.cifs -o ...,uid=1000 //srv/share /mnt

As UID=1000:
  $ (umask 0222; echo test > /mnt/file.txt)
  -bash: /mnt/file.txt: Permission denied
  $ ls -l /mnt
  total 0
  -r-xr-xr-x 1 enzo root 0 Nov 26 13:18 file.txt

Fixes: f1e3268126a3 ("cifs: set FILE_CREATED")
Cc: stable@vger.kernel.org
Tested-by: Michael Brunner <michael.brunner@noel.gv.at>
Signed-off-by: Enzo Matsumiya <ematsumiya@suse.de>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Adapted the changes to the original unsplit cifs_do_create() function. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dir.c     | 31 +++++++++++++++++++++----------
 fs/smb/client/smb2pdu.c |  8 ++++++++
 2 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 8675edf73693d..69cef56c2c68d 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -178,7 +178,7 @@ check_name(struct dentry *direntry, struct cifs_tcon *tcon)
 static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned int xid,
 			  struct tcon_link *tlink, unsigned int oflags, umode_t mode, __u32 *oplock,
 			  struct cifs_fid *fid, struct cifs_open_info_data *buf,
-			  bool *opened)
+			  int *opened)
 {
 	int rc = -ENOENT;
 	int create_options = CREATE_NOT_DIR;
@@ -195,7 +195,7 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
 	int rdwr_for_fscache = 0;
 	__le32 lease_flags = 0;
 
-	*opened = false;
+	*opened = 0;
 	*oplock = 0;
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
@@ -218,7 +218,10 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
 				     oflags, oplock, &fid->netfid, xid);
 		switch (rc) {
 		case 0:
-			*opened = true;
+			*opened = FILE_OPEN;
+			if (*oplock & CIFS_CREATE_ACTION)
+				*opened = FILE_CREATE;
+
 			if (newinode == NULL) {
 				/* query inode info */
 				goto cifs_create_get_file_info;
@@ -360,7 +363,12 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
 		}
 		goto out;
 	}
-	*opened = true;
+
+	*opened = FILE_OPEN;
+	if (oparms.disposition == FILE_CREATE ||
+	    (*oplock & CIFS_CREATE_ACTION)) /* SMB1 */
+		*opened = FILE_CREATE;
+
 	if (rdwr_for_fscache == 2)
 		cifs_invalidate_cache(inode, FSCACHE_INVAL_DIO_WRITE);
 
@@ -462,16 +470,15 @@ int
 cifs_atomic_open(struct inode *inode, struct dentry *direntry,
 		 struct file *file, unsigned int oflags, umode_t mode)
 {
-	int rc;
 	unsigned int xid;
 	struct tcon_link *tlink;
 	struct cifs_tcon *tcon;
 	struct TCP_Server_Info *server;
 	struct cifs_fid fid = {};
 	struct cifs_pending_open open;
-	__u32 oplock;
 	bool is_regular;
-	bool opened;
+	int opened, rc;
+	u32 oplock;
 	struct cifsFileInfo *file_info;
 	struct cifs_open_info_data buf = {};
 
@@ -538,8 +545,12 @@ cifs_atomic_open(struct inode *inode, struct dentry *direntry,
 		cifs_del_pending_open(&open);
 	}
 
-	if (is_regular && opened &&
-	    (oflags & (O_CREAT | O_EXCL)) == (O_CREAT | O_EXCL))
+	/*
+	 * @oflags is only meaningful before cifs_do_create().  At this point,
+	 * only the server response can tell us whether the file was opened or
+	 * created.
+	 */
+	if (is_regular && opened == FILE_CREATE)
 		file->f_mode |= FMODE_CREATED;
 
 	if (!is_regular || !opened) {
@@ -601,7 +612,7 @@ int cifs_create(struct mnt_idmap *idmap, struct inode *inode,
 	struct TCP_Server_Info *server;
 	struct cifs_fid fid;
 	__u32 oplock;
-	bool opened;
+	int opened;
 	struct cifs_open_info_data buf = {};
 
 	cifs_dbg(FYI, "cifs_create parent inode = 0x%p name is: %pd and dentry = 0x%p\n",
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a8265b2b8e456..154de022f0068 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3262,6 +3262,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	struct kvec iov[SMB2_CREATE_IOV_SIZE];
 	struct kvec rsp_iov = {NULL, 0};
 	int resp_buftype = CIFS_NO_BUFFER;
+	int disp = oparms->disposition;
 	int rc = 0;
 	int flags = 0;
 	int retries = 0, cur_sleep = 0;
@@ -3281,6 +3282,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	flags = 0;
 	server = cifs_pick_channel(ses);
 	/* reissue the same create: a durable reconnect clears ->reconnect */
+	oparms->disposition = disp;
 	oparms->reconnect = reconnect;
 	/* with no_replay the caller owns oparms->replay */
 	if (!oparms->no_replay)
@@ -3342,6 +3344,12 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	oparms->fid->persistent_fid = rsp->PersistentFileId;
 	oparms->fid->volatile_fid = rsp->VolatileFileId;
 	oparms->fid->access = oparms->desired_access;
+	/*
+	 * Reuse oparms->disposition to let callers know whether the file was
+	 * opened or created.
+	 * Currently, this is only checked post-open by cifs_atomic_open().
+	 */
+	oparms->disposition = le32_to_cpu(rsp->CreateAction);
 #ifdef CONFIG_CIFS_DEBUG2
 	oparms->fid->mid = le64_to_cpu(rsp->hdr.MessageId);
 #endif /* CIFS_DEBUG2 */
-- 
2.53.0

