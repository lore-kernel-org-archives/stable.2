Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720467;
	b=K06ZWlLJlcFZ4o94cNp86YSOssPbmSlTAVZGzYnaLER0Ttkw7KqYzp5RhnzjxT5VN50v
	 myH4EoFcRVRSGhAhNoDuhZJ1NU/a0rlnNCpIUc9zY4wsgzKE+QV6lYyIFn8C2KJ/5MwEm
	 GssqSnN3ctvdSTtqbJE9jlOfBVLapMO6NpT/tbYUDpjF3ez26dITJ9d5GpKAQ+TAfP6tO
	 EJoCFJWoGDwfSuh3rI8f99aocXHFKW8aujEvYpzsjUXSGXgf8SwtgppC3QnRHqN9A3NTW
	 ZDRxlfzywi2KcTmYds4NA95PxNMw7k/5hgEOqt4aG4UI47Dn2h+7JtGGb4mRUdBIKqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FHiEVcH9vT7VCwFJsnqKRIOsR51/nR34uuM/50mbFVg=;
	b=EGE9wB5FAqBDLJWD7cwAkl9dZNWblQWEI+3WpdB4nTQqki/Fd8GUOjUualAzouNPTiRX
	 iAYvq1t7h+jVa5Kc8dsGBcBv4KROLb1TLZPlYw1j9OkPOTAhm7540Hal5IEpjsMaFzGnu
	 xIfXgvFvPA1EHWxDHYpjcnc139X/oxCDyQMsq364l1dCmsRZ5u9FVq4YBHYRkn8jRcjZL
	 joYfKDY+AWEcrkvH7YiHQkfWFrwaDYHBc5xf7z51ZBmZCIsXBE3h0BPd5hew6vQIwjPX5
	 ay3+uq0QEo952ZWl7Y25CyWo28HBivXkWUwdaItRXeBSIoGQKH45Pfw7wYlxBMvBTGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQSbLaMr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6DA606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQSbLaMr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291C91F000DA;
	Sat, 19 Dec 2026 22:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720466;
	bh=FHiEVcH9vT7VCwFJsnqKRIOsR51/nR34uuM/50mbFVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KQSbLaMrThpN/SkMCRy85xZx5WiHJc6ZXM+dK/73GeHCZ9EG3WXpt63DMJ8f6q8md
	 qYaCbjt1iWpVZrvqcxUwvEXMgj9M9IV1MRVPqbUzrnKcL4YZFMMEGpfTv0ctVJAc2j
	 cbeDTTNjWOVMK/yQGzZoWfcUyPt5QeM1LxEM250hZN8Qn3yDUgriN3CfRhW0isJPkl
	 4+lYCfZ+MQ0ZpErowUAdxSkuvKAsjRJlS4XZ2bkLZ9ZS01F/B+PcV4yXze11KPGbY3
	 BxVv9GJOWzC9yHebOE1hUIktuFkQPJsaSrQu6ZG3tYy3Ix9j1pvHmDz6/0rsnrG/3i
	 JdPZLoY3iCdjw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhenwen Liang <zhenwenliang@google.com>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
Date: Sat, 19 Dec 2026 17:47:45 -0500
Message-ID: <20261219224729.3070453-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121936-calculus-punisher-21eb@gregkh>
References: <2026121936-calculus-punisher-21eb@gregkh>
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

From: Zhenwen Liang <zhenwenliang@google.com>

[ Upstream commit 09462829c7cb71d458fe3214fbf169e15c031adf ]

With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
huge_zero_folio, ordered only by a control dependency.

A reader can see the flag set by another thread of the same mm and still
load a stale huge_zero_folio value.

If that value is NULL, the fault falls back to a normal page. But the
stale value can also be an old huge zero folio that the shrinker has
already freed:

    faulting thread                 other CPUs
    ===============                 ==========
    loads huge_zero_folio early
                                    shrinker frees that folio
                                    sibling thread installs a new one
                                    and sets MMF_HUGE_ZERO_FOLIO
    sees MMF_HUGE_ZERO_FOLIO
    maps the freed folio

The faulting process then maps a freed page, through which it can
read whatever data the page gets reused for.

Add mm_flags_test_acquire() and use it for this test; it pairs with the
full barrier of mm_flags_test_and_set().

Fixes: 6fcb52a56ff6 ("thp: reduce usage of huge zero page's atomic counter")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261130125301.211855-1-zhenwenliang@google.com
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
[ david: adjust description ]
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Placed the acquire operation after the existing persistence check in the shared mm_get_huge_zero_folio() implementation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mm.h | 5 +++++
 mm/huge_memory.c   | 6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 156d0a178ffaa..d0858ff24ecb2 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -806,6 +806,11 @@ static inline bool mm_flags_test(int flag, const struct mm_struct *mm)
 	return test_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
 }
 
+static inline bool mm_flags_test_acquire(int flag, const struct mm_struct *mm)
+{
+	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
+}
+
 static inline bool mm_flags_test_and_set(int flag, struct mm_struct *mm)
 {
 	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 8c1dff67c7584..5a887a46bc833 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -305,7 +305,11 @@ struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 	if (IS_ENABLED(CONFIG_PERSISTENT_HUGE_ZERO_FOLIO))
 		return huge_zero_folio;
 
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())
-- 
2.53.0

