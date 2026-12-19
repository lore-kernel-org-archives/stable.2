Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723380;
	b=LnXfEpbCOqPXgxqyzsv9v3dXN/iAu2AvfS7a7m7xZVggL0mqwmGdgrkxtRcMCsyETQfD
	 1Pwjl9CpmHHBSbjogTgn3bXem9MId7CxvOtithA8vtfu//JAPG/5OGXQsBIh0BcWZejA6
	 vFTSG8cmik/kosV4gykpoBFnfkeR0rKVWdlmbdoOokfpvXdoqyHOA7cCnVjfz6YdUrc1Z
	 /D944HEjq8Aopmop08pFz0VplZ9rg75Ia5N715d4UJqKc32fFlHKCyCQe1xQgWpQ5eaIv
	 Y/6CqAq/ZmJAKrYvmoaLCvLSzbKCRKuPz+oX4z4vS5hjHHX18js5xcdcxQOhXgvjYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Y8bI1kzfni1qW4WUG1gyDxU2GMUOFa2JeNrgSMIvYHg=;
	b=JfoECRUQuQ/kfZfvKguiFxEtr/jD6T1t3EFVcEiij4rR6f/Yb8Rh9KIHjtgKTBWtHPyM
	 itK501Rk8UJ8f2N2gqkBe2WbWTy/VZECxAK0o+54EfpzAad/SmbI7hPbS/sFDLl+27Lea
	 RIvsgtF1J8mvlAX72OpdBV0Nc6YwK1UHS96lMACImC1tpP9LEp6uSY7/e4OGlrpQxFS/G
	 3YCzwCcsEx4A1vYOaJG4fK9QOJS6ZrIhWsQaKa7bu5PLLLE0PcHBxtXqT5YFY7g4fTJWR
	 3xbFqXtQ+MfTgtRzx5ujOlIJ2m0aNJwv0XJ8ORi0BCi1/9eHQhDfqdIl0YKuF7sU4VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2yeVH6F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FB1606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2yeVH6F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447CE1F000D9;
	Sat, 19 Dec 2026 23:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723380;
	bh=Y8bI1kzfni1qW4WUG1gyDxU2GMUOFa2JeNrgSMIvYHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2yeVH6FORryR+K1RXRj3ZNAg9+1cfCwbrQ6zEsw2+plHRs+q7UyZgGMYeudU3JSe
	 oajqyH/RBx8+p9wr7w2rD4ErHFlBpYO2Fiea6ZCaTegBPfFJ3yihPcsKn+GpjhUem2
	 01BFwVatNY//YQJevM4bwzCxC5YezubnYGnLKqZAWxkm+AdwDccVI8Z1OOX/mjgaan
	 1/89GYrv/gmGksWvJYGbVRS9kQfvaizcnnUCB5wPiHXFj1KyLQyMSAly1YYvQSgAI3
	 +Ye86iYve5qNmrBorvs1Eie7SjMECW1SiBeclA3WM3e7/2SJTVMBNpnhGzvkGp12d0
	 lWjSr2n252tLA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhenwen Liang <zhenwenliang@google.com>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
Date: Sat, 19 Dec 2026 18:36:18 -0500
Message-ID: <20261219233559.3293826-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121936-dynamic-canary-c624@gregkh>
References: <2026121936-dynamic-canary-c624@gregkh>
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
[ sashal: Used test_bit_acquire() directly with MMF_HUGE_ZERO_PAGE because the mm_flags_*() helpers are unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index c1a22e6a628e3..952f3389742fa 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -280,7 +280,11 @@ static void put_huge_zero_page(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (test_bit(MMF_HUGE_ZERO_PAGE, &mm->flags))
+	/*
+	 * Paired with the full barrier of test_and_set_bit().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (test_bit_acquire(MMF_HUGE_ZERO_PAGE, &mm->flags))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_page())
-- 
2.53.0

