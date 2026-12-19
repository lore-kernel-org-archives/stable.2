Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688826;
	b=NMdg6u3q4dTTmTV+U9fxFlWHjmDuie5TUdP8xy4cAsQ94srtDS4gIihLiMtkpyUkRfMm
	 zUAIJupMDSego4wl2Aro/CcH4mNPOWh+gsgQ8CNfjDbVRnd0RHa6oBA5tVUfpm/egq9aX
	 uO7HR1eajtlcanwMkggbfFGU04RymeQGFPi30HI/mE9a0QyiLNk3uf5rzR2B55Ddru8y4
	 aXp1zzGUQQde3U3Zcc5P3v+mNzOkFnH1+31mtauQEsp6DeAf2UuFhkDGVBXsQSMBfI8vA
	 V3bsBfvNDDbznuY1Vl8AFY1COS+truRHE4Hs9a+oMcZ2jCMDzQgGW5736mS2o48E8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688826;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YPhLuEgBmi+kN9bEFW8ekOlHfnv2OUM3m0cPKXsisv8=;
	b=Ll+Mu8Snec3aUR1zf7oTjy8PYlL/68Wb5LHapJfwT63Kq63UvrTw6J+9N3+OgLZvPv/9
	 Hc0O16zeCTHNg5zJobx++1mixPOnqVt1dD//8HucN0GiAjvGMw//AmfRCjNBP2OS0AEfR
	 jm/PNVXB1LgX8bpA6q6Xna7qIweQmiixEfyIMkwnd9ljbDGKrFuBe3VI9CDP0LEWOcnED
	 1c6of/hzzCyCaIIcQ73/ldt42hwqjFEcIde84kT/XjAhTs1XkmDW9ORGfE5yj9R/bhwF6
	 uD+CVRsHgQ8l8dWcvyiumgr+2+4gQmgtQ6uLL4Omevj64n+g5eotbwroaFkAaw9GWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QE2ev4/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9AF606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QE2ev4/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 710A51F000D9;
	Sat, 19 Dec 2026 14:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688826;
	bh=YPhLuEgBmi+kN9bEFW8ekOlHfnv2OUM3m0cPKXsisv8=;
	h=Subject:To:Cc:From:Date;
	b=QE2ev4/rqoS0MAPRnrUNJ9BHDvjkHaXVJgAOJ8B/ELyY3IP50IrDQ+tFg6QONGtzZ
	 AUuFEu4VPmZ0ayh74HZ0d+UQX+fPC7++gkPMN2SISsDcRzRYRb23HXd/HR4LR1HHwA
	 1ZTMv6ZyCxtUeSKfAtTasiOasNsOom54Xraf9VUk=
Subject: FAILED: patch "[PATCH] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the" failed to apply to 6.12-stable tree
To: zhenwenliang@google.com,baolin.wang@linux.alibaba.com,david@kernel.org,ljs@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:46:37 +0100
Message-ID: <2026121936-dynamic-canary-c624@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 09462829c7cb71d458fe3214fbf169e15c031adf
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121936-dynamic-canary-c624@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 09462829c7cb71d458fe3214fbf169e15c031adf Mon Sep 17 00:00:00 2001
From: Zhenwen Liang <zhenwenliang@google.com>
Date: Mon, 30 Nov 2026 12:53:01 +0000
Subject: [PATCH] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the
 huge_zero_folio load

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

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..e26de2ec7b0d 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -929,6 +929,11 @@ static inline bool mm_flags_test(int flag, const struct mm_struct *mm)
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
index d065b26a94df..139471a861ed 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -395,7 +395,11 @@ static void __init huge_zero_shrinker_exit(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())

