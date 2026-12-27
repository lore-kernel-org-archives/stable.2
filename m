Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359319;
	b=TkARkW/JmDe1CGGX47Zfmb5sMWpHZWPUGwX1l/GtQnhHWODaOreaILZYiSUCuVjN2tPz
	 dpHLGPpGIi6u8MliH5h7owXhjDCQ96dvDyQEe6ceALHzGDyh6bTDYhql3lnDa7sOnkXPE
	 6ImhBxpPsXAkBxgweCTmJHa9+Bx4KoXiTk0YLL4n1bUMyqpn767HuRajH2AUFOgsPmuxn
	 A1/+IKyZmdhkmzgP52jtyo+R5JsT2PxSTRKvW5ryH8pW1S6E4FETr2aHTXoJB0r4DcpW5
	 5P5bmHAxqfXLXfwpP1kWCksfmD8TnXZD4j+a8zhy1rxROE/kCU7NIWg04KvpCRIM5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359319;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FWn2DFx4WZC5PFoYE5OZAHyS4GWmgHq0S6ck7LOrlXo=;
	b=t1c5fszagyIrRy5APE6rPpXAORxGeSu/p4iPdY8Bbyrk6ZNPelaqHvReP1/P7TndfgC/
	 /5jHuZGegeaUltut8LF1boGrhQfFVS8IFuYiTOY5sT2D2MbPkE7zYcw2hx9QmOdDvnm92
	 XibfkcS/itf93N0mw4K93sIoJwfqzvr5wE51Y53y1duZUb5PWXyh63G8npRVCgGjZholp
	 bHBCs72c/vCnE3kyew2UTehtJQJ9AqfUcOSSmBQRsxNbx+9zlpx7GaqNUSYRlLy39jwW4
	 VOEyeX4fZAL0IMZVyyVV3gEVshn5ni35uCnkd6JfCqkErykLILF/S+qqz9H1YgZ8IZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PX3YOvJo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7368606A326
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 08:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7368606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PX3YOvJo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=FW
	n2DFx4WZC5PFoYE5OZAHyS4GWmgHq0S6ck7LOrlXo=; b=PX3YOvJoa18jgfwzqH
	8b7Pft15hKsd/BAp4v5FZonkL7oSHC/dKTxvigsHRV1CdspNCMX4353dBrGe0fDF
	413glU6oLfyEo246ocxz+S6EUKsT2Ax9+kNeyQ06q2CwQFW3RMQLDsY38p1NpXzG
	T1PMf9wxB8RmkNOOB8MWduLRM=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3j9T2yDBroZ0OSA--.39055S2;
	Sun, 27 Dec 2026 16:14:47 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: jaegeuk@kernel.org
Cc: chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: protect immutable inode attributes
Date: Sun, 27 Dec 2026 08:14:46 +0000
Message-Id: <20261227081446.3016550-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3j9T2yDBroZ0OSA--.39055S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWfXw15Zr1fKFyfZrWrKrg_yoWrArW8pF
	4rGrWrKrWDAFy8urW0yr1j9wnYvFyxJr4UZFZ3K347Aa4UWw1rtF18tasI9F47JrW8Ar12
	qa4Ut34Uuw47AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYXdbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RdWZGswyPdhWAAA3J


The VFS requires CAP_LINUX_IMMUTABLE when the immutable bit changes, but
it does not reject changes to other file attributes when an inode is
already immutable. F2FS therefore allows an owner to change flags and the
project ID while retaining FS_IMMUTABLE_FL. Some flag changes can convert
inline data before a later error, leaving the immutable inode modified.

F2FS also enables large folios for immutable, non-compressed regular files
when loading an inode. Clearing FS_IMMUTABLE_FL on an active inode leaves
large-folio support enabled, while F2FS's large-folio read path requires
the inode to remain immutable. The inode then stays unusable for reads,
writes, and truncation until it is evicted and reloaded.

