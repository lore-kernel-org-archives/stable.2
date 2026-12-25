Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237233;
	b=CxTz1KuqX1Qh3VrxwceM4mgCvccOQjstqd6OD616kFJvWGf9kN9ft97CnPpqvvp6lALO
	 MUKlBIf5/SiAPiCeM39lKw8hydGIYhaxkT4K3goCCaH/IsNgbq1Lh50DMQqLrFc+kr2b/
	 MeM6im9LrcMydNfUhn54kPO89lK9dMd2Om3wHoA5RiIXp8ETy/KBAYn5/XpcvGJa8Kcvg
	 ccFMRW0Jp8mczjSmMAeKLY0nEf1k0axe1ozbnjZbxvS4h73qaFOAmSzZDIPPMfAZ5d9yO
	 bBj9a/cUHYRkTTfNV3q4XIc19tQaszQHkc6TKzQCxOgkYiYXjRCs1VJeShFpT7y8p5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C3pBqr/yGM23PRxSfzundSP5X1L4dJfPLKwsz912Bd0=;
	b=V0PmAU+4x2usPWBPv8LMIHUB2BJgCBdgwVlCqXXnHr9N+VURuyguoTmmMLklcH7DNd5+
	 lnCsCCKgYfjhc65CUMlj4xLQXtXK9EyB71XCMXwXwUPXPHWzBdrNatLg131xq3p4xX4YA
	 RZsZfX/Ge6DaqlD66b++BAQzsCYJO+IZqKcO5ryXlWZgpwn+eQtkTyf7jJ7UHqA1/54Iv
	 MrDfsRIu6Db9+717Kz5J6mEL+s+4JDPa73fnKCssIp/vpGmI01nu1H23f01MbgFWbApva
	 cvhna1r36/zOBN7cl3vME3zsiEMU4WITyTjOKWf5oAfm2Nz/YGeifkWQhB0cwHBnqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xa9w8Qcb;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26AE606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 22:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A26AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xa9w8Qcb
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2018868f8f.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798237231; x=1798842031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3pBqr/yGM23PRxSfzundSP5X1L4dJfPLKwsz912Bd0=;
        b=xa9w8QcbWyHAbtHI17NF6kQVeYyjldW+SW03TsS9hQ3Fs1JRDj1XODLsYnOeM2oSnK
         gL2wRaamImG5dTJSJhaaMeU5Df/oZ/Qq02+cOheaum1FbZhxDCSSV/A8YX+GY4BxlCCJ
         yMbQm2Do4hymikzvjNjbw9lcnvsx4oYIt+6r8kDGvgKhHWhpODb2ZSq+twcXrMAgwoBR
         3tZBKlAaGhKn5I/cX95CbAm4oekpjOtVdmaOjK85pLBBcwEfOpGk8ahHJ8FYnQlvkbGO
         KfNNPpnGHRUJUxnv6Ybi2IkTQV5JPNnOPGLQjKCm2MS/B3VwRWcqkiRLXb9SXjZ4/xRR
         1lOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798237231; x=1798842031;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3pBqr/yGM23PRxSfzundSP5X1L4dJfPLKwsz912Bd0=;
        b=hTKgQSUKWTGucaOZlWScBc+TQxZuPQAZQ25lFl95WW2P84yg/qUvp9bn45s+3ZJ3Is
         E2VYMnapbajx0EWth7AKR+RVOE/1Jr4nMmxNA29W4GU/tDfaRLr0zLrBapxXqCcS25X6
         4ciUHIUPB2Oawa0VEqJWyeehq99MifamyP9GeHUUMKs6UJ8MhsDj1pUVCSlCV5r8PdYX
         P7IOOJ27FPLvqPX+1nvZ4L5tgVak7y1RAxlO8BSU8Ql51pLevjrP9C5QY9X4OUZbrwI/
         63rOWYLY0WzjJ6Eccz3PzRw4vf/kpKErDQPzfEAb5GiGcGvsEvy1Bj/W3qmz6J3BQJQr
         pwqw==
X-Forwarded-Encrypted: i=1; AL+hErHZthlV0pQjFFVnTAHIFBHWnB3IsKCNBMAmS8QbnbJDpHcRk3QjXXErRzw671nQXfIQJhk9UGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsn48xvZsFf81xw1RSOUfZCI/iX1E3r6WEftbkTrCF/IRNzAcO
	EKj59KCFXJJZcxcZ0QKffyknpzojm/5bXGxIHqyrt4zzEmAQU80ykJ8L
