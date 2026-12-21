Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863389;
	b=CxzbXNquyGtkKA7+HNqZ2BwBIHBCUAEt8Ox1co6lu8DoBjjxQcn0C6b7W0sVq7SMpq4L
	 6nc9iCAdkIB0L+rjBhj9exbJciS97RdkGI0kDEn8o4yHVpMWdKmauJ/r3KnqkOoihoJhv
	 v6WtEPxjTIj2cn5UjdEJqFYkNLiN8mQr4pYn0w1Gat7NHu7Sy9aXMgWLMy7JQUaDu/PMt
	 EifOlyNoporUGND3ElRMhgCPxurM/y1jR39H+p1glu5l4EvsyzVqwXvFblgmReeeFOzli
	 +WyI71rvglBGBAJ/t/UdMwdicysD3TpYNpeDlxLZ/Ved5DpD8UG5FpPV5imMXbxSztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cZv2sTcBesc4qeTi/r2L+dxoxsvk/ZARSyjR1qhDO2M=;
	b=KCt+ml4j2AvB8/ZUdJJmAZJj5J7Dh4a9HP5U3/TSNaJGXOygXYcMLYAUn5Vm8cfheYRm
	 euY36j7dbfHbvK072dhnz6LZzFPKOb3bHfBc6Vlnr9UjoDucwpZIZIfvLIiMCWEgHVbjV
	 lwzFmXgE3hmyUFSSU2bvcc4EfDy+x728O+jCyyt7XIr/BcpRscNWMgkGgz8Yl0wlyg9UO
	 W1gg2lXRhCqNWI94dHRDjht3WwTYsPPfLTkCOFWSw5Z9NWcbHdGdk0ACegeTiNMLSh3x3
	 j8DM5MikgrJTjtLpAAFwSpQqQR4HseBuTCBsV71l5ritpht7rI6cHTZGjeN4uGIPSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSzcRS+n;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24EA606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24EA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSzcRS+n
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so809114a91.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863388; x=1798468188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZv2sTcBesc4qeTi/r2L+dxoxsvk/ZARSyjR1qhDO2M=;
        b=TSzcRS+na+7MI2VltGWWEGowJ7HN6gwop/dVFOP/vnbbz1DDXLXNeKGgHXh3u87HUx
         kknWZ81rg51OVYVBQheXqN5aExuYMWJFfes8iiOQsGO5Qi7lV8Ksl2mXGutq9L5nfA9j
         DHOzhWG8yrdRlwQ7lr901y8lwNz/ySnxYrd2+8Wax4/OTdeQmdxMfYMteryi4b89ZQfY
         5QcUg/c6WlSYZC7QRQX1SHFXpa93N7yAHSdw9SnaMRkQdDOc7GiYsKzppd5a0tfsmU7W
         vXG/zb+UserTJrq6FBtQVQXp8S52Gz9mnOz3J0YN1eFpUl5UffkAc8c1qrohPda3NakN
         4vVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863388; x=1798468188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cZv2sTcBesc4qeTi/r2L+dxoxsvk/ZARSyjR1qhDO2M=;
        b=SmWzOb2q7+fAFSkuMQCEXNGI6zKkG4LhZ6JZNyUs8mHlEx1XW5ueIvXi87F1vbwgow
         KtlOQ3CBe/LKgdMVzTN/0P8TcCRYv/KmVXqwVy13AZKShTQv/2VCfRB+lYTR3NpHjABy
         v39V3ozOYue/XeTYyp/hk0lowSJ4QWFwodb+qootPaNFXesoUTcnUYC3Wur2+q20mkBv
         5/6WheahOhIWELMV7kEgIArckastYPhlAUkTx7isHa2v8MzMqiF0jeaK6N7Jve6TPGMo
         mNN0Cc7V5sZHQNtbXl9oLVyQ2lsvo2np3/A+cwGhrFmRJjk1h+34bWUJK1fiPMnMJh4V
         r/qA==
