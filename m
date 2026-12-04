Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362495;
	b=kWvggkIpU6qnnJ9GJjLTZCt87L82pvoR4YHo2C39oLV9HXfkDDhLCecuLYtxO23bYNDc
	 LTwDcwShvRvXZK0EvePZzXeXGqfy7r5ynbI3jAWBOlF6GhavMdlexpBkpWlYek28kwssH
	 AalmZfgk38WPuC6nHsBc+4JDplCQg9qu9W8nssXRwo/JXdBhTteTLP6HpjKJJk7C3tmCp
	 e0Y/fZGKeDZBV/o6+wavAI/gAp5vFiLsGedwh0c4J0zP3ux5ZBzrvJS7l0pcOkIpp+HVd
	 LB+5WDwxtyuv/4B6xxPYYMaayOcQK4lOnqdqqXGUAjd4eG+LLHZAgwG2IwnSPmQiQNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OVkcdJRqwnkC2orWmtzB2kyJy0GTxpzOCWQESlGzI3I=;
	b=AjscTFD0mk6LFfEvw8PPRbVrGdf0OhhiGAnx5uSyqblN07ePAECRK9DxAsgzrLqtItvF
	 fJ7ArrAxql67zr0U7p6mno9QY+WnxR88quh+37oW0uCrFS60uD1OkEu0HV7nJ4rQZBUWu
	 KJvAF2gcjBNUGev0FQ0bf6lF0TCluD/Xf2jhmmL4+YPTUyD7b61yGp4qJdpalWAvkXvNq
	 qsiXgMM7h7N3xdWcMrNE4gsDi1i80/xGPWTzf1t5RcZXjpJhczIUToggBa+d0faMbmwkW
	 s8lMsQVPYTK5iW3ReCRo5yGZ9YEACnRXw0wRzdXmenfWsAUDVjWdt7zFWPdfxYKjH7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5YsoI89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1193B606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 05:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L5YsoI89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E34CB1F000CE;
	Fri,  4 Dec 2026 05:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796362494;
	bh=OVkcdJRqwnkC2orWmtzB2kyJy0GTxpzOCWQESlGzI3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L5YsoI89whCOxQBpgNWt0nnexeIJqGxgiJAihvVH0eSWJ4pl/SnDDf7RCeFFHN0B1
	 CnRcv2K/KZx5A6mZEwg5xPEDWSIp09E0bwhM/nxTS6hooJLMf8FFwbfMA7bPZFl/F2
	 J/yvvjHLbnmkqfV6WKelKBFXSvQO7+83kfiYKfAUCgyrON5gJwOFJ31OiyCWLyEoBr
	 UuQZwexN45jzHt8AinSoUhjITMKzBI38D5rlPrbg97mbFzNBoOT6gfPVhHYAFxwX0t
	 YSJntLaluHWias/yCggR7FanUUIaCbEjk5SGnZimcSkYGMTgFisFHTc+kK14rF7EhV
	 fsQTMR8RRYBag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Adam Kim <adamkim@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] smb: client: fix busy dentry on unmount from persistent handle reopen
Date: Fri,  4 Dec 2026 00:34:52 -0500
Message-ID: <20261204053424.2799569-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120259-bullpen-chain-046c@gregkh>
References: <2026120259-bullpen-chain-046c@gregkh>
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
[ sashal: Replaced the upstream CIFS_SB(open_file->dentry) with CIFS_SB(open_file->dentry->d_sb) and kept this tree's older void reopen function, without the bounded-reopen flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/file.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0ede5a94d93cf..268a349a6feec 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1583,6 +1583,7 @@ void
 cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
 {
 	struct cifsFileInfo *open_file, *tmp;
+	struct cifs_sb_info *cifs_sb;
 	LIST_HEAD(tmp_list);
 
 	if (!tcon->use_persistent || !tcon->need_reopen_files)
@@ -1597,16 +1598,21 @@ cifs_reopen_persistent_handles(struct cifs_tcon *tcon)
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

