Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235533;
	b=pDdMjEYqWZ+d8WPINBejH/I6YoQkGRORnaHx3qLgRQBnqwkrdhRFAFkieA99i7VWXhPI
	 AxWayOplfhwiyV/L1D9SILMOaASWJgiYfjImZQ+EyOMHvcB8lFsVfBNaSfmmi4dEnBBil
	 ZyJnpRXZmY3ImsrQRCXewp/50WfkMYT9Ci2jKB2kD2LjkgT1tCuwnw+hKMlMDkGf9/96m
	 pOEg0MQnWCPfd3VDtPVVNCU6UUfgYUO0kbFCdikgpmZDXTCyJC1Zuowpy7J/LlTIFzQ7P
	 TPn3GLW5LDG+l7YyeW4dC7cN6+Am36TN4LEzYdasb2OS216OUW9UoayuvE4wJ1Lk0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cnSPNtBLnLKA7FFUIVKBiw37+gYSp83TwjEYJoorqDs=;
	b=INmeDaopnxrr1UClyQxrju0D+r+1bFuzvpHEHDtIxD3FuBuc6oWT+i4crPlSMu6cK5b3
	 upzZsTFVPMS1riVBTcJfb+onB7QSF3s/QT444NyWqRs7KjJBK99FNjtqWint2px6cYI2f
	 BR5qSwn3KNwgaKUkWoR/7sNcuAHbfxZ8mgnqsak0tKISIU00ciVKg/Y9nT+W4q3N+wVD0
	 x1aGCAvgHd7hfHT/UOT9Erj+BzD07lVxbPdsaAflpfQccj/Aa1RXL1x/UyY3krdRoBBvW
	 85/h23D5KjsnagBHY3xQ3IZU7y81tCA6mzPkIcPl8mR50SSpBC8udPt03MVT71rVF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp72kpn2;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AB4606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2AB4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp72kpn2
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso34823185e9.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235531; x=1798840331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cnSPNtBLnLKA7FFUIVKBiw37+gYSp83TwjEYJoorqDs=;
        b=wp72kpn28tHH4CWZtpG/PyLevxNPQixwCK1r/kU9s+pxjj4aaXIHLAHV6KeaX2Ctln
         n6qFcX73apbH6NfdCML41+nC0C/MthHE8Tcbyr91L2o88cz7uQ6mvwcsPjsdEQai//fH
         HVLxZxdoCS9vd/hJJRzO6GRHIBT8QU1CMy3VZZ3NvVm0gBgi0mXigC1Nhcq2OQYnu0Wc
         9+FGl3CpDT6iFPPTQH7QIFCohS2AlwpiMdhsSpvNsBGIYF8JvjBigy/Srt/GLCIiR+9B
         6hNcjVZh3FLFF0mrTCjysYVk1up1ApcWgBCQ/lfaS1Xy2jlJR8Rba6sYb/cNWTPU4rXv
         BiOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235531; x=1798840331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cnSPNtBLnLKA7FFUIVKBiw37+gYSp83TwjEYJoorqDs=;
        b=bBWqJoDrHcx/M0AG12rmvM8DjeZaTUCBK3aW3l0QiIbyO3hapjn2ubVi8VxadxPdhI
         wB1zRoH/9qeavHeIHrdih8uZnoIwJWM2IL4ymimbRUAmpSs1ud+9Iass67muDbxVENXZ
         KuwJVPkQx2vn8T5/vPmx4TXpWQuzsZ2bHHtLqkb0YZjLE+TJYgt1IjyxgbQdEhh7/58P
         x1QdTpif+XR/HXNO8nK3ZZ7t5gNpdpIwIol5Z7H1iHs5gHNw23Nraf0KeYxk58zkXPM+
         POv0m0RuRvoJLekNHBNuId8f/wbLyvfSOcfWF/vBDIjtENKlINIF+5fcY3sUVzrwZFth
         znuw==
X-Forwarded-Encrypted: i=1; AL+hErHjCiBRNVGkrTnc1qOPwXkHzOMN5CF3uUI8R8I3f61q+xC3cs8ei7ThmWezU7VpfsYpwg47fqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHONBAAnUFoSIVTuPWTfE7W1tC3u9GTMVlR7QilHFNv2Iep2qmh
	s5A9YD/4nEHCeG1ZzxEMtSUFolIJ/7Zrt6tNj8xjq74QKIvCw2lJFVVfvQuINYeN
