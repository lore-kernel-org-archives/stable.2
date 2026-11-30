Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073176;
	b=l7+nOs0m9yGhJj8y3D2MgbHk0RB6xpfUYuOFmtt87Imw9YXzxzRMZR4WcJxxUKw9vuZw
	 ZVOo97AuipbaAkTjQBtQbc73qo2VlOGUYAzrI24Q6PLKNJhWpj4X4xCfmktCP1vmpKJXX
	 ReAz2slG27iplAzfYi6SXYSm2wmxWxhABNXpOw7yMvNM9JYw0BGkBMK59BQk4uKl1cT3H
	 3vOG+tfMswbVUzH2W7jvxlzR9l9a+A8xkQIZRxMQvLIR4TqR15Pm2bWQS54/v7rE0PiGK
	 fPxLZLPad80uC6Sw7OAi2HSh8ZXm6BInOoMPDjSmHjVqc1s/BDeU8oigYe+uuyXPqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073176;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=aqSHtNdu9XijgKkPQJFeEFPu0fbvUzdFG2t+cwMktWo=;
	b=q+5tSFIYt9/IJoD0odQ06yt8oaa2qJDOuxLZEgO4s+moXMPCzMLSRfEmpxhFswt8wqmS
	 y2Z6YkPHuP4GJgjEwHI+iMrE83hzJh5LlA5uGUqoQLBpapjwbqPxMVNw3DcjYXfc+WBjH
	 rlVIctA0L70CkBdrKI6yrKyBsostBB8y38oFsqpZ3SXUY80mwibnPFrmEZOS6oXTL+I7I
	 V8ObQjFNT0uBOiEgjM2N5hHTh/njRs+5cldXTQWIS+KmsuxBPOOI5t1wSxIzfTurtIu3T
	 pjEiiPVcAkFS48x87uZa48TSHUCdYGvBBrjGhyq+mn7KTZEJoxtTk1B3heONqTA1BYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xbPKbclD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q+wyZ4YR;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE0D606A320;
	Mon, 30 Nov 2026 21:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xbPKbclD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Q+wyZ4YR
Date: Mon, 30 Nov 2026 21:12:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796073173;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aqSHtNdu9XijgKkPQJFeEFPu0fbvUzdFG2t+cwMktWo=;
	b=xbPKbclDiblp6FK2YXxqdgB7tmg0PjQJZRNexoBg6VON42GUPUwM8y7YtCF0P4Yqe0G1ZS
	a2sRJxXWteT3dOUZDSFKAvQX6omYH/vizwIgxDutex3GMO0juz8ltYsDwgdIon2J3ovKfL
	bS1Ea5c/JMI3NKfQMg6Tmi2+izvXGB6HpHAzVX0GWqwfsDsno+pYE8LyqvJB1xN8agCPye
	Y4MsehBPjJMHBhMOO5z8m0E3IXga7A+I4+TGtWA9JXuUmGwUmkleykSMdKNKJ/ZrfjYv9t
	CVd8OT0s0vmr0/9vC9cuGYSwZ5K/Ejo1Ojp5WpPy5Pwbm3BgYWwgSm7Ba1qAGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796073173;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aqSHtNdu9XijgKkPQJFeEFPu0fbvUzdFG2t+cwMktWo=;
	b=Q+wyZ4YRW/ofKr11/sY+8IqCLc9Uc7uKVtk9pbsYN0WUI+GBTZJnF0v+XlWRuDqoEJ95nb
	6UU9ti6INYphJkBA==
From: "tip-bot2 for Andrea Parri" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] timekeeping: Mark auxiliary clock active under
 tk_core.lock
Cc: Andrea Parri <parri.andrea@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261130100733.13227-1-parri.andrea@gmail.com>
References: <20261130100733.13227-1-parri.andrea@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179607317165.1190409.2055510316742172466.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     b4c794ff2b232e081d8ad3f0575eba2c49442949
Gitweb:        https://git.kernel.org/tip/b4c794ff2b232e081d8ad3f0575eba2c494=
42949
Author:        Andrea Parri <parri.andrea@gmail.com>
AuthorDate:    Mon, 30 Nov 2026 11:07:32 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 22:06:25 +01:00

