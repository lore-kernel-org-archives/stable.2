Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909328;
	b=Lf92Nzj3vUSOj+OFLarZemyvsEATUgL0GE2a6eNbJ2V8owX6Pi99SA/n3FjxQRFVnyKi
	 nfBm3hRHljkxxMNgcttlwK2VitVrRtXXYYSlnofrwEeLKpBbp2cRh3rJY4Aj2w1K7s5ZO
	 UN3B6Kvmh1X3bHwf5FR05EXDrrd6O8FvHewzrCIUV+sopDiI9SEE2DENiboL2yYouA+43
	 8pmzX8Om4766KUPyO3LJQmDTtMxihrYqMwbi/3LWqwGDqW1a3KiYb0wsPuW8ZOqJR0Son
	 gl6E0If6bc97lww/9qu+P0R5BYBHTO4xij13Hm1VB8NQyz9m9xJHv47QKW2NtbfUNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RW6UKZJlI3wuhG+qYrocu+kE3mQNnsJZFV6JxFIt/dg=;
	b=Yb4s53v2hYX9y3E+PzJ63fjfEu7zSdq/4S4V9a3ZNBmgVK55kD8kFCrrnjYlAyYgDSNY
	 g40AwvKtll6BAbQPyK/o/myX8rmKNDDn+848M4Td9F5fiRR/zch0Bjwm2eEguMhbdJ0ie
	 0/YgE8EN0NivFqWZ0r8yTB7LMOqR+cz1Z4agEhFHmOH/wobAvehNr1F+SG8xKFAN+Aw9T
	 yZ2r4z/LP5oej6LuGDaThihWDFf//5rW84bOHltlj4Tt6fI2oRSU/Fj6cFQ+izacRANh0
	 gT0wCdQMvXpUvyM80GkiuhHIzlm3CnHH6ANth/xiOcfEidbyr+EUvvUzrK0HQqONP7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCRZpzg4;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E87C606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E87C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCRZpzg4
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7309e15a4so3235175ad.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 19:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797909326; x=1798514126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW6UKZJlI3wuhG+qYrocu+kE3mQNnsJZFV6JxFIt/dg=;
        b=gCRZpzg4aG124ORvi9AVlHXmyL7lXLj50iXf8EOeAo0x6nzjUPLJ0WoXbHr92iKnxd
         LlP4IuUg9MWyWTN6eRuwkZSIqSG2kaOXeqi/8AM7ybiNNH9X9tHoTLDGImdipO5xRqOb
         vaP5E0Y1iY/ko1WAnc4zlF8q5DmySztYGnMDmzRNewaLSMTD8xhMdr1GmzBz0q45WxWv
         DeQkw143GD+4Fl1t0+6rAcKUt4FkCEYngZ94cxHAEtGBD2Hz9iFi1gsVRfUDDht9X3xi
         Gyilbbl1VcOUVIRa1AUXxBS6C7UwqNRKWwirG9C2AiZp6C6e66ns/chGrWzKa9bLkUVu
         KpLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797909326; x=1798514126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RW6UKZJlI3wuhG+qYrocu+kE3mQNnsJZFV6JxFIt/dg=;
        b=FIjmqkOFTOay3g37HBmIDJzzUKaLYYsqHtkSDXopZxdtaxz09VGXezRok6DW1FrCV+
         Yf69yVhvrmdrjw/VAwYnt46/yuCQ72BzlKpte74RfUNvNb3cY+/mQjTY3IA/hctOhEaA
         AB0OUhD00WxvC8IrqINb234efEBcL1m8WeJeDTRwJTyzA2+j4loVWy+Z0yC5/aYHj1N6
         UkNefMZzWduPM7p1x/H862z7oAMowU0OGQBWhY6xQcljZCUdz9StUPYqzDL0LcOYseB+
         +BR6U9YhZUumLr61J60ycUByjdkcpWcuzQHmFkg32jLpRGw0CGcTVKDThY8ozK9WrfJQ
         zekg==
X-Forwarded-Encrypted: i=1; AL+hErHc2lXrTfQ/ESCg5QEQpj/hrXayYZ+CnOkHh/vyxrSMoCxoxRUuAq0HurPaXqy36K9cqV0bTVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uELIqjBmwDVnTEbylVNyP9Y5jMDSSL3JwOJkqjkAS5yz/lPCS3u
	1i1bXMFIqoyM9XtpQVfaVDSEc12i0x2YuKr41dGtnt1P89aY06BDeNHA
