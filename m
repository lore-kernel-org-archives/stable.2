Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949858;
	b=Lz5l16wmvjzZKZ4xJGGmb4pjh4qaHr2/G1vgXMdCcTsObaepXcDUD5deT/rUXKcRyG9L
	 jTZErGcdTYnWM/TbqEo7s+7owi8oJ3Oz20ITQuQ3gwEQ2p1aKZ8QGvmjem1pqP7MNdPOR
	 bwYdT+TH8RzOCNCgVrlFxxdfzu3JJtU4bSBh7a7KAoftifpQPP5vwlgcmp5/Ib+Hpw6eB
	 2tPe+ciB45SkQ/J1lnZ+v5pzjySB03awjLBzzOdO/XZRHLBg0V1mFlWL2QiWZxGteMH9U
	 Hr4xqEBfWMwSZVmNfhCH/vX+VZAtkgvOp56aQPkxXxaTyQ9Ml3suVkmH+ecIwIjDAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ogHmSbbN83PmB+aQwCzyJpxktbK1qE7G3OF6gFQPbQ=;
	b=5i3pzaSOs1QjEhJVGAXLgqtmvVh3MzfrCGnmQbl26R8CyH09IWLxcVRevHY9iNrC+WEn
	 L8jODp+B2jMBE6gcjfm1N/9eTHjG8Z3GFy2lWycoMR/X9Ty4bUFn22WEB156oC+j1QPXL
	 4lUs7HKxcLqxfNoqUw+2KqroUbJnTsVb9ZUTD0yXZIfKM9jbHnIm9KjuDVK+sIk2wPEeF
	 OsX3shrdE66OTjrxAL+fo2zrOLo3JM15Mm4QnlRXzeZo2ZS5BaObHQX0DeEN6Yz7dLFeV
	 ppokna/7peyQktykdHhfKKqWjLHKnCI/86b/CPDPcQjaHYlYNQb3PwboY3wOsPaNYZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyxbX5A2;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D89606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D89606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyxbX5A2
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso404163a91.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797949858; x=1798554658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ogHmSbbN83PmB+aQwCzyJpxktbK1qE7G3OF6gFQPbQ=;
        b=YyxbX5A2dhbiuxoZ9444bJqn1tDFE9Y3pk4aAJJ0IxBHByJGZrUVicF5xYS80Usr7C
         KtKG0uujMD8rYGTa8PgY3Wm+2Cvr829sj0KAunYCqO67UIl9jWZpMZWP+KZ+0aDiOiV5
         1vZfptml0od0FfAD/Dj1BYlFt4iuR3g3//8h2hRKPhGW4Or6oXb4q8UoQUb3VMYp9jGm
         0s34NbsdEzlCVortx2UWgzVS9/mb2vIL23BmMBUxRN9dAU7xkKO45VPtczbIHVsWeJuk
         OSxoOrWSkUPc1d9+59vONHpOOOYdxW2zVlfBfK6pAed0g0KE//WZQk5xwc/NtuSfAPbS
         K70g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949858; x=1798554658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ogHmSbbN83PmB+aQwCzyJpxktbK1qE7G3OF6gFQPbQ=;
        b=fb8TIycheGQ0INhUmZikWfAtluXFLDUfVtkzwJ/HDJ0vwE/9k2ymdH8hdW+FACqpYX
         CSwquToLfhVbj/ZqxWYdFHCnFG9Ovw/t5uR7OTOhCmwA754Tkn2qAVGpD2enwLEH1ioC
         qLYXkLjokVKNYC/HzWYwZvpFWcs7nfRXa7a5LZoCZYTLDSFgtCk8XpGXeiVbZBW6/Xt8
         /u4qshJen7nsDwa2p1WdAbVdPtv97B5mV+a0H0zdxjsthqwUlwFYGOJO96EtDJiQjDv5
         oYQ/C+YF/Uw6NoqdShIrlmcHOCoVjLk0XTkgOMKlOpp+azZwy79pAU+AwVpjbJXOfGi8
         CqBg==
