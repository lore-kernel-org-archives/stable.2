Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796583614;
	b=fuK26/FXcmPdZ7Re5NgzXHly83Hn1H7j/HPxKBO2q+s4O0hYPQpKJ6UqpqrxCSW0v4MS
	 oJTRnLh9hKragZ3JY2YqwL9dsemqSZ1ZqYZ/63RjUXtGOxvwTdF6ye7KqptaMkDdaU5nH
	 6BFYQ9BxG0PGZYM8ySdU5whLvJ1lzhL8Ha0S2RMJJj6TR8/YyOvRDOOw2eMppuBy8wFMH
	 mLKmB5JkU8ZFyEVQTdxBirNOK4WohPMH4es88szhB54PkYlMhQwGu3cqZMRwSlKECuS2X
	 0YKLEafunxEHqCu/lmGYzqx0PDujocxq0Yz3iYntD0dp98oxkc1OxAufkpDshZUpClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796583614;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=4ufybe+JHFu/XYq897XTn7L1KDPm4Y3KNMj+U2WTlw4=;
	b=G6kxtoEbN2VCaXqt6gD6La9zAlw6vFMfm6Bn1xktURTtaAz7asEY6/B4JtHPCm3yH6to
	 TKUGz7tMqFNRmI1rapr9hm8fTE9kdh+ll7StM2TJhGDesvgUUv1RJW0xzQfEKQqr+dKUK
	 BJ/GPJ+sg3F3xhBRVTFxRmbGYL33ShIAcywChNvtRotGivhVpmKePSeAzm/H8wAnhwmHF
	 i+h0z2iDjTEwCVUo6tuDmhQwWRPY/Uej+rD9UYo2RPc/Df5w8w218DrXIjXTz21aSGViy
	 OmNjdOWAGRdO3eKmt/yhvQwlsJ18aECz/IDJMfzFzTkjZ9GyTCcmW9+JB/ciR6N4qXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZlaX+O2K;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CeSpdD7s;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 454F860A2605;
	Sun,  6 Dec 2026 19:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 454F860A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ZlaX+O2K;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=CeSpdD7s
Date: Sun, 06 Dec 2026 19:00:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796583612;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ufybe+JHFu/XYq897XTn7L1KDPm4Y3KNMj+U2WTlw4=;
	b=ZlaX+O2KPSb5FvJOiF9VNMDOmrDLYOL7WFrHfx3uJfdm/VKJDqKw3m1YmERP1BEObB06Se
	X2aJq6Qa7+RG/Z1DIp1b4Yq01NqiEiVFbp6H/UojOg/6kadGwKMPWDj8IHmUKP9zBU58bN
	UAZ45zSl9cJTpKevAShCqhXj3nMnCBRCS1YRHQcKSPElWMjtG4AR/7EzEq37F9Vmlw3v/E
	c4Hvhe5C3snzloZHTo2RbSY2xwDP3pZccIYPojfnz7HKHrg5XSCxjpScT3bA54BTBXKRbN
	KLkiFHQhx8OgRwVlLWMCC3QTOlUeX36TeR6f/i3tz7F1kVvYA2mdiU9yjM9d7Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796583612;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4ufybe+JHFu/XYq897XTn7L1KDPm4Y3KNMj+U2WTlw4=;
	b=CeSpdD7sOiq3TOMO27RQafgVWFTanwn3SHx3aDSIN1auLj7aydbY3JmXLO3k9C+0M0ICzE
	d+6jZVgz6I3FP8CA==
From: "tip-bot2 for David Woodhouse" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: timers/core] timekeeping: Allow tick_length changes to apply mid-tick
Cc: Jie Wang <jie.wang@intel.com>, David Woodhouse <dwmw@amazon.co.uk>,
 Thomas Gleixner <tglx@kernel.org>, Yuan Wang <yuan1.wang@intel.com>,
 John Stultz <jstultz@google.com>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261106030856.2538039-2-dwmw2@infradead.org>
References: <20261106030856.2538039-2-dwmw2@infradead.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179658361090.2286038.8648144972308508090.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     725d3ec94c3441c8c1a2adb55089d5d6da42404b
Gitweb:        https://git.kernel.org/tip/725d3ec94c3441c8c1a2adb55089d5d6da4=
2404b
Author:        David Woodhouse <dwmw@amazon.co.uk>
AuthorDate:    Thu, 05 Nov 2026 19:08:50 -08:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Sun, 06 Dec 2026 12:07:38 +01:00

timekeeping: Allow tick_length changes to apply mid-tick

When the NTP tick length changes, timekeeping_apply_adjustment() applies
the accounting for the new rate to ntp_error retrospectively for the
partial tick which is currently in progress. So the ideal line of the
clock conceptually changes from the moment of cycle_last (which can be
almost a full tick ago), and ntp_error grows to show the difference
between that and what userspace actually saw already.