X-Forwarded-Encrypted: i=1; AL+hErHv+Gd3947W/vCP7ZoYdmAkCig8rgA4PfIb3HH1GFBvsomQSWJltTuSIfHqiZ3i01HILFl8jGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGooeXeatuiMaEO8OLEkeecuFqfuWlKvNSxWPiz+MCqFObzkuHM
	1gl1bV4rf24cZxDnBCeK0B5XHqXrnwudTqr3QtzW3K9rO1wqdIeltTd7Iad/EQ==
X-Gm-Gg: AZFdTZeU0n1msHpurOQkmNEbAqk6gemzxLG75RCHOAqdWrZjnIhORmIBmvVGDFiFIb7
	TcdeZxSRw6usNyPNjdhqkVRzqMHC6V8tA7YrTh9/DTJ4BArGAf3LnUC/hOegzlRZy8hP8o4wrgK
	YJRcL0FhCQYEILYTxU8EhoOLgnWcg3L+IAotb6jX43do6p/cN8NctVQwNstagPYCUG8uPXnFPKr
	Ke9JH8kAWexTNXp6g7q6fEx0RWh3TUV9D4PLDs5QKZTW31Zz3BqLmqsBOQcAHjAfnqQy9nsLe9G
	e2X5jNfKw1Z/22BDbjaTrkjztEytJpOVXQ2IaedTl+xVlO5WIXG2iZhifvx0b8ZxI/0SkALadmK
	ma2il2EfayX8wV7dv0KMmody8LJoPamQmLxPcAN0Ai0yIopRBHIlYIGhO+XKm9wJdWlnpaOW0GZ
	RLWiWcgXcn/CafVuWVOj4inGdYs2guLRO//owhOj+dhyAhrJJptBvtnrq9lUqbZ/9n/elqdEV9E
	qGYlGYgbY3+XsvSOeE/vFfHz3OfLhDqK6JJrxp5CtlkGRIU5yS8IVUEo/Q1MicCqDgh9svIxfMz
	+37Su5VPZgAdnC7Qw9Osg4VE6wj/o2WFp0vo2y9fxDWeimTinsXep3qzpWdq9ogw+0/loK+WMXD
	VHBUYFjCkd6W81nC7yngxtrN5Zz4AhyLoRT20
X-Received: by 2002:a17:90b:4c49:b0:3b9:a80e:6c45 with SMTP id 98e67ed59e1d1-3b9b3c4f62fmr9721047a91.5.1797863387690;
        Mon, 21 Dec 2026 06:29:47 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm11945034a91.16.2026.12.21.06.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:29:47 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] affs: keep the file system type flags on remount
Date: Mon, 21 Dec 2026 22:29:15 +0800
Message-ID: <20261221142916.6723-2-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221142916.6723-1-zwwe1f@gmail.com>
References: <20261221142916.6723-1-zwwe1f@gmail.com>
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

affs_fill_super() sets SF_OFS, SF_INTL and SF_MUFS in sbi->s_flags from
the file system type in the boot block, but affs_reconfigure() replaces
sbi->s_flags with the options of the remount.  After any remount:

- On OFS, inodes read or created from then on get the FFS address space
  operations.  A file written before the remount reads back with the
  24-byte header of each data block in its data.  A file written after
  it is stored without those headers, so it reads back wrong after the
  next mount.
- On the international types, names hash with the plain toupper():
  names with lowercase Latin-1 letters (0xe0 to 0xfe) are not found any
  more, and new ones go into a hash chain where the next mount does not
  look for them.
- On the MultiUser types, unless the remount passes mufs again, files
  that root owns on the disk show up as owned by 65535, and files that
  root creates are stored as owned by 0.  mount(8) passes mufs again,
  as /proc/mounts shows it; mount(2) without options does not.

Keep the flags that the file system type sets in their own field, and
set them again on remount.

Sashiko noted that a remount clears SF_OFS while reviewing an affs
patch of mine [1].

