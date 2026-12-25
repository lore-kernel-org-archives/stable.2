Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217668;
	b=Kw4NzDMR6Wh+bvxWUu/aS/gfGPukXybMhZhqJC1jLvHojk8KBNwvPmsDRBtDYt3VCZsW
	 kvT4BWz/8shDr9eTKTw+2H60zLqjdCpbhOpx+zwSd7C/JxIinjQvOvo482Y8+EkdTDMc/
	 LGGgTo9NTKFhRQnfoCswv19Wc7KVDYoYkreSv6rIo6PcvE3cijzgJW7pHeNn2d5d3epVx
	 NbHi/6M9vkriJYILY0wsa8f9dVC0sqGkKZqPQWJ4BNrVXivt4MKLy4UyGankcQ/+VJ1Ab
	 wTc0XADwNX7uLZLVaa1+H90ZJiveKT+XNhnSgoFDvJS807kIZ8kcFUWxDt+ELBKyOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AYHZMRi7nW6hJiNPqDu+czxvoA8rbGI6h/q5c0qCL4s=;
	b=zwc8KhJvWGestrrKM/3IJ41MOcie+lViAoof5SvuZZhnNpSQHqg4vyJCvPrhhUDPlNef
	 wkkBQt5+XSKrMs5zvccfBign4ZZFobFHE8bIxM/bsEl8/MUd3y/a4nSSXIjfPiA9kmuWV
	 +WXrLwTLOgztpLOjGMHITJtYLRZn2XrDKo9w6rCCO6ZIb1Ab/ITfweIADsTV3uJ5aAmWa
	 1yoxsSyvOwPrMTJBMdD9gumQRg8odjqMQnR1LCXgumZOTX2jDJrj2IKes+rtcfgVcMyzD
	 Qfj03vWbtydGeQvqPgVBXBhSIu8uImPGqQwhX8rnWvPpUaR92a+AGVHVcDQ5WhmW+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FltviCgh;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B70606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FltviCgh
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so34132295e9.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798217666; x=1798822466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYHZMRi7nW6hJiNPqDu+czxvoA8rbGI6h/q5c0qCL4s=;
        b=FltviCghS/xpXa1YKNT+ywjpmeeogYUrscJ3VHI6x37HPKgIqyw31BTa0a+TgNcc8v
         wVK9j1/N3bBM6HouJBSislem0cUq49IuzgzCzpIy6x0zBgvDtBHKD3pQLvIOu9gKWPnW
         X7olFrY6mK4/u+FMO/yQzpdMQRLq4uXWu8dlDkMmq+oHYUyDp1booT4YkHgVTvHIVBRh
         P9tM5NSuSU4X6LyN8PquHrmV20VRB/J/iedr++EBQt0QeDQaHdDxyctZlqim0KnQ/d22
         NzYZ1mQUDTY/WanQ6/Mv1xsRNQUAUb3MNRMS1U1ZijEz/v5ji3sd5ire/J9YjykUo4of
         moXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217666; x=1798822466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AYHZMRi7nW6hJiNPqDu+czxvoA8rbGI6h/q5c0qCL4s=;
        b=v4pCSnYQ+BenA8IWjoC7JYGiTMGBgdH7FQrHnvQK6hUndY4UnOgIe7Ec15eLcZ/EMh
         TZPYWQbja9NR7KmxFT9sRQIKX5XPEwcP23ZaMQxoTwLQsMhnSOv+qdGIglwPFReBOLaH
         VoMLQXiSB38ihIZbo7E+NL96O50MJO5yk/RhULgzm/3Clk8etjvR3eilZXNTSTFHpyjV
         /FmTbzJdDAmdwgKZqzUneigXaHP2QjEXLYhDTwn/EJrBvMhBKhalvaSQjb/xHoza3dJY
         DnwMQdPr2Md3caZX919mMiTWbWHWqFo8mVGgRjEzdaTGqkMfo6JVVRK3SrrWAVclySAF
         /a7A==
X-Forwarded-Encrypted: i=1; AL+hErFkuz/xKsyaNviF9G9WxqOslPOzMcs5qXdGLHhertD8KDaUZoa0PaZu0erThyJG+q/XrDEqTj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBMHHgC7XqdCTyH0MYqC9EImPcXr9F/YiIpZ9fpYbAeyAvUFM/
	yOCQD4ZyrTT4JAQlwieGjBG7Ho3RfGR36UlBIzBzyXhkkHT58u6EKjn0
