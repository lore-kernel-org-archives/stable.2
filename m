Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530532;
	b=PwUze9XPQipi5ayfpUwT+6RaSHnOhs2uBXBtE02zjzOavcmPlaa3sFnq2UxPSVYiG4us
	 7D/bqn9KMrTLrDOBYlsfJZZcuYln5Bf6zxdmEkSXdFGBAItjsntfUcz8u9irDyYkXcX9Y
	 MHl4VvKnFkJ0a/9DuTp++UTd1UeJ0uXMlJsSrgXbZ24FSYSCVXexPRtw5H3UTIzR1jD1i
	 OZWjri8HxpRwORro8jcua71V+Wsb3QkV7b9WJ3EJoJUhbZxxJ4u64dAiiBXWmhMFodKKO
	 JCa2etT7xhkpG2Vf1CGnvh9NXV5ruJi5fstwN1YSjM8awsMe3QcNa9yuLGHfcGl5PaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1NR+3tpR94knb+nUt8izbdAkZFEMuTeHeqs4BYFJgNY=;
	b=hiH5YUTANuCH5Mg561ZWjFbh1UDwjekXbRHDPX6AO3Pji6acw/pfZ3wrlssXr5Q6zM68
	 +PAGG4MTTkM4Ru4xlst5SvsU+p600lUricIze+Oi1/MUacUz+ZKH5y0YWBrrg8SVLUW6q
	 zFMH5AOKtdFrqVowuugH/Z1P3+sw+EiYsyBJXI+UPQEe+R7N6KTJEeY7AyynHq073+qQE
	 NJxwizaWmjtkPw9bRkctapxSWJ33r5fKqoTl6ZEVd52v6p33A5gJVkV8ltCEdSgieC3fp
	 9T/YPNXsKaYoWzQvduUe4IcVPu5TSjf6GYh2EXI9AgHX9uoE5XzlY3SxpL+Pz8gVsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V268NkOV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1B3606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V268NkOV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B7FA1F000DC;
	Thu, 17 Dec 2026 18:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530531;
	bh=1NR+3tpR94knb+nUt8izbdAkZFEMuTeHeqs4BYFJgNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V268NkOVGiV+4HBNXmDVFGeuLVvTawAlpdoARCgOBWnU6I3oQxuNZed4RC6iNnEQ4
	 ejEiJtzu/Ri+0sGvVe63MSkLLNMov4RFb0bn0OQXswmJ5tEvOrHxDKJe/AgOqGfyMO
	 Eh+C3AP+1AlPKer9oojlPWlE03xAfNbA/TC5QSyBsMlLZcUmeV5G1CJkt1Mc821WZQ
	 dARJ1Dq0hkYwnJ4gUt5qI3X3F//Q68oIlNd9vYKZbW5jSCmxn/17LDG8Csnnb0cpQw
	 TL8T5v8V6FovbUmHrQm+T4coZ9Te6YOnarnp1nNgGpaYWSm7RnJ64zlUEn8IDzSSay
	 QrtM65PzDhKVg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
Date: Thu, 17 Dec 2026 13:02:10 -0500
Message-ID: <20261217170323.3358073-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121631-hardness-salutary-1793@gregkh>
References: <2026121631-hardness-salutary-1793@gregkh>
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

From: Lee Jones <lee@kernel.org>

[ Upstream commit eea65827b92bef91daa37fa434ccc5b97652cc4e ]

octeon_wdt_poke_irq() runs in hardirq context (IRQF_NO_THREAD) and
updates per_cpu_countdown[], disables the watchdog IRQ, and clears
irq_enabled_cpus without locking.  Concurrently, octeon_wdt_ping()
writes per_cpu_countdown[] and tests irq_enabled_cpus in process
context.  This allows octeon_wdt_ping() to miss the cleared bit and
leave the watchdog IRQ permanently disabled, or lose a countdown reset.

Protect per-CPU countdown and IRQ-enable state with a per-CPU
raw_spinlock_t across the IRQ handler, ping, and CPU hotplug callbacks
so hardirq handlers on different CPUs never contend with one another,
use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset,
defer enable_irq() and panic() until after the lock is released, and
guard online-CPU iterations with cpus_read_lock().

Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
Closes: https://sashiko.dev/#/bug/linux-1d98fa88-4055-42e9-b51b-69f0073793a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208125014.4059679-4-lee@kernel.org
[groeck: Dropped panic_on_timeout handling, to be introduced in 7.5]
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted context for irq_set_affinity() using &mask instead of cpumask_of(cpu). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/octeon-wdt-main.c | 59 ++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 12 deletions(-)

diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
index 0fe71f7e66d5d..a73ee02aca17c 100644
--- a/drivers/watchdog/octeon-wdt-main.c
+++ b/drivers/watchdog/octeon-wdt-main.c
@@ -55,6 +55,8 @@
 #include <linux/cpu.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
