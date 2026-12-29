Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531178;
	b=lNn2poi3MfXRbPOdIrTh9em+sgBG43Gt5rwha4tFKrLajCVDa+vo5VmcrPHrQxfqOSSA
	 XssTqGJZwaxcc+pFwyyNJkQL9AWreDzEeMx8EM3Es2AYUpU8YN9d1fcbxwrWBbosWpnXj
	 y2lwjErEpFC+UL0sruH/ecq/m4hU4c4r6P0OVk5GkWPWHslUzgfxvyak4OEZHHf67lVLz
	 keIsSRZs3o/NDKqoCKTk6Glk6PhVDhUJQ2gS6zMMKBwh5Mp2darrmYT8CXeILKQU9lLyc
	 IeMH71m1A1v6/xXtRNPOcny2/kVruSiCAibbtoaWmS+lfcupGDACA7mNuQ3NKG1g1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
	b=V3BNAKQWX/L0bQHuK/Dh/gwwric4xIx+U5en4ABBht1Utycs7VT6JzuZmzJIGhTUtilI
	 DRW9rU2y1MYNjRmGwtRxDsSRMuyVdtpj4/b5HDuCMPOwBlZfuyWC2z4SkREgPkP9jXm4D
	 +RSUBdNJx9VJDZE5ReERqLMZGQPMujA3cJ5esUjKfLDhs4f4gjqV2ox2yvdLO6BIj1Q9/
	 i9lj8GKQggWgwuUq2Yw5MJC2/xruhaxP0if+2KSSnUJQH2cG5IxQ6b8UjjQ/1MojljLg4
	 3f/p7z6AtvpD3O4LSuMhf5HHTftuSywUQpVvXa8yQGyn6tQuk9RyBl6jRZHVDmK8YNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkhLfO48;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33170606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33170606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkhLfO48
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso3656859a12.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531177; x=1799135977; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=bkhLfO48DdlznZ6WYPIdJSM/wGVzMIdd0unDtwsnfa6DUQbOFRkJyGwKl3jkBCsxGG
         D2vMMLOyqx5+1hPn0g5/1H/OZu5/Et2QRJBrOfXY3aubtF+7sYcXcb3akVsSg2c4WhuP
         4WzVjbr2pl9vDSEW/9mbLo3VMZItmpWcKc16JYQohUNH/vxeA6EbRU/94s1W0jQYvVIC
         CCJpGiNZtb7jO/msuMS72CTr1e0KPupkpSRaza8HgfAszB5rFVcSjat/1PvS6t9X86t9
         aJHIA7SEJlpPFSb2GUyz+jyNrtCr/bGM0CecEj7+BwX/cex/Mpn5LIGUtLKy7KudbTu/
         cTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531177; x=1799135977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=1ZO2+DWwmr4/n78di6ZDvhjBsviLmlbM4kAF6M1kMlPEZkF4xxzDRCMp2EAD9DpCG9
         xzLWr2YONhLehpXMqDuiOtyVuFjlTkQc2YwxhpreH9U6NqDszqCDyrfX4GNTs7/yUlw7
         s25j7R7CXrEwJj4qHt8J5ELuwyrAKF4nAX4CAzIFHRVzC+39TavP58lDzyMpX0r9eXXq
         bl2onF05DpTCX3IXFkxzI5S2G/eh8o8fUmSo1RO+InayArkQ2IXVFJeKw0fYwt8ROen2
         01i2WI+9pcSQs9ueYIInzNZmhmTxFP7kUhvUIDq4C7ViloUnAYql3N0SVnf2WwGENyO9
         T7Hg==
X-Forwarded-Encrypted: i=1; AL+hErExXYbkh/zbREdpGS3caj80R3GVIbBHWufcGa2Mp6MGaeM+XiwFjqVTl4r3SBIisTiVY1S1za4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEThrGCWTpfBOICfS0897sm+NT2ZEuJORHfj5+MKwNEDaJMQqXw
	ey2t8oBCfXhOg8bN6+tcyBHlnzSOU3yEfO4FwWe41TtGp6UutXAJVS49
