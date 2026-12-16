Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425629;
	b=HDBVW0BTweyBPLND0Fxv69UyrqlZe+e1zi7Gx75OS6RkSV3wrw00Wq2FD6iOgzFfbYCB
	 pT9Yp/fP1/DvnGSIZBda+qTWHemqHgiA8sCDL+sfqXBOF4sUuYZm3FtuMzDxkWersKmPz
	 DwvqGrdE+VTOukQ6cx/OKEVtOmzbXGcao3oZbVDmQjZWTgDhyDeDZKggeFPTtnPY9eLoi
	 4Kpa1JZk3ghbaxKfrdAnpUwg6DAZ64LIg61tdwk2+WvdbwF97YD+jqzj6AP0H5x+Ci44/
	 8rNMLW2JrbCgKF2N9uVB02IfBgh4WWSmQtmwGEYL6+1sa6Y3vB4OV202wHj5zqKZM6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425629;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9JttaYO18txEwoSDH0Q2507EPazki971I2RqQyEjHj4=;
	b=BCS0YRvlq9Krqaak8nxQccr7+CWk/7Bm8dqaT8HEbJ8WXy7DY0mv21QFFxiAQExKcE0r
	 RZ4xB0HADtBlYLfVzSGWdPGB2haUtqt5ExfiAn0O02h5MHc2BdggFfSU2X01XwhCV4u6e
	 z2sc4+hQfRx8p67LbfBKU/jRP7JU9IvNk7qRMocyTx8BMlFWNEukaGBU4Hxqe3p4q6nj1
	 mE7cBYhQrb7ZbIpZFhci+ZJCRhKfjYksCHq02RW+9DEFzdTUTA7oWqfApz7okBldpEikj
	 VGXLN/1EiymSF5fmI3KupEsEAWffrIJklY2/+qFibMS2EAjCkDWGr537mowAchFhjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbEhghBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7929E606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZbEhghBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEDEC1F01562;
	Wed, 16 Dec 2026 12:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797425629;
	bh=9JttaYO18txEwoSDH0Q2507EPazki971I2RqQyEjHj4=;
	h=Subject:To:Cc:From:Date;
	b=ZbEhghBM7knDpbB5i3FZR2QS07qlSrcDhno0ePSnZyyUs7rPW2QBKfySboG0erlW/
	 AeafjkCSZOtDc1yVUlzAqujCZ3DGA34kkTqRakgbxlEOZA+K5SawQx4Yf0UxQ6tG98
	 NLnTCzmq2RbYwu+7FurTLu0rzGHgmONoOIsbaHQk=
Subject: FAILED: patch "[PATCH] smb: client: fix -EACCES when creating read-only file without" failed to apply to 6.1-stable tree
To: ematsumiya@suse.de,michael.brunner@noel.gv.at,pc@manguebit.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 11:09:36 +0100
Message-ID: <2026121636-booting-compost-6e3d@gregkh>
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
git cherry-pick -x d07b26fe7c1c253b04aa4df4f89f4f3fb416df9e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121636-booting-compost-6e3d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