+#include <linux/percpu.h>
+#include <linux/spinlock.h>
 
 #include <asm/mipsregs.h>
 #include <asm/uasm.h>
@@ -84,6 +86,7 @@ static unsigned int countdown_reset;
 static unsigned int per_cpu_countdown[NR_CPUS];
 
 static cpumask_t irq_enabled_cpus;
+static DEFINE_PER_CPU(raw_spinlock_t, octeon_wdt_lock);
 
 #define WD_TIMO 60			/* Default heartbeat = 60 seconds */
 
@@ -132,8 +135,11 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 	int cpu = raw_smp_processor_id();
 	unsigned int core = cpu2core(cpu);
 	int node = cpu_to_node(cpu);
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
-	if (do_countdown) {
+	raw_spin_lock_irqsave(lock, flags);
+	if (READ_ONCE(do_countdown)) {
 		if (per_cpu_countdown[cpu] > 0) {
 			/* We're alive, poke the watchdog */
 			cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
@@ -147,6 +153,8 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 		/* Not open, just ping away... */
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 	}
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return IRQ_HANDLED;
 }
 
@@ -327,6 +335,8 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	unsigned int core;
 	int node;
 	union cvmx_ciu_wdogx ciu_wdog;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 
@@ -340,6 +350,11 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
 	free_irq(octeon_wdt_cpu_to_irq(cpu), octeon_wdt_poke_irq);
+
+	raw_spin_lock_irqsave(lock, flags);
+	cpumask_clear_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return 0;
 }
 
@@ -351,6 +366,8 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	int node;
 	struct irq_domain *domain;
 	int hwirq;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 	node = cpu_to_node(cpu);
@@ -361,7 +378,10 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	ciu_wdog.u64 = 0;
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
-	per_cpu_countdown[cpu] = countdown_reset;
+	raw_spin_lock_irqsave(lock, flags);
+	per_cpu_countdown[cpu] = READ_ONCE(countdown_reset);
+	cpumask_set_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
 
 	if (octeon_has_feature(OCTEON_FEATURE_CIU3)) {
 		/* Must get the domain for the watchdog block */
@@ -388,8 +408,6 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 		irq_set_affinity(irq, &mask);
 	}
 
-	cpumask_set_cpu(cpu, &irq_enabled_cpus);
-
 	/* Poke the watchdog to clear out its state */
 	cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 
@@ -411,18 +429,30 @@ static int octeon_wdt_ping(struct watchdog_device __always_unused *wdog)
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
+		raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+		unsigned int reset = READ_ONCE(countdown_reset);
+		unsigned long flags;
+		bool reenable = false;
+
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
-		per_cpu_countdown[cpu] = countdown_reset;
-		if ((countdown_reset || !do_countdown) &&
+
+		raw_spin_lock_irqsave(lock, flags);
+		per_cpu_countdown[cpu] = reset;
+		if ((reset || !READ_ONCE(do_countdown)) &&
 		    !cpumask_test_cpu(cpu, &irq_enabled_cpus)) {
-			/* We have to enable the irq */
-			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 			cpumask_set_cpu(cpu, &irq_enabled_cpus);
+			reenable = true;
 		}
+		raw_spin_unlock_irqrestore(lock, flags);
+
+		if (reenable)
+			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 	}
+	cpus_read_unlock();
 	return 0;
 }
 
@@ -447,7 +477,7 @@ static void octeon_wdt_calc_parameters(int t)
 	 * then to the nmi, so we subtract them off.
 	 */
 
-	countdown_reset = periods > 2 ? periods - 2 : 0;
+	WRITE_ONCE(countdown_reset, periods > 2 ? periods - 2 : 0);
 	heartbeat = t;
 	timeout_cnt = ((octeon_get_io_clock_rate() / divisor) * timeout_sec) >> 8;
 }
@@ -468,6 +498,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
@@ -478,6 +509,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 		cvmx_write_csr_node(node, CVMX_CIU_WDOGX(coreid), ciu_wdog.u64);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
 	}
+	cpus_read_unlock();
 	octeon_wdt_ping(wdog); /* Get the irqs back on. */
 	return 0;
 }
@@ -485,13 +517,13 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 static int octeon_wdt_start(struct watchdog_device *wdog)
 {
 	octeon_wdt_ping(wdog);
-	do_countdown = 1;
+	WRITE_ONCE(do_countdown, 1);
 	return 0;
 }
 
 static int octeon_wdt_stop(struct watchdog_device *wdog)
 {
-	do_countdown = 0;
+	WRITE_ONCE(do_countdown, 0);
 	octeon_wdt_ping(wdog);
 	return 0;
 }
@@ -522,7 +554,10 @@ static enum cpuhp_state octeon_wdt_online;
  */
 static int __init octeon_wdt_init(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(per_cpu_ptr(&octeon_wdt_lock, cpu));
 
 	octeon_wdt_bootvector = cvmx_boot_vector_get();
 	if (!octeon_wdt_bootvector) {
-- 
2.53.0

