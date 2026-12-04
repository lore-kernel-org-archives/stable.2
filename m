Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362665;
	b=m8hNum54dxryEN30X1B54bzKy+eDNqmegc46kmLJ8lP2bhbQFf/LbZSogDPziLG8814B
	 BabONMKIqSyNuXnmBp5C3PKYwRgisqGER4yBe1YKEfL99BrFOVq+26/OUbqncAaD0DO/r
	 3AF3kowzeqsXjCsiJAJOIlCqyA2RPRkVh+KgXZkGtCkLN+eKyTB2y4h8S85fxFVNxZ8aF
	 iVOV+38SBuQa9WuTFXwMXmE2bIBwJHWP3ciXrcx6E3cH5+idsg7a2Kyxj7pjBlkRd59vi
	 QCJbMG4avNcWy15SEb9ocqK0obpzfo4ZlanuWgqX10bSW4eqR8eJlIRj4Jr01u3mdBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lBtfI5SOX+V3HbgudkD5RADA0jBkjXcissQHM/73An8=;
	b=Lno5JRofzUr/GBdwETMwdabFP4f79fYT6TrkocrGJBC3hjivd5jl9wJvJYY+40/kne0E
	 BDFBehNSHq9bGY3t9OXjbDRezXXd6tUzu6HCeJ4jyB0l3/j60lAVUWo6rDmsB6LuoD+LT
	 RA/atdRyhG9UJ29Oy4NHmf+hbGlhDtGHDiS5X8qTWOmiHa1AQ+fqYsyPpSbU//pIdUqOZ
	 fJNduxIIhvsBpzt2johDoxBbimpgP+TMZ9GwGA5pElSNRwHqARuAtuHFh2CQQBGD/NEOi
	 WYXfukb9EZdFOGTl9NT8kvhl/tYlec1sHJYmegLeFNYtTt0/e4RbsNeFGBGG9HcWt9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqONUG1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213BF606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZqONUG1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7B81F000CE;
	Fri,  4 Dec 2026 05:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796362664;
	bh=lBtfI5SOX+V3HbgudkD5RADA0jBkjXcissQHM/73An8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZqONUG1X3vYIt8NWUtx5toYOwlucXufurgTREUqsC+bgq4so3CBYTijfu4kzAQvdv
	 7wkbFs3R4AXmdLWAOhw9YWHS14p5Sk9oP3I+JMcvWAHwNdn4IQnAnu5kf0en2p+j9f
	 QuN9qpOMf3YZsFYi0/9ZNoXGfiw632lCRK3UPundn0LBVD2ZLlX3hAS+0CLrnBP/vr
	 zL9Gyy/eGlvXxHwjAt+wlIwFIEQ+uKaKyvGDv4yYwXEQ6JdxP7GosznXBBl1HaxnvC
	 tA7Ya5M/flsbzVDUp3MAAk5S72d0gGrFnly6U3oCwp7rHB+hmxGSctQhEElbEJc12o
	 T4xYoJ4MkjPoQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Adam Kim <adamkim@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] smb: client: fix busy dentry on unmount from persistent handle reopen
Date: Fri,  4 Dec 2026 00:37:42 -0500
Message-ID: <20261204053722.2814757-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120200-frantic-defective-e379@gregkh>
References: <2026120200-frantic-defective-e379@gregkh>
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

[ Upstream commit 340ca61e9d31c31403013dc9190550d615844828 ]

During unmount, cifs_kill_sb() waits on cifs_sb->outstanding_rreq for
in-flight netfs I/O requests and oplock breaks to complete before
flushing serverclose_wq and fileinfo_put_wq.

While cifs_kill_sb() is waiting on outstanding_rreq, any cifsFileInfo
referenced by an in-flight request (req->cfile) remains on
tcon->openFileList. On a mount using persistent handles, if a reconnect
runs on cifsiod_wq during this window, smb2_reconnect_server() calls
cifs_reopen_persistent_handles(), which walks tcon->openFileList and
takes a new reference on open_file via cifsFileInfo_get() to reopen the
handle over the network:

  Thread 1 (umount)      Thread 2 (cifsiod_wq)    Thread 3 (workers)
  -----------------      ---------------------    ------------------
  cifs_kill_sb()
  wait(outstanding_rreq)
    [blocks: rreq == 1]
                         smb2_reconnect_server()
                         cifs_reopen_persistent_handles()
                           finds open_file on list
                           cifsFileInfo_get(open_file)
                           [cfile->count: 1 -> 2]
                           cifs_reopen_file()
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

Fix this by incrementing cifs_sb->outstanding_rreq when
cifs_reopen_persistent_handles() takes a reference on open_file and
decrementing it after cifsFileInfo_put(open_file), so wait_var_event()
in cifs_kill_sb() waits for any in-progress persistent handle reopen to
finish and queue its final put before draining fileinfo_put_wq.

Fixes: 340cea84f691 ("cifs: open files should not hold ref on superblock")
Cc: stable@vger.kernel.org
Reported-by: Adam Kim <adamkim@microsoft.com>
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ sashal: Adapted to the older cifs_reopen_persistent_handles() (void return, no retry/rc handling) and used CIFS_SB(open_file->dentry->d_sb) instead of CIFS_SB(open_file->dentry). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/file.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 5c24f05d53fd0..732553cfdce39 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1470,6 +1470,7 @@ void
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(tmp_list);
 
 	if (!tcon->use_persistent || !tcon->need_reopen_files)
@@ -1484,16 +1485,21 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 	list_for_each_entry(open_file, &tcon->openFileList, tlist) {
 		if (!open_file->invalidHandle)
 			continue;
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		cifsFileInfo_get(open_file);
+		atomic_inc(&cifs_sb->outstanding_rreq);
 		list_add_tail(&open_file->rlist, &tmp_list);
 	}
 	spin_unlock(&tcon->open_file_lock);
 
 	list_for_each_entry_safe(open_file, tmp, &tmp_list, rlist) {
+		cifs_sb = CIFS_SB(open_file->dentry->d_sb);
 		if (cifs_reopen_file(open_file, false /* do not flush */))
 			tcon->need_reopen_files = true;
 		list_del_init(&open_file->rlist);
 		cifsFileInfo_put(open_file);
+		if (atomic_dec_and_test(&cifs_sb->outstanding_rreq))
+			wake_up_var(&cifs_sb->outstanding_rreq);
 	}
 }
 
-- 
2.53.0

