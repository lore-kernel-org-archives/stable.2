Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347092;
	b=sc/pPs6kmfAO367eEvYhWRDdcA1LpBtcIGJrkcQ9ieQVMRZfUZ7K24xRjvsuVLQazRZ9
	 N7V8ncTKGk7jQCxFa+U0DE53M3i9FTD7k4680DpdzE+8KI6wlFtXjfnjUdejnrrebBMUf
	 VrojBqtNBi5aBMQoocgOgQN/c+S1iwZbQru8Bkb3+gw8XFXMdsKtlwRuIfsjeUydRujAE
	 bTTJf8Z63HYoQUWNn/RqfDXE1XRwnqCrh9gwlfiyz49cuinOYLGSgUl3Nnhk5uIDVyBWs
	 Psd3uuHVltRu2+ZMDPk242AxrhSgJ9PbRXUPyp6ioqIqGx3DCkwwy8V8mBawfjOKebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347092;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0IXmPz25GEi2OEqERE3ExTZ7f1vD1i6nSboPKCrhJAY=;
	b=DKR/dB9YWFQV9l7rUozskatoj3EWv2kLwtriOahqrOodBQ2ckjhRYDvNuIYQbtuuLppq
	 w4uUNfWpbSmFf2XYEAhcefM/LGZ9cZpabCwhusAm5wz7nSoHHrZjVXfZBudIvQdi2aNKA
	 CvZTzv8v9PSVRd7CtrsTH70uOAoZ6/dwK3MJCxChhSJAkkzN6zIBFodzEiLdYn4Kk19VN
	 moYvJdKbcepCuTh8+44tdOYRUxSdlsMX/cEl8xkKbbCx3yVR1pVAwOcee2Qqo8WxQdNAm
	 1/uU4JdU1iOhDS3zYrAShslRvPa6/+/rYGuUyYYJRpxqwKI7TdrCBEOZS2LvMIGV4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysCXnHif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9617606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ysCXnHif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 313091F00936;
	Tue, 15 Dec 2026 15:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347091;
	bh=0IXmPz25GEi2OEqERE3ExTZ7f1vD1i6nSboPKCrhJAY=;
	h=Subject:To:Cc:From:Date;
	b=ysCXnHifeorgnMaPYeGM3+Rf8dR2DZmH5KUfLt3xeTDPvJtyuHuALPoTLhhBj3BFa
	 GbE0KLdj1HgdjG9j3RZHSnjPjYcSh0ZAl8qir9kN3E9ceUiqx94FELgk02ggJxtkCG
	 feJe9U3nyqukjfM9IdU1PW255dTDqm+g5sJO6mzM=
Subject: FAILED: patch "[PATCH] drm/sched: Prevent overwrite of non-existing timestamp" failed to apply to 6.12-stable tree
To: phasta@kernel.org,christian.koenig@amd.com,tvrtko.ursulin@igalia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:58:35 +0100
Message-ID: <2026121535-public-obedient-7ff3@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x a18ae57cfd01f72fbab3182d7c034956694bcd55
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121535-public-obedient-7ff3@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a18ae57cfd01f72fbab3182d7c034956694bcd55 Mon Sep 17 00:00:00 2001
From: Philipp Stanner <phasta@kernel.org>
Date: Tue, 1 Dec 2026 10:17:12 +0100
Subject: [PATCH] drm/sched: Prevent overwrite of non-existing timestamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dma_fence timestamps could so far be written and read without any memory
ordering, a bug that presumably got overlooked because x86 is strongly
ordered. On more weakly ordered architectures, however, bugs could arise
at any moment since this is UB.

The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
to be read as true before the union containing the timestamp actually
has the timestamp set.

drm_sched currently (sort of illegally) overwrites a fence's timestamp.
To do that somewhat safely, you have to wait for the timestamp to be
present, otherwise you overwrite another member of the union whose
memory the timestamp shares.

Ensure correct ordering in the scheduler's timestamp evaluation through
test_bit_acquire().

Cc: stable@vger.kernel.org
Fixes: f7fe64ad0f22 ("drm/sched: Split free_job into own work item")
Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Philipp Stanner <phasta@kernel.org>
Link: https://patch.msgid.link/20261201091712.716354-4-phasta@kernel.org

diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 99252674e266..1a40a3549d7a 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -928,8 +928,19 @@ drm_sched_get_finished_job(struct drm_gpu_scheduler *sched)
 		next = list_first_entry_or_null(&sched->pending_list,
 						typeof(*next), list);
 		if (next) {
-			/* make the scheduled timestamp more accurate */
-			if (test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT,
+			/* Make the scheduled timestamp more accurate.
+			 *
+			 * TODO:
+			 * Stop overwriting a fence's timestamp.
+			 *
+			 * test_bit_acquire() ensures ordering so that only
+			 * timestamps that are actually present already get
+			 * overwritten (timestamp is a union).
+			 *
+			 * The counter-part of the barrier is located in
+			 * dma_fence_signal_timestamp_locked().
+			 */
+			if (test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT,
 				     &next->s_fence->scheduled.flags))
 				next->s_fence->scheduled.timestamp =
 					dma_fence_timestamp(&job->s_fence->finished);

