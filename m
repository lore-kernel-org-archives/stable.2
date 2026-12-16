Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420703;
	b=CzUSfvSlejlabiRGFsstDKATUIVyBCLMJrySe/tyF8hjX7PA3+W23a100dvTIliX+3XJ
	 l4UgpzSt5s5Re1TXN4F5vyZ1eKCsD+iqsfnMVFGCC9m6m3RXy6Mq9dWL6Y8A54iP4ARtm
	 G1BoIdai22dERerLbImyaEwJ6u/PehiTwkkPHM5YcGMW4w0lHbPM58bPLNbA9uvLKXsFy
	 v6yFI/pyvtwaUIddlkO2PuFhHiCMTvHMqLoukc3RxOae801gxSB393oes3SM3anUce2rq
	 pCXPUC5bSxAAlvLrRU7pHOqYQ9bsY99JLix1swGrbD4u+y6icihVAmRt4PGCrBBRbmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420703;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y63wOGNbT9CuzkgiebkJ3OFHl7lBpIe435fSKBkejus=;
	b=lvl3+Er7ELNRwhkpEeZZmowpedK7DGuC1pNqACc03eBngIJCTSzMPVRZWKuj2pYWZ7U4
	 eJaCrZTcay8MpSjWo1DaZl9td0xlBTougixHhl3eL269qhcvw//dg86heILM7e04rd3i/
	 8o7sOvKaM9Seaxazjh9/i8WGLkosohDRG+CalvMGIVQX1uUPKzC4dSZrjYc+uUf4jwDzn
	 2dE6t/ArqJLXLSc2blM0TMyaIU/uKTN9VZ0zD0VBgBzu/QalpYXVtEOaj2Q+IA/QJ4tdy
	 kE4uH/Mia2vlK1lQA2aabztccXFzTz5RGRbH5f+fLEX3EG/cvELfqZXRKhfUmktgYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J9vYRLTt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC456606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J9vYRLTt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC3F1F01562;
	Wed, 16 Dec 2026 11:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420703;
	bh=Y63wOGNbT9CuzkgiebkJ3OFHl7lBpIe435fSKBkejus=;
	h=Subject:To:Cc:From:Date;
	b=J9vYRLTtkfd+wPwMRZ6icsoKcZmCnzCjOBoLQar+wkmHTX3x4OKHDWtxn2dQFZW2H
	 NXpm7KK8yWr0iW8Q4mT/otHOTd711rr1nh1Jq3Kp4YATrfXPy8igAQ7bT1t1SIi+Ri
	 2E2iT5o0FlIrMGxoTeUJ5X2cDN23vHVlxdG3H924=
Subject: FAILED: patch "[PATCH] perf/core: Don't let BPF programs read an uninitialized" failed to apply to 6.1-stable tree
To: usama.arif@linux.dev,mingo@kernel.org,peterz@infradead.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:53:50 +0100
Message-ID: <2026121650-vibes-snowfall-a587@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c9ef606bc68a7bbbaa5fc9cef968a5226c12a283
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121650-vibes-snowfall-a587@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c9ef606bc68a7bbbaa5fc9cef968a5226c12a283 Mon Sep 17 00:00:00 2001
From: Usama Arif <usama.arif@linux.dev>
Date: Thu, 19 Nov 2026 13:10:45 -0800
Subject: [PATCH] perf/core: Don't let BPF programs read an uninitialized
 sample address

A BPF program attached to a perf event gets a struct
bpf_perf_event_data, and reading its addr field turns into a load from
the perf_sample_data the sample is being assembled in. The verifier
allows that load no matter which fields the event samples.

perf_sample_data_init() used to store the address unconditionally, so
the program read 0 when there was none. To touch fewer cachelines, it
now stores the address only when it is non-zero, and
perf_prepare_sample() fills it in only when the event samples it
(PERF_SAMPLE_ADDR, PHYS_ADDR or DATA_PAGE_SIZE). For all other events,
including context switches, cpu-clock and hardware counters like
cycles, the program reads whatever was left in that stack slot, often a
kernel pointer.

Kernels built with CONFIG_INIT_STACK_ALL_ZERO, the default when the
compiler supports it, mostly hide this by clearing the struct on
function entry. With INIT_STACK_ALL_PATTERN the program reads the fill
pattern instead.

Clear the address before running the program if nobody filled it in,
the same way the SIGTRAP path already checks PERF_SAMPLE_ADDR before
using it. Events without a BPF program are not affected.

Fixes: 7b0846301531 ("perf: Use sample_flags for addr")
Signed-off-by: Usama Arif <usama.arif@linux.dev>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261119211235.99805-3-usama.arif@linux.dev

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 42bd8adfe55c..ee5113451057 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10819,6 +10819,9 @@ static int bpf_overflow_handler(struct perf_event *event,
 	prog = READ_ONCE(event->prog);
 	if (prog) {
 		perf_prepare_sample(data, event, regs);
+		/* bpf_perf_event_data::addr is readable without PERF_SAMPLE_ADDR */
+		if (!(data->sample_flags & PERF_SAMPLE_ADDR))
+			data->addr = 0;
 		ret = bpf_prog_run(prog, &ctx);
 	}
 	rcu_read_unlock();

