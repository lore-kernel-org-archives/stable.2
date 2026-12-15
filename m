Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348033;
	b=noEZbP+RWGvPvQUqq+6nIwXf4gli3sMu2ey5QOa+4FRQDPcrpHS6ma2h6u5rDmw9x7n5
	 GGnj8HckacujsAhUWYIBALB0W/AbPXWNFJbzAEBElAub2Ry8VzT/yeZzm465tFWA68rCH
	 nxs6xoismNMGS85yyV6mTPM/K5hVB8mMmWo64LVmQn5Ftv8RoF1M5CL2aufsccF6j93dG
	 5/HFqQRafUq1USCEdmLV86F49KSdby8zXoSHX0fTXyj0MviPCpm+1VdjxlEewOegzGa2J
	 gPIS7rIEpQHrzNn2tsRlO5cpBPa0Ox+T4NiGfjcYsbX9+2IESTf5V1e0gaFSQDx/P2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rxz5B0bgWsggHQhtqb46/ZB8PrdLu/QbR2hxikfuJx4=;
	b=k03VJ+ncE37CZY6/qlClFTelJ5LdCthFn1SE9gDq7z1K1T6TRAQB7P1tr/cy7k6Pe/kJ
	 avtPkhklLp7QS/kj6IzZkINgccrpJHmlnOthvrwAR5Me8Am1JtSBRm7DbcEQoSRomD3J+
	 3y/AFW6+Nd7CWURFN0rVqytB5pcLsMNmJSS3TvZClTkEkSGOD7g8k2dkcUZ96Cl7RKU1Y
	 wZz3pNenXCb6P5oFcldrx0PfFyBi9yWlNT0WObDhTShikJeB4WvMsQjdHJINNKDlGJl8t
	 BZ1yUN3W8peu5gMKRsMKqJgwZkY+zV0Cpsb0bhq+TebbK/0e9+d6y5cNdm4yFtO7Z3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn6mmtas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1645606A326
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pn6mmtas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1212B1F00936;
	Tue, 15 Dec 2026 15:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348032;
	bh=rxz5B0bgWsggHQhtqb46/ZB8PrdLu/QbR2hxikfuJx4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pn6mmtasCUqVzFfrOS3ux0rQyVMGkxoKNLvPfhIje0plRLVlblOakvnVpKMcBkgvl
	 /GGJhPcXXQD1oIYhw9n0BH8CmkWvkgz28bxVT+B0W0awTjurgXNTHdgN+76Lnfo9Iq
	 CGzH3WXuup8uh3JPJYDk69NEPJLxt6kfuOwz44NuyFQZRBwIoAedqDXrRRMNf0Qkyt
	 7u3oXFEd3c9yKLaiM7gtQWgmrkeflmPagWPDXzjfNiMiQN67OExqA8KgY5AD1hhf7q
	 Sge4FTUQJ6E0oLCXZ7QIVuhJZxBi6syIbTtLLThoXOXTW2QHgp6gxcJ2gpJ42NhsiK
	 u1A84UCxDKFxA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 6/8] ext4: correct behavior under errors=remount-ro mode
Date: Tue, 15 Dec 2026 10:20:23 -0500
Message-ID: <20261215151850.3570993-6-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151850.3570993-1-sashal@kernel.org>
References: <2026121522-rumor-showcase-c619@gregkh>
 <20261215151850.3570993-1-sashal@kernel.org>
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

From: Baokun Li <libaokun1@huawei.com>

[ Upstream commit 8f984530c242c569bafecfa35bce969a9b8fb0dd ]

And after commit 95257987a638 ("ext4: drop EXT4_MF_FS_ABORTED flag") in
v6.6-rc1, the EXT4_FLAGS_SHUTDOWN bit is set in ext4_handle_error() under
errors=remount-ro mode. This causes the read to fail even when the error
is triggered in errors=remount-ro mode.

To correct the behavior under errors=remount-ro, EXT4_FLAGS_SHUTDOWN is
replaced by the newly introduced EXT4_FLAGS_EMERGENCY_RO. This new flag
only prevents writes, matching the previous behavior with SB_RDONLY.

Fixes: 95257987a638 ("ext4: drop EXT4_MF_FS_ABORTED flag")
Closes: https://lore.kernel.org/all/22d652f6-cb3c-43f5-b2fe-0a4bb6516a04@huawei.com/
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Baokun Li <libaokun1@huawei.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20250122114130.229709-6-libaokun@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/super.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 71d7bdaf81bec..486ed915878e8 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -716,11 +716,8 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 	if (test_opt(sb, WARN_ON_ERROR))
 		WARN_ON_ONCE(1);
 
-	if (!continue_fs && !sb_rdonly(sb)) {
-		set_bit(EXT4_FLAGS_SHUTDOWN, &EXT4_SB(sb)->s_ext4_flags);
-		if (journal)
-			jbd2_journal_abort(journal, -EIO);
-	}
+	if (!continue_fs && !ext4_emergency_ro(sb) && journal)
+		jbd2_journal_abort(journal, -EIO);
 
 	if (!bdev_read_only(sb->s_bdev)) {
 		save_error_info(sb, error, ino, block, func, line);
@@ -750,17 +747,17 @@ static void ext4_handle_error(struct super_block *sb, bool force_ro, int error,
 			sb->s_id);
 	}
 
-	if (sb_rdonly(sb) || continue_fs)
+	if (ext4_emergency_ro(sb) || continue_fs)
 		return;
 
 	ext4_msg(sb, KERN_CRIT, "Remounting filesystem read-only");
 	/*
-	 * EXT4_FLAGS_SHUTDOWN was set which stops all filesystem
-	 * modifications. We don't set SB_RDONLY because that requires
-	 * sb->s_umount semaphore and setting it without proper remount
-	 * procedure is confusing code such as freeze_super() leading to
-	 * deadlocks and other problems.
+	 * We don't set SB_RDONLY because that requires sb->s_umount
+	 * semaphore and setting it without proper remount procedure is
+	 * confusing code such as freeze_super() leading to deadlocks
+	 * and other problems.
 	 */
+	set_bit(EXT4_FLAGS_EMERGENCY_RO, &EXT4_SB(sb)->s_ext4_flags);
 }
 
 static void update_super_work(struct work_struct *work)
-- 
2.53.0

