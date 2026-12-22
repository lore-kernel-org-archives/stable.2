Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908209;
	b=mlxKDJHFqWnfaQAyO4U3Q2iwQIhFvz/SdcvMMTOpw08hUWyDZsIjOSgIYALcrWb5UdrI
	 EEx70cqnuv1F+oIYH2rJoHNdoXr4OtufO3SrOi4g5AMzMczX6TaNS83hKdfzl1PfLIz//
	 OugMk3hjnrR8X80eCOX904URAyBaeiBuODx9USQ/Pd8ElsOv5Y1D+ntZJgXzBomc8aYTC
	 Xtn/JvRbNNCmHN83oeoQzx2IMs4z/k1aSw4T5vrNy0LXDl+yHqPMVQB6AII5QfrLqN7/b
	 OSJ4L+bNGy+EJuoQf/IO1lA2ipO130axiU2kbWiLNzk+uDAiQGolsSau+JJlpz9JkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HoJzVVLKT06tdVc63edHMjEr7ZoBoh53by2ioeiljpQ=;
	b=xHQAqcYnf72tVnCrSg7dXkCxIn7dPCcI6vxlMoBOYCOyHQ14LhyeRU87oNEWTixA3sF5
	 HbwgSMjJl9q5AhBIrseLx8LtU8tPwGAILr75ijJPgYH2aWjQvkxyfkYa/iIpZ9vR56OQq
	 1/lt7Nj5YGpijFcYnhCq8NOgeWONIMAq5TiNWiYJBL4rU8BSX3ysbI3MhBReCrk5o3wk6
	 CIC08EyS9VzD+slDrZL6Z1XNSIi1YEQ4J4T35Kt5H8J9JnRJzK1N/TAINOdzQqRyyHRZo
	 5TSZBsJfBy1T63zfDeCBGW0AkZZUklxENaLO24Dv1vgj5iteTEzNdynZfIxpuPMMLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8SjVtpc;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6F5606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6F5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8SjVtpc
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so167148b3a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797908209; x=1798513009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HoJzVVLKT06tdVc63edHMjEr7ZoBoh53by2ioeiljpQ=;
        b=j8SjVtpcOJH4bWla28GpAj3cBIcjGBpAK52d2Dbf5cDzHsdMCB56M4PIpXmkgz8nxF
         ohqtNhjNJmDOHtk7PV09n9KLysXQ3odMOdLRdNWQyA4TbzLfmNnEsABG2Tryxev+i6wu
         0ODL1fGDlUP/FROCmcFj/hCFbXlpq/tlmp+uip8I94H7YOXmdaVxMYt8mP1CLemVfC9W
         DuDxir5odWcHvWKKiOkRlaGxP6eL1eFf7H4zi5mkoXpqZZceP/iOORHLJpAt8IwYLFJg
         gMf9muT0YLaRo4L2G1CXnCjbIcethI1EiZ5+CWNO+CXyVl8cmiXtrxKDsync+RAH4nTj
         MdpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908209; x=1798513009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HoJzVVLKT06tdVc63edHMjEr7ZoBoh53by2ioeiljpQ=;
        b=jjGm2ygZ9brdfqSXBUVPbd7NkLnIFlw6mvawi0vOnsRdT0OLIfwvnOr4gYJ08sDUDu
         8xoiBMauvrqBvAyj0auBIek7GdT5gngUd3HLuZMVCG8+Rd4WzGgPjbzHqmi/uvv6HM5H
         djyWM7CQbPdvG0npPG6KRAZZB0ECDLemyfoQd9ArbQKV7tWA3f3rkk1sVGcbsfABxLbZ
         o10h8kZIblLWy56IPgGvKyDoNrnJKqHVnEsJiZP6Rpyf4I7m9bGaz2Zamajp/aHik+gn
         ciG224xUATCKWZDHmfxRoncERuLQraZJlyPZIdDBwIpcWQq35i3d/wUboshpCjK4xtS8
         p6Iw==
