Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084613;
	b=XAYiSTtrYP67gkeQvcsIDxbgxWu8eSQXAJnA01/l9bB0gR16MD9xdLsB59scHJFrjPi8
	 nEzN8Ew7TWL+nWAi5eAd0g1mCdiRqIXcUdiSmJPodkqHHxtd/jVRlvBi0k++WUn9ek/iN
	 axsqtyqJLkhJsnreRWHjOuAbe2Wgdi85sf9YarTSJTvmOVfbH8m9V4JaVPJSBWDkhl9yb
	 b87kOdd+wjbBVBmn+3flmdDIjcBhOAZHWxlWRuE4KQcS+Bp5OeixowN/yd6E6TxQtOhoa
	 4t31l8NbYcDd90cS8hrsjZSFnLTO+BgkEZLMzqFjXFuBzt3wECI8VPQ1vOMlolHCLlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8AducH9Mjj01g0+WQ+77UphmDrvbRWqck3egfOXoBpw=;
	b=bHTAj+coKUAfBU/WduT+v/8LLs5XB97i2/CgAVn11bt7KfTxaJLkFtwNIR5w4iuSv6U9
	 5D0nc0yAc9PFuCz4jxRD5YTmTaS9NBBI588GYuqWUVXnEtyB4da8o99kRiw9tmqFska7S
	 mqy6R/2iXYCs+ubV/tqNWhkcwnbSKc3afSF9G8gakn5FzkfwLsJvTXr6evR6yZ3Pq4PnK
	 igeP13+wbpI0OXuWZv66XLbW9a7+AGAh1fCmSRXPj/KqDoyYC+zbguC0d1QULQTZxiArV
	 HvEQwstCRzLBcEtCpIPBkFwfJP0iqpdaY/BI/HnnB5IJJV2y8dEDgb4fbhyMUl+wzKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRr17elu;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228FF606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRr17elu
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f22973cad1so1262708b3a.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084611; x=1798689411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AducH9Mjj01g0+WQ+77UphmDrvbRWqck3egfOXoBpw=;
        b=gRr17eluHI4HyodXcHvdrM3gcIAmgCV0QrSOfv8LFZMLK1wc2CrPavXmJfx1KA+oSn
         ssPmUel1qcTA2nBpVEMh1t8zxETmkpxhotf3ZWuH2wJkc/99/MaTY+6vzmNAjJPgSLOd
         D30M3J6mDlma/8ESGNmdjRTcmm4+WN+MB6SSudp1IMqdiEQynFcZ6/IPENbvtHRh79CG
         nI/jv/9JpCxK3a9K8JP1muBmm5iZKRnZeARDtTng8SfeE9oR2It71y4DlcMR+aBHSbpV
         gXcyV0WdDDiA1VLPblaUcQlWYynEh2oTaJabGaCNqvL40yLAV5KJAFIhQhGM3OuMeuhd
         06wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084611; x=1798689411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8AducH9Mjj01g0+WQ+77UphmDrvbRWqck3egfOXoBpw=;
        b=WNPAjZcYFGaFFQXbOptP9u64pqUPrkeeYBUvbGKPi3KEQrdkAiQ37NiSa+aXSzhVxE
         3rFRPoSIL1e/c+xcY5IA1IJbr4bCt2QpP5dOjUb7S29nWa7C6Ha13dp6DMktoEh4kZBE
         VkwD7t6F2fUZsbOiL+tFfluHAd88IYCyXhp1pVR7VUvHi4eHN0V8cur01NFDbiq8mdGj
         iuFmeEgG97vFLY/bclATNOj0f7IPpc/RXRctz1Hk4grbjSEevhpcqe+fx5E9CC3SnjsF
         sIWY2GOvDgn2XBXeQVDsFf9c5MBOXsUEwE8PaQ/NYkfnk3PnBJ+Zr7CYqkwf+PPhJLXZ
         oqXg==
X-Forwarded-Encrypted: i=1; AL+hErEHISTrxN0vouyNtGQDG8JP3oWI2OHlEPupvrwfaDrrAW1LwiNMGXjcxEFDPvUcU5U1mKJOq+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiE9Mhu4uDSLUYDLOiNrThzv33hsVW2GD47Yv8MFQRphVIT3DL
	Cw6vHU17RKGthir/SlaeZZmh3fooBXF8jBmIZHCNa+QNNDxqd/GY3lu1u6Uf8Nny
