Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075201;
	b=htz47NVDCpdELidvjNTZJ2BtCq8TXvd4Kzb3bYS+WHq8w4xOWim95yWwAWzhV+A6mYkL
	 j9wkKvjUOYG3fDmQE4eakXpub8G/4DaRXChqncXAK9YOf4Ij6KtKgeescSjuKHxfyRuFq
	 HGmW9AL3xasbpFzcQ3b0twzPcvwa9fQd4B3KZ6J52mBdOrkCYvTRAeQvB4Ub3tDaWXWgP
	 ck/uyT2Qg1yrbWIGfOi+NVYtEV5fF9owjgbctgxFcaTTxP4KhZGiqWu9cowb+b1ZdnhU2
	 ElXeP9kh2o9RDTJbv7yWSHEZH01Hpa56lGT8ObgDej8JDyCZPjozrzRkyXqOUh+BzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CJuc7vfE8OuS4ZDPHYfvBSXG6smGMOxOqhF8+QLf2ds=;
	b=i1ICa+OfuL8xIoG6HWzNAqA88zWiyqm75zhKcvsKxJzWahNhE6QODVrgYlrKCMFA8pqR
	 ADThH0xx5nUPbgDzax/rZh87IcgP0eakfsevrh7ceNZS1Q9BDB92jmAxoFVHzt6O14Hoc
	 7dXEnKAbjCN8HuWNY7cEIGlc9/aYYXwal0P+nIfk/p9OtNhcJGz45uDRlRLmm5n+ptNfI
	 VlEerkugFoG0Lg2wAcGOp2KgxpUOHY3x7kswI/e4XFpF8fze5fN3+MYTR2mlHtLZYP0Z2
	 tKjfpAyY2l44lyF5CH30mos94qmMOe4AjmL66F9oYqNi4oXlpxi3U7mlZ0Hu+82Dzrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eb1D2UmI;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E50606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=eb1D2UmI
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so3320947eec.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075200; x=1798680000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJuc7vfE8OuS4ZDPHYfvBSXG6smGMOxOqhF8+QLf2ds=;
        b=eb1D2UmINSKzKwIxAWDOCnc9O/O2JOLe8GEcD6SlCS+S5DqYD3K/3T8sTeQ0Z3XXeS
         OMrq59rWvi0j3n6csD1sH/XEVZedy6WyRRFkOYU2lwTh1aHvZd2Eskeli2Qkf9tAtzWE
         Id2R9vWrB60T190/+Hv/KaKFseo7z4TxCc+KTcWXmZK/lE6eqe9fAFb2VhuPwTJozrUa
         YZ5F0rbfUKQdI8mjAIrIzCWlkkCnyTIz3W/YbHxq0iWwYJ2XoFfl57Y4LiQIMhpg5d97
         casExjtPsvs4EweOPuJ+qR592rbP6RXF2RJeJzCgZThMhPoRfpbpLGZ3UzSo2ECRyOsB
         i6xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075200; x=1798680000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJuc7vfE8OuS4ZDPHYfvBSXG6smGMOxOqhF8+QLf2ds=;
        b=AUiz7+JLRUyZuuVU2D5B38BcSTcLk7YnSzW7k6HQ5q0L+SCW6VTomyKXqCIXnaUrxP
         aLinbZVIGEHJgIJDLNDl7qETxf5RKDB9qiU6m9oqL/Ma242I1QNYVcKhmUEmMkzmiO95
         mxGuLbLKOLOPgiqWEgMYaju0uqom1p2M+4p7hMYXcd1wRYGI0mypOwNEpLDfd7IWkZlO
         qbbv6ji9nDMp3uATkLkYJEwiafCN8ggvHEVGZnFsvf0woQriJwPJoG5ciiWMcAkNxUV5
         oBdKjAvpMMsLPkA8cvEZV+zl/wnYhIj5SNGKocWi1PwK03FQFPZ0HZvnACozp7HvDdyQ
         +86A==
X-Forwarded-Encrypted: i=1; AL+hErEbFuh35KYDHh4kQ/FBDKhICn1UTmKMWzxZEMvVCydZT5Cc4stnW6o52LKf8wYzOU0bRZi4ZqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFo3t9nYFFVbSIVocGxye3DlDPYY5+96L1DNaf1MNo8Qx6aEVh
	Thfo5hT+0nFvtlotGZu+LA/8NuZqpo9Cykg1jaTFZL0hrx/9R349AMUzIY4GyMLbycQ=