X-Gm-Gg: AZFdTZckYpiJ5MigsnXIhLk82oBhX9/1MbTIcBBypCkScQCmg7nPil6GJGIeznU9+ua
	dxYnI8+YFwq2wUmdSVtEx8OgmTtxCOAU/xaXUVdHKz4BpacuX1GyEoE8oWIYROVKwd5Yck53MEE
	ENP7sLTZMRPGVBxuvfr3Ni3z7H45uVYn1U4HO84/U3nnZCF3J+MpNRPD0NeCnYbonPW4KmLDebx
	Tu40e2ZRii3th2QWkwpvu4ePw3VLQw7qGL8ILhKJXO8o+wO/cSZZHmRNNiOSeptMPBtU+mQabqZ
	Flyvlw9T+VILH3Hy9g26zKNBi3Q+fSE+cSIi9ix12q/I1UH28sWYa2Q7eg673cvGygK3SxOXBT8
	hfE9GJsOI1Ew2Q29s0xyzfkesalvYCZn/5X8Zr6SvNVPxHchrPoVSNdCkOlKktVP4iaRjGBhEtI
	v3I8Dz9XKcXUQjsrxcQ9/RHNaaPwBOvm2UYPFqplDUSX+OnhWPc+ZHJRbbjGypB1XoUVtFFQ00e
	f0iA/hf/vI/pULaiEkHX7cWa1Iw08+GVagI8IBuBdI3d1wHMBidqZuf5+U9eiF4gLfUYKzcTyjb
	++YgMtG4HjW+V8gWQCLY0bq4tOzl2JdtrBV6buOQbUsq0Qkdk6rRu4NIRmhqlzNTip98ojIdGZf
	WwtsX+umH3cX3
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr23076378637.41.1798531177252;
        Mon, 28 Dec 2026 23:59:37 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm21000512a12.11.2026.12.28.23.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:59:36 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 13:29:31 +0530
Message-ID: <20261229075931.2862473-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The instance number of a new attribute comes from the 16-bit
next_attr_instance counter of the mft record, which wraps to zero after
65536 attributes have been added to that record. The new attribute can
then get the number of one that is still there, $STANDARD_INFORMATION for
instance.

ntfs_external_attr_find() matches an attribute list entry to a record by
instance number, then fails with -EIO when the type or name differs:

  ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
  mft 0x1b, type 0x30. Unmount and run chkdsk.

The damage is on disk. After unmount and mount, writing to the file and
linking it still fail.

One unprivileged task hits this by calling link() and unlink() on a file
with a few link names, after 150000 to 200000 calls, which takes seconds.
The counter is stored on disk, so it also adds up over the life of the
file.

Skip the numbers that are in use in the record. The walk stops at a
record length that does not fit, as the records after the new one have
not been checked. Under KASAN, the same calls then run past the point of
failure without errors.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2:
- Stop the walk at a record length that does not fit (Sashiko).
- Not changed: next_attr_instance can still end up below a live instance.
  It already wraps without this patch, and ntfs-3g wraps the same way.

 fs/ntfs/attrib.c | 43 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..1daee9fdf02 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,37 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 			val, val_len, ctx);
 }
 
+/*
+ * Instance numbers are 16 bits and wrap, so skip those which another attribute
+ * in this mft record still uses. @new is the attribute being given a number.
+ */
+static __le16 ntfs_attr_new_instance(struct mft_record *m,
+				     const struct attr_record *new)
+{
+	u16 instance = le16_to_cpu(m->next_attr_instance);
+	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
+	struct attr_record *a;
+	u32 len;
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END;
+	     a = (void *)a + len) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+		/* The records after @new have not been checked by a lookup. */
+		len = le32_to_cpu(a->length);
+		if (len < offsetofend(struct attr_record, instance) ||
+		    len > end - (u8 *)a)
+			break;
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2659,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2673,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2786,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2808,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3668,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 		goto put_err_out;
 	}
 	memcpy(nctx->attr, a, le32_to_cpu(a->length));
-	nctx->attr->instance = nctx->mrec->next_attr_instance;
-	nctx->mrec->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
+	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
 	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
 	if (err) {
 		err = -EFSCORRUPTED;
-- 
2.56.1

