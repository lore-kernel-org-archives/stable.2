Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086102;
	b=aGii0l5Qz04xNeURgqb56G9LS28JKLuH3kQwT1xKN/CZgcJ5i74azH6JuTi3ZRZyX0iX
	 G/Egvxt3fGH2G5MI7J98t1utt6EzhWeFhPGwUlDw0mqjc0cQHJK4FzisxRGAPIYB8E3Hn
	 5ZAhtUSMfa403s/iL10KTfpxBVNPKgAL2HW1n8P9Uioy8oLEw3JaX5oRcWvdCXDvmItKy
	 EYsnzgcUR7+Vpw4Uzp7+JL0sCI3GYJ6cM2+X2zAetwYYx8KsylHT9sipPPHHwj6S+JTLf
	 xWSzlp18J66RAo7zbmvlP8TWknp2j4rikuVoT0IMerJOZuO1Mnn5Ph8qed6OwaeaaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LCUec6v0HFzdLl6Ik3kvRBvqH2ezUySOSZTriclt6PU=;
	b=t6frkH4o/RSc0MceuJp9tk+IUzXvjJXw3WWQjIVVg1jO21WzVoih0wQ+vLyrK+nAQWB4
	 JOpmRQi3LUWfZLstjd8KhgoOVoBc39BcUhs6TmcPv79pffkYHZNEjHTdn1YQ6R/fndaPk
	 QaEHWQNgdP8oWJktocFCJGrtyymgSRaDXwdXvjvSQbsEdSJeSPAMFPoZ9UzsokHebJipx
	 CLN7VTQWJbUM/2oWD6hq8ebp/3NoHNKueOhoyfqucJSHGtmQgTlKq+mdA7CbE7o1R8S4B
	 Unhj+bmYx+OFJ5hC6VqJ8PvH+hzdB2/v+L8JbXTQJrJVNIh+/1m21/N8cMGLbeOTjKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M/ansfAv";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7B2606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7B2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/ansfAv
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so1360056a91.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086102; x=1798690902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCUec6v0HFzdLl6Ik3kvRBvqH2ezUySOSZTriclt6PU=;
        b=M/ansfAvIy0B1+NknijyTQrRBuQedxp0uYIL4xuycq1Czi/WSG0IJxsfQDNK52r9hS
         xtbHzL0Kt9HfKQ8T1gGod27WzvCF1GyOxnfCwyszizm3tE+TyVMalPG1bVKGaTCIMv4d
         NoaP43/BdK7U7qDQRpGeg6Qzjxp0cfrU1MPCwulSdxhebhEiSl9i/uh/07RcUK0r6a9f
         v4K9Hnj+Qm1M19Qm47udKISwOd33CiFaNzvntU67zGsQEd+/PaY7E33oPBzCz1UT5WUC
         q1CZhcUMQ+mMtp2NC3dYkIjcah8YTjJTZD9F6YovXO7Q2UHPFD6nyuJjF0SmqH2rkgWX
         lMOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086102; x=1798690902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCUec6v0HFzdLl6Ik3kvRBvqH2ezUySOSZTriclt6PU=;
        b=Qg3nn3onaWDn53azggfKVSn9TbY9z1CLDm4UOiNsHqag7vELbDmUNy1D3VuEtR1Mxo
         X5uhsjQZNlGTK0siC+M0IpXUNiX/HMMe+1J/FhURv8MiR39zsfBn5RLd/qprUZVvjjcT
         1ro8qs/vTozCeJiIHzXuAN5XZpWhCfs+HBPgTuAdKlJ1Z0CoLJDOaxenQHJQDiFAWvU8
         WvtfRcn/wdAjCwi8v9diNkfXWc422R6iYhkRhctMczTlFhBRO49ddNeA7q8/uBXanRNz
         xyP29qg0kRS3PPyAyVknR6IWtAyVToxOY9cHXd4gBCv2pV759QhPHNBe2/tYYcqOg8nE
         HUZw==
