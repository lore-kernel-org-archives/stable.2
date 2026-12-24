Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076546;
	b=q03R6A7ETjnkU2wD70HcT0haVJZy5Piqusa3u2YqWi6JgQDKL2NssgHY3HRIzRM+b3ut
	 IH1tADmuuu1L5cZop9u3ixEt4Xrddgj7b4e8Uzjtm6+jjsTokMVu+rZNjdlRPGW6KL0fz
	 55DaGixzy0KxNiDsf/zAD1ZoAsxBedJ+u5zTN6ilRFfcmNzbpHkh2QpBHVFfg2CMnP5zX
	 +wJOfyd4qBia73EcbtRyp82/jDvWZc60NcNq4aPiMzVLAaEnrW9XWOHqpYJPjCkWj2iuV
	 pvoi2EM5jMC8FukbL2Wx76Tul1RsKplCBIXP+68myncKsOOUA/EoNoaNpRlvT+NyVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
	b=ER0gKHcJ0ZoNl0HJavkBnQszYzfXI4liqiZrgGxQBgO9dexXZ2dEQIEvIx64ZLe/ifEV
	 jsp9lJ+vdTF+w8mm15coeGkZcWstPycDvp1+2Ydg2dD3wbYxvRD1hPIt5NVuuip+fkI2g
	 7Oye9YsSdOwFrbyV4Ji4KsZyAnEJ2zLwGSHyAA22hlYpe4MSybMSf92BBgxzVpUYc52x7
	 FpOYgK/sdXv5zIHXbgdZTUrGDPh1erYIXcHuT5IA1fOF2aypSceCWUQTBomn279ax4Eu+
	 pUr/fqagaGSf14prrD8s3gZpCv+s7S0ikHL+0V4SriQpYigkccSoHFi75qnutffhWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlyfVBmr;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2994606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2994606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QlyfVBmr
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1062491b3a.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076545; x=1798681345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
        b=QlyfVBmrV79G5mAgS1cSqWCORpYAfnZ6E+N+fHadZyPT0DoeFkEE7+2dhHHF4/FMmG
         ue+MpmwuMlPhKF8BDwZs6bJ6idwgc6YnywnS1mfzcuTyljyQFmMeU2COubzb8aiUWQJA
         UQBcELvqcgIrRrBxMjntcDC6ndGL3Zu4uyupRezVWn4mo1DLl+grb48Qq2A3oVN+atyt
         J289LU7z4BLovs60JV+8I4nYFJVo/c5AmGXXX5nKdL0nsUoDbeqfppE89fAgYvkzspgi
         tJtm/QAhM8pdGjpcfkoLXg2qs4EVPlq3CNTOr8SZbbrJhLzhcyrrX7l+L6Sg98Z+NfO/
         NRvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076545; x=1798681345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOitxmZ31QfL4WhUbqfkDCkl3HKqoFf7rPo0XxQ2wog=;
        b=0qQoMwtrcUI7Tb4iNGPJe7ltyesbNN4cT1kdhNwzwyf9B7OpY9Pmxahv47QmqPU266
         QJATnOnj30mxn388AAQydGyqi0MUx5qmW6SbBVOHg3SF+AhCXUKzarob/pECD0Hc3oa4
         5hec1BPZcWYJXh1Ye/EjQ9v2gTTdMvuGg6tCWxlSAom01QiI7hc8cjUNrOlKza/gokiP
         0cvDJ0ev1i5fRAILbAW7GvYPBqT46LUwloaBRlMJ1C2jcRLsscXcTwyBEtXK2DJp9JAs
         OIGmvUvLbgxOyIjn5ypNy1EsGDi1vWQSqGaTDx9psmuSHnZXjZBNQS7Rrmnfb1FpwOiN
         5azw==
X-Forwarded-Encrypted: i=1; AL+hErEfG6n2sVhYAhgLxjF7nBms3rwaOE5BGqXbg87NMoN5nPuc/Oy3m9s5QDCAPUToQRSP5UM9Z1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkoRKODVRazTm+Eiju9Mw5pU3X/SSGlzq8PpjpcBUIlJio0jez
	sugKDCJiZKXLTr3lpA0RJULYYV6WQwi/YVUnki5vYBC2a0snMDuxCC7H
X-Gm-Gg: AZFdTZdq9g/mP24Sjxsp6Abfufrjm6un4oxUlKbSF6C4ukgemVfvF98UdAso8nZbJ1M
	7p2p/dcwlR8lD6aEYsc1UX9lTh9JGpijMVSI9UTXtO85GYdXf//WW6f6S3xEfbfqtUc1ZU0P0Cd
	EV7qkY8M3RmHQxphifF2nkwiu6Fl9x16RyV71k707/G80U8FCNZYbDcXALhVz6sBi1qac4fmNt3
	yAmKFP+6Y9/DRZQTtgMTHw4grSJiNs1isUHzFWw+ElAopkect+/qeLfVCLYmCbhwczVnyuk6GA5
	EfJvmwtLBvWu56T44btubI7747imL4mE3EF9ZRX0C9TejeYt4fGOvXKA+FXI5tEJzciKGUBk7oY
	m2RiaT70weS4THJaybgQAhSovrm1Gkdyz7K6E+42SqSS4JMOdFGakWr6M6edsngyq3cP9intL9A
	NfTSnxn59AuCNGAESNe+R+pOWEwhOTbKnWPh9M/LMz8kBnVJ/WbhZpkgQOMT5hvZ+Lf84x/PhO3
	IwonabtpfeMU0+6WxpWaXvil86hLv3qDpdxe1JL1/sL64tPUr/NK3nxZojjjAIj7SrijRd4VuX4
	A/juHnXWMWyUW/4XWR2Pwd4vUq5p9qsPiLd2EH5ReCqQ73nisYb8iS6PBORV2uzhN9vPcNaqRX6
	fbtNJb5vgXoE8mBXE7UOz1PHpsWJiXJuEGHD2LHv0SpM4qa///4ySpN1iDzghNVg6qYBFSIxRZ/
	FV
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id d2e1a72fcca58-8f274e08084mr5670470b3a.38.1798076545020;
        Wed, 23 Dec 2026 17:42:25 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm11982284b3a.25.2026.12.23.17.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:42:24 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v12 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Thu, 24 Dec 2026 10:40:48 +0900
Message-ID: <20261224014048.500-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224014048.500-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224014048.500-1-sid753855@gmail.com>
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
 fs/smb/server/smb2pdu.c |  7 +++--
 fs/smb/server/smbacl.c  | 64 +++++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 61 insertions(+), 13 deletions(-)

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
index 25a7e3c5e66..ac6bca9f859 100644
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
@@ -1486,7 +1519,20 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
+		if (!type_check) {
+			rc = -EOPNOTSUPP;
+			goto out;
+		}
+		fattr.cf_posix_mode = false;
+	}
+
+	/*
+	 * On CREATE, if stripping removed every ACE and the DACL is now
+	 * absent, return -ENOENT before touching ACLs or the mode so
+	 * smb2_open() takes the normal inheritance path.
+	 */
+	if (type_check && sd->dacl == KSMBD_ACL_ABSENT) {
+		rc = -ENOENT;
 		goto out;
 	}
 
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

