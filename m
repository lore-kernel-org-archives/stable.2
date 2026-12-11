Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950173;
	b=XMLlcPNVrXeqoWkm8TKfpMu9sa7tZkfsxB1hPadDX1Yfj/0TZxq6dht78gVxTzshZI4K
	 9zgA2lFkNicepHyv8DjKSFaAD/rwts2HtaZhZ4GXJz7dCh74ikvQVUSA+Jk9C7UwxkpQt
	 FogromhvSAtTJ0Lv0IDYT8dFLkji1BE07S8xe+c+1enrAi8BkUjktJfQk8D+PIsdjEWnr
	 Za5CKtYGa1xYqVX9hQ2Gd+iDitX5Tu9QvCKOJF/6CjEBYR6L8uZF59q4Lrpig7qZV7ona
	 h7eHEKKLeZ4G85TiRlOGOta0wozSruZBwuEPD/fjugtfFA7S61x2WRn86GDYNhaiYrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950173;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=efQNXNEDxi38HPWYcEW+p1jdNvV3fOvRoZkuq5Q8Ch4=;
	b=jWA5mvNhsVVR0B1cpIHnPp1q+E8yuTtp+T8fUp/DrBzK583bBB1Hn5+OMQnSILkRWii6
	 j5xwCibbad3kWnXofgQFzMLH1mZrIH4+jGJ2DleIxm8sb6aOgYgrFpS6qznUcIap3jovu
	 RDxiRGTB+ePokZqF/iudW90LRZ6ZDGEenas5rm5IKpggoKnvHchiKf+eofs1w++s4QwD4
	 oond8MOze7roEsLngG04x3ei00bmAg+qBwPFKUYcdF8CWy59PsMfcfaDrnCKeLvI+rCJh
	 lNLyDwltAiwRNS7x10CdneWbnJrZ72L8GDAJ7mChxUgw5KW9ftN/uCqKDj0T0xFO/MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjwBco41;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E948606A688;
	Fri, 11 Dec 2026 00:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjwBco41
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950172;
	b=BFpD5X7xG9ytNa1p5kB9vfsiSCw2tdcwGTQDb4EsOgxqb0lS0fIp7wLptvS/Cc0Mjqb4
	 NHtghjO4ZkxvIlnsgHQ0pkTy6H74mQlgXTDyBKog4GHO+iLmWjsJGtf4GK5lEy1r8NwzD
	 6XVqzcGdJJqmaOpme/hPf0VRDislVtpnoERYbI1FdKs/9aNYElKims9TIK7C5ixwmXdGZ
	 hv034H7lkO5qCXvUXohCMqDBwAcConkNcHqgaSWd6ilsWw7txgdyWIYb7ywz6MM27O56x
	 Q/jIaWErjdtnBguyxyEt4DoXd8xrr7WtQGot8WUgaWO09W92YB/9FHZmbkpjfRzNh/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=efQNXNEDxi38HPWYcEW+p1jdNvV3fOvRoZkuq5Q8Ch4=;
	b=SUsQuYrPr3PAzn4rsgbHEOI4lmNctu4ZodZFs/+oH1b+OSAZae4brVLBTiyHpafHujbJ
	 JtayfXfVTznoANuXnWwqCdcd4TvbM/hlW1GRi+DSODa35QOUeB8SsI0MJ9tQEcWikAM1x
	 zBuP0qkEDCiJzclLvS2rAnHBYryXBxYG9fUzJCoSlBcrtcWoPol1A3sS2U95UJixqaK3u
	 eDD36sGIuYwXCVlgSyiSqbhKrjPlofJ6BbGvdFwvbUK49SNkupRXM70F5TDj0lRAl6K9+
	 qEPMvIKgXtOlCyxdZUbS8H22TZX2OmI6WV2hz/aD0utSlJwWiEPK8ERw9fYvgEe+Qzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0EA971F00A07;
	Fri, 11 Dec 2026 00:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950172;
	bh=efQNXNEDxi38HPWYcEW+p1jdNvV3fOvRoZkuq5Q8Ch4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PjwBco41RMZxk5qeKFibtNF7sVYNcYAo/CE99syY7yB2+oXmSRRxXfasQu0K3qBGV
	 J4lG9e8yAUJ/NoqhI/P1iq7XSD7sL/T8QPZNiOlVxuewMgi6YAcTQYcvwV4nMb+6A1
	 2wPkW8lD+BqB0oUpQB7IKZc8FHLM41vMT7FXl/nquytI3P+F854SHTPAgRMQ18MfSO
	 0TRs3Q2w46ow6uMG2C1qXT36ZWAMfp1CCgFajzOB2fb/LpZylpqpXDQq+N6NcJWMWM
	 qsKxKM3n9wF9cGUBoOsD1m40ge4uvkFIkQshsI8+9iY/9DQY1Cv/hwbdpk3C6DyLRf
	 Q1IhpeNhL/ojw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9492C424C7;
	Fri, 11 Dec 2026 00:49:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 01:49:31 +0100
