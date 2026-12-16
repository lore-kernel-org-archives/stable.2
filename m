Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423121;
	b=k0jfsFvLLqtNezP1zQ/XeBO/yHcA0QLimO3c+mSQVlOI/w52WfgYifKOWrCifaoRR+Oi
	 UUmnb0CHgR3tqLevijllPTUiUHxYtrE1pVwx0ASWvXtRrsti0CV9xq9TPrdZN7eFif49S
	 OuZgK0A6cfIedEvKQ/oHxTp0h0A5Com1k9Iyaai59ol60jVpL8vlNYGZksa6yhgWgC/4X
	 MkEPx5LVYB4WHjpMJrDbNd+LV1l3hv+mNWRh00kp8T53VfVQi0DP/3DiJQYre0HwYEsNr
	 S4ijaUlg9LtldIGLB8yYh5Af0KH9g76GD2wBQ4P36EMIQa2ez1QycohEwCbV4bIsTpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mmXnO5+wUi/JjH6f7EPCuwcsPw83ihXe2urNJIUokik=;
	b=NgTpOhE4KX4cJZhZ103O+6gu2Fjq82C5h479/lAFku9F3zhBCEH6zU4q/nm1zHTGKcJy
	 sz5UrtnhprRZmFRWfV3L9luN1arnACAWDrVtKhc7l65WW5dVGnrZDrRkdqFZuyuaFt9rd
	 nsxIZqA4z5NybxC23bG1RvyfsHb9rlnxukUFAHlRtHvDaEb7GYwb7XqTzwj1Z2coVaBmy
	 xRnhINRIUS/ly0zHqf46LujDxE6TRhc1/xDuJcdV2B32adpF0R0yJ7bWtmnIxA9Uzx1A+
	 XuHnmXAlEhpWrz3FFBazuKkrspYvwWpFwZ9eciUm7PxrGbNCDn6GX00XSf3QumfJtkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5sneaFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10D2606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5sneaFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13EC1F01562;
	Wed, 16 Dec 2026 12:12:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423121;
	bh=mmXnO5+wUi/JjH6f7EPCuwcsPw83ihXe2urNJIUokik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X5sneaFcLKnr0xe0hgw0/6kibmxId40mZkOvERQ8sjrPt3kmEKt86K78XA5mMxs4i
	 q8/sexyR9jF5zttnNuAB+LwAnTgw3gWsH+b8d2uRFjwzNCB1+lxmAlhCqkzvE2IljR
	 hFwMGz8qL+bCc+oFIs72QjnX1TRM1j/HCIffymAD7mXG6K56GasZ0lLI7hRGbGFnQD
	 coiy6CoObp6YQXaGA7iTwUKn29V77SOcqNV35bxhZX178FsQ+Zaq2nmMfacDoQBcCm
	 oPOoCkOqA1z9dw1JTqRnbmjfonq8D8Z4uTctISltSvkUtuvl6MxAWj3zjaqbewqCcW
	 X8x9Ive1Vm+SA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mani Tofigh <mt4022@columbia.edu>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 4/8] kprobes: Do not disarm unhashed optprobe on dispatch
Date: Wed, 16 Dec 2026 07:11:53 -0500
Message-ID: <20261216030904.1672893-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216030904.1672893-1-sashal@kernel.org>
References: <2026121509-shopper-crazed-3ea8@gregkh>
 <20261216030904.1672893-1-sashal@kernel.org>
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
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 250f659507e25..ca667244e95df 100644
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