X-Forwarded-Encrypted: i=1; AL+hErGScANifXGowlw041ZDYMwnPmjt8n6WELjfSD/OEhD7ezLqDoD2FZTUV+TWkO+YakSmf495vxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC04n34bTbFoP2HV6M+rANjhOEvsyVtodEEqv/MrGedTxHHxU+
	NIootEC98Q/Xl3fMxej0y2MfA2vgxxr6zt7TQS6qk2pK2GH9mj5AMCPU
X-Gm-Gg: AZFdTZevKEJ+FXSV7r2U1DYrY6q61uKNym7YKvIaR7JWqH974N4JOmUxd+z+0/ig+vQ
	XsbFWhVF4946G9jZj4uhmNXRwoXQ1rcSrgfAbL/qnDNQ/I++4dLSsqgdm4VupBANnidc0M35S91
	552D3MoUugWNb639ZMdzLBKYO6FmNU3z/YQKCwgD5+wmzRW9bl0u5ceMRRS4SA30iXnQONbC/19
	s74qXT58Fd3RkwElprKT5Xy4l7I6DAYJPsUODGcMYxjvvJIpA0gPX7/lU78nOQrQmmgudu4rfmx
	b3jG3p1y15JcCBnc3denaXHdZo9hlYlO3+Hd5TnZpnhenupKjbw3X7HGylgCU7Bh5QGqagZ9xZp
	6hpMwN2ogT1J3gP418CdAgpKhcnv8vTc5ReJGvzmX2d0rfOLyPtLTzedcgh4Yb5vWkWIgA2oN51
	d6CpxlLYvLvkD/60oVzXF94ITuhf1hf4L8pP0CBpMIq/jrqT+iAbSTuJ8Q2Wen6As0NFGGSdmIt
	O6yoCCfNA8K9qgYh/HYQNoU1VQ/Sj8Nx+ocyOOTBUgJzrSdGRIriasQzhPfZVdfLvs65Xx7X91U
	fGkz6t/qaZz7903f0wBr/aooB96EIJZz95TV+gNEM3fdsgIcfYYlsPHlCEob0sbR54Zt2Lgywxx
	E/kd5Rko82VCoAPcRi8yDRdzhGyUMT470kiKt60iisY1E9rZ1zYpfJZs=
X-Received: by 2002:a17:90a:e7c7:b0:39e:4c81:6c5f with SMTP id 98e67ed59e1d1-3bbbb6bd047mr646279a91.26.1797908208558;
        Mon, 21 Dec 2026 18:56:48 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm11852317a91.9.2026.12.21.18.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:56:48 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 1/1] ksmbd: ignore NFS mode ACEs on non-POSIX opens to block SUID injection
Date: Tue, 22 Dec 2026 11:56:36 +0900
Message-ID: <20261222025636.500-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222025636.500-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222025636.500-1-sid753855@gmail.com>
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
and applies the full 07777 mask (including S_ISUID/S_ISGID/S_ISVTX).
It also returns early, skipping all subsequent Windows ACEs and leaving
cf_acls/cf_dacls empty.  On a non-POSIX create this has three effects:

  1. SUID/SGID/sticky bits reach the inode via notify_change().
  2. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
     without replacements, since the Windows ACEs were never parsed.
  3. The NFS mode ACE is stored verbatim in security.NTACL via
     ksmbd_sd_encode(), so a cifs client mounted with modefromsid can
     read back the special bits and re-apply them later.

Thread the actual posix_ctxt from smb2_open() through
smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
parse_dacl().  When posix_open is false, parse_dacl() now skips the
NFS mode ACE entirely: cf_posix_mode stays false, Windows ACEs are
processed normally, POSIX ACLs are populated, and the NFS mode ACE
in the stored SD becomes inert because the inode mode was never set
from it.

Tested on kernel.org ksmbd-for-next
(commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")).

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smb2pdu.c |  7 ++++---
 fs/smb/server/smbacl.c  | 21 +++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 19 insertions(+), 12 deletions(-)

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
index 25a7e3c5e66..e99a42235e2 100644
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
-			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
+			if (posix_open) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				fattr->cf_posix_mode = true;
+				nfs_mode_found = true;
+			}
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -772,7 +775,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +834,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1483,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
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

