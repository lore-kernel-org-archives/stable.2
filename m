Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913173;
	b=mmxymtS+VMFNS2TaKKFyMhU7480RnTiCmVDRYQ6g4YrMHbYTYhMPY8tVjsvczAmEkR1k
	 8SgdA7rbQX6dAiR8UDkMVX0b30s1rhqBFj950Xt32pS64k7z9WNCShxt/0hkqhdmxLoHu
	 GeC8zQBbyAcHrHAqeMHoGhx8teb28WxtjOgjnUZI2NBtdus5xKzLYQUlNs7olp3maL1eg
	 vj2+fwlo8ldtIzaF0botIQLuv9mOD8IyPRdcCLY4yXLC4YzqJh3Jf0sslgS02IvKYZvNJ
	 eCzQCBkIIFfNKgAPNC9FeD835D/MoLRL/tScSqmObSwznd+/lkfSOfaZ8EqtrP8amqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
	b=MvyiN+P2Ox2FZtbFS3RGlDv9Bemal/izW0NSKam55jL/HoKATtlgA9cZbuQSZ61Efl0S
	 P4BM7IEqaAT19H/Dp9+r+WmSwE/wRkxUxyWR4NH5pRw+pj63dqb2Wst/aG2KPwQadFYbT
	 +xNDUeVU8GIFaHig8gJQoOhYMtwXKFkWWiNGU2l4kVJMw6eRPxFDu500rbXJc31OWMF8y
	 vFLTSRmrW5P02gH08UAb1LwwChAU+tHryJaFGzoRgqI7x63rMGwL6IIBteNBW0ymwY6CT
	 bbY9HaaepXOk+Smx2Qdsp+l9Lt8IyhoI5RtyWGJBP4GPN3ebRmxZONoLbEeC21yjdZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdzW6PD7;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE46606A6A0
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE46606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdzW6PD7
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f715e64388so2598745ad.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797913172; x=1798517972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=wdzW6PD7rR2zCiX06YSNZ3GdDafEdOUg+KBqJi0jKAF05Lrd82Yw3ruRyO5xEgmxiC
         dlPZClidzs7NcBtcPSVkhWevYLq3mz3vPGiYTSByR2khvdGabrUJg/eqOvwPn+VmNsu7
         bcqnKsnkWC8if4F6qA0RZusj2SaqqJVhZutPG9DAWMbnolPjxK5duSXoVcSZVqrexNNM
         LPqgFMPMLU/LsHOuzPcRE5qHKJEDtjkcGemrL/bsKd+1/tfrF+nm37wIgmbJ4qW6EMXT
         R6bQxqZIqKR/vKRVUTx9px2pO3dZ0QqnD5seoAWXKIvZDkKyyP8dVBM0u2ZkoL2m3edh
         r39Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797913172; x=1798517972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=EBiNXRAGdON7XYTb4z1oc/0njaGzZyduRV67Lv2Mh9jzvIfiEyFG5wiyDDvm2Tn4xA
         SZvALecrcyh+VSuvTi3gUrbxQbzl2DAot8HjCrfZ9pJ84nrx41sPmPGWbI7gygdwdf5e
         zNcAUP1V+7M13DtIM9kX5KYPDtPff635FUxhQOnm3e0Fn317b4QNghtpKpBrIyZWQ6Oo
         xuhk6FDo7PuDLCF4REvWySiuDZ6YFvPAYzwnvkMsQEK9i71g44/XgXZUGghk3pwEMuHC
         uXv/H1Y+9Fay5Q6SrK0IHRw6nFhaK/lNnneIQG4we6ytpdMqss3KjA96K+x9Ltizmkjg
         n18A==
X-Forwarded-Encrypted: i=1; AL+hErHpWdAHxH8tV2vN2bbQ8vL44GB/paInrvTGWwQxSqqFgk518WsQez38Jk6AZ10C0hYjWjp0afQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUhR/58+CFie1EZmfv2SNZPc+8ZPDtINdUIQwRukwky8C0NgmA
	39d6HRAP4fFfbg6Nt2qkQ4nYWULwr1578saQ1Z+rFUywbYmzkq3RG9aW
