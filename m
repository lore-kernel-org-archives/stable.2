Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297235;
	b=B4rEI5W7HTuiZLVQfLAG88rJQGxV6pBwa4vR1KF1xkEIBouSPYCtQXWVV/HWGff7nlcX
	 dpQ398FZ2A8Puj6XBK4ryyZn29sXnkzP4xgYKbz0XLrVaowEwlBCRgN5UU/ncO6dlvHA1
	 0eirYD7+zhGvDo8+krMzqSss6HAAW1xHUMwS8WTV0Qh+f6/OBRTWsHtWG5HG2ytOseAAj
	 YEEUPj7e22Ys4C08+irHGBxqIakEUQ4vGuSKXlHgXtTvhS0qYMQm6+Tim7mSQW7AD7c/M
	 SAqy5b5Sn1Qe2PG0mn+ZRcn1U6lo6jREVKJhkcbfgvGkNCeuS6PiW0da9lmWQz+mEdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wxUQoQI29bS3YE2k8DkcMlPQVGWEUUwM2DFuhYEIQa0=;
	b=Gonx0S6ZcIIESEMG9OValdDBq4ya+uvmhgqrlbXwThMfQxbMo743aDuQoqb3uBzg4xUj
	 Lwzd3lbpycOtiSDcyiItfgUppltfnJJE/z7extDY6F4M7NoFgiZ5mMLKAMb2WWGiIvELB
	 n9djsjWPz5FF48tJ96evuyXGYnSbpfY3eadgT3GdrqQmFsM+Ixc0JGdtMkaFew++lxKs7
	 rQwDof2EIkFfTeLkHP92YxLPC/EwxrH/xRrcposgkJt9oaHGr0GCo61gYvmV1d2OEqF7U
	 ezOt/JmzvhvSSOzrUp+MVaHK+cKA2M2ff+bLtWe998qywtyGb7g9TUWjURLT561azug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR7JTu9A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB08606A324;
	Tue, 15 Dec 2026 01:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TR7JTu9A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297235;
	b=jsBiAkbKtTM6eEC3BRj500fZsBLnkLMoEm80OIr1BfdR7DYzxqttCDDVBbR0HsLdWBO9
	 ZyZxkBCKpxffIgb5YsDze9r6/giFBpxsfyoZ9ziFkKBngLJpOBiddTzRBMPh9znbeqCCC
	 lDdSESDrD/PpZzIs8ZvE6HvFdvPIkz/Qui9m0TkdgqAUjNo6LQHjKk/QGf6O7Zu9aRHpT
	 GALYkWGUX8oaxD3z2bUbweC77AJtQqLGEetB6RLv4rsdWO/lSdpknIdRFl+qryuioKORM
	 a66iDr29SEhGiJ1R76vZeKsOzRuZ6Gg8AkUPMswofLW9AEBctaFCmH1F5lUtO3KtFoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297235;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wxUQoQI29bS3YE2k8DkcMlPQVGWEUUwM2DFuhYEIQa0=;
	b=NMILpAymQL8/G0E3oQ8jmfn2VJ0u/NSVD8FWRajhBJJUfB/ZhkYX00WB1hxdmFlacs3s
	 xst7S2xeQ/mqU8FrMjxme0XpZOwERl9+7AP20hmr58tR7Ou2LsD27FN+NP3zheDkDTHsh
	 Au5y89LmXN40q/Q1Z8kRG20rlAhsekjP+gIiyf/xAbDfADyhk3gm2UuKTqPySZJbypAY6
	 PBMPgbDUbn0euPyvdLt4zbplRQFwSEliarQBGXKTGW/n9rviqpok0nrqFbcGHOfYPbGvO
	 2QJOp1cWPrg1M04WGPt8l3qa+K3oYCwbpzB+8R6gtQ64uIjJ3/V2a3gkWyn7ljB7HfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ADA281F01565;
	Tue, 15 Dec 2026 01:13:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297235;
	bh=wxUQoQI29bS3YE2k8DkcMlPQVGWEUUwM2DFuhYEIQa0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TR7JTu9A1WvO6iVNvMwl+/HR+xZvsqpKcNseBPYXbSBdz9IIpvncTw7ijJCKdiyoX
	 iFcAER2u2tKqExBYEbhCv87BpQsJepKiCIxwf5z71w6go1iucFY7uO0ef1VtOAKx/Q
	 QpM3whzdfMCz+MOKi3XJSbzRy6eMpUfubA6iSDOPMDHYYKzkXgrlhaxK7ikFPUj3lD
	 0dweC7Ynut080Een3uYY0Xe+FogLAZDRnjrnIpiwk9rWsU/nW/mq0xQWTH7Hex7IPr
	 UKHXoB6o7ftB18wmgi+RCAnXPaHyvq9caX2uVTnu7Zsr2m2921Dmj+XruHREs4FOwh
	 FC3y5PaKyRkDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E8E953E64;
	Tue, 15 Dec 2026 01:13:54 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:54 +0100