X-Gm-Gg: AZFdTZeRIQTnO16lt5CrfnQ0sm/OOyaCU0A8eflliIy6byWqWGpYrYoqv577teo5ZWE
	McHbSPukZb8ilddhKBL0Z72REmmbS/sfALT4mi6FTyYtTqwT3oBhZ5lB2KPN8DjFp2R8q/dQrXX
	E9xa9F/hqO08vAdCHr7+TfypF8lnMLcrgRnXVkK/Ex8KULfihfaiHPlgw6Bcp+0kC7IknCi9ou4
	zVVf8+vcZZEqnJ9QMmDCB1IRn8nik83QuVfrD9m8Z2bSHJ0DJU3ElxO7fX0jl/uPhXRuUyvQhf/
	ckMUBTVDFrVF7C6eSj4ohYLRFFrLdTZC/ESqyvVQa9e3UlZp2b9qa79ZnHmsjvEcaOflyLZv6Tj
	7pb0lJO+rVCVTtm/raXpUD3Kxg8/bvMDKuhMGhdKQASxNHN14OJAum8DrD5BvD2Qrkrp+SsqomF
	osfYkijy8MZa+VeOdOWllFeKmsRWojNJFIpHQRVbg/1ZkrgZRrv7u+ct3ntValyPoDvWf3fFcbH
	QZYbALe7mUqgb3cgknZx1bgWd0oads2mpg1xlPkWoQ20NvYBWlVx9DJI4uhYKRo+bzet7yZNWBp
	X9G5eyEQbkEVBdYWLOPxX28MGqNvIcippN1VI44WXcXmQmuV++oPXuRt5omIduCbJuJGatiqjcS
	/eWQJx4U9VG5uVUVzhzopmdUilfJLKkrp1+oN2NA7ILSKbpw=
X-Received: by 2002:a05:6000:1789:b0:4ef:a68a:49fb with SMTP id ffacd0b85a97d-4effe8b8cc1mr22042288f8f.36.1798237230818;
        Fri, 25 Dec 2026 14:20:30 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm18440588f8f.29.2026.12.25.14.20.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 14:20:30 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Sat, 26 Dec 2026 00:20:26 +0200
Message-ID: <20261225222027.74138-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

If a file has a POSIX ACL, the group bits of i_mode are the ACL mask, not
the permissions of the owning group. set_info_sec() removes the old ACL
and then sets the old i_mode again. If no new ACL is in place by then,
the mask becomes the permissions of the owning group.

This happens when a client sets a DACL with an ACE for the group and
sends no group SID with it. The new ACL then has an ACL_GROUP entry
without a valid gid, so set_posix_acl() refuses it. On a file with
"group::---" and "mask::rwx", even "allow group: Read" then lets the
group read and write the file.

It also happens when notify_change() fails after the old ACL is gone,
e.g. because the SD has an owner that the user may not set, and when two
clients set an SD on the same file at the same time.

Set the mode first, with the permissions that the owning group had, and
remove the old ACL only after that. Do all steps under one inode lock.
Use the group of the file if there is no group SID.

ksmbd_vfs_remove_acl_xattrs() takes the inode lock itself. Use
set_posix_acl() to remove the ACLs instead, and remove the function, as
it has no other caller.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v4, from the Sashiko review of v3:
- Set the mode before the old ACL is removed, so that an error cannot
  leave the mask as the permissions of the group.
- Hold the inode lock from reading the old ACL to setting the new one.
- Return an error if the old ACL cannot be removed.

v3, all from the Sashiko review of v2:
- Fix the build without CONFIG_FS_POSIX_ACL.
- Use vfs_get_acl(), so that it also works on filesystems that only have
  ->get_acl().
- If the ACL cannot be read, fail the request instead of removing the
  permissions of the group.

v2:
- New patch, for a problem found while checking the Sashiko review of v1.

 fs/smb/server/smbacl.c | 143 ++++++++++++++++++++++++++++++++++-------
 fs/smb/server/smbacl.h |   1 +
 fs/smb/server/vfs.c    |  40 ------------
 fs/smb/server/vfs.h    |   2 -
 4 files changed, 120 insertions(+), 66 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 75ad9a6148f..27c03dfc00f 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1490,6 +1490,103 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 	return rights & want;
 }
 