X-Gm-Gg: AZFdTZcj3SGwe3r+9+Rx4rh1c07uORyln41844TIq5kxxWOTvs0e/C7R66rla8urE1U
	jXbKVcagXTGNnT2tsHgsIttwDcYCgz/PBintEn+6pnqGG0tHIYiIlIq39krr9scQiqCB2w8AqOp
	bnMU8U7fDPzZ7p3qyzBZrIKIriCYQyXIBaOjwZVBLxVacY8BD0LiH1Fzpjyk9Ev2Vn51thp1Ep8
	F7OOKD3q7pTklpkAdkZHzDWEJgDQ+gWPBPV35Jzf07qVL7TP1yIqDk3PhRuyIPMgUjE0fB0cd/0
	upfCZv4CGa77e/YhL19AxG4Gj2WZI+kjee5IKDIfataBDKd+UdwS9j6FVERbnve6/H2+65xjHIe
	TQVwMlc7pmMs12dptrVO1lFKubKqUMSNW0uakdBqbUwaEAZNLc8pccQDoOXDcGV8n6c7r4ppmr/
	7+W4Zky8oGn3ymH+GAMjf8YhLQOrQ3nypLw17Yc5EVEl7fkJMYYSh0ditcMMCjtdxfGuKbpbwTH
	pDEYsZvGfsA4myKqtbs1RV9Bgcwrk0pGvurpKYVy+DsU8CXLA3btk8ABchrvezZwIUJ0CzilwCP
	cGVsXW1isbi29x36eeNQTBWh+rhZODqh8aQAS7rnAOmWbhL3o7Ux+eoalOh1aYkR/4/RZ3B0czr
	BshUQzKL4PfgCFC+o30sv5jdQUDhOtPJzpn6fJ3Sdcj/VSMcm0xTvXzE=
X-Received: by 2002:a17:903:3202:b0:2ed:3d74:b640 with SMTP id d9443c01a7336-2f7723a1673mr5926435ad.59.1797909326475;
        Mon, 21 Dec 2026 19:15:26 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59b4b341esm53508555ad.1.2026.12.21.19.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:15:25 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
Date: Tue, 22 Dec 2026 12:15:07 +0900
Message-ID: <20261222031507.514-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222031507.514-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222031507.514-1-sid753855@gmail.com>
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
applies the full 07777 mask, returns early, and leaves the ACE in sd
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
parse_dacl().  When posix_open is false, parse_dacl() now strips the
NFS mode ACE from sd->aces[] so it is not persisted in security.NTACL,
and continues processing the remaining Windows ACEs.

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
 fs/smb/server/smb2pdu.c |  7 ++++---
 fs/smb/server/smbacl.c  | 34 +++++++++++++++++++++++++---------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 31 insertions(+), 13 deletions(-)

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
index 25a7e3c5e66..a64771100f0 100644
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
@@ -431,10 +432,20 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
-			fattr->cf_mode =
-				le32_to_cpu(ace->sid->sub_auth[2]);
 			fattr->cf_posix_mode = true;
-			nfs_mode_found = true;
+			if (posix_open) {
+				fattr->cf_mode =
+					le32_to_cpu(ace->sid->sub_auth[2]);
+				nfs_mode_found = true;
+			} else {
+				memmove(&sd->aces[i], &sd->aces[i + 1],
+					(sd->num_aces - i - 1) *
+					sizeof(sd->aces[0]));
+				sd->num_aces--;
+				num_aces--;
+				i--;
+				continue;
+			}
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
 			acl_mode = access_flags_to_mode(fattr,
 							cpu_to_le32(ace->mask),
@@ -772,7 +783,8 @@ static void set_mode_dacl(const struct mnt_idmap *idmap,
 
 /* Convert CIFS ACL to POSIX form */
 int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
-		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd)
+		   int acl_len, struct smb_fattr *fattr, struct ksmbd_sd **psd,
+		   bool posix_open)
 {
 	int rc = 0;
 	const struct smb_sid *owner_sid_ptr = NULL, *group_sid_ptr = NULL;
@@ -830,7 +842,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd,
 	if (pntsd_type & DACL_PROTECTED)
 		sd->control |= DACL_PROTECTED;
 
-	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr);
+	rc = parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
+			posix_open);
 	if (rc)
 		return rc;
 
@@ -1478,7 +1491,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
 
-	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
+	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_open);
 	if (rc)
 		goto out;
 	if (fattr.cf_posix_mode && !dacl_requested) {
@@ -1486,8 +1499,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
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

