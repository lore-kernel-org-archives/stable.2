Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853971;
	b=llpkNUMp8GIMddSnbOF+7wLfYttuQsSFaqfDyWqvSTogOBjIsyTQJJeEJlyle3jGsaqx
	 A15IWbl5YDQJSCvn0NVy1IWWQnnYlHJhoho+56PhlxE6fyoB7ewTetgectUlT+0/8IRCa
	 af8BK0L3qepv5TcBQTyrX+OJALikU5KjL52bDPOyWZAjVTwL44Yf4S8uKkWdvOAqYh3iU
	 jBoF+kGH1h0gqXmoXMTzmQsjVClUiKXSwOYDWJtv18I3KnzFDLj4cmXP1bJht2soXPH+j
	 4HrHZeWQNCWLIw9MjlFaRaimlC59EtmraMMREcJESuDJRvQS7ywgjNaglM9tdQfH3Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a8cdoH6DPvJMkGd2c2ofLupzFDQ8ByCbxoea3MWwWlk=;
	b=sSFrpqfPZlDBE94aF3bj8Sat1YMyPmcAAx54ytMT62T00n6nNMcyCU2OzFigfoxjSN9l
	 laR9jkz+AnZeqHzhwocfp21FHG+23xsTvk3bMRM1FV8zWBjQbfKM7j+8xmjzVvsU8EuPg
	 scRY4yv76u2NRn+esJZGKb9f1tgel9Kf4Ci2qqhaf28Q/muP7pHiCO4VKWvuM9D/0c1z9
	 pHZAWMfKbDSMud5y9y0enBGwXuNCgFQX/E8tDambAmEvxLpe2XNCwZ+rp7NH3R611ZfpH
	 Pt0wtCOrMAB/YA2UchmJVaP3REFvMGzhnpBYrCALpMzr64WmyjxtpKW4RTT0KxqHdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6XIJgbj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 90D19606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 22:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6XIJgbj
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8C2541F0092B;
	Wed,  9 Dec 2026 22:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796853971;
	bh=a8cdoH6DPvJMkGd2c2ofLupzFDQ8ByCbxoea3MWwWlk=;
	h=From:To:Cc:Subject:Date;
	b=E6XIJgbjsB2/EjxMGmy8fxOKGEqd/8MojahmRUrp26bEGzT61jyjgKw5K7QO6ALHJ
	 jlGJlTYzuG8h5vq6xYNpG7RfFSTon6kHcvHEzD5eWgexaVm2zzECnDCNwdmtsxAUhA
	 MzwOEkf4PPJRqrUFs1N+SfQtq6FcqZZ4g7S9tUPprHesNUhi5xMXyjx8uj1fqrXunk
	 9XRHpSI1y4rPqEK/9qkyqINJBzCPCEj8VfxJX3jrN2C0YdakKocSR/UFno/vFtjYB7
	 DfrAwgTRYUqbu8KX4IUXH0/f2lcDVXPNlwCUeXZ5tDadm752ImkHEPl//8YIBQ9LR8
	 dDtHXKjwf/B8Q==
From: Jarkko Sakkinen <jarkko@kernel.org>
To: Andy Lutomirski <luto@kernel.org>
Cc: fsdevel@vger.kernel.org,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Andrei Vagin <avagin@gmail.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Dmitry Safonov <0x7f454c46@gmail.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH] vdso/timens: Publish frozen offsets after vvar initialization
Date: Thu, 10 Dec 2026 00:05:52 +0200
Message-ID: <20261209220552.1257862-1-jarkko@kernel.org>
X-Mailer: git-send-email 2.47.3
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

Concurrent time threads can see frozen_offsets before vvar_page is
published. Synchronize the froze_offset update with smp_load_acquire()
and smp_store_release().

Cc: Andrei Vagin <avagin@gmail.com>
Cc: Andy Lutomirski <luto@kernel.org>
Cc: Anna-Maria Behnsen <anna-maria@linutronix.de>
Cc: Dmitry Safonov <0x7f454c46@gmail.com>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: stable@vger.kernel.org # v5.10+
Fixes: afaa7b5ac7c8 ("time: Allocate per-timens vvar page")
Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>
---
I found this while working on multi-threaded stategraph driven randomized
and artificial container runs for runfd's kselftests. There was no failing
case but out of interest I recorded syscall graphs, and was skimming the
functions around the near proximity of CLONE_INTO_RUNFD, and spotted
this.

It's alien code to me i.e., false positive risk is high. I merely
putting this out as "just in case". Be free to nack.
 kernel/time/namespace_vdso.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/kernel/time/namespace_vdso.c b/kernel/time/namespace_vdso.c
index 5ac7b6a6d3a8..a61e5cb63e41 100644
--- a/kernel/time/namespace_vdso.c
+++ b/kernel/time/namespace_vdso.c
@@ -93,8 +93,8 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns == &init_time_ns)
 		return;

-	/* Fast-path, taken by every task in namespace except the first. */
-	if (likely(ns->frozen_offsets))
+	/* Pairs with the release store below. */
+	if (likely(smp_load_acquire(&ns->frozen_offsets)))
 		return;

 	guard(mutex)(&timens_offset_lock);
@@ -102,7 +102,6 @@ static void timens_set_vvar_page(struct task_struct *task,
 	if (ns->frozen_offsets)
 		return;

-	ns->frozen_offsets = true;
 	vdata = page_address(ns->vvar_page);
 	vc = vdata->clock_data;

@@ -113,6 +112,9 @@ static void timens_set_vvar_page(struct task_struct *task,
 		for (i = 0; i < ARRAY_SIZE(vdata->aux_clock_data); i++)
 			timens_setup_vdso_clock_data(&vdata->aux_clock_data[i], ns);
 	}
+
+	/* Publish the initialized vvar page to fast-path readers. */
+	smp_store_release(&ns->frozen_offsets, true);
 }

 /*
--
2.47.3

