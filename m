Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910476;
	b=Y14b5z7R3y59HUWM+SC+GYtIYg6+K9JqGmaaVtlgzrBrNv5ENmbxWbe+cY9PDTZe3b3L
	 s9K9STfNNFuH5qnc5I8o3T3gAHIiuXf2bosU1F29MhF1X77lbleog1suM49FbWDLKpELY
	 bEuCps6qsyM3HKR0Vazv19GSpnj8IE0hPEn+299Z7qUv+zpHDqkggQGe+yDR3HZLI34AO
	 KEeuF93WIqRaVD0yFZn8rtoHX0Bm4GcoiUVVD3/tGyOfFVGACHvWeGSSNoYBV7tp8FV69
	 N/0LRd36NwFoLkNH33xyQD76HM7eqbCYyXvXTijtSno6fiCDxk/vCmZ3ol9ADaFmtHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
	b=eeHj6rBiOrm+IUc9zcDfmhOEqhk4Q/4P4JmWCK4AdxnfxQxH/E41dtwSPAalKB8SRReO
	 sK7x83L0rrpjF5qOqNPu3tRG4trrpFY46gUsymchG7ZS03V3ztQEK6kswD0jxzS9vS6M3
	 1pkV/3IadKPSOiZRshf52+cHdNzsHxw/PrmND038bQwpf08RlDlrKFjhzN6HO+QKsvizI
	 5SSxwCp6xKx/JaUxNZVIX2PVIJ9+L44kWBguzMpgN2Aq+yvzg9RMz9v+fS4wAyS8vSrCT
	 2l/2CYx5GCokAW4K/joCnzYkzUY1I2ELDHAYvy46XRxqrtKkeT8yUC0cSfS2yABFkIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBQQ6FO4;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B60606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B60606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBQQ6FO4
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce4444892a7so133988a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910475; x=1798515275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
        b=SBQQ6FO4vb9pd/PVYlkFQol21qJbWu4g4k24G+idmzXlBEFPvYbA2aCRt45K1yDFrN
         93329jkVhtcAwY5TiWifYLxxPUkheEz1ghuJidZLDGOgA4AWaa6w2a++0gkuCIuon834
         pN76cTs+HOD1p91HRt5VMuFJtMk6oz+nOqaWw4bO1o5nFB2FJMaImWGwQp0cBD4TbCyF
         OdX2Jau57VbsT41hnkwcTGOb0p/vZT+/69hSRO6RaGQF/Uj0mVVR7M+igqgnViR9xovf
         RPqcGV8Va8U4CjWU2NohHbGS7lUq5+av4mUM8773ay6YZJDRyVFmcGDl3fQ1C2lJ0bU/
         kQ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910475; x=1798515275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ih9tmqLA3yZLwNs+SXdip0K4mZ9jbbhfqBxETf0zeSw=;
        b=Q43R/h4WV64qKH27TxcgypfpID5JpJXQZi4BWH7Lmg8nSpfo9ZI30Op/X0SgNgSuVU
         1VZFEjY/MSC16R544MFrOCFyYAH58dn+n6YjKYY9OXyxOiJSqY/k3wY0V/bsYylPOgK7
         4s51ZII7TA/kbegPYXUy0JZS0a+DWM8pUqoFEzU1l9fFOIBZxqbxCHi85CL2MMGXsDx7
         pdN1YHvpy6zvHvE9zUFK3o6BIfdxS64HhfUg5b6ZJBqMyD7uUy2m5seHl6gjonuJtSS0
         nTDXPPZb3Xp94KHqV83ur9CPF1CY3u5iIo5RKRwAxTeTWzNLgwsAKtE0z1OWQUiwMWKA
         /pKw==
X-Forwarded-Encrypted: i=1; AL+hErH+ZrMBE57xz5QlUqHCZJmcLFqon5SZN0zk6ttPDYz+X0cMxk5V7MVrR+sw8pJdxbCWFXEVEgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFywG7Jjq2eqBknEmIYMyi680ib3GQiKtQsBkCQ/GkI78DfcGxd
	xzWreb1R3d0n81i9hP5+5g4ucISZ2jeVsX42nVGdfdj0Mk/ipOP2UCeJ
