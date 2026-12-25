Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217663;
	b=CBRvVPYOFAXN+OrxVAMZqA0uuYMo8uPH9iMO6iycCWPZqGIQxdMcWaDD25rMLwc1mHNz
	 IfMss3l4chYQEOy5CbXpg3g2UaG4wAKntmzgXwyT4bGNqJojqaiRrTpzAYGy8fkTf3duz
	 8yEp5kYlkyFpSV2WOj9hWTL1Rd0vhCwDpkaYC9yCSuD/ShTzD0u4aTxrjG8vKa2d7VhHk
	 1oJDzRM1oWI3JmEqq9WnChF4BOzd5XHFV67rAr6AB5G+N+POxwmMejscQp70whGF2eF2t
	 cEWAOjwxJVg2F7rsQj33bVsfCJ7ghtgLLFVgKH5ysUT/4wCj6/3q8vDJamfclJC/rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UwQ4CP9FwJB2Va3u99XDbyHm3BbyARTDjV9NScKo3ZQ=;
	b=ei72d+5LuZg6vp9qfunzYdz8HLeG+cCLuagqHQNWDXkaif5Dvc99UxVOHef+p9Stwu4I
	 XsPb6V5HACvrDKcBqwTJNakJYuUxsOfnBEtCvXHG+lvja/7yCh5SMojerCO0hwMQhHh4j
	 CUfDbPAmQJRw7h364xCIMSCEwpl0olSv3lXZmEj0DxdRVqOrsHFFpOGzpx1jw0KC9Ut4h
	 nevZrf7pOHFDhk02tKYmWuzgTYKF1agOFR2oGQYjzFLrFb8xrAtVd9W/WeRUsoCPx2V8B
	 ZEym1LQ387Wj1a0ZXYtVw+7NYzk7VH6Nw5WMtIGWQKdvLzFZ6DId5b+ILaBT27W4zlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8f3U5tv;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4226F606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4226F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d8f3U5tv
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so27207385e9.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217661; x=1798822461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UwQ4CP9FwJB2Va3u99XDbyHm3BbyARTDjV9NScKo3ZQ=;
        b=d8f3U5tvkh2mwDvkhfXPt8DSZGHh1xrDlL2jlpX85fM2ttvmcqmysJMiLBMFs2XJXk
         DVs+a3uEF/WevOpoVS7w4a0xV3wVDKelqLAR/s0/pQgedIzDgaRQV1VLohU2irV/cjra
         QmOoGihLk/c9cSxkUBceYtPsbMbavTaivUKAz9shGK7EZqwiBSZlH6XUlbV6PMZZIomr
         XWO8LfA1eMZg/GaSEQ6heV4hq15tjmTngsI+UgftqKh71RiUdb5teFHnwdMxKh/av4yz
         h6spFN3+puvTRVsGQcWtaOleUuPOvFMaJfHWHwLxfUbwGsuwIww+A2600BIrHPqIkAyQ
         xXkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217661; x=1798822461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwQ4CP9FwJB2Va3u99XDbyHm3BbyARTDjV9NScKo3ZQ=;
        b=kurV1v0aKilBJZnrYMDX6V2XTfB0wv7EeqrEzKVdpGLBp71alSOVUMvKZ/QxshMrZN
         0EQsd7avAL6hH8ExXCbj8x2RqVgE7095L3srafTg+2XhXBbDdCiW4rMHD5CE7wyd5DDR
         0QUpjDzKbsx2a66zBFj5l4UUEXDcA4oSyy8GjXYso2g208RSKXz6v+vypVghoTfACqpK
         jBh+70Fh62Xv2zT4SBhJXaPsyVqwBVJRAzaU6GBC7cPU+rsxS78uJd4sscalIlgEnZR3
         sSgKyUdN/9TagnYOZ1wZouwxRPHmhpvvk6HDKVeXIpu1Mvqqg8SqjnqJKjtD+doZwurw
         +lPQ==
X-Forwarded-Encrypted: i=1; AL+hErFNvlzuVwo0iIMHc+PthkKmVDS8hC7nVwLVybSiuDdWk+5V4rv26ONjogLg1856SX/rs2tQZek=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9SQ5Pc3RJ0y5dKuo4kVXzAvCu7Mdx5WfPjNB0eXnq1rESg+ec
	ND+SZbolT3ZONWgCJN44K7UVK/0MaMRIeLxx8XA+wWTBLFHHYalsvWphmAWhH5RT
X-Gm-Gg: AZFdTZdFGlTmkG0VHLhRs6og8GxHessbjFHVeVMfj58TunOXHmCESeuGnnZTfsHkZYa
	XTiN5pCmhW8MDuOlY8Gme/SWyTfjAdwc5lhvCwMa5NbqMCXFPvtZkYZmc7cYd3svK6co1ydx8kD
	ZiHoM1R9iXHXRGM47ZQkMMj5QY8+30DbVlI4UaVtk22Ey2A1JqHc0v7b+YUebh8qy56uXhNR0Wj
	jgwQ3fMaItA+dKoXY+3v/zc0aqZ9b0KDtgk/sx1Tq8tUf0VgDgqbueTmucrRftJ+xs8af1EzYAF
	qIOm0eQgGCXLsFrN3HqFsX4sTVbKPJvWUx7W+1Z5A2HAXp4dno7Bh3NIYtL+0ncnq1ywibPQFQt
	P+n8arAVFsuUnWsIaEZv2R/akt0jQk16iulQE1t9lfKBwaKvR0sb+rzW/Xd4jFQjJdGUBraPYGS
	coVi00kB3maQ5/73Nbn1LrbkQuM1/CUWd4fWoo3EiGpXvo7du2/N5ecrmoRIDUahyktmRU4L1vN
	hLhCnlyzrMAYOfpdlc6PrMKYPM+o98SbIC8d4Q+OMH8M3obz/Hos2xa3DbZ6Tuyz2Vs9KitjYB8
	yqkU12cXtzEEZot3isHtg/VwrrZhe28YfdLV1fvQYYF6FkprgfxlIw5ULTFsBd7vfVBQU4GN3+a
	T9S7ZPhIVPfQpmqlKCK3thbXlzM3oHOA7f8I3UCmJSTk1BAU=