X-Gm-Gg: AZFdTZca1xTLF66ZnoZs4m0r99c5oYq3gHEEqWHZUacAAndUhrzb+jj/SZOqTWxJgJH
	kqQgyhDRLfBPPvQUbGmcKvSLx5FjWY/Bgc2oG3oRrWuZ0UOctKu/Z7zA/o55TYRMgF51tt1hjDp
	cpTxZXdGZuyB1aQ16KLfpxNku+xGysnNK/NgEixNIbnpx/EmsjigUBQE/1qJNKPYhiLj8R1PHMz
	6l0HP/YifxZVDvkaGygAO5w0Qh5p90ln7tsPspzhXNrOSo6B7pOoZ8FMttYL3FgtfwAyCdMQ993
	uxu/ZILOx8snn8lekdJ+dXGgAOVFqHdhdNP54QrphK5edQLZH+pY46q8hoy8/1NbrVKJdd/QxMN
	Lt/tivqFL1ojyUuCY2IRuVB3JOj53Nabl0gsuYHkCSDhss6mfWF5UOe4hgTRfjvBFpX0obrRgk8
	MCUkuiSSrRW8cb6oV5SH7trT5rbv8mNqXjQuIZJbgjR7EyQCO4K8Qi+I3nPao1jo7E9yOdRYozH
	4uX2MN4dIfcLbheN1ncZ9l/ODqdV3QK64DiqkZpvxJfKq7lmE7So22VR6OmU8jYYFTUVOLjRO6p
	5dHw8gGeusAR2uD0+UKpWnd8Bd2cbJ8nkYBEE9hV9OONGPCXTkmeD5v4TmmTBY4MBSaRPG0Xhmd
	jeM0DR5vcSDo5Ql8P36IJbozPa9eeXz/pPDoUzgiivJ+a+P6y0SeYOI2JXcc7+tu3B2wS0IUYcb
	tB
X-Received: by 2002:a17:90b:4cc4:b0:3b5:c654:bd84 with SMTP id 98e67ed59e1d1-3bbbbbc8b13mr6860869a91.60.1798084611242;
        Wed, 23 Dec 2026 19:56:51 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm24253211a91.12.2026.12.23.19.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:56:50 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v18 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 12:56:32 +0900
Message-ID: <20261224035632.501-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224035632.501-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224035632.501-1-sid753855@gmail.com>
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

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), which allows any authenticated SMB2 client to inject
SUID/SGID/sticky bits and persist NFS mode ACEs via the SD_BUFFER
create context, even when the POSIX extensions are not negotiated.

Thread the actual posix_ctxt from smb2_open() through
smb2_create_sd_buffer() -> set_info_sec() -> parse_sec_desc() ->
parse_dacl() so that non-POSIX CREATE requests strip
ACCESS_ALLOWED NFS mode ACEs instead of applying them or storing
them in security.NTACL.

When stripping removes every ACE and DACL_PROTECTED is not set,
set_info_sec() applies only the client-supplied owner/group (if
any) and returns -ENOENT so smb2_open() runs DACL inheritance.
Mode changes and ACL removal are skipped to preserve inherited
POSIX ACLs and S_ISGID.  When DACL_PROTECTED is set, the empty
protected DACL is stored and inheritance is blocked.

For originally absent DACLs (DACL_PRESENT not set), the same
early-return path applies; owner/group SIDs are not parsed in
this case so notify_change() is skipped.

