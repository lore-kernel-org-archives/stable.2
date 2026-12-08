Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753894;
	b=EnI7bPG+DnR2phsLYTQ3X805M9u7a+TPHag+Y3Tq43HSZpCxyK0kov+O10tYLIuBnPMP
	 v8JAF/v924zGskyh0IsG3dFb1coNgo8ydsLaSUfetr12lLdViPFpjfdlh6Bi9EvuSr5pf
	 xnnDQLh22T4b1PHhyMetcngMsLLBkQpVP3M79zixciTsZW+uFpnMw8REqRtacynDKwGp0
	 qvDB8ygt2CsrmkTqCw+nx95Zw0N8auuHXqmTItUipkT+av03NzFjdfr9y7A4/pXnHI0Jj
	 1J9iLgj007byXyD/n5W3MjH3hdhHbyFyiKtBOQoctiLQwxoSTehrWUFlI58e1zR9mhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iVFh3hPX3VDF7X5hfsQjpCfOXcakFI0EGO3G5kHwnWE=;
	b=obo4fDHX/8Gmz/yk5PvfstWUIhGstRv46k065k4sFQqhpIQ+bQP3LXRkfNNV00DjBQif
	 RjkvUY2gCxgOZOdyxks8HcCbqY9R87BGif3EjgX/eagGPqb0KyxyqcDZpXyRR4e72YA5k
	 Xwu7ur/aSLdMakf7g0Fris57B3ietTAbhkEyUicGh825Qp3bC2xLolMqqOTjHe7pBvtHD
	 fg0FRCKNCBiPAZj7rOeK5PAM1zYrDv/5r7jhxWjjC6YiGxl/SpODxIsglyw5xz73uotKi
	 st5x8LpUtWL6nEAnKC50nSIYa9V0ukR1VErEht7y5KF/+JmohTfJBm712O6cvA0loVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx8mpsei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F456606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rx8mpsei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC16B1F00936;
	Tue,  8 Dec 2026 18:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753894;
	bh=iVFh3hPX3VDF7X5hfsQjpCfOXcakFI0EGO3G5kHwnWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rx8mpsei876toFg9EY4lXNTijtPeJMv8VTkYatWiDkqvPARBMRVk1Vzc0HUg4w/V6
	 +himCG4gtcnngnim8IMSMNr4VsbmSoAgzMBaXZTd0WhmceEJLHSBjb5la533F5LXfR
	 R/ba6xk+r9v8DuITPp2VpgLL/EOZDqaQrisGF4c6wjbFkMU/NUUMSMLfd2DJtVYQgp
	 DSZhnq6kOHfOF0xVoVM03U3xcHhJdPA6KHRfsb2TINdmSTe36FRwdp/b3yxArBRPb7
	 7FOQMYm2rgqExJQfXZFj2Lgp7Pe0KuuwoNsI0fW6RtOkOXlPw/oLfiPnnWmln6AmGQ
	 NageYA9Y+augQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Jeff Layton <jlayton@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] fs: prepare for "explicit connectable" file handles
Date: Tue,  8 Dec 2026 13:18:11 -0500
Message-ID: <20261208181730.3279112-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120830-showcase-conflict-c896@gregkh>
References: <2026120830-showcase-conflict-c896@gregkh>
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

From: Amir Goldstein <amir73il@gmail.com>

[ Upstream commit 4a530a7c751d27f9dbd70b7fc45670cd11713b13 ]

We would like to use the high 16bit of the handle_type field to encode
file handle traits, such as "connectable".

