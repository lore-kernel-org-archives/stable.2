Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348030;
	b=JK5p/LoNbDY1Pxzkl8osbhpLoCmaEAxwyxgo13ZvqB4RlV+IbheCqqJxE8f1my1/GkRx
	 RZJrrj9BikWQE40KVziPonRtR9IKh6H3fytMbuzLdJMcjlFjl9DQvX4jUP1N3OCXk8qqI
	 UUSpyfY9H5gOPG+PyL3I4vO/igf7gLqq/4FAlANActDoHsRqmMoLBbQS1uXL6qhgmSlVn
	 5nKGIMBG1x9QizaeLGs+ZTCVVkdyXIWFGBeEHTdZzwGMJAmvnUI/j2lSt4NCI7mdh6bAJ
	 BvoMq/R5A1LX44FNRTTkEGSERU+Iin8ly6iguxNvOXk2+oGYtF9QbFez25H1+K9vK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9wS+xuwyzUPv4+MJdGPBhpfOrDPsU5VYsUnTCFcgMI8=;
	b=Tq6xowSoTqXAomevgKar99TEVX1O6r6jdmB3B5mo/+sm1/tpyneix9gCSIQo8xKM9o91
	 2/kKOvRJg7Q/7StcQb/9xLL4mZjet51sfcuAfkZu6JbBeDS2STQiI6eJWoeqdJdQ5v1ed
	 0NBh/+f2v99xSt9j7Zrex+xqW0PFZNHaTIhtCumiqvHtBe0QcgePN1nE5B7s5GxUhe2BO
	 ge0XKp/QitH++rcOykMbmWJe90LDY7/rgLNpDDEBHrILfReDvjRmSNdeGA7v6yy/mz5Gk
	 SLWI9LuL6uHqL2Mukji/DpJNv5FL8eN47t3A6SHL25r6LS4Ep7FAKHizlUAiJxgDhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV663Qix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0712E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV663Qix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 483C91F00936;
	Tue, 15 Dec 2026 15:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348029;
	bh=9wS+xuwyzUPv4+MJdGPBhpfOrDPsU5VYsUnTCFcgMI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XV663QixFi6MIpRZb3rMC8E0BdQp6BYWr+BgHvNrXBkbAdLFKhDvv4t1VRpEfLnAn
	 DZdCqgWdhsTlbD299qOxPFd/NrZiIt178sRKBcjiqMFe5mtqEs8A0k58Kf1/ZLakX+
	 b2bPZLn1im4UMRHo0RaUxWXRGg6swoiFSc3ZodybRyQnlwAPvqSxboPQkjZ82LVLSx
	 TvtvHuIsxHfBvMiXzD3dKq4p2EahedSGPsUOgbCHZJICPShPioWBCY4QmHRx8j1N0R
	 0+v7c5u+70ZyufxpYA0lC3m+ZQWn5p8RaeBOckbpODJDoz/EOgNcjHJG/phmwNpnxJ
	 gZI0R0MEMRV8g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhihao Cheng <chengzhihao1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 3/8] jbd2: abort journal when detecting metadata writeback error of fs dev
Date: Tue, 15 Dec 2026 10:20:20 -0500
Message-ID: <20261215151850.3570993-3-sashal@kernel.org>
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

From: Zhihao Cheng <chengzhihao1@huawei.com>

[ Upstream commit b4e73e61268903d82dacff2bc6f4bb766c6ed555 ]

This is a replacement solution of commit bc71726c725767 ("ext4: abort
the filesystem if failed to async write metadata buffer"), JBD2 can
detect metadata writeback error of fs dev by 'j_fs_dev_wb_err'.

Signed-off-by: Zhihao Cheng <chengzhihao1@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://lore.kernel.org/r/20231213013224.2100050-5-chengzhihao1@huawei.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/jbd2/transaction.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
index a6d9a98c724dd..682e65b6db11f 100644
--- a/fs/jbd2/transaction.c
+++ b/fs/jbd2/transaction.c
@@ -1216,11 +1216,25 @@ static bool jbd2_write_access_granted(handle_t *handle, struct buffer_head *bh,
 int jbd2_journal_get_write_access(handle_t *handle, struct buffer_head *bh)
 {
 	struct journal_head *jh;
+	journal_t *journal;
 	int rc;
 
 	if (is_handle_aborted(handle))
 		return -EROFS;
 
+	journal = handle->h_transaction->t_journal;
+	if (jbd2_check_fs_dev_write_error(journal)) {
+		/*
+		 * If the fs dev has writeback errors, it may have failed
+		 * to async write out metadata buffers in the background.
+		 * In this case, we could read old data from disk and write
+		 * it out again, which may lead to on-disk filesystem
+		 * inconsistency. Aborting journal can avoid it happen.
+		 */
+		jbd2_journal_abort(journal, -EIO);
+		return -EIO;
+	}
+
 	if (jbd2_write_access_granted(handle, bh, false))
 		return 0;
 
-- 
2.53.0

