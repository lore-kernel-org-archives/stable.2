Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134740;
	b=1MZKl5iMzNs3NDoK2WYDWkA9LaRcwcRytscQbs1xPIfAY1llToS7W8YLpw7zg0bp3mYI
	 6POnTyScdGVD23MypCqZMRzKbThJ/ZiuREvugPMGaDe9sni1D6JVAqkzYZrTKsgJimI6Q
	 NWZN0gH1kGfXVkj8Waux9zFP4hru/TzoxGjsTOXlL+F3GImWl+cU2V+/hamppku/V9E+y
	 OGTP9RBRHl2Ejb2QeyRKytzoIoEdnLDUgnv1wk9p5wRe3brT871jB1niuqcWIRRLN0F6V
	 pBhOJOMs9ImgxO3k45L4Qq2ZR9tIhhaFlP2K8ogbYVULJcA5O+yD60Eq1iNiu1bJDeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134740;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=L3S2chV7R67pc4lLJ95Trg0vl7MnbFMahQbxVqUxNW4=;
	b=znr0qXnEZjqG7D1+kYWyTEqauQ+wqtiHIHJ0yvDj5vz/xpTole/mCB6DaMBVZ1O4gWP3
	 RXOui6lC+4A84hsGd3Y8VbOKt0Gp76h/93s/t6bTeZCrME8YlOGy/8eg1Bd7uOkGUcS+4
	 8oky0FlQL6X+pcvaXlu5P52JUp5PJkCcyShfMW/Zhi7NxD399FQfI7SfZujGWamK95O0b
	 90OU04TciKp/P6Rs6WgfQ7x+lrowj0qCNk5r7pl8OBhIgVQxqZvRvSnuZm2inHLbCrwYk
	 4+ssZSxmD5lLMdRRjzIFED5gliCQUij6/yvNevjbq8i5/NdM8Q0xAZQjPd9LB4aFW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cyv0crXR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553D3606A31A;
	Tue,  1 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 553D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Cyv0crXR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=L3S2chV7R67pc4l
	LJ95Trg0vl7MnbFMahQbxVqUxNW4=; b=Cyv0crXRTbmgqRPMRhD0RXIy+I5zoG0
	sqbTIySziLfSNLB4mhC70CE5fWXH5sg/s/FAuUFgBXUisZsOSDoF4TT91Dn4EuHF
	4E2pliqY6XXl71Uhj+g6V0GfUtDphIhI8AG6qcxLhuGdTschOj3gFCVPmiWPS4m9
	BhGVJ4GNCY3g=
From: Shawn Shao <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] exfat: skip FAT walk for out-of-range readdir offsets
In-Reply-To:
 <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
References: <20261130065620.2178115-1-shawnq1@163.com>
	<CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.13150833826034690563.1796134695.8-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S9
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF47urWkuw4xGw4xXF1rCrg_yoW5Jw4rpF
	4vga45tr4Fqw1DWr1ktF4UZaySvF93GF47tFW8Wr1xZrZFgw10vFyIqrWYqr1rC34kWw4Y
	qFWjyw1a9anrGFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jna93UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QxfbWsO1yyjfAAA3O
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Hello Namjae,

Thanks for the suggestions. This version uses `EXFAT_DATA_CLUSTER_COUNT()`
when calculating the maximum dentry count, excluding the two reserved
cluster values included in `num_clusters`. It compares the original
`loff_t` position with the byte limit before converting it to a dentry
index, so a large offset cannot wrap during the narrowing conversion.

The check returns through the existing end-of-directory path without
walking the FAT. The maximum-offset cyclic-image case now returns promptly;
the offset-zero case still returns 48 bytes. The acyclic control and the
concurrent-create probe also return promptly.

Tested on Linux 7.4-rc4, commit
7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046, tree
194227446ae61b4971eea1b7bed06856fe3cc477, with gcc 11.4.0 and QEMU 6.2.0.
The x86-64 bzImage build completed. The reproducer, updated kernel
configuration, patch, and v2 console logs are collected here:
https://gist.github.com/shaos26/d4b02e7959f89c86725e379c1abb6a96

Changes in v2:
- Bound the dentry count using `EXFAT_DATA_CLUSTER_COUNT(sbi)`.
- Check `*cpos` against the byte limit before converting it to a dentry.

Fixes: 8534eb11ac05 ("exfat: fix reading a directory whose FAT chain is longer than its size")
Cc: stable@vger.kernel.org
Thanks,
Shawn Shao

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebda..a04f76e98f3f4 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -76,7 +76,7 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
 	struct super_block *sb = inode->i_sb;
 	struct exfat_sb_info *sbi = EXFAT_SB(sb);
 	struct exfat_inode_info *ei = EXFAT_I(inode);
-	unsigned int dentry = exfat_bytes_to_dentries(*cpos) & 0xFFFFFFFF;
+	unsigned int dentry;
 	struct buffer_head *bh;
 
 	/* check if the given file ID is opened */
@@ -88,7 +88,13 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
 
 	dentries_per_clu = sbi->dentries_per_clu;
 	max_dentries = (unsigned int)min_t(u64, MAX_EXFAT_DENTRIES,
-			exfat_cluster_to_dentries(sbi, sbi->num_clusters));
+			exfat_cluster_to_dentries(sbi,
+						  EXFAT_DATA_CLUSTER_COUNT(sbi)));
+	if (*cpos >= exfat_dentries_to_bytes(max_dentries)) {
+		dentry = max_dentries;
+		goto out;
+	}
+	dentry = exfat_bytes_to_dentries(*cpos);
 
 	clu_offset = exfat_dentries_to_cluster(sbi, dentry);
 	exfat_chain_dup(&clu, &dir);