In preparation for this change, make sure that filesystems do not return
a handle_type value with upper bits set and that the open_by_handle_at(2)
syscall rejects these handle types.

Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Link: https://lore.kernel.org/r/20241011090023.655623-2-amir73il@gmail.com
Fixes: 570df4e9c23f ("ceph: snapshot nfs re-export")
Acked-by:
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: 7d7a30aa59b5 ("fhandle: only warn about disconnected directories")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/exportfs/expfs.c      | 17 +++++++++++++++--
 fs/fhandle.c             |  7 +++++++
 include/linux/exportfs.h | 11 +++++++++++
 3 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index 65126f6624309..b42afb1112738 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -386,14 +386,24 @@ int exportfs_encode_inode_fh(struct inode *inode, struct fid *fid,
 			     int *max_len, struct inode *parent, int flags)
 {
 	const struct export_operations *nop = inode->i_sb->s_export_op;
+	enum fid_type type;
 
 	if (!exportfs_can_encode_fh(nop, flags))
 		return -EOPNOTSUPP;
 
 	if (!nop && (flags & EXPORT_FH_FID))
-		return exportfs_encode_ino64_fid(inode, fid, max_len);
+		type = exportfs_encode_ino64_fid(inode, fid, max_len);
+	else
+		type = nop->encode_fh(inode, fid->raw, max_len, parent);
+
+	if (type > 0 && FILEID_USER_FLAGS(type)) {
+		pr_warn_once("%s: unexpected fh type value 0x%x from fstype %s.\n",
+			     __func__, type, inode->i_sb->s_type->name);
+		return -EINVAL;
+	}
+
+	return type;
 
-	return nop->encode_fh(inode, fid->raw, max_len, parent);
 }
 EXPORT_SYMBOL_GPL(exportfs_encode_inode_fh);
 
@@ -440,6 +450,9 @@ exportfs_decode_fh_raw(struct vfsmount *mnt, struct fid *fid, int fh_len,
 	char nbuf[NAME_MAX+1];
 	int err;
 
+	if (fileid_type < 0 || FILEID_USER_FLAGS(fileid_type))
+		return ERR_PTR(-EINVAL);
+
 	/*
 	 * Try to get any dentry for the given file handle from the filesystem.
 	 */
diff --git a/fs/fhandle.c b/fs/fhandle.c
index 28d8393f76995..d5b8bb9f8543e 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -326,6 +326,11 @@ static int handle_to_path(int mountdirfd, struct file_handle __user *ufh,
 		retval = -EINVAL;
 		goto out_path;
 	}
+	if (f_handle.handle_type < 0 ||
+	    FILEID_USER_FLAGS(f_handle.handle_type) & ~FILEID_VALID_USER_FLAGS) {
+		retval = -EINVAL;
+		goto out_path;
+	}
 	handle = kmalloc(struct_size(handle, f_handle, f_handle.handle_bytes),
 			 GFP_KERNEL);
 	if (!handle) {
@@ -341,6 +346,8 @@ static int handle_to_path(int mountdirfd, struct file_handle __user *ufh,
 		goto out_handle;
 	}
 
+	/* Filesystem code should not be exposed to user flags */
+	handle->handle_type &= ~FILEID_USER_FLAGS_MASK;
 	retval = do_handle_to_path(handle, path, &ctx);
 
 out_handle:
diff --git a/include/linux/exportfs.h b/include/linux/exportfs.h
index 0ac405f884859..d1a5007a1fc79 100644
--- a/include/linux/exportfs.h
+++ b/include/linux/exportfs.h
@@ -160,6 +160,17 @@ struct fid {
 #define EXPORT_FH_FID		0x2 /* File handle may be non-decodeable */
 #define EXPORT_FH_DIR_ONLY	0x4 /* Only decode file handle for a directory */
 
+/*
+ * Filesystems use only lower 8 bits of file_handle type for fid_type.
+ * name_to_handle_at() uses upper 16 bits of type as user flags to be
+ * interpreted by open_by_handle_at().
+ */
+#define FILEID_USER_FLAGS_MASK	0xffff0000
+#define FILEID_USER_FLAGS(type) ((type) & FILEID_USER_FLAGS_MASK)
+
+/* Flags supported in encoded handle_type that is exported to user */
+#define FILEID_VALID_USER_FLAGS	(0)
+
 /**
  * struct export_operations - for nfsd to communicate with file systems
  * @encode_fh:      encode a file handle fragment from a dentry
-- 
2.53.0