Reject non-immutable flag changes on immutable inodes. When large-folio
support is active, reject changes to other flags and project ID while
allowing the immutable bit to be restored or cleared by itself. Capture the
original immutable state in f2fs_fileattr_set() so a single update can set
immutability and change the project ID together, while project changes on
an inode that was already immutable remain rejected.

Fixes: 9b1bb01c8ae7 ("f2fs: convert to fileattr")
Fixes: 05e65c14ea59 ("f2fs: support large folio for immutable non-compressed case")
Cc: stable@vger.kernel.org

Tested: build of fs/f2fs/file.o.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
 fs/f2fs/file.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index cf095978fad45..94e8db7680a34 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2214,6 +2214,15 @@ static int f2fs_setflags_common(struct inode *inode, u32 iflags, u32 mask)
 	/* mask can be shrunk by flags_valid selector */
 	iflags &= mask;
 
+	if (IS_IMMUTABLE(inode) &&
+	    ((iflags ^ masked_flags) & ~F2FS_IMMUTABLE_FL))
+		return -EPERM;
+
+	if (!IS_IMMUTABLE(inode) &&
+	    mapping_large_folio_support(inode->i_mapping) &&
+	    ((iflags ^ masked_flags) & ~F2FS_IMMUTABLE_FL))
+		return -EOPNOTSUPP;
+
 	/* Is it quota file? Do not allow user to mess with it */
 	if (IS_NOQUOTA(inode))
 		return -EPERM;
@@ -3509,7 +3518,8 @@ int f2fs_transfer_project_quota(struct inode *inode, kprojid_t kprojid)
 	return err;
 }
 
-static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
+static int f2fs_ioc_setproject(struct inode *inode, __u32 projid,
+			       bool was_immutable)
 {
 	struct f2fs_inode_info *fi = F2FS_I(inode);
 	struct f2fs_sb_info *sbi = F2FS_I_SB(inode);
@@ -3533,6 +3543,9 @@ static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
 	if (projid_eq(kprojid, fi->i_projid))
 		return 0;
 
+	if (was_immutable || mapping_large_folio_support(inode->i_mapping))
+		return -EPERM;
+
 	err = -EPERM;
 	/* Is it quota file? Do not allow user to mess with it */
 	if (IS_NOQUOTA(inode))
@@ -3563,7 +3576,8 @@ int f2fs_transfer_project_quota(struct inode *inode, kprojid_t kprojid)
 	return 0;
 }
 
-static int f2fs_ioc_setproject(struct inode *inode, __u32 projid)
+static int f2fs_ioc_setproject(struct inode *inode, __u32 projid,
+			       bool was_immutable)
 {
 	if (projid != F2FS_DEF_PROJID)
 		return -EOPNOTSUPP;
@@ -3600,6 +3614,7 @@ int f2fs_fileattr_set(const struct mnt_idmap *idmap,
 	struct inode *inode = d_inode(dentry);
 	u32 fsflags = fa->flags, mask = F2FS_SETTABLE_FS_FL;
 	u32 iflags;
+	bool was_immutable = IS_IMMUTABLE(inode);
 	int err;
 
 	if (unlikely(f2fs_cp_error(F2FS_I_SB(inode))))
@@ -3616,9 +3631,15 @@ int f2fs_fileattr_set(const struct mnt_idmap *idmap,
 	if (f2fs_mask_flags(inode->i_mode, iflags) != iflags)
 		return -EOPNOTSUPP;
 
+	if ((IS_IMMUTABLE(inode) ||
+	     mapping_large_folio_support(inode->i_mapping)) &&
+	    fa->fsx_projid != from_kprojid(&init_user_ns,
+					    F2FS_I(inode)->i_projid))
+		return -EPERM;
+
 	err = f2fs_setflags_common(inode, iflags, f2fs_fsflags_to_iflags(mask));
 	if (!err)
-		err = f2fs_ioc_setproject(inode, fa->fsx_projid);
+		err = f2fs_ioc_setproject(inode, fa->fsx_projid, was_immutable);
 
 	return err;
 }
-- 
2.47.1