+/*
+ * The permission bits of the owning group. With a POSIX ACL, the group bits of
+ * i_mode are the mask, which can have more bits than the group's own entry.
+ * The caller holds the inode lock, so that i_mode and the ACL belong together.
+ */
+static int get_group_mode(const struct mnt_idmap *idmap,
+			  const struct path *path, umode_t *mode)
+{
+	struct inode *inode = d_inode(path->dentry);
+	struct posix_acl_entry *pa, *pe;
+	struct posix_acl *acl;
+
+	*mode = inode->i_mode & 0070;
+	acl = vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS);
+	if (IS_ERR(acl)) {
+		if (acl == ERR_PTR(-ENODATA) || acl == ERR_PTR(-EOPNOTSUPP))
+			return 0;
+		return PTR_ERR(acl);
+	}
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP_OBJ)
+			*mode &= pa->e_perm << 3;
+	}
+	posix_acl_release(acl);
+	return 0;
+}
+
+/* Name the file's group in the ACL_GROUP entry that has no gid yet */
+static void set_acl_group(struct posix_acl *acl, kgid_t gid)
+{
+	struct posix_acl_entry *pa, *pe;
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP && !gid_valid(pa->e_gid))
+			pa->e_gid = gid;
+	}
+}
+
+static int remove_posix_acl(const struct mnt_idmap *idmap,
+			    struct dentry *dentry, int type)
+{
+	int rc = set_posix_acl(idmap, dentry, type, NULL);
+
+	return rc == -ENODATA || rc == -EOPNOTSUPP ? 0 : rc;
+}
+
+/*
+ * Remove the POSIX ACLs and set those from the SD, if it has any. An ACL that
+ * cannot be set is not an error. The caller holds the inode lock.
+ */
+static int replace_posix_acls(const struct mnt_idmap *idmap,
+			      const struct path *path, struct smb_fattr *fattr,
+			      umode_t mode)
+{
+	struct dentry *dentry = path->dentry;
+	struct inode *inode = d_inode(dentry);
+	struct iattr attr = {
+		.ia_valid = ATTR_MODE | ATTR_CTIME,
+		.ia_mode = mode,
+	};
+	int rc;
+
+	if (!IS_ENABLED(CONFIG_FS_POSIX_ACL))
+		return 0;
+
+	rc = remove_posix_acl(idmap, dentry, ACL_TYPE_ACCESS);
+	if (!rc && S_ISDIR(inode->i_mode))
+		rc = remove_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT);
+	if (rc || !fattr->cf_dacls)
+		return rc;
+
+	/* An SD without a group SID does not change the group */
+	set_acl_group(fattr->cf_acls, inode->i_gid);
+	set_acl_group(fattr->cf_dacls, inode->i_gid);
+
+	if (S_ISDIR(inode->i_mode)) {
+		rc = set_posix_acl(idmap, dentry, ACL_TYPE_DEFAULT,
+				   fattr->cf_dacls);
+		if (rc)
+			ksmbd_debug(SMB,
+				    "Set posix acl(ACL_TYPE_DEFAULT) failed, rc : %d\n",
+				    rc);
+	}
+
+	rc = set_posix_acl(idmap, dentry, ACL_TYPE_ACCESS, fattr->cf_acls);
+	if (rc) {
+		ksmbd_debug(SMB,
+			    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
+			    rc);
+		return 0;
+	}
+
+	/* With the new ACL, the group bits of the mode are its mask */
+	return notify_change(idmap, dentry, &attr, NULL);
+}
+
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool posix_open,
@@ -1504,10 +1601,16 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	struct iattr newattrs;
+	umode_t mode;
 
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
+	inode_lock_shared(inode);
 	fattr.cf_mode = inode->i_mode;
+	rc = get_group_mode(idmap, path, &fattr.cf_group_mode);
+	inode_unlock_shared(inode);
+	if (rc)
+		goto out;
 
 	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
 			    type_check && !posix_open);
@@ -1585,37 +1688,29 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	}
 	newattrs.ia_valid |= ATTR_MODE;
 	if (fattr.cf_posix_mode)
-		newattrs.ia_mode = (inode->i_mode & ~07777) |
-				   (fattr.cf_mode & 07777);
+		mode = (inode->i_mode & ~07777) | (fattr.cf_mode & 07777);
 	else
-		newattrs.ia_mode = (inode->i_mode & ~0777) |
-				   (fattr.cf_mode & 0777);
+		mode = (inode->i_mode & ~0777) | (fattr.cf_mode & 0777);
+	newattrs.ia_mode = mode;
 
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
 
