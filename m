Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944369;
	b=0Pa1j3pGQ8TFNzNRRe3FOkk+M80t/2vXdsTWjzz5lb2WgMPANzkrXQFvKy72LZHdniFp
	 wmCbU/Z7pDmemMVUSVKKYAu7NNeYF/+4uA3j9BIpvF9NFTdFh0AbBceQkRLgoYhtgUITN
	 6prgSxUP1OgvwR5i6WONXetbwlQOK+ZR3UDrzDgLnH92xDN5oMeSdOIc1rfcxR0NEOOi6
	 F585HBoGOWMwAPDBoZqwv4Sw++szz28KOYrqEaXQ9ZgTrLFsfvXhBKv5TxWmQurS17Ah8
	 BuJ1qwiTIXj2SFjNcumlwo7HtID5aAp+YWt7Qz3aSMwqg9vUHs+9HECvDhZ/6FYKBWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944369;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jWUqvB1TcD8pcyuvHu/j67lYG3fkca5DRVCbiP3Ufoo=;
	b=H4vrPmZckeVVAy3VRXzHlh/YaSbGwJWEtMj5BBfYgHSrNdvRoJxsf9N2OHa8VSCp67V1
	 UyqFWCrqgXgYeRwWVfPNw54w/9/wqp0a9J9CgCqvILALdjllBOvARNHncF2chhG2QSvDy
	 h4gwD2rkY4AY8ZIMS5a/dDZlWwsWw/5U6akDyNf4IE40pBZvXucqB+IqKJwrz3pfOdk3F
	 wuMCUoZgwcvcdC5/MXefj4RulAD5JSShxndeFNfHSumGwplRrZoRJLH3/QAA5TBmK1Xtg
	 zF/QhCd61kvND3PONaW2KDiq8fUutVlH9CY+u/lihIodFCVU5OjWCgx3mC5vj1Dxjwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYWkdgwr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E23606A686;
	Tue, 22 Dec 2026 12:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYWkdgwr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944369;
	b=KoKSKo5s9juxmu+1UpA0SaE3sWMQku+vVMQaCRvGK3tZsHKWsOvfI9OYWdRZ2kNdleSG
	 FyPmaL23POKaqcD7cGYnF2gXVOBPZ420I2jOUDNghE+pDNA3enUpCP3WSiEZ3oNG/QWzi
	 t4+pv76W2t7L8s1z2qGfchRWAfc5X7tfUUDslHrDPcEamYHOh/n/94g2yNk96fpOV/BPi
	 dVo6UiwH8srDLBOcNNXMTlVD3am6InkKVDriqYe2ofTTUfWwV/STR2spQVFN/2+1WznLj
	 i1OSp90sIvPcyYKinauz7z4W4VITLQnAvK5FFcctdOL2P+zxQqM8K71kIopucLrXnTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944369;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jWUqvB1TcD8pcyuvHu/j67lYG3fkca5DRVCbiP3Ufoo=;
	b=iUOClHJN8B57JQu7+2OX7AcXo7vUKj5uln5z3yLvwz12hB+SbKXLBXxZTguvCBFDnRIQ
	 bEdGobH7Z1mWvlHEMiPwGbwHNzq7wdIDSSB2gmS4I9TGHv2iJAWEsy7Pk2KoXhGVCp6ii
	 V/tBeUc9UHAuYCMaYfA7QcAZTcHRP2QbuDPFSubs/bG2CL5HUXR++olpczENS4lcgh7+y
	 7V2RuH0qjXiHFUR8T5Ooi+Xtw202eHx8fXBaZ70upMmrMSH41GX5MJX60Kb6gTmXe1m2s
	 D71yFobLsJPQqQkhtloChgUvo/YtwGw1aYMuEu6ckMFv4ApOwI8XNOo1BqbCEhGHOFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2445A1F000DA;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944369;
	bh=jWUqvB1TcD8pcyuvHu/j67lYG3fkca5DRVCbiP3Ufoo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cYWkdgwrYo7NbSGTh1qmq5FVVYlN/kTD9eATrTuU3pQkE9hVSRN+MHOV67UL7ENm5
	 D1t1ZVNgpwGzwWTkJABOKTN5IAssypnF7wy2L6oxjLeUiMY64tUNqO5jWG94xBMMoC
	 A0W1wF0cgkdRn8fFeZm/dY7M2vePk+sslZZfQvim3f6k7DJi/F4L+JbRYhNZTbFfii
	 SlAeqJao0Crd4UV9cH5dLJx7iPCObqsHXtddr8naVB8cuTWeUgUaoaXqfh5ns46DqM
	 GFmoZ+n8X0iHysBYeBui+VK+5NL0TSpkLmXQY25dPfeoop8hnAvFo5XwppGYBXSAYz
	 cdRSXTGYZK6dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9ABF567F9;
	Tue, 22 Dec 2026 12:59:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:27 +0100
