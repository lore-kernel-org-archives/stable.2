Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526773;
	b=2yM9k8I4a/TpoXTX/KAplw2l3OQxWGlwOI+rwdM+6s+d1zypZarMo1KCJny576N0sUK/
	 NN8OV6IuGbyZINXCVsPwzODGUK+hSkbVF1gUizOhcejYsdzyFx0C8juxAMqK2ESasODsO
	 I/auOJSuN/c4B7rmRVYjJV8nZREKxrMTcMrbokd/l2R4pFFYZPAKm7HxuAyoakryNyWLj
	 thJ89muHhp078kyPHAHtJ68F9DT6gl0l+sGWBHoSsMHUdeMkMsEc428V43ynaSyEiFcZR
	 gKXbDUwA+vjDOh7/r/Gdh6VVvGlxp2TtCrbFV402dOv+1cXNvms8Zt42HfMgQfQLVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
	b=Wx+q5xmdyQGuf57dNKrhOWgtR1t48S1wWlv/82VMrqfpRtBfaWVBH19Fi9nuijJHml4e
	 1nwEeBaRsr9vg68+2Q6kdw3xavmBlKOeKAI17OYntcOgBIs9009pFH113lLeYxXMUISJB
	 E04iyY5RehSp/yKQa/JDPWx5Z4h6Bl7PAqVFcCULO98OFPI2oxI+vx3sw9GAcdvOF3n6/
	 E/KMG1C6XtUwB0KEYHCE5yzMGZxRSDRSxombiAwkfA+T/wqJSzqkoTfK9FycVLOZYpPF2
	 jqgC4eujPnz4p3LUeH4AZnsJnFTQwGawjiN83Jn2NMGvmBp6Zmo8rZJNQY8IIiE07wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqzg3lOd;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6975606A686
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6975606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqzg3lOd
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f23e273f34so2653587b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526772; x=1799131572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=dqzg3lOdNY+20MWjYLkNIcVXdW6ffgUwHrQnRA+w9ig8HLy5RfTQLKVsi50f/HSA06
         5nAZXQRbjaN5pS8bJwdz99IJBqTS0sULDGDQwwrcSBjSs4Rqpz6zAzIqpMkZrv7F5c8+
         aYMrXnZV8ws/pfs6z/cnorJcAKncuJZ8fouQ7xtHSuahK1tw4ShCZpD2I869b024pU6M
         EXTNMNpakdQLvdr8IeLqDFG3QGxqSaZPvGwBalj+CWQhsefbbQkvQMbqT3dz08+ZUEou
         fN9i7udfhEw66Ey1lbk2I6vx9R4Z7WayZdN8sI6D7BUOOU+C0erXBDaHVOYK3oLViSQw
         lQSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526772; x=1799131572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yvkFdrgvOuBjEVsbEXcF3v6pnBi/CPpFyRaWZdx19Oo=;
        b=ht7iEuEH5hlsp6gkj+cUywehXgqLwveIkPfmq0OQpAkXyThPQvZcuuv50fjrm5AX4g
         htGvP7wWzbTB8ut+rx+wzc9eKdaaMh657H2o/oZUoGz4e93ba1WdclYt7Sezkssx0CGW
         xs/hl9k6kCFGDJoE3CwCtjs81Kz3nKy2Av2c/7PpXRSARoec2G5NXjFI6j997XNgZfsf
         cOHwPVCG3sT5KW/zgly9WEd9FJDWem1J9LdeVtHBQ9SYnOXJDXQJZWvStITGRIaTV65P
         YQjPm3gC7vBUip9ffh6RBaAULkMddh3WFVJ7mWGeoHWgOHDDNS48Ftt3VchVnW6JXEgn
         b+aA==
X-Forwarded-Encrypted: i=1; AL+hErF9fyeenwMksgUBtBWf6dbjg0CDWFt5F4qGaW/HDDENUxTpYenFBSp7qi8EvHV3Qty0oC3HlyY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGydcM0aBg/f2EGRunFYGNNqyBFxwx7eOJXwtOo7iMf+xZGexKW
	e8AohphEdl5lBXvuN4Y4EIAzSnbEMKUIjaXp/IE6xZRJFQ8kmNPAhYg8
X-Gm-Gg: AZFdTZdr+3lmbWUmV5wXz6CnVe3ZdTmCHFrGX7I290BYz3/PiWAPoZtjxpclGkxh+Kn
	ctftmcwg+IGXNDHomJXNMP6Kg9UPFMHBcnANultsfhRdOvzPMI1LUM5VWfYhayODwSd0bVAwV/e
	tppQHj2tTSbRp86AtFD9FjZ11taiVYaJIA4YtqPo4cEj/WDtuvQd6CBZsjmHba8XD3d+jyvfnMI
	koMfQ8PqyhzKKvB0fc2phI7A9hKuT8OsEqqLfPEmLznFh4fLitayJOabDaVgEIvIwXzocAQavhe
	ftc5eXkaOX+ADXB/rVxz4EB6hZ9L2eXzlSDs1Sv+OkjZ33OiEVTRFJHayhf63WDNVhQwHes3oLf
	mOViWL3SNSeUf/hzBiMhHfmxhasbK1xVggq2yrClO/ZbtxVsG35fOr6F5VCNQ8wdkNuDzfOlnzW
	J2Z4NqufTUs4Ejypjzj62OvbuSs2ur600legu0OQgWgR7kRPw0ZTYCVMXxxWA4G9+Uwg4+iEYNk
	q9MUW17Me1csqHn+0rCQ1V/4vIayEqQRZIuUfVMFPBs4nc7+iUmiVaz3SkM8kdqe2Usk7evQHu0
	wK8TnBG2jpVufFgmtyMoAlv43KBuq4PNzqftjmJJ0uzAwX8kq8E3kgVujlRoYzSfPJLGfNZKmXj
	aPZUFa2YaCkhK
X-Received: by 2002:a05:6a00:9504:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f274ddb113mr17108148b3a.60.1798526771864;
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:11 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 12:16:02 +0530
Message-ID: <20261229064602.2823059-2-wahidzk0091@gmail.com>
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

Skip the numbers that are in use in the record. With this, millions of
the same calls run without errors, with and without KASAN.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/attrib.c | 37 ++++++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..c746e79b7a9 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,31 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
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
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END && a->length;
+	     a = (void *)a + le32_to_cpu(a->length)) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2653,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2667,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2780,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2802,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3662,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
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
2.53.0

