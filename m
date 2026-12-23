Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022522;
	b=MGqBzlsqkiw5DBCxR1YEVbeKl8kbG5tNOaEmvwKtCpTha+WuFUeffkHm57VPTQyTgVXA
	 XtzsK/iQJQvSirbGDeY0srT1sBA3uAQRDeqL2exvJgZyipf10lIPDWFzba4AW5DWFVK6x
	 UeaOorMaCRpMty6IFnGLeThnAhcav74nks9Qy+ZRWwXwVz3LyHttjjpjjxFK9k9U7NL6/
	 78+HL7fY1Xif1Bfw7y74+FWoAMh/6DD8gKuaE76ybO7AWGNGiFVjCwTWdBdJnrtWKh/Yp
	 CvRSsFpEIZO/2ud01F6AOC7F6/m1gTis9ma+HDHEzt3BD8RSNYcUKlFE1QuEmhlAw/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022522;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rp7YsNULgJTkH6dTQbtMZ+x6BkHnntv7zQyNBFGsOGA=;
	b=ZPb/bNHb/W0OLjZNT+vmMmdyPmQCLAVmvJWg0Uy8iLWtt+IdzVjKa+FJ92eCMUVlJpwA
	 wrjayv6haVbzQBR0veYZbdXxxNi+XjAOp2MPE8mNS4rcxOiEXPFwMPS8cQtLGaMNeaf6e
	 kewp4q9TgwWYsHHHIVpOCnReDOa1hl6M2wZFOWmgyTuIeKqzoeZaELvsdH2Sj3RQtszaW
	 +pyNdV15l0TPs4izO2rIcYNZAvbXjpIKRNKAtaGvT2746jhPyleVjp0d9gCOy45mzc2RM
	 36090o6iNlknQ0ZycUtPJE5k58pLrcfEavM71CnSBWgpc/kZ6YPps+A9gdE4ZPXceCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pw2i+U/F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC5960A261E;
	Wed, 23 Dec 2026 10:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw2i+U/F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3AF61F000DD;
	Wed, 23 Dec 2026 10:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022522;
	bh=Rp7YsNULgJTkH6dTQbtMZ+x6BkHnntv7zQyNBFGsOGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pw2i+U/Fl1ly3ukR7yPJgsHXGKLP08Z+1SAFev/2yayFdcqe5pzdAt040LhxHzRIz
	 MD/HuTjKHx8dVNTpzTtKujuYQ2nvjxSxDtiT2zWNnmTcnF/0jCuBhGN+bwk043qFrF
	 IW4Xfo38HYH7/074OdNbg8BJa9xjJ6/oOfxW0S0eFcq80tYINOraxQjteEwCXdzqG1
	 HRHUzK1qIyRy2C+QTB5V5DbfF6dCa9d1eKAKCZNR26B+vJBtMxPqzFz4hFrx32QtqD
	 vpmR4V59cVUq4jPI3xcXtG7TGETIA7AmbCo7appD7Dxy/Cp5/mRsjudPfQHFpV3yTO
	 LPL2hperOaX5g==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH 6/6] f2fs: fix to deny write access on quota file during quota_on
Date: Wed, 23 Dec 2026 18:41:41 +0800
Message-ID: <20261223104141.1472321-6-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223104141.1472321-1-chao@kernel.org>
References: <20261223104141.1472321-1-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

syzbot reported a reference count leak and kernel BUG in f2fs_put_super()
during unmount:

  F2FS-fs (loop3): detect filesystem reference count leak during umount, type: 2, count: -1, err: -5, cp_err: 1
  kernel BUG at fs/f2fs/super.c:2084!

F2FS_DIRTY_QDATA (type 2) is incremented in inode_add_dirty_blocks() and
decremented in inode_sub_dirty_blocks() conditionally on IS_NOQUOTA(inode)
(S_NOQUOTA). This issue is a race between quotactl(Q_QUOTAON) and a
concurrent userspace write on the same external quota file (other files
are unaffected, and hidden quota sysfiles are not exposed to userspace).

f2fs_quota_on() flushes dirty pages via filemap_fdatawrite()/fdatawait()
and calls dquot_quota_on() without preventing concurrent userspace writes
to that external quota file across the S_NOQUOTA transition:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - filemap_fdatawrite
 - filemap_fdatawait
                                       - vfs_write / page_mkwrite
                                        - f2fs_dirty_data_folio
                                         - inode_add_dirty_blocks
                                          : S_NOQUOTA is not set yet
                                          : F2FS_DIRTY_DATA += 1
 - dquot_quota_on
  - dquot_load_quota_inode
   - vfs_setup_quota_inode             (set S_NOQUOTA)
   - dquot_load_quota_sb
    - sync_filesystem
     - f2fs_write_cache_pages
      - inode_sub_dirty_blocks
       : IS_NOQUOTA(inode) is now true
       : F2FS_DIRTY_QDATA -= 1         (drifts to -1)