Subject: [PATCH] ntfs: give new attribute extents the flags of their
 attribute
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAyF4VcZuTZoSjeGryJetDXdKhKl6WQw9
 u628/IPOd8GyjmxwrXbIPM3aXpLDTp1EGYnE2N61AZzMQORIfQWpURFXgtLwfhyk+I4MvneRLL
 BQp1+Mse0Huzt/m9d/JNDaVb78E4ZfXYS5nZq5PlwpcKw7z+nvx44mQAAAA==
X-Change-ID: 20261121-b4-ntfs-extent-flags-88e1b52f14c4
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7069;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+SOK8JW/ZF0QptN+9V8oLD+ltehdUfE8d9U4xNk6zXo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpj9nLZQX7Qud833nSNVpv2R6FqY6t737qT45a9WONm
 4cZK0NRRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbi/4nhr/y2hnTf3yzpB7M9
 kzgtnqm1mFnvtdOa9+bMq21754pPNGFkuDXfZNvCqFnWd1zYS2vDdDuTN1asPPcwJFlu/QVj/qM
 t3AA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the mapping pairs of a non-resident attribute no longer fit
in the records it already has, __ntfs_attr_update_mapping_pairs() moves
the rest into new extent records, creating each with flags 0.
For a sparse, compressed or encrypted attribute the new extents
therefore look like extents of a normal attribute. ntfs-3g and ntfs3
both copy the attribute's flags into a new extent.

ntfs3 validates each extent by its own flags. Since commit 20fd9f64c005
("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()") it refuses
an extent of a normal attribute whose last vcn lies past the end
of the volume. When the mapping pairs of a sparse file written by this
driver fill more than one MFT record and its last extent ends past
the end of the volume, ntfs3 therefore marks the file bad:

  ntfs3(loop0): ino=1b, mi_enum_attr

and cannot be read, although this driver, ntfs-3g and ntfsck accept it.

Pass the compression, sparse and encryption flags of the attribute
to ntfs_non_resident_attr_record_add() for new extents. Make that
function add the compressed_size field and set a non-zero compression
unit only for the first extent (lowest vcn 0), so a later extent still
has neither. Readers take the compression unit from the first extent,
and ntfs3 refuses a non-zero value in a later one, so storing it there
would make compressed files extended by this driver unreadable
for ntfs3. ntfs3 writes later extents the same way. Extents created
before the attribute became sparse are not updated, as with ntfs-3g.

Reproduced on a 40 MiB volume with 512-byte clusters and fragmented free
space. A 52 MiB sparse file written by this driver ends up in three MFT
records, the last extent ending at vcn 106494 of 81919 clusters.

