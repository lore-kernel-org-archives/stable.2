Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532654;
	b=knGZKVtBI0v3SKzCdplO2TFKcXDG10zIQE8IiukP+HkEZ3e367V9O8LkkccsTswsjBF+
	 iPZjXMcjzYxXuEF2IzsJ/QBbEpqYTRBVHxbzJE1uoW0sj6rxEnFYx+qTQ6yNRHtXsJooZ
	 sFYhJtCsEBpbKKHlCGIN/BC9CvZdBia0gr8yCAev/Jq1MfcNv4wf8vTedGhwdl5DNgSvw
	 9tF/ERs3a0H/+h4/dITe8rrS+xrkkg1I5hgWGfAO9KvMwCke0FUwxCYqbIAr5XhpGmpbK
	 yrx9D9wT3bhifcJWRP4pRB9S8RLzL+cGy5HvR7nKmut8Md2KDEi6aOgHMMK2bRtY6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=klNxHjIvpUzage3ptGKt5bMNCzqh22HKYq2XFBmXHh8=;
	b=HlNY7eLclAPHToUikCTjxtVtcpWBeRNer8PZtZ8W7LkFK/LWbhMcWP0bCjr13mnUji8o
	 Fne+mEZ8tUHmQNLTPbXx1IsxX7MTZuAxN+x1dZDbGml0xNIBKgbe5036J1Q1U67+dIEiE
	 IBEABe88bkIDJnDtupFNMum9XUm96ZnvEX1UnlMRbFtTSLrtYaOpdh+AZQVJoR1JZCV0G
	 RB8lgoYIdpV/QS0I0zhhkWbZL09MZQd8olHQI1NkmmD0o1Nv1ls2QzBNJzbtYbE+FqpsM
	 Rjr2o+OLIm0RkotG82OhugpapSP3aIesi19riHPkFPjWNtgM+kDWxFv2lgu9BoRhr+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTbcUlLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489ED606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jTbcUlLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C3F21F000D9;
	Thu, 17 Dec 2026 18:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532653;
	bh=klNxHjIvpUzage3ptGKt5bMNCzqh22HKYq2XFBmXHh8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jTbcUlLH7Oi4nrn1Erc5XeoGGfT68j9MzV9Vt3KxAEGds7inNI5chn909Mnua9Hyx
	 vo80SF0e27Nop/jTt9MJzHxxy02hRoPLKhEEBGHBlYS06O3xANKzTHrQe0pAUm7RR5
	 p7gUX6poOzt13KYhrP8r9Q/RaXprrkjYQofT/3uHFqq3OL/Ee9Gv4dQtDc2IPnlpjB
	 Zb+qkMvSL5/Gf+HLJdqbTBSQeeC7zGkMRfXeWHN1yDmsgJEWmVlGQJOe3YcxSr3WSQ
	 vPGkG06mD6dMTZk/gzvNFrX9sv35kCZ5UUBhljYXArFO0vU+VwdDxSYjRHacSDD8Ye
	 EhQa4AcKIwrmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Thu, 17 Dec 2026 13:37:32 -0500
Message-ID: <20261217183712.3557795-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121612-obsolete-handiwork-18f5@gregkh>
References: <2026121612-obsolete-handiwork-18f5@gregkh>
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
index e81a61149309a..5e9a84c84a14e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6745,7 +6745,7 @@ static int perf_mmap(struct file *file, struct vm_area_struct *vma)
 		if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 			goto aux_unlock;
 
-		if (aux_offset != vma->vm_pgoff << PAGE_SHIFT)
+		if (aux_offset != (u64)vma->vm_pgoff << PAGE_SHIFT)
 			goto aux_unlock;
 
 		/* already mapped with a different offset */
-- 
2.53.0

