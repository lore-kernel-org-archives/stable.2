Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071002;
	b=f0TXP5MI4mDfnq7lnWNaEokXcghkPtSWJswaZQvnNvXatnqPhyueLvm37SDI+WbpW4yN
	 wsu4BvxR1p6TbhVF9j2gPln0POGnAEIKH8/wcAVodtWYLF9DdszyOqLxh2+lcm+LS16Rh
	 cU11rLTrffYrql5fEEg3wSkTFKUZn4ULDhngEUVzLVnILTHfRrCu/tk2Uh+xacDneWm6V
	 HXKHTc2vf8V6dDx7CsuQRL5aD5jlO9EMZt9Lu9dIPsyE+L7/gqkx2Zyv3i2oAzVivc8C8
	 xnvqBnlt6I+xxczeD8cmtNgWNdN8R3qxOgLlVKt4oJkQrGvLYKZ1uc7Ne6vj1efKdhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AhoDVssUlpoCZRBjM/ReP44EPb4wqtQAZv6SgGlMhq4=;
	b=YccqjQVUYXeHqB8L9P8k6TSQsIKY0GIikNKHwqX7iabNmyXU5wFPdwuAigSQpgI5ONdP
	 15uXRXqlcaxDy6/n/37O9LgmJIo2fs59gFTue97eha91thuzIhAkFiFJojElWlwRxmN84
	 xChPE8LjzRgEeGOUm7Zrv6pR8rb7n5JVTHEL5lzldDiqDFqO0nzP/x0fFjyINleSMZsuG
	 cSamq0jvsvS3NdzNDIk+FkoGUaK3Ia362oaqPkvm3zH1ZujYZ85wRSVE7+e+bk4alPPjx
	 lO/vCZuJ1pSTyRc/G/4320HjDcAkxklAlCHLWTBaUdYFINzenm+gpC44peSx1hSBAyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnTgk72f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C144606A327;
	Sat, 12 Dec 2026 10:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnTgk72f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C031F01562;
	Sat, 12 Dec 2026 10:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071001;
	bh=AhoDVssUlpoCZRBjM/ReP44EPb4wqtQAZv6SgGlMhq4=;
	h=From:To:Cc:Subject:Date;
	b=mnTgk72fCy4tG8I4+8TU34WmjXEEVpOkvMrqNqgCQpqfaWcefVV41uFWKxlKHb3Oa
	 R2IfxBMM+VpJYtG7guxh2zmBt10YAqkrrNTf5gFndZzAq+ZpsG+xNqDdgooa3cxz+D
	 nFLGHxw0nW0fhpkOz2ZNBmObyThtD/NEycbO/AktZ5ouBRIyTtDvcFSNDoSEMU3Va1
	 aFN0BtPP+N+I+j3KDP99mhQkiuoWwAWh9dmd45njqpK2jqBjjd7hXu8gYbqwUNTfJ9
	 C9oTrczFmuAYHLq4xeY6QJ23CghS5szARZkmpzThZfzu5Nxd8HF/bwM3E9Jj2QG7lC
	 QyLTF+f4LSnXg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: fix to add missing trace_f2fs_writepage()
Date: Sat, 12 Dec 2026 18:22:55 +0800
Message-ID: <20261212102255.1236734-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Chao Yu <chao@kernel.org>

We missed to add trace_f2fs_writepage() in f2fs_write_cache_folios(), fix
to add it.

Cc: stable@vger.kernel.org
Fixes: ea3356a5f783 ("f2fs: support large folio writeback")
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/data.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 9e929ed1a04b..4044e05f1ee5 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4875,6 +4875,8 @@ static int f2fs_write_cache_folios(struct address_space *mapping,
 				goto retry_out;
 		}
 
+		trace_f2fs_writepage(folio, DATA);
+
 		/*
 		 * Checked after the retry block, so that it also covers cp_error
 		 * being set while the folio lock was dropped for f2fs_balance_fs()
-- 
2.49.0