Subject: [PATCH v7 10/14] ntfs: restore the runlist when a hole punch
 cannot be written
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-10-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3920;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=a8TBT69mHfEZOAvjScKaChV07xwGP0NpOvfIA3P2Y0c=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEvVAs/PfHA68n9tYZOQvMW1Rq/CyYwLeNy59Puxt1
 Bx32vViRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYyeQvD/7QbGqf8Qvl5ueLO
 3qmTmHV6Y3/43+1OlVOuxztInAn1ecLwzzzr6+1jT3vKv6372L8wfvsc+XnbVqc80jjx89muh4u
 8lDgA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_non_resident_attr_punch_hole() punches the range in the in-memory
runlist, frees the old runlist and only then writes the mapping pairs.
When writing the mapping pairs fails, the runlist keeps the hole while
the MFT record still describes the old runs. The caller gets the error,
but until the inode is read from disk again the range reads as zeroes.
After that, it returns the old data. The same happens when
ntfs_write_cb() writes a compression block of zeroes, which it does
by punching the block.

Reproducer (fault injection): punch 256 KiB out of a 1 MiB file with
fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE), or overwrite
64 KiB of a compressed file with zeroes, with /proc/thread-self/fail-nth
set to 1, 2, 3, ... and the file kept open. Then read it with the page
cache dropped and again after a remount. On ntfs-next, the punch has one
fault site at each cluster size tested (512 bytes, 4 KiB, 16 KiB and
64 KiB) where the first read gives zeroes and the second the old data.
The compressed write has one such site with 4 KiB clusters. With
512-byte clusters, where it covers eight compression blocks,
8 of its 41 fault sites leave the file different in memory and on disk.

Use ntfs_attr_replace_clusters() from the previous patch. It keeps
the old runlist while writing the new mapping pairs, and frees
the clusters of the range only after that succeeds. If writing the new
mapping pairs fails, it puts the old runlist back and rewrites
its mapping pairs. If freeing the clusters fails after that point,
the error is logged and the volume is marked with errors, but the error
is no longer returned, since the hole is already in place.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 43 ++++---------------------------------------
 1 file changed, 4 insertions(+), 39 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index d6523785399..f22915b613b 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6137,11 +6137,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
-	struct runlist_element *punch_rl, *rl;
 	s64 end_vcn;
-	int dst_cnt;
 	int ret;
-	size_t new_rl_count;
 
 	if (ni->type != AT_DATA)
 		return -EOPNOTSUPP;
@@ -6150,45 +6147,13 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 	if (start_vcn >= end_vcn)
 		return -EINVAL;
 
-	down_write(&ni->runlist.lock);
-	ret = ntfs_attr_map_whole_runlist(ni);
-	if (ret) {
-		up_write(&ni->runlist.lock);
-		return ret;
-	}
-
-	len = min(len, end_vcn - start_vcn + 1);
-	for (rl = ni->runlist.rl, dst_cnt = 0; rl && rl->length; rl++)
-		dst_cnt++;
-	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
-	if (!rl) {
-		up_write(&ni->runlist.lock);
-		return -EIO;
-	}
-
-	rl = ntfs_rl_punch_hole(ni->runlist.rl, dst_cnt + 1,
-				start_vcn, len, &punch_rl, &new_rl_count);
-	if (IS_ERR(rl)) {
-		up_write(&ni->runlist.lock);
-		return PTR_ERR(rl);
-	}
-	ni->runlist.rl = rl;
-	ni->runlist.count = new_rl_count;
-
-	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-	up_write(&ni->runlist.lock);
-	if (ret) {
-		kvfree(punch_rl);
-		return ret;
-	}
-
-	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
+	len = min(len, end_vcn - start_vcn);
+	ret = ntfs_attr_replace_clusters(ni, start_vcn, len, NULL);
 	if (ret)
-		ntfs_error(vol->sb, "Freeing of clusters failed");
+		return ret;
 
-	kvfree(punch_rl);
 	mark_mft_record_dirty(base_ni);
-	return ret;
+	return 0;
 }
 
 int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bool keep_size)

-- 
2.56.1


