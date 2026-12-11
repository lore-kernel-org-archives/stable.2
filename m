Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796950169;
	b=RWDT1nQRH+On81VduCa8n+yVr26otFQFTUIELqzKpTRMzksaJkPDTfdw3oDgrvslRx4T
	 RuHjKlciPTfTMTxnL/IFiuxlttEBYlICQMdiO96txEOKeBMRE+HysOmkOOpjhkpeskzm8
	 dxkgpqIiMIGHKQLSyuNSAO+wYBEcWUeZwuYsB+2YbIUptcsNO0pndWN3OWZA3X2z9BXS/
	 Hx0kaHNUL/vL4RBReJoWEnpEVjCNwBU2mttVRtjtBh5JyGpdMVM5nNBHKvSRgS+KvCpmh
	 6wdkRRMHIQdwKoPtr4MDW6xIZZUyaPCBTDFDJQqeGwYkZJ1ThmpGlUq8P9UgZoyZbFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950169;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H5k2KGkB8/NVgYcRR5FS3kYdCBRSUPpgw9P/3sBJQQE=;
	b=kV7stturAcXxqrtxjwov63l9sVDl2+qDKSGxsIGFbauZ+6H7hgD9M/5XPKaVJEgyMam6
	 zjdhdFPpIxUn2UHNyzRwBpCM/cZTjXMqxG/XHANJXq6uDp9DqptnyNJYxyBrTMHeI2IKS
	 kwjbJ9U4lr1Q8XHsjzqk4x+I0M5Ku7Od2q9Ltv1O03zTeTExlpCmzfIfNf0e9qUYRJEUw
	 x14IhNtc+KuFPiQqr47lyh7OqIrFwbQWj/yPp/cmgQdXjLfZrlkN7WyQZzQBRxKdw3I0H
	 MzANhsNug/AUO5TMf+0Q/5Atc4OizJn8JLPGKs2yRm/38FjVy4f5HUM2cGksssxeLyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWEywBqj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DDB606A31A;
	Fri, 11 Dec 2026 00:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VWEywBqj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796950169;
	b=EE9X4K9zTC62W6dFJK6TqvgH2yr3YxVc/cOQh1DKxKdC+MmRkeuD4Jj7cbwoZ9Zx4Vcu
	 x0SdwzFnWQgFFR/Ds5IpsF/LZY11Wg9fN9IYh20hGTaszmkJgO2hYOtf1+L7NVayMZkJC
	 zUACEKqSybnCSmJKAMtl7cLff36y5H8x6MMA9toDBfj+i2zEcsNsj8GycTSgxuOAXSKGk
	 7eJ2Ns9cUvBMOcroBaHFZAFaqBc9fFuazFY98ChLFU050cmmtdUj4RKoGiHTpmkK6phEk
	 3lfxO70pP0PkePaH3JSKVHibAESCrnIrnyiCtNC5v1s2rJn9ymIjiQf2p8aCLNLZ5lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796950169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H5k2KGkB8/NVgYcRR5FS3kYdCBRSUPpgw9P/3sBJQQE=;
	b=BSe2UMcly4Em2evZuHa+X3gzJQRjORLy4NAObOCJWC0f15XJrgjwv63rC3NaRsJpvNWz
	 yU2nOpbf9yHMRptug7AQy6awl+iCYryqwava1pcERZUdTJvbkhbaqZvKVbicr1BXV10GN
	 tlHCrrXIdCPA5ebGLSQNcTDQqc7aGAwDZqwnsI8icpBmNah4X1xbim5Aoac4uj0z4nlBR
	 TWRmmGy753rjzFIeCFRDEsv+b4H2wzMuP1Us51cdTIR/F5VkJmYNHd1tYs9PFVJvfm+gL
	 VYDcV7384O34nrexh8q+BJ0tS0NrlA3r5GXn+XdQna5yyemFe64n57UokzRnwwASSEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 860941F0092B;
	Fri, 11 Dec 2026 00:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950169;
	bh=H5k2KGkB8/NVgYcRR5FS3kYdCBRSUPpgw9P/3sBJQQE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VWEywBqjOZTpRIGWAs9u3qzsQokgcKCO9hRZV0gbsXYMb12iI+o37M2INF/65eS5c
	 fvdo0LOQPjOACQ6RvdzYeydORvBxRgEzlzO3lJc/eM8NfAJb6nTIBwdDjfit+m/xJ6
	 4AIBsTw4VA3IlQ6kBPoxwmPUBBef0zZRObXwoPnvWHgd2stCN+N7pyye3jyHN9Qu+5
	 fj6FMFOVh2LGePoVzrGkEM7x4NK4nBePXrTTSacrrIjdwKkhCxc3fBtGAATn76pnjI
	 J4PnJa3R2N8+zFJx92QTaN6/bEmZe7DsRvITD66mT9Fnblx+6w2CQiIQzdPkQ5jkaA
	 UHeODm82uacCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6C2F424C7;
	Fri, 11 Dec 2026 00:49:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 01:49:27 +0100