timekeeping: Mark auxiliary clock active under tk_core.lock

Enabling an auxiliary clock can race with a clocksource change, leaving
its timekeeper on the old clocksource until the next change.  On x86-64,
a timekeeper left on hpet after tsc is selected runs fast by the
TSC/HPET frequency ratio, 31 with a 3.1 GHz TSC and QEMU's 100 MHz HPET.

aux_clock_enable() binds the auxiliary timekeeper to the current
clocksource under tk_core.lock, but aux_clock_enable_store() sets its
bit in aux_timekeepers only after the lock is dropped.  On a preemptible
kernel the stopper thread can run in between, and
tk_aux_update_clocksource() rebinds only timekeepers whose bit is set:

  CPU 0                          CPU 1
  aux_clock_enable()
    lock tk_core.lock
    bind aux timekeeper to old
    unlock tk_core.lock
  <preempted by stopper>         stop_machine(change_clocksource, new)
                                   switch core timekeeper to new
                                   tk_aux_update_clocksource()
                                     bit clear, timekeeper skipped
                                   old->disable(old)
                                   module_put(old->owner)
  set_bit(id, &aux_timekeepers)

The auxiliary timekeeper then keeps the old clocksource pointer along
with its mult, shift, mask and cycle_last.  Since commit 2e27beeb66e4
("timekeeping: Allow inlining clocksource::read()"), tk_clock_read() on
x86-64 reads the TSC directly once tsc is selected, so a timekeeper left
on hpet converts TSC cycles with the HPET mult and shift.

Without the inline read, tk_clock_read() calls the old clocksource's
read() callback instead.  Either way, timekeeping_cycles_to_ns() and
__timekeeping_advance() read ->max_cycles and ->max_raw_delta from the
old clocksource, which is a use-after-free if it was unregistered and
freed.  That case was not tested.

Set the bit in aux_clock_enable() before tk_core.lock is released.
stop_machine() cannot run change_clocksource() while this CPU holds
tk_core.lock with interrupts disabled, so the change either runs before
the timekeeper is set up, which then uses the new clocksource, or after
the bit is set and rebinds it.

The disable path needs no change.  aux_clock_disable() clears
clock_valid before the bit is cleared, and tk_aux_update_clocksource()
skips timekeepers with clock_valid false.

Tested in a 4-vCPU x86-64 KVM guest with PREEMPT_LAZY.  One thread
alternates the clocksource between tsc and hpet.  Another toggles aux
clock 0, checks current_clocksource after each enable and samples the
CLOCK_AUX rate after every transition to tsc.  Unpatched, 3 out of 3
runs hit the race within 3 transitions to tsc.  Patched, none of
919075 transitions to tsc did.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: 7b95663a3d96 ("timekeeping: Provide interface to control auxiliary clo=
cks")
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130100733.13227-1-parri.andrea@gmail.com
---
 kernel/time/timekeeping.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 3668bd2..4f11708 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -3323,6 +3323,12 @@ static void aux_clock_enable(clockid_t id)
 	/* Mark it valid and set it live */
 	aux_tks->clock_valid =3D true;
 	timekeeping_update_from_shadow(aux_tkd, TK_UPDATE_ALL);
+
+	/*
+	 * Mark it active before tk_core.lock is dropped, so that any later
+	 * clocksource change rebinds it in tk_aux_update_clocksource().
+	 */
+	set_bit(id - CLOCK_AUX, &aux_timekeepers);
 }
=20
 static void aux_clock_disable(clockid_t id)
@@ -3355,7 +3361,6 @@ static ssize_t aux_clock_enable_store(struct kobject *k=
obj, struct kobj_attribut
=20
 	if (enable) {
 		aux_clock_enable(CLOCK_AUX + id);
-		set_bit(id, &aux_timekeepers);
 	} else {
 		aux_clock_disable(CLOCK_AUX + id);
 		clear_bit(id, &aux_timekeepers);
