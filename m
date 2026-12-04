Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419163;
	b=3EoioIhaT+re2vw//+y3Pqc1NXskxlDxNTLKSLRDex9bH0HZVHztE36860p518QdG3qn
	 rzLEq2ajQ4bdP3FH/lnQaH1v1BpzA9HNI5/d6sjbhSND63KwNY8/Qt3AbVRc0mlKjnueE
	 2Sfp7kbqyyhd5chiMT5CrKPk/OFbvipRlGBy4xfvvgpEhZqfo1osF4aUUNciouuJrI1j+
	 pd4UXTTrR77QYwnGodMISs47iw0Cq25KA01HBhwSW/eMXRV+YJAtCQbUZ7YP3vsRfVk8Q
	 uHSso0/wMjRVPtPiqaS7W7So2lK3HPETYsO5y0qNon/yivY+rjpnWFzq2tIUGrUf0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419163;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=wQOgbfv1o7kp052JkD4UQZPjVK/Hls/UrpTC/T/P77g=;
	b=rhSxu17AIlie+sNaapnxp25Pj/kyYepx1Tj55QSdvWk1hJASKohNKP7mImnFYBWS9887
	 iImlt7DMNZdp9TcCJRBe/WS+kjKviq/MghIjU7egbqlUHOnlDZPzOseft663WkPcvGfPF
	 w4Gl5QSPy2vOge63Ocqi9tpKHrMNttgp7sxsOXgWjB9fIyjETE5DjPigq8hneGkoSIGzt
	 G5NFkHsDvy7a3BFGhFop95rmHrCvxGvKzXRxe2bHAVM6xds/FOMNLdeUsP3ft2uNSfPzZ
	 CLELFAVySxK2xijFrQG4Xxw+G3SuJlpUKViU8Ik9qNOtcPLOhCdizMkZVKGygO+AAJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=y1wC5Plp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jA1EXW7e;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06210606A32D;
	Fri,  4 Dec 2026 21:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06210606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=y1wC5Plp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=jA1EXW7e
Date: Fri, 04 Dec 2026 21:19:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796419159;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQOgbfv1o7kp052JkD4UQZPjVK/Hls/UrpTC/T/P77g=;
	b=y1wC5Plpx/kgGyW29eJatfCjA7hM/n0H7ipTmPHldq2F9VNZZBHBlSccotS0CDgtUbMBoH
	xaFYVgCaFG1FYzh2m8EJI74GRoQl93Kk2l441N9FFwf7XUVjlDZdQfcaOGSFCy9OoZeZDA
	cHeo9lCCb0wwUB5XWpUqgQH+NImbadapTbOhnHRYDuPPNdUm2ZtINh/gxLtwMpbNE1VJfG
	af7GKF1/amWkrp72SuU5MFHwfEthz4OwLR8rSL6S6oaP7pRL/BavbVDkW+szx77QzkPt5M
	5mhyglZ3eFxvRbSDZdh2XjmhbGCbQGJeMar8h5UUZzf5TVx/6wK7T8K50Aeong==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796419159;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=wQOgbfv1o7kp052JkD4UQZPjVK/Hls/UrpTC/T/P77g=;
	b=jA1EXW7eYdprw2nWl3INd6mADQJ6N582Vo2xj/B7Wc4leE1o6mQv/44HBJui/7M4pkCjKu
	NtjlfK+5KZrT+ZDA==
From: tip-bot2 for =?utf-8?q?Beno=C3=AEt?= Monin <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] time/sched_clock: Call
 enable_sched_clock_irqtime() with IRQs enabled
Cc: "Chen-Yu Tsai" <wenst@chromium.org>, benoit.monin@bootlin.com,
 Thomas Gleixner <tglx@kernel.org>, Herve Codina <herve.codina@bootlin.com>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261113-sched-clock-might-sleep-v1-1-e11e404fba10@bootlin.com>
References: <20261113-sched-clock-might-sleep-v1-1-e11e404fba10@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179641915733.2082270.11716388502820703590.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     08ae43ac43019abf1161e75db98075ee1f20f052
Gitweb:        https://git.kernel.org/tip/08ae43ac43019abf1161e75db98075ee1f2=
0f052
Author:        Beno=C3=AEt Monin <benoit.monin@bootlin.com>
AuthorDate:    Fri, 13 Nov 2026 17:40:09 +01:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Fri, 04 Dec 2026 22:16:34 +01:00

time/sched_clock: Call enable_sched_clock_irqtime() with IRQs enabled

sched_clock_register() disables interrupts with local_irq_save() and
calls enable_sched_clock_irqtime() before restoring them.

With CONFIG_IRQ_TIME_ACCOUNTING, enable_sched_clock_irqtime() calls
static_branch_enable(). With CONFIG_JUMP_LABEL and CONFIG_HOTPLUG_CPU,
this takes cpus_read_lock(), which eventually calls might_sleep() from
percpu_down_read_internal(). So with CONFIG_DEBUG_ATOMIC_SLEEP the
following is reported:

  BUG: sleeping function called from invalid context at include/linux/percpu-=
rwsem.h:51
  ...
  Call Trace:
  ...
  [<a8000001008ad9c4>] __might_resched+0x3ac/0x3d0
  [<a8000001008598b0>] percpu_down_read_internal.constprop.0+0x30/0x1b8
  [<a800000100af5ddc>] static_key_enable+0x14/0x30
  [<a80000010099b600>] sched_clock_register+0x2a0/0x370
  ...

Most callers of sched_clock_register() are early init functions,
for which might_sleep() stays silent because system_state is still
SYSTEM_BOOTING. However, platform drivers such as timer-nxp-stm,
timer-ti-dm, timer-mediatek and timer-rzn1, as well as the mips-gic-timer
promotion work, call it later, where the warning is reported.

Only the sched_clock data update requires interrupts to be disabled.
Enabling IRQ time accounting only flips a static branch, so restore
interrupts before calling enable_sched_clock_irqtime().

Fixes: 2707745533d6 ("time/sched_clock: Disable interrupts in sched_clock_reg=
ister()")
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Beno=C3=AEt Monin <benoit.monin@bootlin.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Herve Codina <herve.codina@bootlin.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113-sched-clock-might-sleep-v1-1-e11e404f=
ba10@bootlin.com
Closes: https://lore.kernel.org/lkml/20261109095036.GA722431@google.com/
---
 kernel/time/sched_clock.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/kernel/time/sched_clock.c b/kernel/time/sched_clock.c
index f3aaef6..b4e317b 100644
--- a/kernel/time/sched_clock.c
+++ b/kernel/time/sched_clock.c
@@ -238,12 +238,13 @@ void sched_clock_register(u64 (*read)(void), int bits, =
unsigned long rate)
 	pr_info("sched_clock: %u bits at %lu%cHz, resolution %lluns, wraps every %l=
luns\n",
 		bits, r, r_unit, res, wrap);
=20
+	/* Restore interrupts now as enable_sched_clock_irqtime() might sleep */
+	local_irq_restore(flags);
+
 	/* Enable IRQ time accounting if we have a fast enough sched_clock() */
 	if (irqtime > 0 || (irqtime =3D=3D -1 && rate >=3D 1000000))
 		enable_sched_clock_irqtime();
=20
-	local_irq_restore(flags);
-
 	pr_debug("Registered %pS as sched_clock source\n", read);
 }
 EXPORT_SYMBOL_GPL(sched_clock_register);
