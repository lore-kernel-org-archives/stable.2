Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798087263;
	b=zPc2r4StVRaheBdcUp4WyZ2r87gPKanCI8SMKwWsJY5W2odmd/SK0BIj2FqGyGwxE0Ca
	 O7VgMnnSGdCng1fbDQ1+BMrXOT1s4obYYpWoLaD6fKtQadDSGH4Q4PyWw6Fgp3ZaVe13e
	 ZrpBXXEHCjGYm3UijKEQNzZuhynyduNOpJOBZE1ZgJ57wtDq5KRsRiSinVPIK4wUUe3xg
	 simokfcm2tARQ2olZ6HoXZi9JBgam5ufaeOstu73LuyKZAznZZaVBGtf73/fGk0MUOoND
	 T5yySZ2y9MymI1lwbNKDn1TsBiwi44haX5FPDmkwf3JtJJYzHwl48TzzHkzWvl7TGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798087263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgOTawrv3biNWNiPHuvl4s+LXIx66mc9qgMye1uh0io=;
	b=lJ9G3IVmuaD14sYaQ8uG/985xCpJoTm8FwfdZckhi9y7mNvpZKbFgh54ZzZm1GTF6ckx
	 pcleE+ptj9tYWfANrGsMAYjOON7UzPcjlHuZncriSVFUe46yqqkvOLOXOIfD6Z4SkdLFx
	 kkuJhRtd0dOuD/plFYeQUna5eLdOU4ynLOnTQ15+ZyBYY0T9Al6mcvD3B9VhiVagl17zU
	 J1zws0NbNs33XjQbinthKBGVa+FJB087Q+PB5TTIbLfBQdvqBaBBk5auyVsvck4pQQctf
	 EARxI3F5ZIuxreqTbwQvRvRifIY4yhdXc5pU+Q7ajUwm/0ivTHMaEvF1TZx2dIgtsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXMvjK7c;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B5D606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5B5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RXMvjK7c
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso989635a12.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798087262; x=1798692062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgOTawrv3biNWNiPHuvl4s+LXIx66mc9qgMye1uh0io=;
        b=RXMvjK7cQAkI3t/B7iUxmDSMAwsSE52ijdRTVF2R0m/tJ8NjxwmHm25FaINNmAfBbf
         2P6odIC0pX+bbvajdM5B6pYpdIfpGhe/RKCQnJE0uwVTY+XQx+23K4hFyHCOX3M204XI
         nCL8wfKMx4La/VNN2GiSIFY99OYTGTY6qc0qRpY7VOVNM+rdh22QmCnj7ci/tXDghpZJ
         fee591564LYbj/ePtYIlocffc/5MgifOCVLORieZ0i717tL0isgY6vA+KRF715tT6tbC
         o+y3zlYERvZ1Er5yYC+NB9inAhXW+03RW1MsZtnzbbIeQyF51qIs6fYdwcTe1mM/kSUp
         uzRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798087262; x=1798692062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgOTawrv3biNWNiPHuvl4s+LXIx66mc9qgMye1uh0io=;
        b=eH/JFK6Muj2yd6JGPA/l+VquyUAXe11XQ1qGFggOYxCwuskC5rAlTo5vFbmJlCLSqG
         hibgQsR6+s/9AUSbI37pzySoTVdmIdnNEXA8RdZxUh/FLgRVOH51Hj6/Wc+0dCaDaOH7
         /R/5ftZ8C6pYu9GzVJ29G4sT3ro84rWnVa04axzZuAIZfwugF3D/fnNddFI3lOYHIo82
         Kyve9c/7p5OTlZMTWBWjyEDK2WYNAMg9fXsZ6XGV31bpzr7mTDaa8q+McPrO3BrNvsZb
         +10tSmpEMxKZJsbXDNFFOjGGZtC1XlJxo5wKjYF3KH5EQRRCNdFuZEQMzIeMFSskJrF9
         U+qQ==
X-Forwarded-Encrypted: i=1; AL+hErGvRsu6qvW3Vs8tFztrwfwCUfxZClarwe3F3SIUN0zN/BD+L3NqXOThVpx1l9SL/ZC2/6rnnyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpYF2lKbaxahDK44XVEPJE4nX9Hp/Mk1HHz7+N4a+TGcs/0ULz
	yvw2Xiua05JjN0znES2fQYtd9qE9JjRCpoUBgNOif+96r4LYuxXRBM4Q
X-Gm-Gg: AZFdTZfIghDQc8/88Ec280lolbm2Gt2m289P1e7mWl//r/T/Y8FsMOCqbmrkEBn2rAX
	SNgzX6uMmZKr2vOZEsf0+LfgLN4JAmqFEXk+pPm6nFxcoMBFBvlc9yauRumeIDcGMjqlxEZTvNX
	cMF8v1o2nJJgFVL3lO7V1IrSflS7c86tU3wo53P894O+90jjpDrDvipKifMPdZS1OJc9bQePcop
	4Zb66dxrpsuNPIoaA4rt/nuq9i5NAkMCxnqX7iMMD0p4ChR5hPXSTpzwDk34YwflI1zYYjyqwOV
	v1xDN91RWRjpm8tuiW3XV9GEZFcS1hsCIP1+nkiX9sf3lpsvX+BvMTNa8C2e1A0a/iiETUqp+Q2
	qD7GE8Pbut4ZHmXLVwYLPUEowskHVKs0VghAv3SCekRLRCTiH2h6l0kblI9wEYcAvMIGZLl4FQa
	vH1pfIm+UqQqGfYNDguz38ug0lOw4YFGF06KFBAbFBM7dOQmHmKn+rR9tc10A5TGVWekKiEddA5
	SD5athNTRhWjAyL8BLkf+Op8B3OC/CdsLqK829qn+ZoD2dohd4nzxantKUnZlM4uE6CZbK0uqX1
	VHHAHN8EjjQG16R9kcCo0IrNB/KCySlhozVndBdwrY5Ur5qCeQTfQQSO8iGqtICEHrvevs+rfSF
	b4Tbzgw/oBx4hfjLXXgsI5j1TY6QtL7i8Hr4eXjuxpjcSPVpN5Px5kxs=
X-Received: by 2002:a05:6a20:3ca8:b0:429:ef7f:8ac8 with SMTP id adf61e73a8af0-430dca37bc2mr7770088637.20.1798087261944;
        Wed, 23 Dec 2026 20:41:01 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm13029578a12.21.2026.12.23.20.40.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:40:57 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v20 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 13:40:45 +0900
Message-ID: <20261224044045.511-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224044045.511-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224044045.511-1-sid753855@gmail.com>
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
 fs/smb/server/smb2pdu.c | 14 +++---
 fs/smb/server/smbacl.c  | 96 ++++++++++++++++++++++++++++++++++++-----
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 97 insertions(+), 16 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..5b2c0ad8549 100644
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
@@ -5480,15 +5481,18 @@ int smb2_open(struct ksmbd_work *work)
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
+				rc = smb_inherit_dacl(conn, &path,
+					from_kuid(&init_user_ns,
+						vfsuid_into_kuid(i_uid_into_vfsuid(idmap, inode))),
+					from_kgid(&init_user_ns,
+						vfsgid_into_kgid(i_gid_into_vfsgid(idmap, inode))));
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