X-Gm-Gg: AZFdTZdoJInRNrvwpP3cL298zaSmE+S1fbHZ5VO9xx2BbqP0X8eOX/TntTbYgf+AaDq
	Klas7owEtp4h57r6w3wsyxemcjWjKpUgHbUFfaNN+CfNfXelh+1DHeVWIwhiSFa6WYhfWWsARDM
	pqYbVf9MWZGqLe3+3AWmtKcgmOmUoiKX2G7HzLF1Iku4AjPPNROPyHFY6yx6RB3Cp5UA45VTlTk
	Wj2JrBNMSFz5bebzmIsNJHa+nIrgOhyFbbuVRuC5ldcjoXcN0Soj0cfB8Csn5ZUVTO/Ehj+DJDv
	JVdY6/NFO0pokpwpRKVvwPumNVzsJlvsKJ7Fjh24Hs54cUWUWo+Lvq5W9vLBwf7LT2ip322JtDs
	wyV86f2W5WkYR4y/FGHdue4a23N+EEJH2KZDlJIE6IGSzFf7VeFo1JTBYTGyeJbFB+VcY4Gt6sB
	Rs9+2QqiStgmCfA6WXlzsRMKxXYqrdZorgBpZBZGpyyZWYF1Mk/OImHLYxj2y/uguiPZg4zTL+X
	N676/ZlgIipUTW9OA4gdDjFD6/U0IIKrST5PvFp8lxPJI8pwMHQv8DeDVeW3fKxLOM5l+671jsP
	G4Qr+TNkHyVQGEhe0k5R3HVvanrgiWt5kGJ0JzzxLxkX0wBboeItP+Xs//oW4DsTOEg+YpPLWZn
	O6JFzOmts8cNIMhrzKZITRw==
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr9014595eec.24.1798075199878;
        Wed, 23 Dec 2026 17:19:59 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm46387809eec.11.2026.12.23.17.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:19:59 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	Jan Koester <jan.koester@tuxist.de>,
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ksmbd: match SIDs exactly in the DACL access check
Date: Thu, 24 Dec 2026 10:19:47 +0900
Message-ID: <20261224011948.750-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224011948.750-1-choam2426@78researchlab.com>
References: <20261224011948.750-1-choam2426@78researchlab.com>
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

smb_check_perm_dacl() picks the ACEs of a stored DACL that apply to the
caller with compare_sids(), which compares only the sub-authorities
both SIDs have. So a shorter or longer SID matches as well. An ACE for
S-1-1-0-123 is taken as an Everyone ACE, and an ACE for the domain SID
S-1-5-21-x-y-z, or for S-1-5-21-x-y-z-<rid>-1, as an ACE for the user
S-1-5-21-x-y-z-<rid>.

Explicit requests already count only ACEs whose SID matches exactly,
but a MAXIMUM_ALLOWED open still takes the access mask of every ACE
that matches by prefix. A user whose FILE_READ_DATA open is denied can
open the file with MAXIMUM_ALLOWED and read it, or also write it when
the ACE grants that and the POSIX mode allows it. The second walk of
the DACL also matches by prefix when it looks for the caller's ACE,
Everyone, Authenticated Users and OWNER RIGHTS, which decides whether
the POSIX ACL and the rights of the caller's groups are consulted.

Use smb_sid_equal() and smb_sid_is_owner_rights() for these
comparisons in both walks. The NFS mode ACE S-1-5-88-3-<mode> carries
the mode in its SID and is still matched by prefix. As a result, an
ACE that matched the caller only by prefix no longer keeps the POSIX
ACL from deciding.

With exact matching in the first check of the first walk, the second
check, which makes requests other than open_max count only exact
matches, only keeps the NFS mode ACE out for them. Let the first check
count the NFS mode ACE only for open_max, and drop the second check.
This does not change which ACEs are counted: the NFS mode ACE was
already counted only for open_max.

Tested on mainline 204d9a62039b, whose smbacl.c is the same as in
ksmbd-for-next, in a QEMU/KVM guest with a raw SMB2 client on a share
with "vfs objects = acl_xattr". One user creates a file whose DACL has
one ACE that allows FILE_GENERIC_READ to S-1-1-0-123, S-1-5-11-1, the
domain SID or the other user's SID with one more sub-authority. Before
this change the other user's MAXIMUM_ALLOWED open succeeded and READ
returned the data in 5 of 5 rounds for each SID, while the
FILE_READ_DATA open was denied. After it, both opens are denied in 5 of
5 rounds. ACEs for Everyone, Authenticated Users, the user's own SID,
OWNER RIGHTS, the NFS mode SID and the user's Unix group give the same
results as before, and a CIFS mount with read, write, rename and
directory listing works. On ksmbd-for-next this change was checked
with the KUnit case added in the next patch.