- umount
 - f2fs_put_super
  : F2FS_DIRTY_QDATA == -1 -> kernel BUG!

Conversely, if a concurrent write on the same external quota file dirties
a folio after S_NOQUOTA is set and sync_filesystem() completes (or when
dquot_load_quota_sb() fails before flushing), before
vfs_cleanup_quota_inode() clears S_NOQUOTA on an error path, it increments
F2FS_DIRTY_QDATA and fails to decrement it when cleaned afterwards,
driving F2FS_DIRTY_QDATA positive:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - dquot_quota_on
  - dquot_load_quota_inode
   - vfs_setup_quota_inode             (set S_NOQUOTA)
   - dquot_load_quota_sb
    - sync_filesystem
                                       - vfs_write / page_mkwrite
                                        - f2fs_dirty_data_folio
                                         - inode_add_dirty_blocks
                                          : IS_NOQUOTA(inode) is true
                                          : F2FS_DIRTY_QDATA += 1
    - check_quota_file                 (returns -EINVAL)
   - vfs_cleanup_quota_inode           (clear S_NOQUOTA)
                                       - writeback / evict
                                        - inode_sub_dirty_blocks
                                         : IS_NOQUOTA(inode) is false
                                         : F2FS_DIRTY_QDATA stays +1

Fix this by denying userspace write access on that external quota inode
via i_writecount in f2fs_quota_on() before converting inline data,
flushing dirty pages, and enabling quota (returning -ETXTBSY if any writer
already holds that quota file open or mapped for write; other files are
unaffected), and releasing it only after F2FS_QUOTA_DEFAULT_FL (which
includes S_IMMUTABLE) is set or dquot_quota_on() has cleaned up S_NOQUOTA
on error:

Thread A (quota_on on quota_file)      Thread B (write on same quota_file)
- f2fs_quota_on(quota_file)
 - atomic_dec_unless_positive          (i_writecount: 0 -> -1)
 - filemap_fdatawrite / fdatawait      (flush dirty pages, S_NOQUOTA=0)
                                       - open(quota_file, O_RDWR)
                                        - get_write_access
                                         : i_writecount < 0 -> -ETXTBSY
 - dquot_quota_on                      (set S_NOQUOTA; or clear on error)
 - set F2FS_QUOTA_DEFAULT_FL           (set S_IMMUTABLE)
 - atomic_inc(&i_writecount)           (i_writecount: -1 -> 0)
                                       - open(quota_file, O_RDWR)
                                        : S_IMMUTABLE -> -EPERM

Fixes: 2c8a4a282334 ("f2fs: expose quota information in debugfs")
Reported-by: syzbot+467d56faa7809a907f05@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=467d56faa7809a907f05
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c50ad1c7a777..05b73d9d31b5 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3598,27 +3598,39 @@ static int f2fs_quota_on(struct super_block *sb, int type, int format_id,
 
 	inode = d_inode(path->dentry);
 
+	/*
+	 * Deny write access before flushing dirty pages and toggling
+	 * S_NOQUOTA so concurrent writers cannot dirty the quota file
+	 * across the transition and corrupt F2FS_DIRTY_QDATA.
+	 */
+	if (!atomic_dec_unless_positive(&inode->i_writecount)) {
+		err = -ETXTBSY;
+		goto out;
+	}
+
 	err = f2fs_quota_convert_inline(inode);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = filemap_fdatawrite(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = filemap_fdatawait(inode->i_mapping);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	err = dquot_quota_on(sb, type, format_id, path);
 	if (err)
-		goto out;
+		goto out_allow;
 
 	inode_lock(inode);
 	F2FS_I(inode)->i_flags |= F2FS_QUOTA_DEFAULT_FL;
 	f2fs_set_inode_flags(inode);
 	inode_unlock(inode);
 	f2fs_mark_inode_dirty_sync(inode, false);
+out_allow:
+	atomic_inc(&inode->i_writecount);
 out:
 	F2FS_SB(sb)->umount_lock_holder = NULL;
 	return err;
-- 
2.49.0

