Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051538;
	b=mEmhV/UxPuc9Ck1tFlFFEaC+eE1Ix7MP05J5364/6ePk3rO66xMkb5IfGErkwL2Ec1Y0
	 +tHgVvlX1J1sr7HSM1MNLym2mj7dzvQ5llm9XPDm/Ay+LRR3SULQ3tzpiRldObN5yIifx
	 X34slHMuhJvgoflReWrnpoaaHNHB17ruGoBDwcefKOvJKMlP5HRiOxXxWDdDREcwnxsTp
	 KbxGNo1NC45VR0+YUbcEjAkIiK72RwcfxDWs/JF3Zs0eOJ3N/YuFfOmWsynah5JXjNSBB
	 N7ix98qX2aYGNixIrTVXz2ti2ntUPUl0iK6vl3zvmW66SOev5WPFklkWWQbUIa1Qhfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051538;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=WEIyS9CuqurCdCgCWAPfTDPLSYGp5KY6VJUIBKlI9/8=;
	b=enacpgWXe4nCOQVH1SntpCT8ShSX5mRgWSkrLoBTRJpTqjpQrzvJW+NNrws97EtowVZT
	 Q2ujd6VZTnyTzygiMWMQ2enwyhIM7k1/1WGYcSU0Mjeo8P4/n2AKz1UF/nBo5sitGXB8d
	 nARsHqt0jmDnBVWb0pnRs1oQaRdCNTUf1zbRnXikvQoJfXdB+dj03SA/N12lPxM7+yiok
	 OYHYWNHKIJpFs8tpnzl7jGxsOugckc5DAuLV3IioBj5Bd35BNs5cPRpWSuTjZDcfS8FX6
	 ePfdZz7oUH1EnoJXosYE9eKRyUjxCg79np3vhSiJCgfxEnTGUUkU+dJBMUPMx/sejQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0VEG+Er1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+7uerHZh;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5C2606A320;
	Mon, 30 Nov 2026 15:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5C2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0VEG+Er1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+7uerHZh
Date: Mon, 30 Nov 2026 15:12:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796051536;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WEIyS9CuqurCdCgCWAPfTDPLSYGp5KY6VJUIBKlI9/8=;
	b=0VEG+Er11GeirMGHduHMTOm/LHHNdHghl6hg0T1hS9OXNUAiQXRO35aUFTomiwGDOJ+GWF
	eeEDu7ubpDo8o6aesjLY+rmTj6hwB3I11P3I0cyPuWdc+NaVF+hwgvvNVngQ/4DNTykdat
	5gfgRW8mcAVpt9laxaQFedi9sFlh3j2MyG8ByfivD3+vp2m9gP9mIROA1wF89e8YSV8iBh
	cUuH8tyHh9JMgLKaRiJ7MJNaYxicv/2tNgCZPr20GZL7HH1YRek29/w81OC+nNBhLN0uKR
	VSEfIPkQhIRnASiINxumuUdaD+fPiRzIjFd8eiKzLcVrU2Rk7tlhx2zRLke72Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796051536;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WEIyS9CuqurCdCgCWAPfTDPLSYGp5KY6VJUIBKlI9/8=;
	b=+7uerHZhfYF0crnmD+uOkZ8AlKtSnLyP5KxetUFBjTProfQrQKzuIi+06s4bgWOyXg5cr8
	0SsQ6n7pO3LT4tDw==
From: "tip-bot2 for Mani Tofigh" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] clocksource: Use the clocksource under test for
 the skew check timeout
Cc: Srikanth Aithal <Srikanth.Aithal@amd.com>,
 Thomas Gleixner <tglx@kernel.org>, Mani Tofigh <mt4022@columbia.edu>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To:
 <20261113-clocksource-skew-timeout-v2-1-9361d9a18262@columbia.edu>
References: <20261113-clocksource-skew-timeout-v2-1-9361d9a18262@columbia.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179605153445.1190409.2220841781907714895.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     a4c1fbf82cefbae4db543755f93785d97b364375
Gitweb:        https://git.kernel.org/tip/a4c1fbf82cefbae4db543755f93785d97b3=
64375
Author:        Mani Tofigh <mt4022@columbia.edu>
AuthorDate:    Fri, 13 Nov 2026 23:12:13 -05:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Mon, 30 Nov 2026 16:08:42 +01:00

clocksource: Use the clocksource under test for the skew check timeout

watchdog_check_skew() waits for the remote CPU with interrupts disabled
and gives up after a timeout measured with ktime_get_raw_fast_ns().
While the clocksource is still jiffies during boot (or with
clocksource=3Djiffies) that timeout can't expire, because only the boot
CPU's tick advances jiffies and that's the CPU spinning with interrupts
disabled.

The boot then hangs silently when the remote CPU can't answer, e.g., in
the stop_machine() of the switch away from jiffies:

  CPU0                                  CPU1
  multi_cpu_stop()                      multi_cpu_stop()
                                          local_irq_disable()
                                          /* waits for CPU0 */
    <timer interrupt>
      clocksource_watchdog()
        /* sends CSD to CPU1 */
        watchdog_check_skew()
          /* waits for CPU1 forever */

