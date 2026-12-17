Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519878;
	b=aRNliyVsBZ74+YbeZE57/SuI2NpIEEug6FpqkaxqabY/2ZGs++fw1nxI1olAvmDyKslq
	 cDsiuBJxDfyxzZfApp0qcZi3BFJHAe9ZoOqdi1LrRR3TlIiWdgAeRN3YVjm1dWbCFAGrG
	 brfmpWmQGRuoTByK5oj5eC6P3Ved3HeLimCnohhuPmK7k2XxSaHuDmzUVfOJ+uG8ILyRG
	 Prddd9ihiyeLd/v8GzZWbXNlQqcb8b1y21ktgJ5cqWnI5Glr1v5WiAwiBV4uiphp6hKnt
	 TjspmFzRQoXzIKVrppM1rcjIIzxAuK0TpY1U12QwpxyNpY22x9YxwCLF27tgBsTK5hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RzFE4sBIIs0WXZE57UUyXDtlP2NytqewziatspWLolQ=;
	b=g2OEuJFVblUXBZ0mxQmJVz5lkc6whdFVU3FeQQprIEFoLTvqCYD9KXE1L5Hh7pD1I9o6
	 6FqUmktazIbnYsS5qSF1ujresFhcdrqWKiUvV7O3AeTEJ8QSVJ1KuozrMeu7rbR7zKAPe
	 C2lcQYtcunRSLHv2hsNgc9RCCL08cDG/CDvR3zUxr1QxGmZ+b9H3A9N1ZotiB7G33EewW
	 cQ36lcjr+VdG2PsPwNp8XTskS4YW9iejr1U5nD86tELR+z65L4p3/kgcMMMtG9wZpHAar
	 OYrY/KKNWztADAoFRKqyI56D3kDCV4qVuUKKfCilHLvbPj07yhjzO9jH8xsp70ymBSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k00VpI9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D2C606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k00VpI9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B0021F01567;
	Thu, 17 Dec 2026 15:04:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519878;
	bh=RzFE4sBIIs0WXZE57UUyXDtlP2NytqewziatspWLolQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k00VpI9NbB6aq35qkjPSRYXUQJSvNa0wpWmLSupQ9No3qGtbx4yvFlwZMlHebXBnv
	 tAyMlRxsMzXcWY8VWpyR+87ftmC/uLlSLV48w58IhPXCs+5E/HZpWoq0cIZgEPJBnb
	 UtZVm+XEx/wikiAQxKDnVRXy3coRxgwnxl9zz4hyypv5639ufAI/lwwRNL5bIa+Skv
	 BZ4mFyuXangdTmCG02OilJpICf2umDLVUnOKCmtSlfw2owY4X1cZx0saK6Odw+FCqx
	 HnLAWgb3MPe3mS6FNFLPykfrjGiYGQCgVOsFX1Ma/+GeMzFJ0r4oMgu2BYKWwx0Xwd
	 79lAmlsuovDWA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvme: mask the status before checking for Host Identifier Inconsistent
Date: Thu, 17 Dec 2026 10:04:36 -0500
Message-ID: <20261217150404.3041747-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121606-sporty-idiocy-f06e@gregkh>
References: <2026121606-sporty-idiocy-f06e@gregkh>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit fa213b4b77bbe032fd6b0ae8dc5bcce5531ef206 ]

nvme_pr_resv_report() retries with the legacy data structure when the
controller returns Host Identifier Inconsistent, but compares the raw
status returned by nvme_execute_rq(). A controller that sets the DNR
bit on that status never matches, so the fallback never happens and
the reservation report fails against such controllers.

Mask the status with NVME_SCT_SC_MASK, like nvme_status_to_pr_err()
already does.

Fixes: 5fd96a4e15de8 ("nvme: Add pr_ops read_keys support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Adjusted context for the older nvme_send_pr_command() interface that takes a command structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/pr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pr.c b/drivers/nvme/host/pr.c
index bb4c57734eb8c..4bfab743a7371 100644
--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -192,7 +192,7 @@ static int nvme_pr_resv_report(struct block_device *bdev, void *data,
 
 retry:
 	ret = nvme_send_pr_command(bdev, &c, data, data_len);
-	if (ret == NVME_SC_HOST_ID_INCONSIST &&
+	if ((ret & NVME_SCT_SC_MASK) == NVME_SC_HOST_ID_INCONSIST &&
 	    c.common.cdw11 == cpu_to_le32(NVME_EXTENDED_DATA_STRUCT)) {
 		c.common.cdw11 = 0;
 		*eds = false;
-- 
2.53.0