Additionally, fix smb2_open() to pass the inode UID/GID to
smb_inherit_dacl() instead of the session UID/GID, so inherited
CREATOR_OWNER and CREATOR_GROUP ACEs are granted to the file
owner/group rather than the session user.

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 11 ++---
 fs/smb/server/smbacl.c  | 96 ++++++++++++++++++++++++++++++++++++-----
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 94 insertions(+), 16 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..f0dadde1efd 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
 
 static int smb2_create_sd_buffer(struct ksmbd_work *work,
 				 struct smb2_create_req *req,
-				 const struct path *path)
+				 const struct path *path,
+				 bool posix_open)
 {
 	struct create_context *context;
 	struct smb_ntsd *pntsd;
@@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work *work,
 	/* parse_sec_desc() refuses a length shorter than the SD header */
 	pntsd = smb2_context_data(context);
 	return set_info_sec(work->conn, work->tcon, path, pntsd,
-			    le32_to_cpu(context->DataLength), true, true, true);
+			    le32_to_cpu(context->DataLength), true, posix_open, true);
 }
 
 static int ksmbd_acls_fattr(struct smb_fattr *fattr,
@@ -5480,15 +5481,15 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
 		if (rc == -ENOENT) {
 			if (test_share_config_flag(work->tcon->share_conf,
 						   KSMBD_SHARE_FLAG_ACL_XATTR)) {
-				rc = smb_inherit_dacl(conn, &path, sess->user->uid,
-						      sess->user->gid);
+				rc = smb_inherit_dacl(conn, &path, i_uid_read(d_inode(path.dentry)),
+						      i_gid_read(d_inode(path.dentry)));
 			}
 			if (rc) {
 				if (posix_acl_rc)
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..17c01bd83d5 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
-		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr)
+		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr,
+		      bool strip_nfs_mode)
 {
 	int i, ret;
 	u16 num_aces = 0;
@@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
+			if (!strip_nfs_mode) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +502,38 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/*
+	 * On non-POSIX creates, strip NFS mode ACEs from sd so
+	 * ksmbd_sd_encode() does not persist them in security.NTACL.
+	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
+	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
+	 * clients are left intact.  When stripping removes all ACEs
+	 * and DACL_PROTECTED is not set, mark the DACL absent so
+	 * set_info_sec() returns -ENOENT for inheritance.  When
+	 * DACL_PROTECTED is set, keep the DACL present (empty) so
+	 * the protected empty DACL is stored and inheritance is blocked.
+	 */
+	if (strip_nfs_mode && fattr->cf_posix_mode) {
+		unsigned int j = 0;
+
+		for (i = 0; i < sd->num_aces; i++) {
+			if (sd->aces[i].type == ACCESS_ALLOWED &&
+			    sd->aces[i].sid->num_subauth == 3 &&
+			    !compare_sids(sd->aces[i].sid,
+					  &sid_unix_NFS_mode))
+				continue;
+			if (j != i)
+				sd->aces[j] = sd->aces[i];
+			j++;
+		}
+		sd->num_aces = j;
+		if (!j) {
+			fattr->cf_posix_mode = false;
+			if (!(sd->control & DACL_PROTECTED))
+				sd->dacl = KSMBD_ACL_ABSENT;
+		}
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +806,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +865,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			strip_nfs_mode);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1514,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
+			    type_check && !posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1523,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
 	}
 
 	/*
@@ -1503,6 +1543,42 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 			goto out;
 	}
 
+	/*
+	 * On CREATE, if the DACL is absent (either because DACL_PRESENT
+	 * was not set, or because stripping removed every NFS mode ACE
+	 * without DACL_PROTECTED), return -ENOENT so smb2_open() runs
+	 * DACL inheritance.  When stripping was the cause, apply any
+	 * client-supplied owner/group first; for an originally absent
+	 * DACL these remain unset and notify_change() is skipped.
+	 * Mode changes and ACL removal are skipped to preserve inherited
+	 * POSIX ACLs and S_ISGID.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT) {
+		newattrs.ia_valid = ATTR_CTIME;
+		if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
+			newattrs.ia_valid |= ATTR_UID;
+			newattrs.ia_uid = fattr.cf_uid;
+		}
+		if (!gid_eq(fattr.cf_gid, INVALID_GID)) {
+			newattrs.ia_valid |= ATTR_GID;
+			newattrs.ia_gid = fattr.cf_gid;
+		}
+		if (newattrs.ia_valid & ~ATTR_CTIME) {
+			rc = mnt_want_write(path->mnt);
+			if (rc)
+				goto out;
+			inode_lock(inode);
+			rc = notify_change(idmap, path->dentry,
+					   &newattrs, NULL);
+			inode_unlock(inode);
+			mnt_drop_write(path->mnt);
+			if (rc)
+				goto out;
+		}
+		rc = -ENOENT;
+		goto out;
+	}
+
 	newattrs.ia_valid = ATTR_CTIME;
 	if (!uid_eq(fattr.cf_uid, INVALID_UID)) {
 		newattrs.ia_valid |= ATTR_UID;
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index b14bbae6ab4..5bf93216110 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -84,7 +84,8 @@ struct posix_acl_state {
 };
 
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd);
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode);
 int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pntsd,
 		   const struct ksmbd_sd *ppntsd, int addition_info,
 		   __u32 *secdesclen, struct smb_fattr *fattr);
-- 
2.53.0

