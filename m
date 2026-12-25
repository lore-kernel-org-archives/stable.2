Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235528;
	b=gBjNfhpOLdAuMmPLcphXGwjS7w4bpi1mLaEal1AbmOB/Lw7tyAEkC3XS9pA1ipDfuXHv
	 lr0MKsA9RlXws+ZJKce2iIQhni378K5wQ+m2RFthplhna8uCpZrCe/KkyMuirSwng0C7T
	 iUgbLHmsrOh9fX2Mj4v6bjv+/CsgW4mUi85nkxtGSNnpqIF1BWYwpqNQ2XdUtA+k4Kcd2
	 XA/R4ywf2vmnKBgS33lEAS5388r0tEADKt4vvUxyoP8RNG9ORqVzmzuYnmnTfqYjkM4jc
	 kK7I1Mwvslmyb1xhv1DLh0gVVZQczz31wk3IdzOfaxz7sEDQAIKWW3R0wQ1j422r46g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
	b=QPKVsZeLWXkjAjUD3PDu6nUcbylYwojlMEWjtJ6S1RB8kOwCnn8qepAFEfo+guc4ZAW0
	 oelWQ1rYLeY0SAgsbVM7HGa8eQwSz63F4Ji3DW6sgAKv66U9JY13usmS5H9cRBXo6qVDt
	 zXRQ5mlxD+SRKDguNB5qEHuT+c05HZWndgOpovld95R/ev04VDOawXD9dnstZ+5itjPID
	 ck1zl8SJOp1MTkJBu4dA6fpAwT6t+7JJYLOx4Zim4VDpySdPeHk/EWP90INnsl4Zpv1n+
	 I1NEBJr8CiE1vHRpvr60V+Wz5VYThPzmhIMkmc1GzF4kzJT6h3+xTSOSwR31cS6FO5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp4L45gf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869B6606A323
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869B6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jp4L45gf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26545435e9.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235527; x=1798840327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
        b=jp4L45gfMr9nVbG35ArY9OBMkcmBUSv72OH0WhJaKB9B0l0PkdJaiKblg0eF0DGbEr
         3tbWdJI19qelU1L3jMJB0YRyXGoNqX1v64SHVlgTI+DbcSD3f9TpnxluDWFggrwvAV17
         qcf0LP7zp3ve5O3k/rcJsD82LJoXlhVUTx9wfAp0W6SI92E0airLiihcRxktkAqcGlW9
         UCIgmMrgYU4lWh/HkLtNUNmQfiFlQq/CAnb/VtH6sW8w6YBZ/KOxGl7bjgR4pg6l7ABe
         hRokmFdLwz43Rq/UpW+6eyq76a0pM+WuQs6KJVhEBfpc1GgfLSLvoprMEOrA02lfE+aI
         UmBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235527; x=1798840327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PN44CQf2BeUcW1NQoBAU5BVe+g9zUBVnsEZl2WpkomY=;
        b=xOTl/h5UWxFTw/KCKT8ZuI893NPvZI6KZEq3wRi5gYvYv8gvF20hrI/ZW1OpuhDbcM
         OL/I2IsyTm9wBd+SyBWvqsviPAT/PJDThrttIj0PVyvuvnBXMZ+Mpw+/d2t8FAxxv4cU
         r21w6eCZVQP4WdW5ofgJRBbL3oHWCZzUzlp7rJS2sQ/08C+5sMddZaXn3Zia1ghOWHla
         AlnX26XP1c21HlrU7TlTQbSbVzojIfXaCDuSIuXDye3YmZm1oZB31TL893NWP/E2rPgx
         jFazjKfv/aOQLTHT/BP9mvXlifKIvlyDLRa+GAT4F5EsJiKdu2RS943AdLYj4E1Yl3ts
         J/2w==
X-Forwarded-Encrypted: i=1; AL+hErFoUR/vn5uwp5Et2qY6Jw4KTvf1G52BlnfRByNGTMSF9Gc3e/h3mdUOsZZqA6iloSoq85DJAjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF605WeuHXXcXan08FFOqQGsbI/wZ/uF6aeTDnfhP743l1KZTPq
	3vuU2SEmUyGMXEW8QBM8LFn7sM+lvnqA2WJkcQDsXiJwlwhSlNDoTAO7
