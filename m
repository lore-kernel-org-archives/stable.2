Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425626;
	b=0fpM8ZU9Xc9GahM6j2mT4ykjT2gM8ceyyr+i4uD6f7jik8N3nUs/xrQ+ENAw1/I6SuZb
	 073/5CAXFhElA6dVJYEPFACb+C1hbnnGtOg5PJpbBg/Yunv6akj1jvj5fCoxgACDKgbJy
	 yBJzDfxi2t1m/30mzA9dXK2MEF4v/B9a94APHO3n6kkovwOIBBzNuu3526ELE2LPdporN
	 sP+8cPIYSES9pm/U6wyN72uAJ5w2pKNx0t5RzOFj0fo61xiJUnae5zZaV4P3k++vL+eLW
	 4VhyhbleHOgDBKdW+Y6v0FqR+S0M6uy/ZAoQQl4/HZpg2z+3YavEYXNOV4hXkIkW+1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425626;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8ZndkWpdfa1i8sapm3Tks8xANcDSsUekhFqw2jbdeKk=;
	b=rqsUc/OS+tpWsuRYiRtdbMFSkP9T1A/S0R3qjNXXr5I2NtlFBSG9XIhc2rw9/zQLXS8L
	 yvYwEcfHscmTtJKqFkoYGuFqTOv0E+h15DiPHfuOOA1fN3pQ0GRLn5Vdsarl2L8w5mH+j
	 x0/Oj4Liqs92YqL33eVNZCge63xe0gBHFzq3ezOQNMCC6N8WdCatCJdWfagTk8SwxtV8q
	 MzwUNWnB/k6G9ilHiJe765d3mVxAzfTN3OwUPxpHD8AYcNcCvNXqms0EX1nVNggUwqzib
	 pd/C8PxXcRV+HtHJwin24uOCvdLwcyDbJWOhKvZl1IRqWICjyFdV5ygfy4d63kOkoSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0q3mV3O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95B1606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L0q3mV3O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1704A1F01567;
	Wed, 16 Dec 2026 12:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425626;
	bh=8ZndkWpdfa1i8sapm3Tks8xANcDSsUekhFqw2jbdeKk=;
	h=Subject:To:Cc:From:Date;
	b=L0q3mV3OQ3OycP+E1bMmG+F2fcBu0oci9rp62sOZiD8JS0NLk+ANIrXZI5Us6ljRX
	 aIdWLGBOgjMdSrrnyRhdGc1p6lhuKQzmpzcN2o5dKeV7fIMZCAUJJl+aoThHUOqJTe
	 oDrqGLJRYGeJ+KDQQEJdFEZBIdMML/3Jx9nBxBSI=
Subject: FAILED: patch "[PATCH] smb: client: fix -EACCES when creating read-only file without" failed to apply to 6.18-stable tree
To: ematsumiya@suse.de,michael.brunner@noel.gv.at,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:09:35 +0100
Message-ID: <2026121635-favorable-fantastic-fa29@gregkh>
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
git cherry-pick -x d07b26fe7c1c253b04aa4df4f89f4f3fb416df9e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121635-favorable-fantastic-fa29@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d07b26fe7c1c253b04aa4df4f89f4f3fb416df9e Mon Sep 17 00:00:00 2001
From: Enzo Matsumiya <ematsumiya@suse.de>
Date: Mon, 30 Nov 2026 14:23:27 -0300
Subject: [PATCH] smb: client: fix -EACCES when creating read-only file without
 O_EXCL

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

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 2f6d769a9c83..eff4575f2bb3 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -199,7 +199,7 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 			    struct tcon_link *tlink, unsigned int oflags,
 			    umode_t mode, __u32 *oplock, struct cifs_fid *fid,
 			    struct cifs_open_info_data *buf,
-			    struct inode **inode, bool *opened)
+			    struct inode **inode, int *opened)
 {
 	int rc = -ENOENT;
 	int create_options = CREATE_NOT_DIR;
@@ -216,7 +216,7 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 	__le32 lease_flags = 0;
 
 	*inode = NULL;
-	*opened = false;
+	*opened = 0;
 	*oplock = 0;
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
@@ -233,7 +233,10 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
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
@@ -384,7 +387,12 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 		}
 		return rc;
 	}
-	*opened = true;
+
+	*opened = FILE_OPEN;
+	if (oparms.disposition == FILE_CREATE ||
+	    (*oplock & CIFS_CREATE_ACTION)) /* SMB1 */
+		*opened = FILE_CREATE;
+
 	if (rdwr_for_fscache == 2)
 		cifs_invalidate_cache(dir, FSCACHE_INVAL_DIO_WRITE);
 
@@ -487,7 +495,7 @@ static int cifs_do_create(struct inode *dir, struct dentry *direntry,
 			  unsigned int oflags, umode_t mode,
 			  __u32 *oplock, struct cifs_fid *fid,
 			  struct cifs_open_info_data *buf,
-			  struct inode **inode, bool *opened)
+			  struct inode **inode, int *opened)
 {
 	void *page = alloc_dentry_path();
 	const char *full_path;
@@ -496,7 +504,7 @@ static int cifs_do_create(struct inode *dir, struct dentry *direntry,
 	full_path = build_path_from_dentry(direntry, page);
 	if (IS_ERR(full_path)) {
 		rc = PTR_ERR(full_path);
-		*opened = false;
+		*opened = 0;
 	} else {
 		rc = __cifs_do_create(dir, direntry, full_path, xid,
 				      tlink, oflags, mode, oplock,
@@ -529,10 +537,9 @@ int cifs_atomic_open(struct inode *dir, struct dentry *direntry,
 	struct dentry *alias;
 	struct inode *inode;
 	unsigned int xid;
-	__u32 oplock;
 	bool is_regular;
-	bool opened;
-	int rc;
+	int opened, rc;
+	u32 oplock;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
 		return smb_EIO(smb_eio_trace_forced_shutdown);
@@ -612,8 +619,12 @@ int cifs_atomic_open(struct inode *dir, struct dentry *direntry,
 		d_instantiate(direntry, inode);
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
@@ -683,7 +694,7 @@ int cifs_create(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode;
 	struct cifs_fid fid;
 	__u32 oplock;
-	bool opened;
+	int opened;
 	struct cifs_open_info_data buf = {};
 
 	cifs_dbg(FYI, "cifs_create parent inode = 0x%p name is: %pd and dentry = 0x%p\n",
@@ -1102,8 +1113,8 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode;
 	unsigned int xid;
 	__u32 oplock;
-	bool opened;
 	int namelen;
+	int opened;
 	int rc;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 5e191848ef36..8d6c11099f6a 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3374,6 +3374,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	struct kvec iov[SMB2_CREATE_IOV_SIZE];
 	struct kvec rsp_iov = {NULL, 0};
 	int resp_buftype = CIFS_NO_BUFFER;
+	int disp = oparms->disposition;
 	int rc = 0;
 	int flags = 0;
 	int retries = 0, cur_sleep = 0;
@@ -3393,6 +3394,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	flags = 0;
 	server = cifs_pick_channel(ses);
 	/* reissue the same create: a durable reconnect clears ->reconnect */
+	oparms->disposition = disp;
 	oparms->reconnect = reconnect;
 	/* with no_replay the caller owns oparms->replay */
 	if (!oparms->no_replay)
@@ -3456,6 +3458,12 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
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