Subject: [PATCH] ntfs: zero the clusters fallocate() adds before the
 runlist shows them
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
Message-Id: <20261215-ntfs-fallocate-zero-v1-1-6f331bc982b8@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2olCWky8inExwGAxBAxQY2x6d
 wtdvp//3gqFs+cCt2GFzB9ffIo7iNMAZqb4ZPR2Z5AXqYQUI8bqCjoKIRmqjD/OCYVUZAVN05U
 V7OY7s/PfXr0/Di6LfrGpLdUemgqjzhTN3CY9nnvXcuhlPPRt+wPE3rozoAAAAA==
X-Change-ID: 20261214-ntfs-fallocate-zero-126ad1a557e6
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3873;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=jcdbaXlto4VI8OWAY1Mo5tz27NvW4THSjveOmriMet4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKYGTl903uawXdPvfoktb9MsuTj7Ds2RuRNMHwzCfp
 EWK5c9+dpSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAir8wY/srPZL4+m2f//yTW
 df3neEIlHLIkuRPyNT9eXhiXmdsQoMTwP9vnmK3wvam91yqm/f/ukKe7mD+f2/vSnBJ22biynAB
 JHgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_fallocate() fills the holes below initialized_size with
ntfs_attr_map_cluster(). That puts the new clusters into the runlist,
and ntfs_attr_fallocate() zeroes them on disk only afterwards. When
ntfs_dio_zero_range() fails, fallocate() returns the error, but
the clusters stay mapped, so reads of the former hole return what
the clusters held before, data of deleted files.

Pass zero_new to ntfs_attr_map_cluster(), as write faults do. It zeroes
the clusters before it merges them into the runlist, and frees them when
the zeroing fails, so the range stays a hole. The zeroing now runs under
mrec_lock and the runlist lock, so fill a large hole in steps of at most
16 MiB, the limit writeback uses for one mapping.

Reproducer: fill the free space with a file of a marker pattern and
delete that file, punch a hole of 896 KiB into a 1 MiB file, and make
the device fail writes (dm-flakey) while fallocate() fills the hole.
fallocate() fails with EIO, and then all 917504 bytes of the hole read
as the marker with 4 KiB and 64 KiB clusters, and 506368 of them with
512-byte clusters. With this patch the range reads as zeroes.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
This patch applies on top of v10 of "ntfs: delayed allocation accounting
and stale data fixes" [1]. It uses the zero_new argument that
patch 13 of that series adds to ntfs_attr_map_cluster().

The reproducer is tests/ntfs_falloc_zero_failure.sh in https://github.com/xerrni/linux-ntfs.

[1] https://lore.kernel.org/all/20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me/
---
 fs/ntfs/attrib.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 9d09277bc31..8972cc55ace 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6328,6 +6328,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
 	s64 lcn, alloc_cnt;
 	s64 rl_lcn, rl_length, rl_vcn;
+	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
 	int err = 0;
 	struct runlist_element *rl;
 	bool balloc;
@@ -6406,7 +6407,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 
 	/*
 	 * we have to allocate clusters for holes and delayed within initialized_size,
-	 * and zero out the clusters only for the holes.
+	 * and zero out the clusters only for the holes.  They are zeroed
+	 * before the runlist shows them, with the runlist locked, so a large
+	 * hole is filled in steps.
 	 */
 	vcn = vcn_start;
 	while (vcn < vcn_uninit) {
@@ -6438,22 +6441,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false,
-							    false);
+							    min(try_alloc_cnt, zero_max),
+							    &balloc, false, false, true);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
 					goto out;
 
-				if (balloc) {
-					err = ntfs_dio_zero_range(VFS_I(ni),
-								  lcn << vol->cluster_size_bits,
-								  alloc_cnt <<
-								  vol->cluster_size_bits);
-					if (err)
-						goto out;
-				}
-
 				if (fatal_signal_pending(current))
 					goto signal_out;
 

---
base-commit: cad04a09878307248032c01c8185cba3acb342c7
change-id: 20261214-ntfs-fallocate-zero-126ad1a557e6

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