A backport needs commit 8deea344965f ("ntfs: only require compressed
size on first extent"). Without it this driver refuses sparse extents
that have no compressed_size field, which includes every sparse
or compressed extent this patch creates after the first.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org # 7.3.x: 8deea344965f: ntfs: only require compressed size on first extent
Cc: stable@vger.kernel.org # 7.3.x
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
Tested on ntfs-next 4c99144c5e44, debug build. In the ntfs3_extent_records reproducer [1] (case T5), ntfs3 refuses the sparse file written by unpatched ntfs-next and reads the one written with this patch. This driver, ntfs-3g and ntfsck accept both. In [1] ntfs3 also refuses the files written by ntfs-3g (cases T1 and T4). Those failures are unrelated to fs/ntfs, and the separate fs/ntfs3 series [2] addresses them. The other fs/ntfs reproducers in the same repository show no regressions.

[1] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/ntfs3_extent_records.sh
[2] https://lore.kernel.org/all/20261205-b4-ntfs3-extent-checks-v2-0-dc320696db6a@proton.me/
---
 fs/ntfs/attrib.c | 47 ++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 550e2a3db38..33ce9b81ffc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2682,7 +2682,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	struct mft_record *m;
 	struct ntfs_inode *base_ni;
 	int err, offset;
-	u32 ic;
+	u32 ic, csize_len;
 
 	if (!ni || dataruns_size <= 0 || (!name && name_len))
 		return -EINVAL;
@@ -2727,12 +2727,18 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	a = ctx->attr;
 	m = ctx->mrec;
 
+	/*
+	 * Only the first extent of a sparse or compressed attribute has the
+	 * compressed_size field.
+	 */
+	csize_len = (flags & (ATTR_IS_COMPRESSED | ATTR_IS_SPARSE)) &&
+		!lowest_vcn ? sizeof(a->data.non_resident.compressed_size) : 0;
+
 	/* Make room for attribute. */
 	dataruns_size = (dataruns_size + 7) & ~7;
 	length = offsetof(struct attr_record, data.non_resident.compressed_size) +
 		((sizeof(__le16) * name_len + 7) & ~7) + dataruns_size +
-		((flags & (ATTR_IS_COMPRESSED | ATTR_IS_SPARSE)) ?
-		 sizeof(a->data.non_resident.compressed_size) : 0);
+		csize_len;
 	err = ntfs_make_room_for_attr(ctx->mrec, (u8 *) ctx->attr, length);
 	if (err) {
 		pr_err("Failed to make room for attribute\n");
@@ -2746,14 +2752,18 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	a->name_length = name_len;
 	a->name_offset = cpu_to_le16(offsetof(struct attr_record,
 					      data.non_resident.compressed_size) +
-			((flags & (ATTR_IS_COMPRESSED | ATTR_IS_SPARSE)) ?
-			 sizeof(a->data.non_resident.compressed_size) : 0));
+			csize_len);
 	a->flags = flags;
 	a->instance = m->next_attr_instance;
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
+	/*
+	 * Readers take the compression unit from the first extent only, and
+	 * ntfs3 refuses a non-zero one in a later extent.
+	 */
 	a->data.non_resident.compression_unit =
-		(flags & ATTR_IS_COMPRESSED) ? STANDARD_COMPRESSION_UNIT : 0;
+		(flags & ATTR_IS_COMPRESSED) && !lowest_vcn ?
+		STANDARD_COMPRESSION_UNIT : 0;
 	/* If @lowest_vcn == 0, than setup empty attribute. */
 	if (!lowest_vcn) {
 		a->data.non_resident.highest_vcn = cpu_to_le64(-1);
@@ -3889,6 +3899,28 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
 	return err;
 }
 
+/*
+ * ntfs_attr_extent_flags - flags for a new extent of a non-resident attribute
+ * @ni:		ntfs inode of the attribute
+ *
+ * Give a new extent the compression, sparse and encryption flags of the
+ * attribute, as ntfs-3g and ntfs3 do. Other implementations validate an
+ * extent by its own flags. For example, ntfs3 only allows vcns past the end
+ * of the volume in an extent flagged sparse or compressed.
+ */
+static __le16 ntfs_attr_extent_flags(struct ntfs_inode *ni)
+{
+	__le16 flags = 0;
+
+	if (NInoCompressed(ni))
+		flags |= ATTR_IS_COMPRESSED;
+	if (NInoSparse(ni))
+		flags |= ATTR_IS_SPARSE;
+	if (NInoEncrypted(ni))
+		flags |= ATTR_IS_ENCRYPTED;
+	return flags;
+}
+
 #define NTFS_VCN_DELETE_MARK -2
 /*
  * ntfs_attr_update_mapping_pairs - update mapping pairs for ntfs attribute
@@ -4239,7 +4271,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 			mp_size = cur_max_mp_size;
 		/* Add attribute extent to new record. */
 		err = ntfs_non_resident_attr_record_add(ext_ni, ni->type,
-				ni->name, ni->name_len, stop_vcn, mp_size, 0);
+				ni->name, ni->name_len, stop_vcn, mp_size,
+				ntfs_attr_extent_flags(ni));
 		if (err < 0) {
 			ntfs_error(sb, "Could not add attribute extent");
 			unmap_mft_record(ext_ni);

---
base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
change-id: 20261121-b4-ntfs-extent-flags-88e1b52f14c4

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