-	/* Update posix acls */
-	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
-		rc = set_posix_acl(idmap, path->dentry,
-				   ACL_TYPE_ACCESS, fattr.cf_acls);
-		if (rc < 0)
-			ksmbd_debug(SMB,
-				    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
-				    rc);
-		if (S_ISDIR(inode->i_mode) && fattr.cf_dacls) {
-			rc = set_posix_acl(idmap, path->dentry,
-					   ACL_TYPE_DEFAULT, fattr.cf_dacls);
-			if (rc)
-				ksmbd_debug(SMB,
-					    "Set posix acl(ACL_TYPE_DEFAULT) failed, rc : %d\n",
-					    rc);
-		}
-	}
-
+	/*
+	 * Take the mask out of i_mode before the old ACL is removed. After
+	 * that, it would be the permissions of the owning group. The lock is
+	 * held until the new ACL is in place.
+	 */
 	inode_lock(inode);
-	rc = notify_change(idmap, path->dentry, &newattrs, NULL);
+	if (!fattr.cf_posix_mode) {
+		rc = get_group_mode(idmap, path, &fattr.cf_group_mode);
+		newattrs.ia_mode = (mode & ~0070) | fattr.cf_group_mode;
+	}
+	if (!rc)
+		rc = notify_change(idmap, path->dentry, &newattrs, NULL);
+	if (!rc)
+		rc = replace_posix_acls(idmap, path, &fattr, mode);
 	inode_unlock(inode);
 	mnt_drop_write(path->mnt);
 	if (rc)
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index 5bf93216110..b9f90f0de2d 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -44,6 +44,7 @@ struct smb_fattr {
 	kuid_t	cf_uid;
 	kgid_t	cf_gid;
 	umode_t	cf_mode;
+	umode_t	cf_group_mode;	/* group bits without the POSIX ACL mask */
 	bool	cf_posix_mode;
 	__le32 daccess;
 	struct posix_acl *cf_acls;
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index f630c459a1d..edf272e97ac 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1596,46 +1596,6 @@ struct dentry *ksmbd_vfs_kern_path_create(struct ksmbd_work *work,
 	return dent;
 }
 
-int ksmbd_vfs_remove_acl_xattrs(const struct mnt_idmap *idmap,
-				const struct path *path)
-{
-	char *name, *xattr_list = NULL;
-	ssize_t xattr_list_len;
-	int err = 0;
-
-	xattr_list_len = ksmbd_vfs_listxattr(path->dentry, &xattr_list);
-	if (xattr_list_len < 0) {
-		goto out;
-	} else if (!xattr_list_len) {
-		ksmbd_debug(SMB, "empty xattr in the file\n");
-		goto out;
-	}
-
-	err = mnt_want_write(path->mnt);
-	if (err)
-		goto out;
-
-	for (name = xattr_list; name - xattr_list < xattr_list_len;
-	     name += strlen(name) + 1) {
-		ksmbd_debug(SMB, "%s, len %zd\n", name, strlen(name));
-
-		if (!strncmp(name, XATTR_NAME_POSIX_ACL_ACCESS,
-			     sizeof(XATTR_NAME_POSIX_ACL_ACCESS) - 1) ||
-		    !strncmp(name, XATTR_NAME_POSIX_ACL_DEFAULT,
-			     sizeof(XATTR_NAME_POSIX_ACL_DEFAULT) - 1)) {
-			err = vfs_remove_acl(idmap, path->dentry, name);
-			if (err)
-				ksmbd_debug(SMB,
-					    "remove acl xattr failed : %s\n", name);
-		}
-	}
-	mnt_drop_write(path->mnt);
-
-out:
-	kvfree(xattr_list);
-	return err;
-}
-
 int ksmbd_vfs_remove_sd_xattrs(const struct mnt_idmap *idmap, const struct path *path)
 {
 	char *name, *xattr_list = NULL;
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index 7d522aa6578..fad0a33399a 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -157,8 +157,6 @@ int ksmbd_vfs_fill_dentry_attrs(struct ksmbd_work *work,
 				struct ksmbd_kstat *ksmbd_kstat);
 void ksmbd_vfs_posix_lock_wait(struct file_lock *flock);
 void ksmbd_vfs_posix_lock_unblock(struct file_lock *flock);
-int ksmbd_vfs_remove_acl_xattrs(const struct mnt_idmap *idmap,
-				const struct path *path);
 int ksmbd_vfs_remove_sd_xattrs(const struct mnt_idmap *idmap, const struct path *path);
 int ksmbd_vfs_set_sd_xattr(struct ksmbd_conn *conn,
 			   const struct mnt_idmap *idmap,

base-commit: d22e11cbcd39ef6febc060dd043a0c98518c5b65
-- 
2.43.0

