Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347374;
	b=bUGwBZdVSb62CIEDpvJewCD1yBnrBM591d2Q0Pz7bS11fH6PuDMM2j4Kls0H/++utCQw
	 aVF6To2NvgOQ2Tr6P5rPofFZKRdFGlcaIxMDBbj8D6JP2SCZiavXP+fbkUy0lu/5a3bJn
	 74bYZtoRiI2zjT+iAR8Kw4H8DoP9EXg5NUUqRDyidUa56O97O3gd2N8Ey+xfxTI0aD+cb
	 rcFkgCwJCfFJil9ttpRG+MRvYBcr9dVAXLtZwPmJBJ6NCP9vwPR0YbT3CeqnNbMd3tAdV
	 yE8x6aNK8t/UEHrwLWWm5K8DTKpNo7Yc/o+ExEd576y4c1D2p8QlEsR5ZctQWZiQykw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E0tmNW435wimPnjY4YKxXeFdrSq4VLR34qcRgryT1ww=;
	b=mc8GC3HTxVC7Kbn9NvbxbLyN6QBVln4Vg3F4TsXPIDbioTn4pvx7C1ZF2DyGZvh8ZhjX
	 f7yPKJLr9tnSyO4IG8mFQC0WTBhD8kyUHZlZQi6nNPrEChEOkC0NQDcJYVakyyTWF4anc
	 V2XXm6JCf2X4edoYK/PLD+8O2+9UEUAFj2jL1OGaJMd73eaXoWww50Hw/PgtoI4froA4T
	 n9KXTFY9SaDzgb5sLEnXclQN+zNxPTIWPB7tvJtA/qV3GjHw0WtP2TgGmGL0YAl6TRqbP
	 UumSWK84ORejBJ+DLu9cpS3jZgn9YUWe+qyINo70FyciZMBF6YTSPXC2rmmZiuFmM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGeUdM8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FD3606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NGeUdM8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856B01F01565;
	Tue, 15 Dec 2026 15:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347374;
	bh=E0tmNW435wimPnjY4YKxXeFdrSq4VLR34qcRgryT1ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGeUdM8C26V2G1zYHGlxUWkH3R0gcJgVu2qA9VK39tDHCm1daao8lhuZCpUvNvlBm
	 SAH03hRK0rqJ1jsGX7NZdhzx8Q25sYnRH46CF5W1maM74SVCoN7B/kInuyUslTzEZ7
	 8PQRCSCS+OHbq3yaBo0lE4uV3SgdRsqLttT7+6D3sCORODgf3bChhx75+ymM7h+blw
	 NQ7hTTeKOVAI2vuL1LgLwhPVQOg0B8Rx0+g9rcHNtWG330/8V4VJZvCtchjz9quYZ5
	 V+ZVHoG+qM0eMIqqEFe44gsJq3stU9AqanRR0FHcg0IgovAMhS7dOM4ImMr8KauMQh
	 SyMzMvTk8Tnig==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/5] ext4: add EXT4_FLAGS_EMERGENCY_RO bit
Date: Tue, 15 Dec 2026 10:09:28 -0500
Message-ID: <20261215150909.3507829-2-sashal@kernel.org>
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
index c3c517d51c107..6e7f4a0e299ae 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2238,6 +2238,7 @@ enum {
 	EXT4_FLAGS_RESIZING,	/* Avoid superblock update and resize race */
 	EXT4_FLAGS_SHUTDOWN,	/* Prevent access to the file system */
 	EXT4_FLAGS_BDEV_IS_DAX,	/* Current block device support DAX */
+	EXT4_FLAGS_EMERGENCY_RO,/* Emergency read-only due to fs errors */
 };
 
 static inline int ext4_forced_shutdown(struct super_block *sb)
@@ -2245,6 +2246,11 @@ static inline int ext4_forced_shutdown(struct super_block *sb)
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

