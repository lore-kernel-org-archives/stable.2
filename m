Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348032;
	b=TKtUMJUL1U9QFURRN7KHzT9rwMlvNKB23tDKYiZzhgZFRAIZ8lIZNst5OzCYrAXZoc5V
	 meyx6rC0JYsYBiMYhB21tvWP3557os5//9iu9MnawCKEEXyu7P25ga/vuO3owkVFSMbAz
	 wHrQ41+Gjzc3zgow2H81aszPH5gYhdtEv7J87uERXqd0TFCHH7oRgH9LhOsFvUkeaKfAg
	 uOw7ou/C/NJKMUInEdzJv7ZbKgjj2SUWgP0urKTyn3xF1wKV1ycErCKOKmtTtDC+uwwRO
	 rushB+7ZrNqRiBkCB2oT7134lXMOt7R9HxK30vBA1brMIxcG2nkMWHssWNPsAf78ecA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2zC99sFF3FOCec7fwE2W/BgUDSCF9AtsczTiTWArrdA=;
	b=Iu+euLU3lZNVAzmEWQT7u+0tVrlyoeOINuB4a4cmmtxgmOzXNVi918JYUFBrgQCCBzoo
	 OkKOLqL66HxWIuulryqgcK2l7kegsl3V4bc7K6A+8wVxUdCIEVSO1T4NVQjjUlkxbuYB/
	 Kn2yK4bCatARBvukuiC473Q2qqrPnoUikVvDVFbp0/+34g1Ih9Vr4VcPPiHnIgLXkpN3t
	 J2pQdCuF0MVEFLs8uDfDF6Pgd6T+Yde3JSGaI5I1rcUpHuG9vaIMTGWSTDzUXAN+hJspK
	 Chk9Sxk0kIxERgEX227+0gxuxt6M3GP4Ci/7/CcxaEiJx/Wmt/quTcNkLubnwNEnApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odzzw+Qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEDF606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odzzw+Qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D95C1F01567;
	Tue, 15 Dec 2026 15:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348031;
	bh=2zC99sFF3FOCec7fwE2W/BgUDSCF9AtsczTiTWArrdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=odzzw+QjioOKI5/lgvxBDQNXyXLpKxwxi0ARq18PfNBUmQkhpWEe0rs7wYgpmnVtb
	 RZBfCpBjV5YyJuZY3waUeE/2cA0EM2SeCQPnpQ2ZxU65PhmKom4c0ejLZzNcmehvv7
	 OZgGGXBeOH8YAIC7VFxhcWjC/BpMeNo/8t3Gyx4Gid+S9P5CuGk1ocCg/uL3NiGj+N
	 t5IYdM1XaDI0a9XbmBFQMoisnFI8KoKz/zbwo30S2f+t20pbyWkGyy6Qo8qS+NxzF8
	 OImanfXH4ucwpz0jhgUg5vWCYXqUQRF7v37T2vpc3DxbHkL9c5UDbIpogxsFvI/fRp
	 SU+nssBalxI/Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 5/8] ext4: add EXT4_FLAGS_EMERGENCY_RO bit
Date: Tue, 15 Dec 2026 10:20:22 -0500
Message-ID: <20261215151850.3570993-5-sashal@kernel.org>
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

[ Upstream commit f3054e53c2f367bd3cf6535afe9ab13198d2d739 ]

EXT4_FLAGS_EMERGENCY_RO Indicates that the current file system has become
read-only due to some error. Compared to SB_RDONLY, setting it does not
require a lock because we won't clear it, which avoids over-coupling with
vfs freeze. Also, add a helper function ext4_emergency_ro() to check if
the bit is set.

Signed-off-by: Baokun Li <libaokun1@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20250122114130.229709-3-libaokun@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/ext4.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index be66ee27f445d..6b3d68b27a354 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2244,6 +2244,7 @@ enum {
 	EXT4_FLAGS_RESIZING,	/* Avoid superblock update and resize race */
 	EXT4_FLAGS_SHUTDOWN,	/* Prevent access to the file system */
 	EXT4_FLAGS_BDEV_IS_DAX,	/* Current block device support DAX */
+	EXT4_FLAGS_EMERGENCY_RO,/* Emergency read-only due to fs errors */
 };
 
 static inline int ext4_forced_shutdown(struct super_block *sb)
@@ -2251,6 +2252,11 @@ static inline int ext4_forced_shutdown(struct super_block *sb)
 	return test_bit(EXT4_FLAGS_SHUTDOWN, &EXT4_SB(sb)->s_ext4_flags);
 }
 
+static inline int ext4_emergency_ro(struct super_block *sb)
+{
+	return test_bit(EXT4_FLAGS_EMERGENCY_RO, &EXT4_SB(sb)->s_ext4_flags);
+}
+
 /*
  * Default values for user and/or group using reserved blocks
  */
-- 
2.53.0