The problem was found, and this patch written and tested, with the
help of an AI assistant.

Fixes: cc2f133e80eb ("ksmbd: fix maximum allowed access checks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285250@kernel.org/

- With exact matching in the first check of the first walk, the second
  check only kept the NFS mode ACE out of requests other than open_max,
  and its comment was stale. The first check now does that, and the
  second check is gone. In KUnit, I compared v1 and v2 for DACLs with
  one allow ACE, one inherit-only allow ACE, or a deny ACE before an
  Everyone allow ACE, for 17 SIDs (the caller, Everyone, Authenticated
  Users, OWNER RIGHTS, NFS mode SIDs, a group that the caller is in and
  one it is not in, and prefix SIDs), for explicit, strict maximal and
  open_max requests, authenticated or not, by the owner or not. All
  612 results are the same. That test is not part of the series.
- Tested this patch itself on mainline 204d9a62039b, instead of the
  equivalent change on db76e4b3b62c, with more cases (S-1-5-11-1,
  OWNER RIGHTS, S-1-3-4-1, NFS mode SIDs for modes 0644 and 0640, the
  user's Unix group) and with opens by the owner. v1 and v2 gave the
  same results in every case, 5 rounds each.

v1: https://lore.kernel.org/linux-cifs/20261223015804.18298-2-choam2426@78researchlab.com/

 fs/smb/server/smbacl.c | 31 +++++++++++++------------------
 1 file changed, 13 insertions(+), 18 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e664..c0533df2aa50 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1201,7 +1201,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
 
-		if (!compare_sids(&sid_owner_rights, ace->sid)) {
+		if (smb_sid_is_owner_rights(ace->sid)) {
 			owner_rights = true;
 			if (!is_owner)
 				continue;
@@ -1211,22 +1211,17 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		/* The grp_ masks count groups and OWNER RIGHTS only */
 		counted = member ||
 			  (is_owner && smb_sid_is_owner_rights(ace->sid));
+		/* Only an open's MAXIMUM_ALLOWED counts the NFS mode ACE */
 		if (ace->flags & INHERIT_ONLY_ACE ||
-		    (compare_sids(&sid, ace->sid) &&
-		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
-		     compare_sids(&sid_everyone, ace->sid) &&
+		    (!smb_sid_equal(&sid, ace->sid) &&
+		     (!open_max ||
+		      compare_sids(&sid_unix_NFS_mode, ace->sid)) &&
+		     !smb_sid_equal(&sid_everyone, ace->sid) &&
 		     (!authusers ||
-		      compare_sids(&sid_authusers, ace->sid)) &&
-		     compare_sids(&sid_owner_rights, ace->sid) &&
+		      !smb_sid_equal(&sid_authusers, ace->sid)) &&
+		     !smb_sid_is_owner_rights(ace->sid) &&
 		     !member))
 			continue;
-		/* Other requests count only SIDs that match exactly */
-		if (!open_max && !member &&
-		    !smb_sid_equal(&sid, ace->sid) &&
-		    !smb_sid_equal(&sid_everyone, ace->sid) &&
-		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
-		    !smb_sid_is_owner_rights(ace->sid))
-			continue;
 
 		bits = ace->mask;
 		switch (ace->type) {
@@ -1283,19 +1278,19 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		ace = &sd->aces[i];
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
-		if (!compare_sids(&sid, ace->sid) ||
+		if (smb_sid_equal(&sid, ace->sid) ||
 		    !compare_sids(&sid_unix_NFS_mode, ace->sid)) {
 			found = 1;
 			break;
 		}
-		if (!compare_sids(&sid_owner_rights, ace->sid) &&
+		if (smb_sid_is_owner_rights(ace->sid) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			or_ace = true;
-		if (!compare_sids(&sid_everyone, ace->sid) ||
+		if (smb_sid_equal(&sid_everyone, ace->sid) ||
 		    (authusers &&
-		     !compare_sids(&sid_authusers, ace->sid)))
+		     smb_sid_equal(&sid_authusers, ace->sid)))
 			others_ace = ace;
-		if (!compare_sids(&sid_authusers, ace->sid))
+		if (smb_sid_equal(&sid_authusers, ace->sid))
 			au_ace = true;
 	}
 
-- 
2.47.3