X-Gm-Gg: AZFdTZds62CEADlN8gQQex0Ju/JWCwI16N04gc7x4g2pGEisXMLYAWS53h6mvf7dhqs
	XBBmtxnO6yBGIT92VRZGX+uWUCaqBcIKjUj642EN1njJ6vOov9BzssrCpiHeGBpBvH4JyDtLvWG
	qGjm1jn+x1Tc85mg3l/SCW7k3gIMmmxgjSyPPqdNBZ+EPEq0IDRfpfAQRNV/8bDAUqc2ADrvwh1
	QqlF8I+e5FnSXKy+8FAQKqcSqGU+ZiQFkp0H1nIKT2coHdK8TtwRlakfIYTwqjiotA7eoUORnRy
	BwBrGwxgm2WtkTvisprshIcH5zbm+X9kpv7xNv6n5xfrPrdN6WSjJQnr55Va+3Wp1Snud4cYLOI
	dYdKiCyQlO5+hPLBIz8iNUFgWqmLU2XGCPHV83UGPoFLzNmtu4LTzzcBXTgcPn6I+Pw5VjIFRPz
	Xyw5w+oo6ndwG8HvHJhL37ood6kFbKATLPsyVIIeRqjl5FIGxAYedJLp1ezXmdVolCSB8HUk6dx
	n9DYG/bUp0OOu6cKTXtRvxB/JtJCOzDS97XUczlsw4SvttEqVqzxh/Wb02POHaOEwty0DEhHKIJ
	0G4lOAO5tu5whUt4bK1NWJlOM3AWf04ymJ8oGpuWHXAQTJHpTGfhzxAJwchBgrOXDJnf9pXlYQO
	JIU6sRhFt9qQucm0Irf5G2fea57F+ZXM70TL2LgGz5jG1J6w=
X-Received: by 2002:a05:600c:1f94:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bdcf8c07b5mr206773975e9.17.1798235531109;
        Fri, 25 Dec 2026 13:52:11 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:9813:fd00:d0ca:e4ae:eed6:ebb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm665303195e9.8.2026.12.25.13.52.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 13:52:10 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: do not grant access for a deny ACE
Date: Fri, 25 Dec 2026 23:52:02 +0200
Message-ID: <20261225215202.73604-2-mike.michalo@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261225215202.73604-1-mike.michalo@gmail.com>
References: <20261225215202.73604-1-mike.michalo@gmail.com>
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
v3:
- Do not give the owner read if a deny ACE names it, or if the owner has
  only deny ACEs. From the Sashiko review of v2.

v2:
- Use the group's own ACL entry, not the ACL mask, as its current bits.
- Default ACL: a user with only deny ACEs gets no more than others.
- A deny ACE for another user never adds read for the owner.
- Look up named users once per ACE instead of twice.
- Rebase on the current ksmbd-for-next.

 fs/smb/server/smbacl.c | 161 ++++++++++++++++++++++++++++-------------
 1 file changed, 112 insertions(+), 49 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 384da7d2519..b27fab4af02 100644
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
@@ -538,17 +584,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
-		/* The owner must be set to at least read-only. */
-		acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;
+		acl_mode = (mode & 0700) >> 6;
+		/* An allow ACE gives at least read, unless a deny ACE names it */
+		if (allowed & 0700)
+			acl_mode |= 0004 & ~(denied >> 6);
+
+		acl_state.owner.allow = acl_mode;
 		acl_state.users->aces[acl_state.users->n].uid = fattr->cf_uid;
 		acl_state.users->aces[acl_state.users->n++].perms.allow =
-			((mode & 0700) >> 6) | 0004;
-		default_acl_state.owner.allow = ((mode & 0700) >> 6) | 0004;
+			acl_mode;
+		default_acl_state.owner.allow = acl_mode;
 		default_acl_state.users->aces[default_acl_state.users->n].uid =
 			fattr->cf_uid;
 		default_acl_state.users->aces[default_acl_state.users->n++].perms.allow =
-			((mode & 0700) >> 6) | 0004;
+			acl_mode;
 	}
 
 	if (group_found) {
-- 
2.43.0

