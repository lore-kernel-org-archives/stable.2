Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081812;
	b=J3Yc/4FVNJNt5QbmcgLxR57Tysnq0s/s18VPsuEP2/V2wDohlG7p30D8Oogh/J9ejIX/
	 OxtipEissPYobkvol5kHmxsoBwAIUgLQu1zzr2dialIVTJGMSfI9QPx953BvkRh5qWZTn
	 UXdO9F61+DSzNtwWemt3QRBxAJ11xc0EoiNNfFH4VE1JTof9iMhJcijrUtBwYi3BiphZ1
	 6zlcmZwcFHEjrLh4aAq13MHG0zTYS5LKtLG0JSBtuhQnYfGR/DDhMwUIcGsLcBQYs5BER
	 +T7a/iqu9vSwNSixR4eVysgOKNIA51khniSWwu0cpuSOwY+QQGDyF1bIP78yq7TCL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZW/gdH0dxKKx+UXTRGBDx7hJUkKpxdjpmbTJvFLtDw=;
	b=g4swShO7l2//+ozTuZx3RX7Er+cTVa2CJ1/98rGAbj56qF0/jsuE7jeo74gR0QprF8xN
	 IBCvXmrn5egi3j+MTqql6XmODV2X7+iNzFgwE6emvJfzyeSqoMAhI3KVZ7nAkh2mFDOFZ
	 yYSAL4p6gxqY6psfXjH1HkaSu6rgxTD6y/8u/DZnuT37gsINdS0Olce4+GZ70IA/IUUVU
	 pDhuzuDCyTs/U1OGec6Ss2yM5TexEi9eIPgOXtUydXgOIjjzY4bK9s/TVrZRmU315LgBN
	 yynSGJCYLxm+5PdxypdrxYUf2+i6U+q2W7+t8afNjQQN2uFoBH8PQBBLnQ5wXdOSspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHyZAFmL;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1D1606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qHyZAFmL
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1080716b3a.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 19:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081811; x=1798686611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZW/gdH0dxKKx+UXTRGBDx7hJUkKpxdjpmbTJvFLtDw=;
        b=qHyZAFmLDUNZyZdc9Op/6uEtwzEKoVN8HQJOPmIcJ1qRlwk6cMzmVpt2Tdhpq7HLDz
         n555NxUJn/1lURfqoD0tbDy/7W+PGctXK0R3l5Inw+G/Qmte96ksWuN9dPHrQdDoCGP6
         B2BJR6mTS011By65DOCUEJB6Ka1PApkz2JyXxHiR7ZAovjrXjqEMZCu8ZOInnc1ZsV0Z
         j8fGvV9OCSp4Fo4b+6IXtQZGCsE0ryJX0dC7eFkETJbC1t2uEUwTsNXxb1zInzIlSPxr
         h/TgbctGeC4jil4rOamOuH+FaYJenG7tV9dqn19aFI6YfoNBZH5iKQZEkdW9YktboIkn
         aZ1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081811; x=1798686611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZW/gdH0dxKKx+UXTRGBDx7hJUkKpxdjpmbTJvFLtDw=;
        b=M2jOsQN0fhldSVOF77zdF9jAQDk7B7LmIaUUQyNC2lUd6haxRtnuO7rqUQ9Fh8xW93
         gWISifM+gqgKuoBwR4Wsu7w1BAF+/yn0dLS916cJRtbOU8pcSuslv7Us4LfcRfK4Qhy8
         q5Gl3OTBVHJICMOoS7oLQyNJC1LzJ7/BBkrb+nCjot+1GpM1Xn/BpEZ0/1016/prFNQc
         sVbF88h8cMoBzgb4/nKIw8nY0gK6pfgKtyPnEBZPny2JK5S3O6Q9UyXKIx/TORWQ9ioE
         oygbF9hRDKcDy5xvpGdlMHExUVH7mT028rHoArLLkwjgLAWRAWjsgnYyFgxSOcBr37ri
         nulg==
X-Forwarded-Encrypted: i=1; AL+hErEM3zgyWj7HIGmN182lfNtB5V1Dudl+r13P0P84O05NNWFPQQsI2aRfTc/D/OHAQfkejdC8aFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz0E549kqnGkFIbKnVqTs3s3jPC6guL6NvyTI2BQ9/HNaBI6cH
	czcUj0TNydLjMojS9Pm/s+WQd1Kj1dbD0nFnnGORp7J7nQj2CuBgQb7b83H9FRLw
