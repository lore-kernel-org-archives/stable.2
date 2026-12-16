Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423136;
	b=VwlKHGg4gaGc3P1+TOAthCYDHjs5jVTJC1cPt5XL/Dl5g4RvUNQU7x6Hnl1VZ70WPZWS
	 yTCmZtUEu1h5tiPTcQftVUks6V0iPXPLgoj7XL4IvKhfFgKdTXrWy9R9bAcG/xYHfZ6Qf
	 lkh1h7ZW1NUdVoFRonJwqfaKZKlEUD3y/BAfaIa0cy7zQ1NnNpVoy1PNnjC2xwGws6ztf
	 lFciGF7UqWX5CbLX400nOwPkJxJ26G6mE8m2L54IXL/2khCtexdiZeBBQqjGbL87o7RLl
	 JivSxdcM9tWEdQfDEdvszkkHWNKOtv+8S3kjFlDNdVWJxwdK+aCekFCSOcOaeWEGzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TDATFIS/d1jPuTEWUq7ZvZQ9ZEaBPkGtVuDD6LOuISM=;
	b=OBX9E7k9+H1rLA2fCMBjIiuZ5biRNamPII8MQjE/2kqsL21ix82I53V923jQ+496m5tt
	 8La6E3OWY+nehKPXqsqWimXfCeOxlQPHF1u6As02xOzz09SiiakPIqq1I7R6uRtR3h5R7
	 DVyF+TphEIAGfDXITJZEO1eet8wfQ4s+T6bsPGumNnxItPKnEbWqG4Bzlci+eCOcKUTro
	 akBVoCaP8e7hL0oCXbS1Wdz7/qYqRhlv34cJz6Pz14I7NDX2Y2pT3Oc/XJFaSl0fSqKsQ
	 5WXC8DSSgKmFaAvPqVY3ELK64D0s7cwdLWiZI2LFXS5/WdfkU/n3mgk9D4Uzqx3BdFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5yHEdKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F14606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5yHEdKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259EA1F00936;
	Wed, 16 Dec 2026 12:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423136;
	bh=TDATFIS/d1jPuTEWUq7ZvZQ9ZEaBPkGtVuDD6LOuISM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n5yHEdKoFNSaddT+Ie+10bLvrvwODutwn2l+EffENTf2pF1S150cvZdjGCkQm0uxr
	 pJOWfvNGgLdy9imUHbMu/8Gpqy0RGPrSmEgQBfoLjJIr6aI5OZYexpxsIzvKwZc8mm
	 Aa0BWoFpePUD9uhcqaeE5VR9ZEz44iINP9Sg+0vt4mjwtBg816cngjoMv12tG8VQJB
	 6qcemFf/Rfaghx6PSuwApaiAdW3zhrrwkZowe4HkGqy82L+Vx9bSrqtdmVlqB6dpY2
	 vQ2r3gjPJabwZRRliuM+WbaNxGeDeZ1+NgaoUzuJpaepttsrLM6SA5hkvKWrS3dZm2
	 8Jqy2OXERQ9WQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 3/6] kprobes: Do not disarm unhashed optprobe on dispatch
Date: Wed, 16 Dec 2026 07:12:10 -0500
Message-ID: <20261216030844.1741542-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030844.1741542-1-sashal@kernel.org>
References: <2026121521-faculty-culinary-5824@gregkh>
 <20261216030844.1741542-1-sashal@kernel.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

[ Upstream commit ce9bc14902d1c27b6c0eac25666e2516e13f2b19 ]

A new probe at the address of a force-unoptimized probe can stop
firing.  When unoptimize_kprobe() force-unoptimizes an unused probe it
disarms and unhashes it, but the next dispatch disarms it again.  If a
new probe was registered at the same address in the meantime, the
second disarm clears the new probe's int3.  For a module address the
same disarm would write to freed module text after rmmod.

Skip the disarm for unhashed probes since they're always disarmed before
they're unhashed.  With the fix, the new probe fires.

Link: https://lore.kernel.org/all/20261105-kprobes-optprobe-state-v2-2-7a2f5290baa0@columbia.edu/

Fixes: 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and asynchronous")
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 60d7b31ffca3 ("kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index b253a98dbbd2f..bfdf85cfaaa3b 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,8 +633,12 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-		/* Disarm probes if marked disabled and not gone */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+		/*
+		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * were disarmed before they were unhashed.
+		 */
+		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
+		    !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
-- 
2.53.0