Commit c2cda2a5bda9 ("timekeeping/ntp: Don't align NTP frequency
adjustments to ticks") removed the equivalent alignment term from the
old accounting in 2018, precisely so that a new frequency took effect
at the time of the update. Commit b7befd6d9120 ("timekeeping: Account
for monotonicity adjustment in ntp_error") effectively reinstated the
alignment, because *some* accounting is needed at that point =E2=80=94 the
same retrospective mult change also carries the dither and skew
components, whose divergence genuinely does belong in ntp_error.

This can lead to a significant value (10s of microseconds) landing in
ntp_error which can take *days* to drain through the natural mult =C2=B11
dithering.

The slow-draining ntp_error then applies a consistent bias to that =C2=B11
dithering, meaning that the precision of the effective frequency
requested by userspace is limited to integer 'mult' values, since the
dithering is no longer effective to achieve the fractional parts.

Jie Wang reports that this makes phc2sys take minutes instead of
seconds to settle CLOCK_REALTIME after a step of the PHC it follows:
the servo slews at up to 10% and then backs off by several percent per
second, charging tens of microseconds to ntp_error on every update. On
a gPTP setup (ptp4l + phc2sys on back-to-back i226 NICs, PREEMPT_RT),
the time for the phc2sys offset to settle below 100ns after a 1s step
of the grandmaster's PHC rose from ~32s to 200-400s or more. Yuan Wang
measured this patch alone restoring it to 32s across three consecutive
steps, with the steady-state lock (~8ns rms) unchanged.

Fix this by allowing the rate change to be conceptually applied at
'offset' into the partial tick, rather than the start of the tick.
This means that the amount of delta which gets accumulated into
ntp_error remains low.

Rather than factoring this into timekeeping_apply_adjustment() which
already makes my eyes bleed, pre-correct it when the rate changes, to
adjust the 'intended' clock position according to the delta between
old and new tick lengths (but leaving skew as it should be).

Fixes: b7befd6d9120 ("timekeeping: Account for monotonicity adjustment in ntp=
_error")
Reported-by: Jie Wang <jie.wang@intel.com>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Yuan Wang <yuan1.wang@intel.com>
Acked-by: John Stultz <jstultz@google.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261106030856.2538039-2-dwmw2@infradead.org
Closes: https://lore.kernel.org/all/20261105032150.1763572-1-yuan1.wang@intel=
.com/
---
 kernel/time/timekeeping.c | 34 ++++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index 4f11708..be44700 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -2444,6 +2444,7 @@ static void timekeeping_adjust(struct timekeeper *tk, s=
64 offset)
 {
 	u64 ntp_tl =3D ntp_tick_length(tk->id);
 	s64 skew =3D ntp_get_skew_delta(tk->id);
+	u64 dividend;
 	u32 mult;
=20
 	/*
@@ -2455,6 +2456,8 @@ static void timekeeping_adjust(struct timekeeper *tk, s=
64 offset)
 		/* Revert to the base mult rate. */
 		mult =3D tk->tkr_mono.mult - tk->ntp_err_mult;
 	} else {
+		u64 old_ntp_tick =3D tk->ntp_tick;
+
 		tk->ntp_tick =3D ntp_tl;
 		tk->skew_delta =3D skew;
 		/*
@@ -2462,8 +2465,35 @@ static void timekeeping_adjust(struct timekeeper *tk, =
s64 offset)
 		 * scale it back up to the full per-tick rate for the mult bias.
 		 */
 		skew *=3D NTP_INTERVAL_FREQ;
-		mult =3D div64_u64((tk->ntp_tick + skew) >> tk->ntp_error_shift,
-				 tk->cycle_interval);
+		dividend =3D (tk->ntp_tick + skew) >> tk->ntp_error_shift;
+		mult =3D div64_u64(dividend, tk->cycle_interval);
+
+		/*
+		 * In timekeeping_apply_adjustment(), the mult_adj value is
+		 * retrospectively applied as if it had come into effect at
+		 * the *start* of the current tick.  Any discrepancy due to
+		 * the fact that time has *actually* been counted at the old
+		 * mult rate between the start of the tick and now ('offset'
+		 * cycles into that tick) is dumped into ntp_error.
+		 *
+		 * When tick_length is changed by a large amount, that can
+		 * lead to tens of microseconds of ntp_error being accrued.
+		 *
+		 * Fix this by conceptually applying the tick_length change
+		 * now (at 'offset'), rather than the start of the tick.
+		 *
+		 * That means calculating what 'mult' would have been with
+		 * the old ntp_tick length (but the *current* value of skew),
+		 * and pre-adjusting ntp_error to compensate.
+		 */
+		if (tk->ntp_tick !=3D old_ntp_tick) {
+			u64 old_dividend =3D (old_ntp_tick + skew) >> tk->ntp_error_shift;
+			s64 old_base_mult =3D div64_u64(old_dividend, tk->cycle_interval);
+			s64 mult_delta =3D (s64)mult - old_base_mult;
+
+			tk->ntp_error -=3D ((s64)offset * mult_delta)
+					 << tk->ntp_error_shift;
+		}
 	}
=20
 	/*