X-Gm-Gg: AZFdTZe5e9cc4CRbjJpjo31M3365qTRgg7vHNiLXVWG2vOpLGaxmo8vkzMh4S1ONzYa
	EN8PHwnO8wSgvaP/WXJf/XZ4RNJsoTtC4YVFBaC+CGX/vQKt4FT5yaHrsUA3WzgwZlCbKL20U+6
	KMZhJtJz2eTRnjihp3OFc79asCD2JKXx8CVVmlbFvkEccA9OrE4gummIBrhv80Pi7/67p+clpmr
	WmjNGxrlFwXZqCu24EFNv6f5h7JGovLuerCFmhJDiW3rK305zonB5JB9YGhPd6i/jjl2NuzUqiJ
	V4G8F/2ovcLMEDt/XVfEuqQuzM+nsFfBvU1AJQ0yHZ3FRNsTYDel3O1GfrBW4laNNb4EV4udrEs
	ir6L88hx0x5l/5nFPrcxdv1HCRoDVDzyGzZH3FtYSfDcD1k32Zwfhcqrz00g//5I0fTwkY/+jo+
	TtvLEen2dmQNlkI+7oalOmDK6aa2PknjcwgKtayZDhjWqowW9pHVvRptXnx7tbe6949bHi8LMQ4
	BNn+25BwHzFpThVF3pkVQ7mGMJhEMmreskx4f9zkREvztMQhW6+L8qp/noY6W6Tme6pCDapkBiV
	JZWB17It2UBiOrPq9J9btiwn2cq62J/KpjIxQ/9SfG9lBDzw6kQFzmLWECNA5XML1hLElMGs0/h
	03SSfKz47CiGs8zpUrDut/LSZbm5b2uhrzp8RD6mrn7467lOU+6kZCZc=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr6662415ad.57.1797913171622;
        Mon, 21 Dec 2026 20:19:31 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f722b71a38sm40130435ad.48.2026.12.21.20.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:19:31 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 13:19:15 +0900
Message-ID: <20261222041916.900-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222041916.900-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222041916.900-1-sid753855@gmail.com>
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
SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
context, even without negotiating POSIX extensions.

When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs
(ACCESS_ALLOWED, num_subauth == 3), applies the full 07777 mask
(including S_ISUID/S_ISGID/S_ISVTX), returns early via the
cf_posix_mode check, and leaves the ACE in sd for ksmbd_sd_encode()
to persist in security.NTACL.  On a non-POSIX create this has four
effects:

  1. SUID/SGID/sticky bits reach the inode via notify_change().
  2. parse_dacl() returns early, skipping all subsequent Windows ACEs
     and leaving cf_acls/cf_dacls empty.
  3. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
     without replacements.
  4. The NFS mode ACE is stored in security.NTACL, letting
     build_sec_desc() return it verbatim on SMB2_QUERY_INFO so a cifs
     client mounted with modefromsid reads back the SUID bits, and
     smb_inherit_dacl() propagates it to children.

Thread the actual posix_ctxt from smb2_open() through
smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
parse_dacl().

In parse_dacl(), when !posix_open, skip mode application and
nfs_mode_found but still set cf_posix_mode as a signal for
set_info_sec().  The original ACE-matching criteria
(ACCESS_ALLOWED, num_subauth == 3) are preserved so that
ACCESS_DENIED NFS mode ACEs used by cifs.ko modefromsid mounts are
not affected.  After the DACL walk, an O(N) compaction pass strips
only the matching ACCESS_ALLOWED ACEs from sd->aces[] so they are not
persisted in security.NTACL.

The early-return check is changed from cf_posix_mode to
nfs_mode_found so that non-POSIX creates continue processing
Windows ACEs and building POSIX ACLs.

The existing check in set_info_sec() (cf_posix_mode && !posix_open)
remains reachable as the signal that an NFS mode ACE was present:

  - On the SMB2_SET_INFO path (type_check=false) it returns
    -EOPNOTSUPP, preserving the behaviour of cb19d0ef4513.
  - On the SMB2_CREATE path (type_check=true) it clears cf_posix_mode
    so the create proceeds with the Windows ACE-derived mode, avoiding
    an orphaned file.

Tested on kernel.org ksmbd-for-next
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c |  7 +++---
 fs/smb/server/smbacl.c  | 52 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 48 insertions(+), 14 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955cc29..9a3f673200c 100644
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
@@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
 		if (posix_acl_rc)
 			ksmbd_debug(SMB, "inherit posix acl failed : %d\n", posix_acl_rc);
 
-		rc = smb2_create_sd_buffer(work, req, &path);
+		rc = smb2_create_sd_buffer(work, req, &path, posix_ctxt);
 		if (rc && rc != -ENOENT)
 			goto err_out;
 
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..cc91c081821 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
-		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr)
+		      const struct smb_sid *pgrpsid, struct smb_fattr *fattr,
+		      bool posix_open)
 {
 	int i, ret;
 	u16 num_aces = 0;
@@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
+			if (posix_open) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +502,31 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/*
+	 * On non-POSIX creates, strip NFS mode ACEs from sd so
+	 * ksmbd_sd_encode() does not persist them in security.NTACL.
+	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
+	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
+	 * clients are left intact.
+	 */
+	if (!posix_open && fattr->cf_posix_mode) {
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
+		if (!j)
+			sd->dacl = KSMBD_ACL_ABSENT;
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +799,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +858,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1507,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1515,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index b14bbae6ab4..43c0b484e30 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -84,7 +84,8 @@ struct posix_acl_state {
 };
 
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd);
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open);
 int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pntsd,
 		   const struct ksmbd_sd *ppntsd, int addition_info,
 		   __u32 *secdesclen, struct smb_fattr *fattr);
-- 
2.53.0