X-Forwarded-Encrypted: i=1; AL+hErEwrs9nmPC4HUvISNwk/a+BWUL25M29KntSzljibPj3r0FESyOUWIqLOFHPxXb5yvOE2JgP3UY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw1UGh5+xjliZNn+sLvffTqEIrVvHk6SnWFBW0kqj4Yebo9V79
	4MrQXb/K6RR+JbysGgwNRhfHB/WeXMZ7SMFIdKtTZxuyA4TlxQf/0r5a
X-Gm-Gg: AZFdTZeSbZrZG1kKFKx0p05QvIIqY2bcrjAqxUBce3mrcP6WHexk9ay7BWU81+hDyDj
	MMPB6VI8JebhRMjtTuk8yKrmrpNH4D/AlCsaswArkbI+OLkHWRfsUpW+DAf8nkFHilBsThkuRI9
	uBQe/gL3qp4gyqJ92hwP5sT11IZrCBTSpUwJFVTBxTfv/72dLqpm5Ql553HDlHAHbU8QSfLT1UN
	W46iqYRkxaoO/4Y+Ez0mPaTyovON0KTHoo6ub/yUp1m31WCMNPTw8zHHZOWYKxY6xQp/0321SxU
	fNhtADR0YVL5x1Q/1I4Cs/afaiHkZuC+2h4+d6zyEMVtJzkVim/OavOzqbUokfn46iPr1mErb0H
	jKhX12I1llO4nzORZ7SON6msvetTcI41Fl//mY80VCuPGzUwo4PdIuG7ix6G+jiQYDcycO3Xny7
	gIp9mAd3cOxK/s/NjqqY7Tcjg0lLqcOHJd2gkEZfsZ49vAoR9IVxV2ibbQ9r5fYHaqjcE6ZmTRh
	QVb/aQc9SbR+ylIQeiMlBx+pRvrvxr+IWRLKAvIWm7Zrr0dKegLfQlDMkfPgxB7543Dpg80Rt5O
	LjGAaVyouWMPIP9tPo2rHiO9rzKE1lazag3llNVmj9FYCoK1kzb7mzjKBmExg90WHRlnO6TLh5Z
	m2F67SjLPRilxcovzqEFzPAvJ0wqlUxxJRqqgyxIf9rvQXTSXeKTt6LE=
X-Received: by 2002:a17:90a:dfc4:b0:3b9:a4c7:4d4b with SMTP id 98e67ed59e1d1-3bbbbbcae4amr2041192a91.62.1797949857631;
        Tue, 22 Dec 2026 06:30:57 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm1116229a91.13.2026.12.22.06.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:30:57 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v10 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 23:30:48 +0900
Message-ID: <20261222143048.508-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222143048.508-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222143048.508-1-sid753855@gmail.com>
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
(ACCESS_ALLOWED, num_subauth == 3), applies the full 07777 mask and
returns early, leaving the ACE in sd for ksmbd_sd_encode() to persist
in security.NTACL.  On a non-POSIX create this has four effects:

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
parse_dacl().  Add a strip_nfs_mode flag, set only when type_check &&
!posix_open (i.e. non-POSIX CREATE), so the SET_INFO path is not
affected.

When strip_nfs_mode is set and parse_dacl() sees NFS mode ACEs, it
skips applying the mode and strips the matching ACEs from sd->aces[].
When stripping removes every ACE, the DACL is marked absent so
set_info_sec() skips storing the SD while still applying any
owner/group the client set.

This was found with AI assistance.

Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smbacl.c | 56 ++++++++++++++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..277bf5a11ac 100644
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
@@ -499,7 +502,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/*
+	 * On non-POSIX creates, strip NFS mode ACEs from sd so
+	 * ksmbd_sd_encode() does not persist them in security.NTACL.
+	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
+	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
+	 * clients are left intact.  When stripping removes all ACEs,
+	 * mark the DACL absent so set_info_sec() skips storing it.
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
+			sd->dacl = KSMBD_ACL_ABSENT;
+		}
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +802,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool strip_nfs_mode)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +861,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			strip_nfs_mode);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1510,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
+			    type_check && !posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1519,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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
-- 
2.53.0

