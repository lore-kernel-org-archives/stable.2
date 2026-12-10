Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892559;
	b=R0mO198l6UHaNKVACQQBgMmcrzBC1AXM0r/cPn1TMGZlG8fG5DPYkLYel14aqslEK1l3
	 7kSA9XFfA6xY79q8kWzwe2p5Ar7TnZwdZbvItGtfTORQa/fNYb9No0CngkDdz1kbTa8Bb
	 UgyX5rirw0oUtPPxSwv8jJ8SKj5//OCnMm6oeAFKnPtn6qaLhlTPE+uAuXnji6mGlzO86
	 8rolPyTvFhqFtjju7A1LnBShS4XK6szP3LMi/vhmKhYxlz3v/g9O8UEuCkkZf4QJsH0Dp
	 qozMvmfPLikcAeYDPJs04VOZiQLU6pu4ssvpMWxD2kVmxH17LZ5rGUAr1ERW/40nr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892559;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=t3P7tZp/dgfOL2W9zmiF8FoiqZA93t6syC5jV1n8JeU=;
	b=fJ7BeG/LtQPWtiA16+xUH1KNCdPR3LXbOXV0BudKlzlIqGxcD3xD4G0AXQnZSs0h6T4e
	 tDBXOx9jKqkPWZfMmmAfJze2xRAcB3OvD6OYVEjiJ01Yq31gHv2tX9Xv+gY7AcZXXRjMP
	 RMwvvUNrSd/hAM/5Fgk1CTZ/B9Lzo5lqSngiWeE6S9NYLaMEiOyY1YJKstDYV0iAG8ys8
	 pCf/k3yL2Zptw9kGzx9jBeye6NA88Twcw5rfHo7XdHWzr7HfhSmSaJ2kH15J6aCnJjoMt
	 RrZjuFJZ/zSzbt93S7uazzebD5W5Fi/3bMHfPYjaZz5wl6wTp3xnYOm3jBqh5ZLLgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fl0TypKf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zP6mPd8L;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5824C606A31A;
	Thu, 10 Dec 2026 08:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5824C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fl0TypKf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zP6mPd8L
Date: Thu, 10 Dec 2026 08:49:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796892557;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t3P7tZp/dgfOL2W9zmiF8FoiqZA93t6syC5jV1n8JeU=;
	b=fl0TypKfZG76mqwmBBNoktCl4ONl0VWJ8rb36u+9kMR+KP2TQKrKgISxB2gkpQ5TPq+ZeF
	0J/6KNJ4aoz5ZRhtQ3SMQ0TXrT9g04hEuY9BTY5k9zZ5sRnLNefojxIsL7ZVZeGL7v6qcU
	wBofpkoFd1nyYv4oGGrLRCkjbcoyVQofNdtyUpYEn2c5hPphuU4f56BbLk3WgGGQdfEFjR
	uDJli+hSKn/3zufnnQoZi16bvQM9Th649FTMJ1dtp5oMWSbFsj/tMCiPx945GJxPF8lQzc
	F7wTrjjIaI/Ea6DfFW7eXyCYWkRh6TxYKsUCqjH3AtTPWJpRFrMz6pcGRj8Xlg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796892557;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t3P7tZp/dgfOL2W9zmiF8FoiqZA93t6syC5jV1n8JeU=;
	b=zP6mPd8LFZ8Y7aWJMa+rUa7SG8rJXxIc0gdIdc9cfdNOZ5f9k40HzC55Mdzn1ZIG35mVvR
	kdH1Q0oJOT+/4nBQ==
From: "tip-bot2 for Jingyi Sun" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: sched/urgent] sched/pelt: Avoid 32-bit overflow in accumulate_sum()
Cc: Jingyi Sun <1045704958@qq.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tencent_27B5849FC2B8DFEA5E57F80B2DC14BA3410A@qq.com>
References: <tencent_27B5849FC2B8DFEA5E57F80B2DC14BA3410A@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179689255521.2286038.11233679348334571825.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/urgent branch of tip:

Commit-ID:     da4a6f99fd04a91f5e27b829668a726df8bbf376
Gitweb:        https://git.kernel.org/tip/da4a6f99fd04a91f5e27b829668a726df8b=
bf376
Author:        Jingyi Sun <1045704958@qq.com>
AuthorDate:    Wed, 09 Dec 2026 20:55:44 +08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Thu, 10 Dec 2026 09:30:04 +01:00

sched/pelt: Avoid 32-bit overflow in accumulate_sum()

In accumulate_sum(), sa->load_sum and sa->runnable_sum are u64 fields,
but both `load` and `runnable` are unsigned long and `contrib` is u32:

    sa->load_sum +=3D load * contrib;
    sa->runnable_sum +=3D runnable * contrib << SCHED_CAPACITY_SHIFT;

On 32-bit architectures, both right-hand expressions are evaluated in
32-bit unsigned long before widening to u64:

- For `runnable_sum`, `contrib` can reach LOAD_AVG_MAX (47742) and
  SCHED_CAPACITY_SHIFT is 10. In update_hw_load_avg(), passing
  capacity =3D 1024 overflows 32 bits as soon as contrib >=3D 4096 (~4 ms).
  In __update_load_avg_cfs_rq(), h_nr_runnable >=3D 88 with saturated
  contrib also overflows 32 bits.
- For `load_sum`, on 32-bit kernels scale_load_down(w) is a no-op
  (NICE_0_LOAD =3D 1024), so `load * contrib` overflows 32 bits with
  >=3D 90 nice-0 tasks (or even two nice -20 tasks).

Observed on QEMU ARM32 (multi_v7): calling accumulate_sum() with
delta =3D 5 * 1024 (contrib =3D 4795), load =3D 1024, runnable =3D 1024
produced sa->runnable_sum =3D 732954624 instead of 5027921920 (wrapped
modulo 2^32). With the u64 cast, ARM32 matches ARM64 (5027921920).

Cast `load` and `runnable` to u64 before multiplying and shifting so
the intermediate arithmetic does not truncate on 32-bit kernels.

Fixes: 9f68395333ad ("sched/pelt: Add a new runnable average signal")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_27B5849FC2B8DFEA5E57F80B2DC14BA3410A@q=
q.com
---
 kernel/sched/pelt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/pelt.c b/kernel/sched/pelt.c
index d10d57b..1df3b0c 100644
--- a/kernel/sched/pelt.c
+++ b/kernel/sched/pelt.c
@@ -140,9 +140,9 @@ accumulate_sum(u64 delta, struct sched_avg *sa,
 	sa->period_contrib =3D delta;
=20
 	if (load)
-		sa->load_sum +=3D load * contrib;
+		sa->load_sum +=3D (u64)load * contrib;
 	if (runnable)
-		sa->runnable_sum +=3D runnable * contrib << SCHED_CAPACITY_SHIFT;
+		sa->runnable_sum +=3D (u64)runnable * contrib << SCHED_CAPACITY_SHIFT;
 	if (running)
 		sa->util_sum +=3D contrib << SCHED_CAPACITY_SHIFT;
=20
