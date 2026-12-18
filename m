Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594389;
	b=uEGkQxgG14TO+Ivu2kf+Xr3AYfKV0E65zVUb3cG3UqYqbbQnkwCRiQCPu88bYy+GkXWo
	 aYk1JeRP8HKgPOnQN4tY6X0PnnGApfhi0cNOxfmdUDpTUkMCJfcFuPjRQP3kgGeftLYgQ
	 hlrWgWv4uQEyEbypUNIceMWQmMwDo7gVeFmmCKzEkZYOGquz2upLHAcZy23wtUQJyxIZY
	 XKxh7TiODOHv6sUCMZACvqbUpZonFM94rDg8+L9eU1W16DuDHT2NefbMSIqu+lHuWNG60
	 GyR14zJhTw6BS7M4Xr4Hi77UMk75d6u7NfOdN+VKJe7ninfLKs868ivYUx1gAFbeYuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RLcupqpu/WcIG82zTi9O/NJdXoPZNEf0rE4AK/y9P54=;
	b=bsdFEaJwmSo3YRcffK+dl1lBX+RpHdKshx2/4Qs3gAFdJYrzmUm4tMlXE20wqo8TUGDH
	 rwHyNMa8DemRCqv3ELv3seKYPkr0p3fEIlu1H530KwGNDLp2rGPgD5VngVtqJK3MSVE/M
	 jDAX78rj63ndynPYbtH7z3KZ4RgVaxbDFxQQeDPTRqXNgPJjixn/0H6lOC9u5ztdcCXcS
	 LWZPHb5qTb8Htbc36WvkTALBaeLmVpJiYwyO5e385ntXHZPo+hibRBOjwEMrs+OJ5/aLZ
	 NdkK//+LAkb/08z7St4+Zs07c9ca3102Uc5OPRN5XAs4V9Hx8TzTHeBzZVIUzxHtXnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwy2sg4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B7606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uwy2sg4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B7E1F000DA;
	Fri, 18 Dec 2026 11:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594389;
	bh=RLcupqpu/WcIG82zTi9O/NJdXoPZNEf0rE4AK/y9P54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uwy2sg4ic7bc6Dzcacx3LNyuaOroOcHA8iZ2r4FQL+f6jcHRw0cJMCOg2StMuhz+z
	 9UnwT05NTdgaT8ESMz39pXaBPCUgYf/Mel7Z0ha942gBAO8mEf+wsDVLHmY6slb81r
	 E0HQ5kgbntUSgD499cF/OkU9BvnsoF2KJkVAnjDt40bxbsRI1o7ewqhSOEOovOlotN
	 /ybcO7leNNUgODKTOUiu4CPYZYMSV3b3g5nEmyLYyFo5vRm5CM+e8oNe5BK3Gg8of8
	 VauQEBjFh6cxklJKlOKDD81SCJr/9KHvlRew9wsCzEB/LFFXGG+ngeRXPZN0IjPmbs
	 QL+3ezdHV8Ghg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Enzo Matsumiya <ematsumiya@suse.de>,
	Michael Brunner <michael.brunner@noel.gv.at>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] smb: client: fix -EACCES when creating read-only file without O_EXCL
Date: Fri, 18 Dec 2026 06:46:27 -0500
Message-ID: <20261218014415.1794155-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121635-rift-atrophy-b154@gregkh>
References: <2026121635-rift-atrophy-b154@gregkh>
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
[ sashal: Adapted the changes to the unsplit cifs_do_create() and older SMB2 replay logic. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dir.c     | 31 +++++++++++++++++++++----------
 fs/smb/client/smb2pdu.c |  8 ++++++++
 2 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 66bf81d159625..e4b7ef4f392b7 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -177,7 +177,7 @@ check_name(struct dentry *direntry, struct cifs_tcon *tcon)
 static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned int xid,
 			  struct tcon_link *tlink, unsigned int oflags, umode_t mode, __u32 *oplock,
 			  struct cifs_fid *fid, struct cifs_open_info_data *buf,
-			  bool *opened)
+			  int *opened)
 {
 	int rc = -ENOENT;
 	int create_options = CREATE_NOT_DIR;
@@ -192,7 +192,7 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
 	struct cifs_open_parms oparms;
 	int rdwr_for_fscache = 0;
 
-	*opened = false;
+	*opened = 0;
 	*oplock = 0;
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
@@ -215,7 +215,10 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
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
@@ -334,7 +337,12 @@ static int cifs_do_create(struct inode *inode, struct dentry *direntry, unsigned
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
 
@@ -436,16 +444,15 @@ int
 cifs_atomic_open(struct inode *inode, struct dentry *direntry,
 		 struct file *file, unsigned oflags, umode_t mode)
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
 
@@ -518,8 +525,12 @@ cifs_atomic_open(struct inode *inode, struct dentry *direntry,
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
@@ -581,7 +592,7 @@ int cifs_create(struct mnt_idmap *idmap, struct inode *inode,
 	struct TCP_Server_Info *server;
 	struct cifs_fid fid;
 	__u32 oplock;
-	bool opened;
+	int opened;
 	struct cifs_open_info_data buf = {};
 
 	cifs_dbg(FYI, "cifs_create parent inode = 0x%p name is: %pd and dentry = 0x%p\n",
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index f20697d645e99..bf321e2cd5b2b 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3265,6 +3265,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	struct kvec iov[SMB2_CREATE_IOV_SIZE];
 	struct kvec rsp_iov = {NULL, 0};
 	int resp_buftype = CIFS_NO_BUFFER;
+	int disp = oparms->disposition;
 	int rc = 0;
 	int flags = 0;
 	int retries = 0, cur_sleep = 1;
@@ -3276,6 +3277,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	memset(&rsp_iov, 0, sizeof(rsp_iov));
 	flags = 0;
 	server = cifs_pick_channel(ses);
+	oparms->disposition = disp;
 	oparms->replay = !!(retries);
 
 	cifs_dbg(FYI, "create/open\n");
@@ -3329,6 +3331,12 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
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

