Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533038;
	b=D4sPR+3xZU4U6VBfnoRAg82/UGuVBaHxTvhzQGcysOrMFGtiEq5haJto0WZ6nklbS5Q3
	 rDTL/WCjuP1YQQJGbdhet4wifKdj+KPiLpbD6hEKMvC0eWLKLl4pLQS33tG8RY5uie4+8
	 FAGLDMINXtjnwFv4yKE/60wqhzsusoC/TJD8BJJKDxUoFKqWAVO6fYFJCy3fXRTys/biR
	 TaJX2B4cFOvOOi/seI6BHDD5fUvBqt9K1ocUqr/fBdhxWymAd6Naq35NaIesVMzRzsjmy
	 9KtwT8a8YwV1cTh5+urQa4m40/RtXNBciQt+VeEO7wAX3u43a/R0CdBeqEJQQ7zRLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533038;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=86TMA2yEVjOJ7Ecl57scJ18wSN/GwrBqxEqLwwHIHTI=;
	b=WlUNkhxH7tHCjYRKO9tnPBH21qvDKdT1nH7M/YfgHpQK77b7GGbkZG5TgP9MfyNLYT7x
	 dGHxr19IidfpUCN+4togE1aU5E7SyzZtm4Jw90bOOYG/tQbk6VK/EP1fGyEBvVea1eFbZ
	 0S6+iJD5TfPmHtTvlCHWcE0jmOSO8NUPcbmPv8luxWE/UjOTDYhiQ4YRrLIKUNe0qNMCo
	 3qNORHn9hhyUEXyy6Nxoh1LX7btvfX/Ud7k6LD1XhAIBIiwUuTNfPyMgA7bha4n2jklXL
	 zEawhTY/iZG+YqtszxGX5772ENaxP16J0oAdr2IX0oeDjmeAVICJDzcGjAz+ybKNB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OExskdJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2796B606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OExskdJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC071F000DD;
	Thu, 17 Dec 2026 18:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533037;
	bh=86TMA2yEVjOJ7Ecl57scJ18wSN/GwrBqxEqLwwHIHTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OExskdJYU7dKVaz+WcbxagwhW7JH+3exRFQEJSpOmG/QnWvzRV5FvwWj6Co0rXbpd
	 ph13xXJOubjVzy7wSlTiPX1OE9UKeFrfBuxdSEbfME1PZeJg0NoiLBW8cx/glJ6lSK
	 GLWC/zGSgHWEIWK1aDPGp3yYIxlSJfGzIg7BqDDtJ0rbaeua62zM1xOR1FOOX9xLB9
	 5vst0Zr0KJR3lJvT8HYvMgtzy/0JpbdvASWY7Rkj1PJqBHuBjQYCkrZ/31komjs2/W
	 MoyzZBywg6oqgOHcqAHk7MZeOFTpexgD9zjWOdSF3Lmd2BPrUXCwIydSNjMtsUD5L0
	 Ng1MQJYB4QsPA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Thu, 17 Dec 2026 13:43:55 -0500
Message-ID: <20261217184329.3599156-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121613-timing-jujitsu-5c60@gregkh>
References: <2026121613-timing-jujitsu-5c60@gregkh>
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

From: Jingyi Sun <1045704958@qq.com>

[ Upstream commit c9ff120c9d6f2f38b029552bb24bd9d8158766bf ]

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset != pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >= 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start = 0x100002 with aux_offset = 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff = 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset = 0x100002000 and
returned 0 for mismatched aux_offset = 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_40A131780634A296AB532F77305DD80A5B07@qq.com
[ sashal: Used vma->vm_pgoff in perf_mmap() instead of pgoff_start in perf_mmap_aux(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..70c05eb3e592b 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6368,7 +6368,7 @@ static int perf_mmap(struct file *file, struct vm_area_struct *vma)
 		if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 			goto aux_unlock;
 
-		if (aux_offset != vma->vm_pgoff << PAGE_SHIFT)
+		if (aux_offset != (u64)vma->vm_pgoff << PAGE_SHIFT)
 			goto aux_unlock;
 
 		/* already mapped with a different offset */
-- 
2.53.0