X-Gm-Gg: AZFdTZcvTywDx2TJ9jCQ+Ht1GZtqfhkNT7og8RnvYSeYLWrqbeMmi6zDdYJQek0W0YE
	1yBg6PCgnykIGDVJojqdo2debq6KumGJYX1ebWkgrSYQcmX6QsDApHyHkzujbZ6FXhH9LCQaTJl
	V//+esfdw/MYDrqW4lj9OBoFcAKWGc9eaxPN1aJA0aUdjMk1B8FsXXt/8SWQJ/9hKXXmYvugNaY
	N4CwrQ/lCyj3uSz83HeWxmaQC8n8+SAkH9vb43s93WwHUhMuO0ZlULLFtXFeIFOlzJ4YBt8O1dj
	aslEPkhORuDCsVgEnbKG1If23EG/HzrZFnZILTZwiO0g2iEuUt8SlquTzpwSACLkZaI/DnXr8Hl
	OL2C8AGLYqhlqziq67yllYv4JTzQS7S12foghqrrvVaFUKCCpEfCVHI9kRgZJzo70Saefz4uZIn
	Mmv4koC6oiIZ6w1xsk05Xyykhf14fsodcXrST1ptFBk59I5LY8XezPnwFoiQafGe5hnQoqO3LPx
	/JhwgJjbImFv2RjJT/cI8RaEXuLNMKZALkgs3w/FDJ+ArXj90DHBhkbrNvemjYFKnmGdmxHCquP
	ReLYr1xgbo924SiRseTQ3AYYhCUfddH0tQXOQlPiGI9OIs1qvBkfgz12nHHq2ibKrWsl6Lr/oqe
	qK1MJVv9SVSZKFHe4rE2oeWwPfBGme8aN8NkthuAhWHG2wMutYFQb9as=
X-Received: by 2002:a17:90a:b82:b0:3bb:f590:adc0 with SMTP id 98e67ed59e1d1-3bbf590ae25mr1648375a91.54.1798081810835;
        Wed, 23 Dec 2026 19:10:10 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm12190783a91.4.2026.12.23.19.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:10:10 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v16 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 12:09:54 +0900
Message-ID: <20261224030954.506-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224030954.506-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224030954.506-1-sid753855@gmail.com>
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
 fs/smb/server/smb2pdu.c |  7 ++--
 fs/smb/server/smbacl.c  | 93 ++++++++++++++++++++++++++++++++---------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 80 insertions(+), 23 deletions(-)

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
index 25a7e3c5e66..e1b170141bc 100644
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
@@ -1512,15 +1548,26 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		newattrs.ia_valid |= ATTR_GID;
 		newattrs.ia_gid = fattr.cf_gid;
 	}
-	newattrs.ia_valid |= ATTR_MODE;
-	if (fattr.cf_posix_mode)
-		newattrs.ia_mode = (inode->i_mode & ~07777) |
-				   (fattr.cf_mode & 07777);
-	else
-		newattrs.ia_mode = (inode->i_mode & ~0777) |
-				   (fattr.cf_mode & 0777);
-
-	ksmbd_vfs_remove_acl_xattrs(idmap, path);
+	if (!(type_check && sd->dacl == KSMBD_ACL_ABSENT)) {
+		newattrs.ia_valid |= ATTR_MODE;
+		if (fattr.cf_posix_mode)
+			newattrs.ia_mode = (inode->i_mode & ~07777) |
+					   (fattr.cf_mode & 07777);
+		else
+			newattrs.ia_mode = (inode->i_mode & ~0777) |
+					   (fattr.cf_mode & 0777);
+	}
+
+	/*
+	 * On CREATE, if the DACL is absent (either originally or because
+	 * stripping removed every NFS mode ACE), skip ACL removal and
+	 * mode changes so inherited POSIX ACLs and S_ISGID are preserved.
+	 * Any client-supplied owner or group still applies via
+	 * notify_change() below; -ENOENT is returned after that so
+	 * smb2_open() runs DACL inheritance.
+	 */
+	if (!(type_check && sd->dacl == KSMBD_ACL_ABSENT))
+		ksmbd_vfs_remove_acl_xattrs(idmap, path);
 	rc = mnt_want_write(path->mnt);
 	if (rc)
 		goto out;
@@ -1563,6 +1610,14 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 			rc = 0;
 	}
 
+	/*
+	 * Return -ENOENT so smb2_open() runs smb_inherit_dacl() and
+	 * creates security.NTACL.  Any owner or group applied by
+	 * notify_change() above is preserved on the inode.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT)
+		rc = -ENOENT;
+
 out:
 	kvfree(store);
 	kvfree(sd);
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