[1] https://lore.kernel.org/r/sashiko-outbox-277314@kernel.org

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/affs.h  |  1 +
 fs/affs/super.c | 22 ++++++++++++----------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/fs/affs/affs.h b/fs/affs/affs.h
index 64c5bae92fa3..d65f9dee9137 100644
--- a/fs/affs/affs.h
+++ b/fs/affs/affs.h
@@ -86,6 +86,7 @@ struct affs_sb_info {
 	u32 s_root_block;		/* FFS root block number. */
 	int s_hashsize;			/* Size of hash table. */
 	unsigned long s_flags;		/* See below. */
+	unsigned long s_type_flags;	/* s_flags set by the fs type */
 	kuid_t s_uid;			/* uid to override */
 	kgid_t s_gid;			/* gid to override */
 	umode_t s_mode;			/* mode to override */
diff --git a/fs/affs/super.c b/fs/affs/super.c
index 0957af26652d..4cdd0e850c63 100644
--- a/fs/affs/super.c
+++ b/fs/affs/super.c
@@ -444,32 +444,32 @@ static int affs_fill_super(struct super_block *sb, struct fs_context *fc)
 	case MUFS_FS:
 	case MUFS_INTLFFS:
 	case MUFS_DCFFS:
-		affs_set_opt(sbi->s_flags, SF_MUFS);
+		affs_set_opt(sbi->s_type_flags, SF_MUFS);
 		fallthrough;
 	case FS_INTLFFS:
 	case FS_DCFFS:
-		affs_set_opt(sbi->s_flags, SF_INTL);
+		affs_set_opt(sbi->s_type_flags, SF_INTL);
 		break;
 	case MUFS_FFS:
-		affs_set_opt(sbi->s_flags, SF_MUFS);
+		affs_set_opt(sbi->s_type_flags, SF_MUFS);
 		break;
 	case FS_FFS:
 		break;
 	case MUFS_OFS:
-		affs_set_opt(sbi->s_flags, SF_MUFS);
+		affs_set_opt(sbi->s_type_flags, SF_MUFS);
 		fallthrough;
 	case FS_OFS:
-		affs_set_opt(sbi->s_flags, SF_OFS);
+		affs_set_opt(sbi->s_type_flags, SF_OFS);
 		sb->s_flags |= SB_NOEXEC;
 		break;
 	case MUFS_DCOFS:
 	case MUFS_INTLOFS:
-		affs_set_opt(sbi->s_flags, SF_MUFS);
+		affs_set_opt(sbi->s_type_flags, SF_MUFS);
 		fallthrough;
 	case FS_DCOFS:
 	case FS_INTLOFS:
-		affs_set_opt(sbi->s_flags, SF_INTL);
-		affs_set_opt(sbi->s_flags, SF_OFS);
+		affs_set_opt(sbi->s_type_flags, SF_INTL);
+		affs_set_opt(sbi->s_type_flags, SF_OFS);
 		sb->s_flags |= SB_NOEXEC;
 		break;
 	default:
@@ -477,6 +477,7 @@ static int affs_fill_super(struct super_block *sb, struct fs_context *fc)
 		       sb->s_id, chksum);
 		return -EINVAL;
 	}
+	sbi->s_flags |= sbi->s_type_flags;
 
 	if (affs_test_opt(ctx->mount_flags, SF_VERBOSE)) {
 		u8 len = AFFS_ROOT_TAIL(sb, root_bh)->disk_name[0];
@@ -534,9 +535,10 @@ static int affs_reconfigure(struct fs_context *fc)
 
 	/*
 	 * NB: Historically, only mount_flags, mode, uid, gic, prefix,
-	 * and volume are accepted during remount.
+	 * and volume are accepted during remount.  The flags that
+	 * affs_fill_super() set from the file system type stay.
 	 */
-	sbi->s_flags = ctx->mount_flags;
+	sbi->s_flags = ctx->mount_flags | sbi->s_type_flags;
 	sbi->s_mode  = ctx->mode;
 	sbi->s_uid   = ctx->uid;
 	sbi->s_gid   = ctx->gid;
-- 
2.53.0

