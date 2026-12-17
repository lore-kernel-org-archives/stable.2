Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532841;
	b=ATFXctZ5z+9vF4DvZ5ybwrQBtrdIeDRxQgoEgdg3WnaqfwLEXLmlOpS2cOfA2BOt/Mna
	 hKS2pqA4Nztweth6fV53qBqUbfsZCre+qNoGNnVQ9Ux5rexQ3eQSn3fDGcmh5lJ6dkm+2
	 iQnoaNXuRDVWZOlwm6X/MtuQM4QBuD+ANmhzHORg3FICDUIXp99PImXx33ANQbLiyLJ9e
	 yCFj5mO7ql2kxeZasDuNICDwJ16O7zgU4PjijN4htuo3Wh6Z9FI+EoIS6LUycodMn287I
	 ir09zatIPsx1Oxqs1XKacvJNL0sUmer0D6/PGz30wyh8aW5kpBABpp6H9Z1tVFJvy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fOaNC/EYi/oJHApmawm5ZC6BQ5rWU5fQspJTjPIDAPE=;
	b=h5lmzooyhAJxT99+l3dOH3BxD5jdgvi9eZjkSwePH2SnK+Z395Z/YqP+2z8VVSUHzt7S
	 gI9gm+F0Z1a50mkBCC8j3H1k0Fljknta112YYDiNPZeYxf3ghAbZEkEVviMKmuWVef2Sw
	 RxdLlEtdmnmNEedlXAfWtNpg86peivjpIvxRYrxN9IUosSAN0XFfs483HeXtrG+g68Nli
	 nZplsdzhfqEe9kUhxYqdSHcXHgrvLN5I73o39j0C+VKTa71pIErBj/axWEhifi0I37JYT
	 xu0r3Ns5jueRScKcvVL/D8LFTDmVVgHcFfSknGIf8F76RQlFZdQaWEKiO77sX7Q6QLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCopFKDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CE9606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCopFKDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2811F000DB;
	Thu, 17 Dec 2026 18:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532840;
	bh=fOaNC/EYi/oJHApmawm5ZC6BQ5rWU5fQspJTjPIDAPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dCopFKDbDVMY0JLOhMbxGXvVe9dDzEg5BOBv+LGrbBzDNCy8Drc8HzUHGxx5C22Xl
	 3n+8y6Pqg/zknaIW50xV84b7aQs2BetbpXCdYGS9jACF1nzGP3EgqP6wV/SH0tdMne
	 2ZLO64/UG6qiC80P6nw8PzTMCBEHCmx3bPlWRCBzw6MnB+PyGhywotaKUezqNEz1aA
	 aAaSfL7iu3JMvdoyBUOTIUiGZErZVK9URc3KhoVVpn7+oHtPoi9NhfARMSrtaktomr
	 iGDUI9nt7JKHO3nP0aas/TDkp3ogmTmnPslObkENJ3Qzu1IPA4H5G4cTiMfW6liFwL
	 BqsDtirHh7oQw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Thu, 17 Dec 2026 13:40:39 -0500
Message-ID: <20261217184015.3594081-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121612-progress-amused-167b@gregkh>
References: <2026121612-progress-amused-167b@gregkh>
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
[ sashal: Adapted the cast to use vma->vm_pgoff in perf_mmap() instead of pgoff_start in perf_mmap_aux(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 2e4842d8eac66..8fb40ae412618 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6594,7 +6594,7 @@ static int perf_mmap(struct file *file, struct vm_area_struct *vma)
 		if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 			goto aux_unlock;
 
-		if (aux_offset != vma->vm_pgoff << PAGE_SHIFT)
+		if (aux_offset != (u64)vma->vm_pgoff << PAGE_SHIFT)
 			goto aux_unlock;
 
 		/* already mapped with a different offset */
-- 
2.53.0