X-Gm-Gg: AZFdTZevHZMez+co7iiFODyePy9yyXE2HcCzp5NLaco51XXcAL+QfzBwLAi3/VbJdex
	3BNCTlwIV0acUhAIRExgDPTeX08Z1ZFaB9crz0mNbBoZbZ4YYmL9neUbX13zL3w7MR8heCek4fN
	QncFkVHKQYVwU6lwHb3G40g3jeexZZ1ro03zFV3jz/DDXarWLAKSVTozrkuqm6YsMba0h+ECtvx
	wQ53ibydPNOuvfTzXP9Sj30NK1EcYbQXACoykt0i3F7s8KOX1YzysVyiMHSbf6Wz57C1kwIpttV
	AKN8GUpKWx2eCov59GkmaYZgnz6mqCc2RXcszGsVshOjei9r1enjfTgH5pskmIhDUk1M+a1vewt
	5IocRip1jwVkituOlOkBihSKxqO05+lU6xsvLE1cvW5wIzMaz4WHz/U+hwB6GdRLDZ6lGTaKSZa
	I9ZViy8WFUyCyGCDdyUxk7QWs+dIWDvi/iqxlpgSOvqaK9GK/b9QWvEM2y5Ye3tIVVp+xEyrX/s
	4rxGsk84yy2nH+DVq8PFMgutZxZL6Lus/FSzqvfGiW10xecWlSNZKGIetxWhzi2qaSzedkUB/T9
	Z1pS8eDt/YKtkyH2n6KEddr38brEm/Sx+uhqLvVc9wnYQrliPJj+jEGZ1zcXDFbNJ2okFtPQn0z
	n8IBTiJ9L6NMLaW0cdXAz0CmA6LqItBc5yiQJKixc5MO4uZc=
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdcf8c0371mr172582325e9.12.1798217666141;
        Fri, 25 Dec 2026 08:54:26 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm506398535e9.11.2026.12.25.08.54.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 08:54:25 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ksmbd: do not grant access for a deny ACE
Date: Fri, 25 Dec 2026 18:54:17 +0200
Message-ID: <20261225165417.70173-2-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225165417.70173-1-mike.michalo@gmail.com>
References: <20261225165417.70173-1-mike.michalo@gmail.com>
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

When a DACL is set, parse_dacl() maps its ACEs to mode bits and to POSIX
ACL entries. For a deny ACE, it takes the bits that the ACE does not name
and stores them as granted.

So "deny Everyone: Delete", which names no mode bit, gives others rwx. A
0600 file becomes 0607. On a share without "vfs objects = acl_xattr",
where only the mode and the POSIX ACL are checked, any user of the share
who is not in the file's group can then read and write it. Likewise,
denying Everyone the right to write lets others read, and a deny ACE for
a named user becomes an entry that always includes read. A callback deny
ACE, which smb_check_perm_dacl() treats as a denial, is mapped like an
allow ACE.

Never grant a bit because of a deny ACE. Take the bits it names away from
a later allow ACE for the same SID. Without an allow ACE, the owner, the
group and others keep their current bits except for the denied ones, and
a named user gets the bits of others except for the denied ones.

If the file has a POSIX ACL, the group bits of i_mode are the ACL mask, so
take the current bits of the group from its own entry.

A deny ACE for Everyone still does not limit the owner, the group or a
named user with an allow ACE.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v2:
- Use the group's own ACL entry, not the ACL mask, as its current bits.
- Default ACL: a user with only deny ACEs gets no more than others.
- A deny ACE for another user never adds read for the owner.
- Look up named users once per ACE instead of twice.
- Rebase on the current ksmbd-for-next.
The first four are from the Sashiko review of v1.

 fs/smb/server/smbacl.c | 147 +++++++++++++++++++++++++++++------------
 1 file changed, 103 insertions(+), 44 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index aeb8168829f..642a98a8677 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -140,7 +140,7 @@ static void smb_copy_sid(struct smb_sid *dst, const struct smb_sid *src)
  * bits to set can be: S_IRWXU, S_IRWXG or S_IRWXO ie 00700 or 00070 or 00007
  */
 static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
