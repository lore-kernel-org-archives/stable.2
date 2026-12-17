Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497432;
	b=Elc7Nozxl8y8rxEvp7qNXNDDhd37uJgSbSg/FfDZra9IIV7lbM5LdFkOoJredPxpb9jl
	 piNzxgqJstCyTik6IvYd3+9zrl88BphFpRf/LLhHt1311n1Daxj3Q/HXZgDkGWsY80yjE
	 rikBrAJMwIJuyrxOnOnRckpOvIBcx0dYn+ljxqrtmRaPl+ewAzr8oX9SUpVl53g31WcJO
	 ktqJyjxxnzAm6jNYNp5gO17J9Cr8SzaR+/srX8PrbuHUSOIxlFsEY+mAksPO3SW9w4PH4
	 GlmgwVcGSwHbJYU+MxYyZ+LTQQ1SOt35SKvTzhX6Ga/838LdrjIbSp6MaR3sneUm38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
	b=Zr3JxB4nSwfMezJRyHLKOYE6bK5wgCMDvULYnEHdPhG2HuP9uSJvAFDo15oSuUJFJpr9
	 /BFQKeH2g/qPsfhu0mn6HylIqdpre7I8XTEIrTkukB3jpD1BF7FaP0/l8F2q/r8JF6QAf
	 sAJz5Nlj/dTwDwDpP8GSP3p3K9gayMnZ1CYiF/tK74/oQN6ugnX40wQMZ4jU53JmXx6fB
	 0Y1dWw397X2fotTPJkeJ8T2ECd6zXV8gbpu/qjw+Eo6t4a+sKJVNASzbyotWEltHOqx97
	 9bAg8t3fEMwi98mYMGuRW4cMdHkZnQ9jGszV1B93WdmF4zUQFWfpezMWAWHHSYr4iAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCO35AjH;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68911606A682
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68911606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCO35AjH
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b7839816d1so704606c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 00:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497431; x=1798102231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
        b=FCO35AjHeWf52yJSG1o0FtrjzxCjPVZwhiV4BvqZ56BJby08YV/1cTaYae9rGuq0pS
         EEs3qJTuAmwkEk0Mgq/R57umFdZTJPz+LgdH4I8jRoUyjCvKvYjqcQkdXd2IJkxcHhQo
         RYq5b5pUYwdoogUNI34zMT1DrntyeIDCL9P9Eg3mR/mhba82cb0v2Gg1pGXFpQ9WcRJ4
         /mG5b7NechBGkvcOnFZ2Zu5qh/datghRd1ybVK+GPwMxAgJoEheS8fqZRiaSkQ0UGCuh
         yKva22vgQbWFPpqan4tb8KZ6yJhP2W1bomiyAPiKQZk5gQGSe7o6NihLj46qhZCW4CLN
         4vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497431; x=1798102231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oqPIJdNfAuD4ncCwBcLHhJX5WbOz4g4Z41+8+rGjSKk=;
        b=BrZozfnaazxU0Mz8FABcQ5yeFCTN2eSzEZYpjUZORtZ2qegkkziwk2tClooDyxijzT
         tbH55AbRAMpbRYZRArO2Hs/oXUgQnvgUUsqJcP1fqA+EJBXdjwznpXk9HUnkq7IXVoUC
         xeq4/Rt4T6Y5lAAFUGEdhE1VPeWAUtAnDN9gAJmv9jm7PAApzy3U5SNBP77z/u4pahMR
         7Y04VhjZeQdBhNwkqzqybmLZpoGke5yYYhF1wR2Vj023ImOhEDWCi4viDYx8D/7CSV36
         QOWf+ue3FxzRaL3FBsALBSsEzDf632nCBaN3wCzP94K9ka2Vjx2hmjlUtbW8PDViX9I6
         GVJA==
X-Forwarded-Encrypted: i=1; AL+hErGje10DCICIPCTs6rKvXWatoK10n6GnRpHEekchxMxGDwa5+q540/fklsruJCkfirhg4eSV50Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrqHzHxQ2MJ8vhn0bNqEMcxrGPEnQtxqrmrmDvLQ9//Sw7hGbh
	fv1gcSjb2pbHHcAUjkaJDHasXkJSXyiCOuc3rbTQPXGEdRht/cLzaUaF
