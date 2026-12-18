Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593891;
	b=vLni1/6UjeW5RW7bwp2FXrNqusfiIZY3vx42cMm/oUhSlxabK0hmZ+CGulFR8c+oA2ka
	 bJeFILdvpTVD0OlTojBSPVlb5jHRHObuTald4GpG7lYXC6T4IAp9n4f4SxyOw12z0CTUl
	 b5/wIGxHtx5EAnYLMVDbP7Ui76w4pqmQSV/OPs/Bs2OMe7R4Ix5e3JTQRAcpajH7hDDj+
	 +AFTVybxBCoe3K/3WVfHwmm7Y0RPAXMFdqA8hSR44xPsSh1sffnvRdKCdcTNY4QAlJsby
	 HEKPPk4CgNbsK2GMEeWBNJImNVvKIl4g5Rf4I6Cd5L2eGzrP6HkUobQR3AJ+Fu00Eyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593891;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=7jGMf6q3jzzkfEjAg/TRqxPbL1C7QuJmKCvCbApIzWg=;
	b=gxTll/nHcEcQKFSBdbV42jp9YS1lV+iLtYPeBrI6nDo7M5MjxHY8Q3VRMe2E7VZIUcsq
	 Tc5YtJTtWtHKT4nNXmDZ7f49Bm6HUmt5bcOWu26A1Nbz8yvPM5MWyJdxJAnAl72jhkOd1
	 oF9r9V0KQC5WE2BKvIt1YLwtbtgfi4ZeNrmlxcpB/1XyGw+ybYU3kVGrwRDK0a06bDnhS
	 1GYP004dynycHITrJZZN0KxZLTllVhqsFpJjP+rb0LuEWCOV/yeuCalCBoKinwQwi7x81
	 RMovmOBKZ3xfTt8dM7u5GotjhaTz1nU2Slq3gNXVv9eD6PVKlg52cK+pRT9S8pGYBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dYyAbgj7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yqZkIZoO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D52A606A32D;
	Fri, 18 Dec 2026 11:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D52A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dYyAbgj7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=yqZkIZoO
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797593882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7jGMf6q3jzzkfEjAg/TRqxPbL1C7QuJmKCvCbApIzWg=;
	b=dYyAbgj7Zo4pUVatj57ApBrHN54SMBmYUDBPItrcDfc64WeewAKpi94cRbmO2kWQ4O72Dg
	PGqGnecC4+fajmq4LG/ARKOFCoWOozDPZzkjjITJjVYgzTPI3D6d/3VYaSeKPipvGalE1U
	1fvVjYqoBWZ0IijAxIDIcrZmIcOtLGPsIEYJ5zsjYDvGAzXhQcqjIIfkzfbxI0ImOdyygh
	FM+4QagA4ESjrVxz6RXAFjS1Aj7KVgQUK3Ey6SeQHZoKPZe0VcZ/6rAp/h/gzwiM7xLjEa
	qnrhw2m/Ypkf7tKN4e22brb3Bdz97d+UfC8VhWjthmnqYkAajFLM9LfUCSU5NQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797593882;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7jGMf6q3jzzkfEjAg/TRqxPbL1C7QuJmKCvCbApIzWg=;
	b=yqZkIZoOsysyK/XwAa23ohBPxlQVMxmBv1g612FUpCkFucfgNmJ1cM3tPp1JAHyRLAnJMX
	N0gcKfDkXm+oo7Aw==
Date: Fri, 18 Dec 2026 12:37:56 +0100
Subject: [PATCH] timekeeping: Validate the offset for auxiliary clocks as
 timespec64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTtgZiHFq4iLNPlTRzEtmVQKp
 Xc31eW3eG8jQ1EYXbuNCj5qOuUGd+ooPHwewRqbSc5yceJ6rvrGC5g1j+yXlTU/ESpPKRkqeyd
 BYnS9DIHaYy5Iuv7+t/vftgxHcUxp37+RF6rOgQAAAA==
X-Change-ID: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: Hungyu Lin <dennylin0707@gmail.com>, Avi Weiss <thnkslprpt@gmail.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797593880; l=2696;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=ScG1/abrSXIXxFBNsuDY+Xnr7Lu/X6yOfcG3zwbyNzE=;
 b=0+OUXf8gXnDV5UpdCXOcAUAkk9Y6/il+ROxX4TJscaC/SA3tQYbS1/JtjjU4oC1Y3Gqm0NUyg
 6vfmTlshFJGBQEg6yKrDIUnA4zjzoY828XaVi+Jw6PTr7KLLt6yVJ1r
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The injected offset comes from userspace as 'struct timespec64'.
ktime_t can not represent all values that 'struct timespec64' can,
so timespec64_to_ktime() may produce bogus values for corner cases.

Instead of validating the argument as ktime_t, do the full validation
on the 'struct timespec64' directly and convert to ktime_t afterwards.
Use the same logic as the non-auxiliary path.

Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timekeeping_inject_offset()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gmail.com/
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
With this the commit c1b96ba87e3c ("timekeeping: Refresh auxiliary base before
offset validation") could be dropped from tip/timers/urgent.

Also supersedes https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gmail.com/
---
 kernel/time/timekeeping.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index ad8bae9f1dfb..c41b0530c644 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1775,21 +1775,22 @@ static int __timekeeping_inject_offset(struct tk_data *tkd, const struct timespe
 		tk_xtime_add(tks, ts);
 		tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_monotonic, *ts));
 	} else {
-		struct tk_read_base *tkr_mono = &tks->tkr_mono;
-		ktime_t now, offs;
+		struct timespec64 aux_to_monotonic;
 
-		tk_update_ktime_data(tks);
-		/* Get the current time */
-		now = ktime_add_ns(tkr_mono->base, timekeeping_get_ns(tkr_mono));
-		/* Add the relative offset change */
-		offs = ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));
+		/* Make sure the proposed value is valid */
+		aux_to_monotonic = tks->monotonic_to_aux;
+		aux_to_monotonic.tv_sec *= -1;
+		tmp = timespec64_add(tk_xtime(tks), tks->monotonic_to_aux);
+		tmp = timespec64_add(tmp, *ts);
 
-		/* Prevent that the resulting time becomes negative */
-		if (ktime_add(now, offs) < 0) {
+		if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
+		    !timespec64_valid_settod(&tmp)) {
 			timekeeping_restore_shadow(tkd);
 			return -EINVAL;
 		}
-		tk_update_aux_offs(tks, offs);
+
+		/* Add the relative offset change */
+		tk_update_aux_offs(tks, ktime_add(tks->offs_aux, timespec64_to_ktime(*ts)));
 	}
 
 	timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);

---
base-commit: c1b96ba87e3caaa701d6dba254e58db7cc3c99be
change-id: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

