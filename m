Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744894;
	b=ECaIlksvsnp68YtYxhEb13ubkD0kcvCBiNKaJK3hT0Nvn028Nt5Zr7eyYQ9nzSi2mVvW
	 fIG1DORUTxmZyjaUuErMe0ufVt5WZAGszRIOnExbFhNXeLDsAMrpHcL+KVDsNQY+oquuf
	 N01tQyiZSOUOlZGLJ1PuB28RBXly4c2oACLiXVdKFfHJ3weAWGSZZHih+uVEC7O3EMrWY
	 uhrEp310nHmouHwxhYs5JXrSaujpGerjN9QOJHTDNMEx6zBqigWmwpyreheYqekMtqPrE
	 uREyGI8oaFEHD1a4nj4hnvFcdcJcn2sKAgKISFLhBde/QeOOY4PYjRvl8GFWEOvvPOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fKK4sq0lwh4NHZlYKr78CTtOLb7gqLwFCRv7URFU4vc=;
	b=FQ4GfLlAvmoZkgH7f0lqzJO3KN2HWVJVcKCSO6Zcff5fpzqDCrl+JW/fHyZuAEa4ONGP
	 +5j88KE34AhPqJ/e8RZbNJfqsk3FyCpavRc2fUPDMQFyAuwLM0FWvbGxYzY27HdR1KmR4
	 JCHESBmm4eRDWjXQaqOeF7TzudKZ2eiJ6YyOaTZ/pN9fmPVaxB8PdoIK/IHrKBQb6Usi3
	 WoL7aMvUJ8CAKI1CcTUIjaYr+OjYTU29Xds1l+SaKKa1cKUfm5cerRipHLwVPyoXSm1jd
	 ZT7EFevh2xMsf8uCnlDyQ/kvt3teZoO9AvgUOOt8WYrM8ijTJHhByuw/MebMiEKfPPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKaBrhU9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33799606A31F;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lKaBrhU9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744894;
	b=VggeBhmhm1fJhwQ66xzHPCmWQRU+9bzxKOcRQPTegenUJU1rPsLNPrChBGHxTr4OznCS
	 aHwPR5IZQCr0gndINLzsxWF21sS1tncAazbliF9nzLyE8cn8D0XtBM0NyGZjSIhdK1y4q
	 3u17qvgcdKNVWq2h3oStTNM1+XxUvMG1m4kwBJwOeveZLD2HXPXmKZ03FXayMOevDZWFN
	 6Yc6uwyVVEe5iaIM7hmT92+Ypd7eh5zAEdPCKUd9UcXlOH9vsATYT7hEuHNJQ5+jmjehr
	 he57qush0Q5Cd5OlMpWYfrv8/y9wMkXo+b/fptOpAxi7lRIvTN4+1X5jKCoLqPm3QDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fKK4sq0lwh4NHZlYKr78CTtOLb7gqLwFCRv7URFU4vc=;
	b=b013/RV/nVGkiSMTOwgqMTGbWERxKnTanK3D3r02YCArgVoGBOTXDTcUJTs8IX6BsGZV
	 WUGGumWB5vMuVTfV4tfM4p+wWHbq11hBNfvU3UaaPs4e2g6yBppfMF0a6fUFcVME2DI+u
	 YHqVhcV2rzCfRl+Syr110CssIVMVcPjIcvC4dwsCXG53KWBILDhZYEr8vYKuP2rvDTM2e
	 TBSnc2avJHAil2psXyc7C/QdeOpsZ1NxzLulCXJsajTLjRzatdepefWUN6Roa+5VmOMHJ
	 yMQUPkldLPMYmvOcl4LHIvetGpEKmDhb4DO6M8O5fuWH1GrOKVSPomi4z42BY41Q2FQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67F391F000CA;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744893;
	bh=fKK4sq0lwh4NHZlYKr78CTtOLb7gqLwFCRv7URFU4vc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lKaBrhU9GglheeljO7rIv2EqtaqchHXEzeCHOZ1DEkrFBA+Z8kpWz0lLlqJPIiD5b
	 QChyLg6eTXDLAInbi6wDf5bDJroK/F0JR2QgeafUukTReQk8Yc4LXNIXqfD1JB0aCi
	 kM9hPeBG1YsNplQrl1eC1HTdkOPy9VZcaUyIZ18M+abwZa1R/Q7vbIxeQsRVJchtuN
	 HMv0p8A7FWOeiV8YoQuzEMpm9dMte33U5oQLVhs1+ST0989eCQdND/0glNFPQSJek4
	 eMHtFqMy6JApAL2cJmqqRFaIDgoD8f9qrkQVPcgMXpuLiY+Cw7+2KKjrojDdKjI6nM
	 rla9z7BYTzqNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED15054E64;
	Thu, 31 Dec 2026 19:21:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:30 +0100
Subject: [PATCH v8 1/9] ntfs: keep metadata folio reads out of filesystem
 reclaim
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
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-1-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3165;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VWjRdfT4BSMnQCu+xp/Yt8/AMfUmgnqdiRAAuAXAy2A=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1VZN0bzXC7q2rvgjnRT+zJ2p88G9y8KKj34Eb1jcl
 7ntkRxLRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbCq87IcPuFZaj/g1bhrpdm
 Tf/VGYU5PDbmaSq7y3wVUp42r3V9LcMffv6CSPndj7/OePv0fPQndhmh78suxR5Y/PXONCW76yK
 HOQE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_read_metadata_folio() runs with an mrec_lock held, for example
under map_mft_record(), but allocates the folio and the bio with
__GFP_FS. Reclaim from such an allocation can evict an inode whose mft
record is still dirty after a failed write, and ntfs_evict_big_inode()
then takes the mrec_lock of that inode. lockdep reports this lock order
as a possible deadlock.

Run the read in a memalloc_nofs_save() scope.

Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/aops.c | 44 +++++++++++++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index b03d5f647e1..f8a3b993ab6 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2025 LG Electronics Co., Ltd.
  */
 
+#include <linux/sched/mm.h>
 #include <linux/swap.h>
 #include <linux/writeback.h>
 
@@ -311,19 +312,8 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
 			ntfs_read_iomap_next);
 }
 
-/**
- * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
- * @mapping:	address space of the metadata inode or block device
- * @index:	page cache index to read
- *
- * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
- * so a fatal signal cannot fail a metadata read in the middle of an update.
- * The caller must not hold the lock of the folio at @index.
- *
- * Return: the uptodate folio with a reference held, or an ERR_PTR().
- */
-struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
-				       pgoff_t index)
+static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
+						pgoff_t index)
 {
 	struct folio *folio;
 	int err;
@@ -370,6 +360,34 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 	return folio;
 }
 
+/**
+ * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
+ * @mapping:	address space of the metadata inode or block device
+ * @index:	page cache index to read
+ *
+ * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
+ * so a fatal signal cannot fail a metadata read in the middle of an update.
+ * The caller must not hold the lock of the folio at @index.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index)
+{
+	unsigned int nofs_flags;
+	struct folio *folio;
+
+	/*
+	 * Callers can hold an mrec_lock. Reclaim takes one when it evicts an
+	 * inode whose mft record is still dirty, so keep the allocations of
+	 * the read out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	folio = __ntfs_read_metadata_folio(mapping, index);
+	memalloc_nofs_restore(nofs_flags);
+	return folio;
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio		= ntfs_read_folio,
 	.readahead		= ntfs_readahead,

-- 
2.98.0