Subject: [PATCH] ntfs: rename the extent inode slab cache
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
Message-Id: <20261211-b4-ntfs-slab-name-v1-1-046cfbb13253@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAyF4VcZuTa4VtHhq8gukjZzFY3SVBmMv
 bvrvPxDzjeDSU5icGlmyPJNll66hts1EEbSm2CKa4Nv/ck575CPqGUwtAcxKj0Fo+PQxfOhpc7
 DuntnGdK0mdf+3/bhu4RSofrBZIKcScNYT9Xbb6jKVGBZft4KbByWAAAA
X-Change-ID: 20261121-b4-ntfs-slab-name-d1bc8d730a82
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2622;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=DRLFqTRkijs6SjIPBNL1jFo/ZF3AsHozaEB2BBcxxAk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmxpj+n82uEPciO1xTL5nTP3RzS/VTzJb+hQfrD0L/P9m
 zI8GnYdpSwMYlwMsmKKLB3/b4T4hHz7tCxOqw9mDisTyBAGLk4BmEjlDkaGD2dlF/f62Hs9uuhg
 sf9D0BTXymyfjgl7d8UWKkWaT70Yx8jQXljw4ESAuPWS3ZNnXtl/1rOs1eZBZ3zzb3M197V9mx9
 yAAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs3 has created a slab cache named "ntfs_inode_cache" since
it was merged in v5.15. This driver creates a cache with the same name
for its extent inodes. Kconfig allows both drivers at the same time
(ntfs built in or as a module, ntfs3 as a module). When both are loaded
on a kernel with CONFIG_DEBUG_VM, the one that creates its cache second
triggers this warning, added by commit 4c39529663b9 ("slab: Warn
on duplicate cache names when DEBUG_VM=y"):

  kmem_cache of name 'ntfs_inode_cache' already exists
  WARNING: mm/slab_common.c:111 at __kmem_cache_create_args+0xb0/0x410

The cache is still created, but /proc/slabinfo and slabtop then show two
caches with the same name, even without CONFIG_DEBUG_VM. The classic
driver used this name too, but the warning came in v6.12, after
the driver was removed in v6.9, so it only appears now that the driver
is back.

Rename the cache to "ntfs_extent_inode_cache", after what it holds. Only
ntfs_alloc_extent_inode() allocates from it, and inodes for the VFS come
from ntfs_big_inode_cache. ntfs3's name is left alone because it has
been visible to users for years.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
Tested on ntfs-next 4c99144c5e44, debug build with ntfs built in and ntfs3 as a module. On ntfs-next the slab_cache_names reproducer [1] sees the duplicate name in /proc/slabinfo and the warning in dmesg. With this patch it passes, and the other fs/ntfs reproducers in the same repository show no regressions.

[1] https://github.com/xerrni/linux-ntfs/blob/03b1e1d92c03/tests/slab_cache_names.sh
---
 fs/ntfs/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 39ff56cecf6..c091825e2c7 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -3045,7 +3045,7 @@ static void ntfs_workqueue_destroy(void)
 static const char ntfs_index_ctx_cache_name[] = "ntfs_index_ctx_cache";
 static const char ntfs_attr_ctx_cache_name[] = "ntfs_attr_ctx_cache";
 static const char ntfs_name_cache_name[] = "ntfs_name_cache";
-static const char ntfs_inode_cache_name[] = "ntfs_inode_cache";
+static const char ntfs_inode_cache_name[] = "ntfs_extent_inode_cache";
 static const char ntfs_big_inode_cache_name[] = "ntfs_big_inode_cache";
 
 static int __init init_ntfs_fs(void)

---
base-commit: 4c99144c5e44ef57c3f620b0e0451f6e61780800
change-id: 20261121-b4-ntfs-slab-name-d1bc8d730a82

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