X-Gm-Gg: AZFdTZeo/YN1wmN3cqiQIup8bOduQg/RUsC7o0mElbJazIZv76So2abXsrag3DYqRvZ
	djh2DVsfJjy/4YVzwamwsFNpnYDmMOEE7fQJXbSZ3MkVUnVUgEbqmVTL23ulMhTk9ig4eADN6lv
	tbP3wdWz++Udfq0OPgpERgtqRXmNNGMIEJnfo4bSvU00WfExLGB5iGCQbOH56Zn3/dbZA9mIkZX
	XBig1CwhSRXmmdJvFZDrlN/mPEWq9lgoZPul8l07DTuFH9zLuguocJx/Xz227q8sDU/owniHz9T
	xCHfalPOPZDqfv13Z2Cnaz9KL3hsvZhMFc22sdI/8Wqf16AKN7Khzc05v3bV8gPdNPpUmfznyYk
	/3StUJLSlX9EPHJrhfjriBn4XaiQ+KoClOZCC9gf3RL13KIwvm2Qh8ROm69FiFiEZK4/J6dJnfM
	WHZKU5FNMl9l6X0oClphvFOmqoEhjq7u3INliMW2LH1Rr5mGbs7PR31TCfxVCH71oZVIkppDWFW
	dwz6o/JOQbWwXdpOLzwyj8tLO9fQdCDCfVH9MeMeIfJWELmB7mt3Rs6e5inAmDO5X95VCkJvW67
	Qak98QsXuH+L3GvwlFDNauBtibA+330nuv2hmxjpk13ijzTvaVy2d3X1IMzy54Y/+jMignf7Y8n
	SC+dZJDHlypDzVBvxpdI0OQolE9FM7tH7KJGojwyk2m77Q8jS8X807tA=
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr725099a91.27.1797910474570;
        Mon, 21 Dec 2026 19:34:34 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm14207501a91.16.2026.12.21.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:34:34 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v7 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 12:34:19 +0900
Message-ID: <20261222033419.502-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222033419.502-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222033419.502-1-sid753855@gmail.com>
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

When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs,
applies the full 07777 mask (including S_ISUID/S_ISGID/S_ISVTX),
returns early via the cf_posix_mode check, and leaves the ACE in sd
for ksmbd_sd_encode() to persist in security.NTACL.  On a non-POSIX
create this has four effects:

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

In parse_dacl(), detect NFS mode ACEs by SID prefix
(num_subauth >= 3 && compare_sids() match) regardless of ACE type, so
that ACCESS_DENIED or multi-subauthority variants that cifs.ko
modefromsid would honour are also caught.  When posix_open is false,
skip mode application but still set cf_posix_mode as a signal for
set_info_sec(); the early-return check is changed from cf_posix_mode
to nfs_mode_found so that non-POSIX creates continue processing
Windows ACEs and building POSIX ACLs.  After the DACL walk, an O(N)
compaction pass strips NFS mode ACEs from sd->aces[] so they are not
persisted in security.NTACL.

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
 fs/smb/server/smbacl.c  | 49 +++++++++++++++++++++++++++++++----------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 43 insertions(+), 16 deletions(-)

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
index 25a7e3c5e66..601982aa665 100644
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
@@ -428,13 +429,14 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
-		if (ace->type == ACCESS_ALLOWED &&
-		    ace->sid->num_subauth == 3 &&
+		if (ace->sid->num_subauth >= 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
+			if (posix_open && ace->type == ACCESS_ALLOWED) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			}
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -499,7 +501,25 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				((acl_mode & 0700) >> 6) | 0004;
 		}
 	}
-	if (fattr->cf_posix_mode) {
+	/* Strip NFS mode ACEs from sd so ksmbd_sd_encode() does not
+	 * persist them in security.NTACL.  Use a write index to keep
+	 * this O(N) even with many NFS mode ACEs.
+	 */
+	if (!posix_open && fattr->cf_posix_mode) {
+		unsigned int j = 0;
+
+		for (i = 0; i < sd->num_aces; i++) {
+			if (sd->aces[i].sid->num_subauth >= 3 &&
+			    !compare_sids(sd->aces[i].sid,
+					  &sid_unix_NFS_mode))
+				continue;
+			if (j != i)
+				sd->aces[j] = sd->aces[i];
+			j++;
+		}
+		sd->num_aces = j;
+	}
+	if (nfs_mode_found) {
 		ret = 0;
 		goto out;
 	}
@@ -772,7 +792,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +851,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1500,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1508,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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