X-Gm-Gg: AZFdTZeKvvvi52PyN1JkIa7o+5xYfVSVWaBZ2EGXgbsuKuJPlx4DpE4DYtt33SYUAWh
	CjNxNVGttcN+sc8Pqxkyg18Tmrz0uMdtX38qn0Tvvi3Wlm6T7PR+48egu8cJgl3SvsYGf63sEvR
	5000WnBye1avRUBlFs/YYWgm18SGISRsvG5vy0w0mgpTO4dU3X6aipWPY8RZYEwPmyc3i0PA24n
	TBYcuErCNeMVj2ln+bsz2MjLgXULxsiARrom+G+86+Kdv5D2lDOkvm1j+VnmA2KPJRAKi2p6Agg
	1Ucs2vKuizhfTTru+0P96ldwsTFJd4fnc9yB1aKeeGneJqcFDtJnX+FWD7bWq3/7OwrVqXsKwbo
	rUREEi5DPiKl0naCT7sKAqxMDfDYCYvHdhgFQzhEQHFCpcUYJLyz92cnRhoexq2rR2FmI7nUXCP
	qJKFWMyrDWToFYrygI63uWzemo4C9ZgAS3vzIzqnC+Y2ZnqM+Xbg4ijnX+C91SVWjlOTk6IuGOo
	+ruyoinWwgStzrJWMjLwHuqB/MB630O5sD0OAtZWKuxDT89e0HNDTNMGPx7qkliPUMAfvkAAfvo
	txqXPa07IWCcwHxQv0ruTbqaEjePhT059Yp2IlxYb8gxBcIAV5nWP6hhnYfg8uSEb4mPwTYC+4K
	jPInRphh51669IXLXQVvFXDShgMVBqdPgbgRHCPvQaqsiF7E=
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr175752995e9.14.1798235526644;
        Fri, 25 Dec 2026 13:52:06 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm665303195e9.8.2026.12.25.13.52.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 13:52:06 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Fri, 25 Dec 2026 23:52:01 +0200
Message-ID: <20261225215202.73604-1-mike.michalo@gmail.com>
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

Use the group of the file if there is no group SID. If no new ACL was
set, use the permissions that the owning group had.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v3, all from the Sashiko review of v2:
- Fix the build without CONFIG_FS_POSIX_ACL.
- Use vfs_get_acl(), so that it also works on filesystems that only have
  ->get_acl().
- If the ACL cannot be read, fail the request instead of removing the
  permissions of the group.
- Read i_mode and the ACL under the inode lock, and i_gid only once.

v2:
- New patch, for a problem found while checking the Sashiko review of v1.

 fs/smb/server/smbacl.c | 58 +++++++++++++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.h |  1 +
 2 files changed, 58 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 75ad9a6148f..384da7d2519 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1490,6 +1490,47 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 	return rights & want;
 }
 
+/*
+ * The permission bits of the owning group. With a POSIX ACL, the group bits of
+ * i_mode are the mask, which can have more bits than the group's own entry.
+ */
+static int get_group_mode(const struct mnt_idmap *idmap,
+			  const struct path *path, umode_t *mode)
+{
+	struct inode *inode = d_inode(path->dentry);
+	struct posix_acl_entry *pa, *pe;
+	struct posix_acl *acl;
+
+	/* i_mode and the ACL have to belong together */
+	inode_lock_shared(inode);
+	*mode = inode->i_mode & 0070;
+	acl = vfs_get_acl(idmap, path->dentry, XATTR_NAME_POSIX_ACL_ACCESS);
+	inode_unlock_shared(inode);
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
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool posix_open,
@@ -1499,7 +1540,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct ksmbd_sd *sd = NULL;
 	size_t store_len;
 	u8 *store = NULL;
-	bool store_sd;
+	bool store_sd, acl_set = false;
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
@@ -1508,6 +1549,9 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
+	rc = get_group_mode(idmap, path, &fattr.cf_group_mode);
+	if (rc)
+		goto out;
 
 	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
 			    type_check && !posix_open);
@@ -1598,8 +1642,15 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 
 	/* Update posix acls */
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
+		/* An SD without a group SID does not change the group */
+		kgid_t gid = inode->i_gid;
+
+		set_acl_group(fattr.cf_acls, gid);
+		set_acl_group(fattr.cf_dacls, gid);
+
 		rc = set_posix_acl(idmap, path->dentry,
 				   ACL_TYPE_ACCESS, fattr.cf_acls);
+		acl_set = !rc;
 		if (rc < 0)
 			ksmbd_debug(SMB,
 				    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
@@ -1614,6 +1665,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		}
 	}
 
+	/* The old ACL is gone. Without a new one, its mask must not stay. */
+	if (!acl_set && !fattr.cf_posix_mode)
+		newattrs.ia_mode = (newattrs.ia_mode & ~0070) |
+				   fattr.cf_group_mode;
+
 	inode_lock(inode);
 	rc = notify_change(idmap, path->dentry, &newattrs, NULL);
 	inode_unlock(inode);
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

base-commit: d22e11cbcd39ef6febc060dd043a0c98518c5b65
-- 
2.43.0

