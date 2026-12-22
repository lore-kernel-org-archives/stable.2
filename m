Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944368;
	b=zHpxkTqnYDUuDgMf11B1RjlFHg2Ktw2PfypLHiBtDbrqaluVXv4MVHsuLhoS1p7Zy2+B
	 nvh7gb6ZPuVvTwpCsdsvqZ/qQAi1XQZ3shY6tWfsAs2xicNuTiYMPROk/c8Y+BmA5AUjy
	 Jde5Vybjha4pHS+SHeUuUVnJiJ923CQi1yVCUmatIUPmAu8CboUo90h3cnBFPf6FaKLPk
	 37zcNl4A74OUG3XnBikkQHqfogqU254AteH19reL7ePBopCXoMu7keOGVAZM9X4Pn+K9H
	 lbo0bIsGS4OcSEd9Fzt0Ysle1bwv+u6dzN16H1sdZeX3y6/JSJHtqyOTBL79R/VtujA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwvzUR3LV5eJ40RZjaEZPSTu10SPJ2NsemWW0FabOFo=;
	b=NlyDKyEKVXFr7AmlbMQQu4xeMo4QpQK48caY1dey/H2TVAAmklwpmwUF1B7sg4G6yUPr
	 jhsDqq8cMWT7Iwo34jeHT9j/HcLqfhoB+BAOcXI4WVt/9kHMtyKG2nKySEra3YzyFolH5
	 ek1FW+XRkh+Gbf1JJzzsQQupTylEblgSPuNMnqqAwgY5zBFJswDP7yEEJgOw6U4vc0Qtv
	 GJ4J7g0BIb3ib0bCDA3QE8z1R4JjV/gSkw3Bl/YGyhc74nNs20Nu5FUAIONtM7KWP2UwF
	 dEylsH79hOnnzj+ImQWKn2Ma6sAXPbv2nYLtgBSCI0LtuzCeQ6w8SKgS5H6REthXkeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbwlLw3O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508F6606A31A;
	Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbwlLw3O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944367;
	b=NoyUwwghl/qbdfN0SW7dqMVhKHBOQr+thVoVk6uNzim3fdvNflOLaBIY3qhQCztCbdgN
	 EtFECwm4WkOEZqlXgpC/sJ5Vm632JJqI1SbJF6kDuh5UeTpwt64qO/vmbrWxGugz6m4jl
	 yzdpcdw0qolQElyMbKuLG4qOM9LbbV9i/ukq1Wa3rmXgP24slahV737fNcAVV8IRJnlFT
	 4ZFYYL9zKJaydbWP6YSsUE0rUZUhG2ZuJ0ZJn5RrYXhU3sWmFKtly8FbAOPC5qxGDghCC
	 4GjVdPzc9cSpiaac8+dLz/Caqj/bo15DGMkm8vWag/FcODeQ0qhjT+zZmKZHcvzZyIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fwvzUR3LV5eJ40RZjaEZPSTu10SPJ2NsemWW0FabOFo=;
	b=mKvNR/zm6AxQ+Hck1BRHQPQC2hjrM4hix5xmeIyJfq5niJ2FrDsYFBwNFCGhTb3yNEZc
	 vfLB/twNTNFIiBQ1bTFv7JyMXov/RKQEpVm+PcBtR5Vdd8RF8gdT5CsClPUp0exGchJfi
	 62pvPGhWzlAHHnKAv78HjbGHTvIK4K83feCCpl6TQMlc3z2VO9OfvnwU5/Mk47m+XQaFE
	 YqU3DERs2eQ2voTFxyx6+itemvwRg7azqugEOU3YL6vl1mJr3D7PpDIRmDCF8AtGKmiWT
	 pQ+AnKF9DXWVCREH0uAq/XXa/02CIg7iRhEaipNLRina9dp1OueYmAt882nzFgintfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 22EEC1F008B4;
	Tue, 22 Dec 2026 12:59:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944367;
	bh=fwvzUR3LV5eJ40RZjaEZPSTu10SPJ2NsemWW0FabOFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JbwlLw3O7RBIsJ0SfFg/iin0fRDxDAwq4wO6u1A17pRpeSKpxxf3/8IOmkJdqu1Z9
	 YCuvUVK1Ky7NIOrkAgnD8azfmh5K0W4G40NQU7O0nNiaoIWFq2lkz3VaeGwk+4obF2
	 ULur2FM/X9VEofHra7cd+p6zqlOt5yQs78ILVq093wAkZtKIetZlo5xeI0E2+Cged7
	 R1jGhhsSPfmLoNb06C8I/pClMLMKRTDSJcq3hv6qi0r5oLCAvbGAWMrdkIil0Stxzo
	 XGKQt+QBVW7TMDuXtcfMbIpG7N/IUZLzH0o9Vg2Zjr1VJFto1gyjbyqeZXhqoubuBb
	 3rYZGtgHAYr7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84E1F56808;
	Tue, 22 Dec 2026 12:59:24 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:31 +0100
Subject: [PATCH v7 14/14] ntfs: do not give a small compressed file 4 GiB
 of allocated size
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
Message-Id: <20261222-b4-ntfs-compress-fix-v7-14-f530d07951cd@proton.me>
References: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
In-Reply-To: <20261222-b4-ntfs-compress-fix-v7-0-f530d07951cd@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1547;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Bf9nsTVX3lsQTOoTur6mqD70QXumXOIGMapuXPfQJhM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEg2lafnHpcKDTj5VibDaIxr/d0phguyZLzI7r/eJM
 wbo3gvtKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwETutTH8s10yb8bE7MC6mkkJ
 BlsLJB9H56zaO+eS0Rn2gk8nHxiuusnwz7C13/WCW27MM76zaiqW0ufcuBYmddqYfI97J6/kI3m
 SEQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_expand_for_write() rounds the new size of a compressed file up
to its compression block. A resident file has no compression unit yet,
so the block size is zero and round_up() returns 4 GiB. When a write
makes such a file non-resident, it gets an allocated size of 4 GiB. No
clusters are lost, since all but the first block is a hole.

Use the unit that the conversion sets.

Reproducer: create a 100 byte file in a compressed directory with
ntfs-3g and append 700 bytes to it with this driver.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 82c3b2f205e..b5196f8df71 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -858,9 +858,13 @@ static int ntfs_expand_for_write(struct ntfs_inode *ni, loff_t end)
 		return 0;
 
 	if (NInoCompressed(ni)) {
+		u32 cb_size = ni->itype.compressed.block_size;
+
+		/* Not set for a resident file, which has no unit yet. */
+		if (!cb_size)
+			cb_size = vol->cluster_size << STANDARD_COMPRESSION_UNIT;
 		if (end > ni->allocated_size)
-			prealloc_size = round_up(end,
-						 ni->itype.compressed.block_size);
+			prealloc_size = round_up(end, cb_size);
 	} else if (end > ni->allocated_size &&
 		   end < ni->allocated_size + vol->preallocated_size) {
 		prealloc_size = ni->allocated_size + vol->preallocated_size;

-- 
2.56.1