X-Received: by 2002:a05:600c:3e85:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bdcf8cc201mr209303375e9.17.1798217661532;
        Fri, 25 Dec 2026 08:54:21 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm506398535e9.11.2026.12.25.08.54.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 08:54:21 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ksmbd: do not turn the ACL mask into group permissions
Date: Fri, 25 Dec 2026 18:54:16 +0200
Message-ID: <20261225165417.70173-1-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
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

If a file has a POSIX ACL, the group bits of i_mode are the ACL mask, not
the permissions of the owning group. set_info_sec() removes the old ACL
and then sets the old i_mode again. If no new ACL is in place by then,
the mask becomes the permissions of the owning group.

This happens when a client sets a DACL with an ACE for the group and
sends no group SID with it. The new ACL then has an ACL_GROUP entry
without a valid gid, so set_posix_acl() refuses it. On a file with
"group::---" and "mask::rwx", even "allow group: Read" then lets the
group read and write the file.

Use the group of the file if there is no group SID. If no new ACL was
set, use the permissions that the owning group had.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v2:
- New patch, for a problem found while checking the Sashiko review of v1.

 fs/smb/server/smbacl.c | 48 +++++++++++++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.h |  1 +
 2 files changed, 48 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 75ad9a6148f..aeb8168829f 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1490,6 +1490,41 @@ static unsigned int smb_parent_derived_rights(struct ksmbd_conn *conn,
 	return rights & want;
 }
 
+/*
+ * The permission bits of the owning group. With a POSIX ACL, the group bits of
+ * i_mode are the mask, which can have more bits than the group's own entry.
+ */
+static umode_t owning_group_mode(struct inode *inode)
+{
+	umode_t mode = inode->i_mode & 0070;
+	struct posix_acl_entry *pa, *pe;
+	struct posix_acl *acl;
+
+	acl = get_inode_acl(inode, ACL_TYPE_ACCESS);
+	if (!acl)
+		return mode;
+	if (IS_ERR(acl))
+		return 0;
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP_OBJ)
+			mode &= pa->e_perm << 3;
+	}
+	posix_acl_release(acl);
+	return mode;
+}
+
+/* Name the file's group in the ACL_GROUP entry that has no gid yet */
+static void set_acl_group(struct posix_acl *acl, kgid_t gid)
+{
+	struct posix_acl_entry *pa, *pe;
+
+	FOREACH_ACL_ENTRY(pa, acl, pe) {
+		if (pa->e_tag == ACL_GROUP && !gid_valid(pa->e_gid))
+			pa->e_gid = gid;
+	}
+}
+
 int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		 const struct path *path, struct smb_ntsd *pntsd, int ntsd_len,
 		 bool type_check, bool posix_open,
@@ -1499,7 +1534,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	struct ksmbd_sd *sd = NULL;
 	size_t store_len;
 	u8 *store = NULL;
-	bool store_sd;
+	bool store_sd, acl_set = false;
 	struct smb_fattr fattr = {{0}};
 	struct inode *inode = d_inode(path->dentry);
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
@@ -1508,6 +1543,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 	fattr.cf_uid = INVALID_UID;
 	fattr.cf_gid = INVALID_GID;
 	fattr.cf_mode = inode->i_mode;
+	fattr.cf_group_mode = owning_group_mode(inode);
 
 	rc = parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd,
 			    type_check && !posix_open);
@@ -1598,8 +1634,13 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 
 	/* Update posix acls */
 	if (IS_ENABLED(CONFIG_FS_POSIX_ACL) && fattr.cf_dacls) {
+		/* An SD without a group SID does not change the group */
+		set_acl_group(fattr.cf_acls, inode->i_gid);
+		set_acl_group(fattr.cf_dacls, inode->i_gid);
+
 		rc = set_posix_acl(idmap, path->dentry,
 				   ACL_TYPE_ACCESS, fattr.cf_acls);
+		acl_set = !rc;
 		if (rc < 0)
 			ksmbd_debug(SMB,
 				    "Set posix acl(ACL_TYPE_ACCESS) failed, rc : %d\n",
@@ -1614,6 +1655,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		}
 	}
 
+	/* The old ACL is gone. Without a new one, its mask must not stay. */
+	if (!acl_set && !fattr.cf_posix_mode)
+		newattrs.ia_mode = (newattrs.ia_mode & ~0070) |
+				   fattr.cf_group_mode;
+
 	inode_lock(inode);
 	rc = notify_change(idmap, path->dentry, &newattrs, NULL);
 	inode_unlock(inode);
diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
index 5bf93216110..b9f90f0de2d 100644
--- a/fs/smb/server/smbacl.h
+++ b/fs/smb/server/smbacl.h
@@ -44,6 +44,7 @@ struct smb_fattr {
 	kuid_t	cf_uid;
 	kgid_t	cf_gid;
 	umode_t	cf_mode;
+	umode_t	cf_group_mode;	/* group bits without the POSIX ACL mask */
 	bool	cf_posix_mode;
 	__le32 daccess;
 	struct posix_acl *cf_acls;

base-commit: d22e11cbcd39ef6febc060dd043a0c98518c5b65
-- 
2.43.0