X-Gm-Gg: AZFdTZfivXP8l7ZTeT7YL/eIIpnrMQUsNL8jszoX+fVQLY6/dOJMtVBXKXYjxuhHkPK
	/FV2mcX7AfJO2R32ieYqwM76CMcG9JJEqIQZkqRLZ1VDxXHYkf7SERJGnC0mCzRatuQiYXTbs0H
	yr4yUG+93/rYOiWoC1fcwdoPyEzqkpUxiBedxx0mn5xwvUS0D1j59TzdGGmzbSg1MCUXqzcn6Xa
	YH7NaA51vyNhVRbcrEFqd4u6oKLNYaZVvZp1C96rNU7jNnYdEwAfKhyQ55+i0SGgcJ1cmI2Y4Xw
	T1O8wKHtkdljsZ5g+spFlTeKl9dFoZfaUzY5sx8JMASBQwBldS+uLV58aKHdlXF/uJ4Jaa24L7z
	vAo/Dx++QFtSjUwEm/l9WxWe96RHsztEi7oNME5wNMAW2i1OfIzUPI/JZdEUseUmOMv995Pv81Q
	oTo0qRZmtIFDuMFiB6iUOvP2NbDzzPnB0iJp+uqdtFI3lUhgTu+1UfgcluRWa776nXoBgT1BWbW
	FNHR/Tre8TS1BZLSypPqb0AmRIN5K//scktjVOX0VXclRH8OiJvVyN6dzTvufKKuJXIEg9sulrL
	c8ju4Pz3Ji/YsSpJsT5v13UW7ie+vJIxDsVxTmMOthme8RQgQcue9/yjJPBPXRY7KCDVShMcfXJ
	cVR5UCQl0kF4I2eJf33KJGrq32zMURVTAfiKofxBSmDckDj8o
X-Received: by 2002:a05:701a:cb8c:20b0:1b7:78c9:68b6 with SMTP id a92af1059eb24-1bc0acc866amr1056563c88.12.1797497431340;
        Thu, 17 Dec 2026 00:50:31 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm16785457c88.14.2026.12.17.00.50.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 00:50:30 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>
Cc: Qu Wenruo <wqu@suse.com>,
	linux-btrfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] btrfs: tree-checker: reject non-dir inode sizes above S64_MAX
Date: Thu, 17 Dec 2026 16:50:20 +0800
Message-Id: <20261217085020.68640-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

check_inode_item() currently skips all validation of the on-disk
btrfs_inode_item::size field.  Because VFS represents inode->i_size
as a signed 64-bit loff_t, any non-directory inode item whose unsigned
64-bit on-disk size exceeds S64_MAX becomes negative when loaded by
btrfs_read_locked_inode().

For a regular file, this directly breaks the buffered write path:
during a buffered write, btrfs_dirty_folio() compares the unsigned
u64 end position with the signed loff_t i_size, converting the negative
i_size to a large unsigned value so i_size is not updated.  A subsequent
call to pagecache_isize_extended() then triggers its signed
WARN_ON(to > inode->i_size):

  WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x248/0x3b0
  Call Trace:
   btrfs_buffered_write+0xf82/0x15f0
   btrfs_do_write_iter+0x6c2/0x8d0
   btrfs_file_write_iter+0x28/0x30
   vfs_write+0x610/0xee0

More generally, no non-directory inode should carry an on-disk size
that cannot be represented in a nonnegative loff_t.  Reject such inode
items in check_inode_item() with -EUCLEAN while continuing to exempt
directories so legacy filesystems with historical directory i_size
accounting errors remain mountable.

Tested on v7.4-rc7+ by flipping bit 63 of a regular file's inode size
in a freshly created mkfs.btrfs image and recalculating the leaf
CRC32C checksum so metadata csum validation passes: unpatched kernels
reproduce the pagecache_isize_extended() WARNING (3/3), while the
patched kernel rejects the corrupt leaf at read time:

  BTRFS critical (device vda): corrupt leaf: root=5 block=5242880
    slot=4 ino=257, invalid inode size: has 9223372036854775820
    expect [0, 9223372036854775807]

A matching legacy directory underflow image (0xfffffffffffffff0)
continues to mount cleanly, and all CONFIG_BTRFS_FS_RUN_SANITY_TESTS=y
selftests pass.

Fixes: 496245cac57e ("btrfs: tree-checker: Verify inode item")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/btrfs/tree-checker.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index a2aa4013e..70b3fe31d 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1287,11 +1287,6 @@ static int check_inode_item(struct extent_buffer *leaf,
 		return -EUCLEAN;
 	}
 
-	/*
-	 * For size and nbytes it's better not to be too strict, as for dir
-	 * item its size/nbytes can easily get wrong, but doesn't affect
-	 * anything in the fs. So here we skip the check.
-	 */
 	mode = btrfs_inode_mode(leaf, iitem);
 	if (unlikely(mode & ~valid_mask)) {
 		inode_item_err(leaf, slot,
@@ -1319,6 +1314,17 @@ static int check_inode_item(struct extent_buffer *leaf,
 			btrfs_inode_nlink(leaf, iitem));
 		return -EUCLEAN;
 	}
+	/*
+	 * The on-disk size must fit in a signed loff_t.  Skip directories
+	 * as their size accounting may be incorrect on older filesystems.
+	 * Leave nbytes unchecked for the same compatibility reasons.
+	 */
+	if (unlikely(!S_ISDIR(mode) && btrfs_inode_size(leaf, iitem) > S64_MAX)) {
+		inode_item_err(leaf, slot,
+			       "invalid inode size: has %llu expect [0, %lld]",
+			       btrfs_inode_size(leaf, iitem), S64_MAX);
+		return -EUCLEAN;
+	}
 	btrfs_inode_split_flags(btrfs_inode_flags(leaf, iitem), &flags, &ro_flags);
 	if (unlikely(flags & ~BTRFS_INODE_FLAG_MASK)) {
 		inode_item_err(leaf, slot,
-- 
2.53.0