-				    int type)
+				    bool deny)
 {
 	__u32 flags = le32_to_cpu(ace_flags);
 	umode_t mode = 0;
@@ -155,15 +155,12 @@ static umode_t access_flags_to_mode(struct smb_fattr *fattr, __le32 ace_flags,
 		mode = 0444;
 	if ((flags & GENERIC_WRITE) || (flags & FILE_WRITE_RIGHTS)) {
 		mode |= 0222;
-		if (S_ISDIR(fattr->cf_mode))
+		if (S_ISDIR(fattr->cf_mode) && !deny)
 			mode |= 0111;
 	}
 	if ((flags & GENERIC_EXECUTE) || (flags & FILE_EXEC_RIGHTS))
 		mode |= 0111;
 
-	if (type == ACCESS_DENIED_ACE_TYPE || type == ACCESS_DENIED_OBJECT_ACE_TYPE)
-		mode = ~mode;
-
 	ksmbd_debug(SMB, "access flags 0x%x mode now %04o\n", flags, mode);
 
 	return mode;
@@ -382,6 +379,70 @@ static bool smb_sid_equal(const struct smb_sid *a, const struct smb_sid *b)
 	return a->num_subauth == b->num_subauth && !compare_sids(a, b);
 }
 
+/*
+ * Apply an ACE to the permission bits of one class (0700, 0070 or 0007).
+ * The first allow ACE of a class sets its bits, except for those that an
+ * earlier deny ACE names. Without an allow ACE, the class keeps its current
+ * bits, except for the denied ones.
+ */
+static void set_class_mode(umode_t cur_mode, umode_t class, umode_t ace_mode,
+			   bool deny, umode_t *mode, umode_t *allowed,
+			   umode_t *denied)
+{
+	if (*allowed & class)
+		return;
+
+	if (deny) {
+		*denied |= ace_mode & class;
+		ace_mode = cur_mode;
+	} else {
+		*allowed |= class;
+	}
+	*mode = (*mode & ~class) | (ace_mode & class & ~*denied);
+}
+
+/*
+ * The same for a named user. perms.deny stays set until an allow ACE for the
+ * user is found. If there is none, set_denied_users() sets the bits.
+ */
+static void set_user_perms(struct posix_acl_state *state, kuid_t uid,
+			   u32 perms, bool deny)
+{
+	struct posix_user_ace_state *user = state->users->aces;
+	int i;
+
+	for (i = 0; i < state->users->n; i++, user++) {
+		if (uid_eq(user->uid, uid))
+			break;
+	}
+
+	if (i == state->users->n) {
+		user->uid = uid;
+		state->users->n++;
+	} else if (!user->perms.deny) {
+		return;
+	}
+
+	if (deny) {
+		user->perms.deny |= perms;
+	} else {
+		user->perms.allow = (perms | 0004) & ~user->perms.deny;
+		user->perms.deny = 0;
+	}
+}
+
+/* A user with deny ACEs only has the bits of others, except the denied ones */
+static void set_denied_users(struct posix_acl_state *state, u32 other)
+{
+	struct posix_user_ace_state *user = state->users->aces;
+	int i;
+
+	for (i = 0; i < state->users->n; i++, user++) {
+		if (user->perms.deny)
+			user->perms.allow = other & ~user->perms.deny;
+	}
+}
+
 static int parse_dacl(const struct mnt_idmap *idmap,
 		      struct ksmbd_sd *sd,
 		      const struct smb_sid *pownersid,
@@ -393,9 +454,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 	struct ksmbd_ace *ace;
 	struct posix_acl_entry *cf_pace, *cf_pdace;
 	struct posix_acl_state acl_state, default_acl_state;
-	umode_t mode = 0, acl_mode;
+	umode_t mode = 0, acl_mode, allowed = 0, denied = 0;
 	bool owner_found = false, group_found = false, others_found = false;
-	bool nfs_mode_found = false;
+	bool nfs_mode_found = false, deny;
+	umode_t cur_mode = (fattr->cf_mode & ~0070) | fattr->cf_group_mode;
 
 	num_aces = sd->num_aces;
 	if (num_aces <= 0)
@@ -429,6 +491,11 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		if (nfs_mode_found)
 			continue;
 
+		deny = ace->type == ACCESS_DENIED_ACE_TYPE ||
+		       ace->type == ACCESS_DENIED_CALLBACK_ACE_TYPE;
+		acl_mode = access_flags_to_mode(fattr, cpu_to_le32(ace->mask),
+						deny);
+
 		if (ace->type == ACCESS_ALLOWED &&
 		    ace->sid->num_subauth == 3 &&
 		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
@@ -439,37 +506,18 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 			}
 			fattr->cf_posix_mode = true;
 		} else if (pownersid && smb_sid_equal(ace->sid, pownersid)) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0700;
-
-			if (!owner_found) {
-				mode &= ~(0700);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0700, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			owner_found = true;
 		} else if ((pgrpsid && smb_sid_equal(ace->sid, pgrpsid)) ||
 			   ace->sid->sub_auth[ace->sid->num_subauth - 1] ==
 			    DOMAIN_USER_RID_LE) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0070;
-			if (!group_found) {
-				mode &= ~(0070);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0070, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			group_found = true;
 		} else if (smb_sid_equal(ace->sid, &sid_everyone)) {
-			acl_mode = access_flags_to_mode(fattr,
-							cpu_to_le32(ace->mask),
-							ace->type);
-			acl_mode &= 0007;
-			if (!others_found) {
-				mode &= ~(0007);
-				mode |= acl_mode;
-			}
+			set_class_mode(cur_mode, 0007, acl_mode, deny, &mode,
+				       &allowed, &denied);
 			others_found = true;
 		} else if (smb_sid_equal(ace->sid, &creator_owner)) {
 			continue;
@@ -480,8 +528,10 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		} else {
 			struct smb_fattr temp_fattr;
 
-			acl_mode = access_flags_to_mode(fattr, cpu_to_le32(ace->mask),
-							ace->type);
+			/* E.g. a right to delete, which no mode bit stands for */
+			if (deny && !acl_mode)
+				continue;
+
 			temp_fattr.cf_uid = INVALID_UID;
 			ret = sid_to_id(idmap, ace->sid, SIDOWNER, &temp_fattr);
 			if (ret || uid_eq(temp_fattr.cf_uid, INVALID_UID)) {
@@ -490,16 +540,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 				continue;
 			}
 
-			acl_state.owner.allow = ((acl_mode & 0700) >> 6) | 0004;
-			acl_state.users->aces[acl_state.users->n].uid =
-				temp_fattr.cf_uid;
-			acl_state.users->aces[acl_state.users->n++].perms.allow =
-				((acl_mode & 0700) >> 6) | 0004;
-			default_acl_state.owner.allow = ((acl_mode & 0700) >> 6) | 0004;
-			default_acl_state.users->aces[default_acl_state.users->n].uid =
-				temp_fattr.cf_uid;
-			default_acl_state.users->aces[default_acl_state.users->n++].perms.allow =
-				((acl_mode & 0700) >> 6) | 0004;
+			acl_mode &= 0007;
+			set_user_perms(&acl_state, temp_fattr.cf_uid, acl_mode,
+				       deny);
+			/* A deny ACE for another user is not about the owner */
+			if (!deny)
+				acl_state.owner.allow = acl_mode | 0004;
 		}
 	}
 	/*
@@ -538,6 +584,19 @@ static int parse_dacl(const struct mnt_idmap *idmap,
 		goto out;
 	}
 
+	/* The owner keeps the current bits if only deny ACEs name other users */
+	if (acl_state.users->n && !acl_state.owner.allow)
+		acl_state.owner.allow = (cur_mode & 0700) >> 6;
+
+	default_acl_state.owner = acl_state.owner;
+	memcpy(default_acl_state.users, acl_state.users,
+	       struct_size(acl_state.users, aces, acl_state.users->n));
+
+	/* Without an ACE for Everyone, the default ACL gives others nothing */
+	acl_mode = others_found ? mode : cur_mode;
+	set_denied_users(&acl_state, acl_mode & 0007);
+	set_denied_users(&default_acl_state, mode & 0007);
+
 	if (owner_found) {
 		/* The owner must be set to at least read-only. */
 		acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;
-- 
2.43.0

