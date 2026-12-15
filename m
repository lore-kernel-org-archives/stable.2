Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347375;
	b=LudumGn2l6von2ydSmU3PM9QB+7mvx7avXQw/OJGbXWMBDuv8GRDt0QLRgtxf+NqB27C
	 2QgJSFMQ+mrpglL44oIqjadN62jYKbGSCahPTca1R5FulB7UarTbNB/iVccLHlsgeQ9al
	 P4+55iwywR80L9q+7FHTcMbmzUm9upFOcvYnMgk/C2aqKYsHkUeUaNBHaAQpxWv/o5FAW
	 JFGJ50F+pkkFD2GrgVkH0TOyhwkvDYEw94pH0jj+kEhzouvkitzsIYdaOlbxeV9YxQBF8
	 hqsxm4/NgGWA9m9sLrTU54oB8LqzoO3PcEIjDw+3Cwv3G0JEOAF4KGxHGteulO7/j2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZtzbJoqSviq3rcbcjQQYJz1AHF5mWUleloIwVfSrMgI=;
	b=bSYsYCQAGspqJY5Q4lnYEEH/yZ7zFz8dmaxJVr1FJqZwWGrgT9qT78YZGORJNTmqGlN2
	 ZzuqMlYHmOL5pUQBb5p+quuR9U3VHa0zzSpChqarBziSERmgDkd/ktdU2Q1lYoBNZrC7V
	 OVC5hubdYlgZOUsWSuhgit8BVNVAkkiTO1/iV2/MsX4QHpnrFVovJNAzrGvXy7TduOMf/
	 C6nAqaFjhDqxPOWyJ3aOrVY4ne6aMP+Uj8v4xdpzRwvkxm3lJeMJtQ5HfVoAtxSSWJNwE
	 K6ZwZO1o/ymWhQibTABmnQQgIY872kkccdcvTBl+4XJxnmjeMg+EKC5OVjD10bAaSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ8iBXCO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A339606A339
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ8iBXCO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F48A1F01569;
	Tue, 15 Dec 2026 15:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347375;
	bh=ZtzbJoqSviq3rcbcjQQYJz1AHF5mWUleloIwVfSrMgI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZ8iBXCOUspKID/0GOWRjFm5kIyHXzwqJvzQ1II7+VP3jkO9z7Mi3Eicp8RH0J/9s
	 KCVUbFbfTaFLIpbYimGd4EM4MG6ZxCUkPiHuD+ltAfpurZoIBZUXht3KwNsEpMf1cg
	 65Q40cWPLqKuHnNIa7JqP7e18YvWzSiP/tONNphPI2CnTj365iPCXbB2S/YR20wqWk
	 ux5+gMa9TLRtlGGCo3I+RwVOujLhfxKi60MWglyF2x6EJ1nd4PbUeXDSZvK/iLpVzh
	 U62CcCa6vZ6AnzLg7wf2PiqzCzvHV6uG8T4KbQHXuLmVfxmO5D838CBX8klPZmzBTF
	 Bb6+r/fhIWq1w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/5] ext4: correct behavior under errors=remount-ro mode
Date: Tue, 15 Dec 2026 10:09:29 -0500
Message-ID: <20261215150909.3507829-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215150909.3507829-1-sashal@kernel.org>
References: <2026121521-subpar-depose-0eb2@gregkh>
 <20261215150909.3507829-1-sashal@kernel.org>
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
index a43a66d7f41c0..64084f613b82b 100644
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

