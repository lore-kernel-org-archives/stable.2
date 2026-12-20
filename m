Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726136;
	b=KZjpKxpbBR6LWHlHeRy/lva7qbeY83YKgirJ8qp7L9zIabQeZRcspyE8Zdh5VMJK9YVp
	 vpsEAEMr6Swy5TN8SbWdvrBF3D9QnArmj+xXMYO46GqIz0k1nxu+YGdl8AYsXS0IhaDnp
	 0uLGVMF658v8DqwtLELG+Rl+U3s5Dfw4JkbmiH9uPwwmSimRQeaOFtLtGa11A7qXVxfZk
	 0oEIY570hrOQwhYdqkNZYrUMxo/53dZ3YR1ERCbJOHYUGx/vZlQejRE6Lb8yfNGfWDDNH
	 +j42DpiKmkJo7NOQZoQ8nPfIFyKpUGWuKjr9cTqlPXllMXQZFC5SYLg/CC6pneMuykQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2U3v2ho4CimBlBO09klLA03JTde65qLMI1B8dWsCpOg=;
	b=CJ3EFU0VX2zFolDKtX+iC4RnTdolfJ4PZzPVHo0i87JNIC6Ktpu+STcdOevYWR+lknLi
	 xD0JDhXpS9IeWJ11FhbF7KVwuDT8orLeIrTAjXNCrvb+iGNqFo5l5XKr25ThiBjyvUnwp
	 utHEyiZwVtBeFuIlm7On8Uzn+krE4YiFgs/G5DBNtMolZcozBLC3+HNkmPnxgnJDCGkB9
	 7kezrA+PkWSmNz74T1+Pfr8tdM9Tj2xDKYAIKUI1S8mxZfAcq22R5eY768E6oaCVE/0Gc
	 4cUgdJIp6C6/k+/rSxuh/1zK1MX+h7JpgQ48R5yYsjcKgbiBAAgG7jAh4s0N6CvBeMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIBTpNzp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2583F606A332
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 00:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIBTpNzp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8871F000D9;
	Sun, 20 Dec 2026 00:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797726135;
	bh=2U3v2ho4CimBlBO09klLA03JTde65qLMI1B8dWsCpOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TIBTpNzpX4S/MzhlR9iUKdM8AJ7beWbPBEQXJItmHFANliSUzcS+MIK1x3imIYVcn
	 2haekh8QiWNaAIWXVM50Ea57gRh3IYgKULaYhh52FnUHKhwHmoEEq5/pk3U/QsMD33
	 +V+h8iJztYafMt8SMACRv8snY/5HPDyVu4wXF612eFvmucJWKqBrvZkQ7Xk8lWtYJw
	 y01NVlonln7PJPs+WTqSKxZKL1DRZov2iWBNPpCqoFBJVoevzwFdjU0fexWk9+1gTp
	 swPzwXozTNdy/IwCcUWDnqvmEpHVLJAj1c5W/GWq70jylaEJCh7iEbkG37gxtTUJOg
	 oygGY5nlK3mSQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhenwen Liang <zhenwenliang@google.com>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
Date: Sat, 19 Dec 2026 19:22:13 -0500
Message-ID: <20261220002150.3496182-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121937-wikipedia-rocker-2168@gregkh>
References: <2026121937-wikipedia-rocker-2168@gregkh>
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
[ sashal: Adapted the huge_zero_folio flag check to access mm->flags directly in the huge_zero_page code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 4b5b22f4f3796..dfc17dd61cb62 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -211,7 +211,11 @@ static void put_huge_zero_page(void)
 
 struct page *mm_get_huge_zero_page(struct mm_struct *mm)
 {
-	if (test_bit(MMF_HUGE_ZERO_PAGE, &mm->flags))
+	/*
+	 * Paired with the full barrier of test_and_set_bit().
+	 * The flag implies huge_zero_page is visible.
+	 */
+	if (test_bit_acquire(MMF_HUGE_ZERO_PAGE, &mm->flags))
 		return READ_ONCE(huge_zero_page);
 
 	if (!get_huge_zero_page())
-- 
2.53.0