X-Forwarded-Encrypted: i=1; AL+hErE4JlrNP+V8VE9kp2uL81mHDuOP8EO/6OpTWIDRm3vJf9CB8pLsVu5J+wpS1IYnx+AjmulJSNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9ZXfReJKYcKbyuw8ASQD8fA92DPQzsgSrFzEGBF9MwiVa5FVh
	RReM/xqTZNq3xvvGAh/X/H1bVMX8G4G7MB4yX2gBVaVGJgutsEHdjObK
X-Gm-Gg: AZFdTZfj1DrO3MxMfKpDeq539LdFcc8Et0BSYZh28pNFSJ661Y3MjyXPw60+PvZ7ZCa
	UZtBEb5y/TND8zJpwWWvByLJdbrz1KYKcbsPZGgpc/1HmFt1rRMOn0cmfRFGHEyP8SB4+JqjZBr
	Ob4bpKmvHMGGMiuFonTnsX8Ov1CzPzg3gykX+1y9sUqIn0ctIPVHAGdROpT2Lc9Hmdb7e4KP4J/
	Oj0VRFO3U8mV3QM2+oV4jH9TlGMGbKryVm6+k+ezG9Or661UlPOtMB2l9z7YcQ5rc4y30FMaycV
	oPHxswW02S4h89P0qnmMF4JUTfJD2UnjbZS0rpx7W/pTtYQIrft4SxdN6FQUvu81nRARRvcSpEn
	aWrSFM8hjgfV6IbxDXo0I4XimgkcJdbCJkOHVg+XyQhBiPW3Cv8d5g3LvW2TmN16YUdEBYK/Kou
	1qbN51SKQj99/yW/9HI9mbntzZygNePjm9MPmY7riKhaHmfdH1tOWernIO7VEmtQI1jPgUvN7Wf
	hhmSq+LC5Eaz4dV5iTQY86EUmrTKAO+nQ/74xIPAuXR1oT0lue7kBwiURpEKNddVNH5nSPpcu7h
	BRqSO+3SMf5K1F/sueBxyWcH8zBfaa3kKEkzjLKQ88WYhLIHM23TVGV5B9Dg2gDWG4xeSJdROsm
	Uz4fsex87I61wYTxZUYOkEGBoTu2ToJ6KKww0JAd9ST7uowxVg/tJ0kF+uld1bs6aiDHhZLDqQE
	wC
X-Received: by 2002:a17:90b:3fc3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3bbbb484e95mr4128315a91.19.1798086101598;
        Wed, 23 Dec 2026 20:21:41 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm25929415a91.0.2026.12.23.20.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:21:41 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v19 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 13:21:27 +0900
Message-ID: <20261224042127.500-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224042127.500-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224042127.500-1-sid753855@gmail.com>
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

Additionally, fix smb2_open() to pass the inode UID/GID through
the mount idmap (i_uid_into_vfsuid/i_gid_into_vfsgid) to
smb_inherit_dacl() instead of the session UID/GID, so inherited
CREATOR_OWNER and CREATOR_GROUP ACEs are granted to the file
owner/group rather than the session user, correctly on idmapped
mounts.

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c | 16 ++++---
 fs/smb/server/smbacl.c  | 96 ++++++++++++++++++++++++++++++++++++-----
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 99 insertions(+), 16 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..d34f7514c41 100644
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
@@ -5480,15 +5481,20 @@ int smb2_open(struct ksmbd_work *work)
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
+				struct inode *inode = d_inode(path.dentry);
+				kuid_t uid = vfsuid_into_kuid(
+						i_uid_into_vfsuid(idmap, inode));
+				kgid_t gid = vfsgid_into_kgid(
+						i_gid_into_vfsgid(idmap, inode));
+
+				rc = smb_inherit_dacl(conn, &path, uid, gid);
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