Measure the timeout with the clocksource under test instead, which keeps
counting with interrupts disabled.  Also, when the remote CPU still
hasn't answered by the next watchdog round, report it as stalled and
mark the clocksource unstable instead of silently retrying forever.

With the fix, the watchdog gives up after the timeout and the boot
continues.

Fixes: 763aacf86f1b ("clocksource: Rewrite watchdog code completely")
Reported-by: Srikanth Aithal <Srikanth.Aithal@amd.com>
Suggested-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Srikanth Aithal <Srikanth.Aithal@amd.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261113-clocksource-skew-timeout-v2-1-9361d9a=
18262@columbia.edu
Closes: https://lore.kernel.org/all/e4a41d43-4d60-4132-aa2d-70e038a3e9dd@amd.=
com/
---
 kernel/time/clocksource.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/kernel/time/clocksource.c b/kernel/time/clocksource.c
index 58c0ca1..5dfa72a 100644
--- a/kernel/time/clocksource.c
+++ b/kernel/time/clocksource.c
@@ -250,6 +250,7 @@ enum wd_result {
 	WD_FREQ_RESET,
 	WD_FREQ_SKEWED,
 	WD_CPU_TIMEOUT,
+	WD_CPU_STALLED,
 	WD_CPU_SKEWED,
 };
=20
@@ -305,11 +306,16 @@ static bool watchdog_wait_seq(struct watchdog_cpu_data =
*wd, u64 start, int seq)
 		if (READ_ONCE(wd->result) !=3D WD_SUCCESS)
 			return false;
=20
-		/* Prevent endless loops if the other CPU does not react. */
+		/*
+		 * Prevent endless loops if the other CPU does not react.  The
+		 * timeout uses the clocksource under test because the timekeeping
+		 * clocksource can be jiffies, which doesn't advance while this CPU
+		 * waits with interrupts disabled.
+		 */
 		if (cnt =3D=3D 5000) {
-			u64 nsecs =3D ktime_get_raw_fast_ns();
+			struct clocksource *cs =3D wd->cs;
=20
-			if (nsecs - start >=3Dwd->timeout_ns) {
+			if (cycles_to_nsec_safe(cs, start, cs->read(cs)) >=3D wd->timeout_ns) {
 				watchdog_set_result(wd, WD_CPU_TIMEOUT);
 				return false;
 			}
@@ -322,12 +328,13 @@ static bool watchdog_wait_seq(struct watchdog_cpu_data =
*wd, u64 start, int seq)
=20
 static void watchdog_check_skew(struct watchdog_cpu_data *wd, int index)
 {
-	u64 prev, now, delta, start =3D ktime_get_raw_fast_ns();
+	u64 prev, now, delta, start;
 	int local =3D index, remote =3D (index + 1) & 0x1;
 	struct clocksource *cs =3D wd->cs;
=20
 	/* Set the local timestamp so that the first iteration works correctly */
-	wd->cpu_ts[local] =3D cs->read(cs);
+	start =3D cs->read(cs);
+	wd->cpu_ts[local] =3D start;
=20
 	/* Signal arrival */
 	atomic_inc(&wd->seq);
@@ -392,7 +399,7 @@ static void __watchdog_check_cpu_skew(struct clocksource =
*cs, unsigned int cpu)
=20
 	wd =3D per_cpu_ptr(&watchdog_cpu_data, cpu);
 	if (atomic_read(&wd->remote_inprogress) || wd_csd_locked(wd)) {
-		watchdog_data.result =3D WD_CPU_TIMEOUT;
+		watchdog_data.result =3D WD_CPU_STALLED;
 		return;
 	}
=20
@@ -584,11 +591,16 @@ static void watchdog_print_freq_skew(struct clocksource=
 *cs)
 	pr_warn("Clocksource %20s interval: %16lluns\n", cs->name, watchdog_data.cs=
_delta);
 }
=20
-static void watchdog_handle_remote_timeout(struct clocksource *cs)
+static void watchdog_print_remote_timeout(struct clocksource *cs)
 {
 	pr_info_once("Watchdog remote CPU %u read timed out\n", watchdog_data.curr_=
cpu);
 }
=20
+static void watchdog_print_remote_stall(struct clocksource *cs)
+{
+	pr_warn("Watchdog remote CPU %u stalled\n", watchdog_data.curr_cpu);
+}
+
 static void watchdog_print_remote_skew(struct clocksource *cs)
 {
 	pr_warn("Marking clocksource %s unstable due to inter CPU skew\n", cs->name=
);
@@ -629,9 +641,13 @@ static void watchdog_check_result(struct clocksource *cs)
=20
 	case WD_CPU_TIMEOUT:
 		/* Remote check timed out. Try again next cycle. */
-		watchdog_handle_remote_timeout(cs);
+		watchdog_print_remote_timeout(cs);
 		return;
=20
+	case WD_CPU_STALLED:
+		watchdog_print_remote_stall(cs);
+		break;
+
 	case WD_CPU_SKEWED:
 		watchdog_print_remote_skew(cs);
 		break;
