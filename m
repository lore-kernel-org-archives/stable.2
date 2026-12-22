Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914348;
	b=Mvj29OMlVJOS503YwdeuBfK6fGX9NGO7gHdVmZBreRXGy9zuHdRljosQ7b4gsnIEGQ8j
	 4UfDpKBCqAqDr56/ccXgh98bDD/o0hnY+T6gul3ZAPuFCIEJFDuoIfVZIpYbXuhltgKkh
	 q4NAUVV/QKT5bMvA0DMGUZREidvWGkKZiBscserERiLtNzA3YWWS2OMMe6CJKAUzeRE9Z
	 rM86BDVw/DczovC+Rbqt7DmHoXVj0UEJZ/Cn9pXuyEkUf5XwxrHPrako9lbPq/j/0XwPe
	 /cLyIlktKhM0xu0v92/iwo22LqBxzbrsJp6N30U0swi9Ks/8GKPtF6ZIYttGlHqecGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
	b=iLCCX+npj0TriaJ0D6/iGxmciaY+fWVXMeZ18rtvcq+zIRg+DlR9u9OoUI5kK2l6Ih6G
	 2AcfiEGd99x8kc7LV4CzHVoUH2ktq40qjBeBf2zojBPH+Mvcfeo91HpFjf03yVhSd1so6
	 DTQr5J5Z08ER4zJ+tcmRz4NN4LDaqy2Y4MdFEcw2sUUy8rdG74d6YXBSCTMDyil1NWWV0
	 LUoC1FBaukZSEAIlpqtlU2eps04rLGEjcrNexY7T6T/tx4aRpAoQMjewBUtJRvw5u3ctt
	 Xwuk8dj4xuoHy+sHLp+8HrMN9Bl3fvqRmcnZ0jykH+1k73GmGXwm6Ca9ho9b5brlkmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSqAjh64;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15471606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15471606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSqAjh64
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so152806a91.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914347; x=1798519147; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=QSqAjh64Y78iOLh8X9jQvbWZfYm9NsX02mP3598h2fdwCL9M49qYfEhrUGAzA3z8ed
         Kkjw7+njGnt32cAnJ67FXyLCKlkAPSlxzqUDrk+X3oBCeKMjICu501zFGSt3LzFae7/B
         ZFZCPhIHGEVgDWqZf69XKMo5Jp4VH99lSh1n5ZoeKlzzTj74jhANVP5ubsfsvRsnKDp+
         jRabkKGL6nwl9+FSTlNvTIRpja2o+NxB5GspbYwL6m7Y1QNIY3GVkZl9EkvJXGaKEj6F
         n7aPEYCdrFl44ciLjlHO5F/uPpXETTLjqiJHSOyG7rFzutjiRS8Qks5gkJ735uciDSCC
         JfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914347; x=1798519147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8S7g/N61AgaUd1FcuncOz4NSuMagfeGLUVT4LXd0iCk=;
        b=OlvZ6int9BraKiFOfFzUIAnGwLcYG4WDkezt5vGBOHvRJQUua2d3qUol381T35wqD5
         n+/HRRMvhRY5MuFTtUxldut+IcIR2nVzG+C4qI/S8nc3nziZZPMgx15EXw43LxJJkPJR
         RBgajuFg+zpjFcG6jj6Y/DYiOR23OYVrC6GYmHlj0tdqDw8JjAPbzRxSF8Fvsufnvn7Q
         n/+GZLMnoCERHh7NkACiGzvEZca7Y/U4b8oXGlKeG9UFPDa4x7i9EN/zwvd3bl+H2mr4
         W7S/ALfDj+3Deaxsa6hSZI8WNpfdbfn7yJqHhWp1+0HrJ1n9urXdHoXPaoDlyFsuyLLF
         Dy7A==
X-Forwarded-Encrypted: i=1; AL+hErH2tMTtI8WEc/ufAxHa6P7kDU/ZItCpw+kp7SgC5pzXrw9CBL7UyMBlD8pGYa9iOio6uHWKRBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uECV0wG+SIZP/QJglT12n3uiLPr5TouHfOvZubw4B4pEfwFKpb2
	TAL+eTX4jGCA+lgBrVPiKEOH+Q41wLQxf1qhqWEnl5RfV1e6WM8fnBCu
X-Gm-Gg: AZFdTZeFc7BzMEteOfHbqUX/90DQI7AvkCVeyL6FBsntQcmys6k6RX/GaQEG2ni04Km
	dyoCBz4FC8fLxFy61pINrMrfWmmGzxPtfFuRr2bn8diCEaEGMtElwpFuKxEdkOIBM+BpYE1iDLl
	NSIXkK7xmhjIoyBgWpmqAGFyJbRJUVMwFjcI6+7Ki6Pp6FUOUk9MTSJ83BThlb+zAfvuKTQXy3K
	IEvyxJlWw8gcm+NG5037pVk80SsegxackiCknsp51wka8haHrCXyzsSgckOibTZKfgxm3S7ZyFV
	XOcGUAG72zbcQipyGY+D/R1Rybj1HoUST92TePzcn7kklYZMcGtSrPPdPy/kId4X13j0h2zmcMB
	woN711Pjn86+y5qJh7Ab0570WwMeZHlCUX+BnUZKwo6hRNltL7AEOjkgWaeoyrrN0KR0rjQMRdS
	oiB1JeH9JWYERUaHO4Y6uHRrIVC0Sf5PI+bmBLgV3VZ+tvyfOqAfWxgLIlaq747jlQ0HWtYGjZt
	apU0wvzFXkOUA8ZThpeiJoZM+i+5fmcIv8H6w9p29jNsO2kwiruDUnau7ssZx52l4kiNJEUmqUh
	uQv3N0mmcrn7Ea+UU6ltQXXBNjMV6PoH+rO7kaG5qZStomTOmcij7YzLu2elyCxvCQLnRZLVEFk
	AK21f5QY2fETXDKlrzH3hutNaM/KuzuVPDZIHWSrJCGlpgmVWyqcm1UI=
X-Received: by 2002:a17:90a:9513:b0:3bb:746c:b4b1 with SMTP id 98e67ed59e1d1-3bbbaf8e8d5mr657225a91.3.1797914347242;
        Mon, 21 Dec 2026 20:39:07 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm5409705a91.0.2026.12.21.20.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:39:06 -0800 (PST)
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
Date: Tue, 22 Dec 2026 13:38:49 +0900
Message-ID: <20261222043850.2458-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222043850.2458-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222043850.2458-1-sid753855@gmail.com>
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

