Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673463;
	b=prWOYibksV/b6INcDj1OgZ8WWec3qm1e5KxsljbDyeoNryQ+Vb6CE0cBArjdoEHVl/K9
	 NTGzucAviIXG9ZJIUrRXsTSD8P50O8aihn8kjmecB+FaemUkov24UEtAoT4+xWx/v0U86
	 64DyFIkboCzACpDSMeGBdnk858cDQE8F5GcpANSak913cjkxbbCnpktIqn5NBBDhPqeYj
	 T3chfqBxw3QK5bRKIWsDFkqyplZeU57cTl1a46mvwTJlJxJp/BXZjKN7lcEMysGFbNouD
	 X+QN3e9DT0zxeyiw+Taifpoq/NXFCfWyxDnZ8mxRf/JeQTZBtsVcUuncigaSxrWwU7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673463;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=+KrOWVD9SI2AQ7+IjWGAYd5yEBkoSzyqIVkUTiNhwX0=;
	b=mrho4jlrdvVZifnOCb0TECJzX1aaxohpev581rsI3/qEchXWQH4XuCfOFSpseKHL/uNQ
	 TVQpiNckEnRUHmrdio6xfLhjnOmUnj0sWI7JsIlqoTbrPDnupF01/2xY6FxkvDcu9zFY9
	 JyiHH06GNjOCem8lQfhRVKbiZ6QzWForiIKQjte7JQAVOJuU14gWnzBMSMyUwFfMxfWbu
	 07Bt1SNKF+xqS5G0WuJ5L0OTldyNrczLIyZv+eCkEcvDPPfDPIyguEWqpRmk2T1z4RHpv
	 xGoE9PzGQwNORTcMaAav13jAq/g3yYqAZgtTd7kZIfkFsoV5dk1xNQV/L/MAb1COA9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwdWpw35;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xcFI3sUr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9836606A32F;
	Sat, 19 Dec 2026 09:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9836606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwdWpw35;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xcFI3sUr
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797673461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+KrOWVD9SI2AQ7+IjWGAYd5yEBkoSzyqIVkUTiNhwX0=;
	b=fwdWpw353mgua5LNO5mkWCxuDUTwNYYXEhn/Gc+2G0ByQJuwaOUVXnoNftzGUV11VPjC1Q
	//6PPqY5SsXkXrSkdhWkV8rd5FgFbCIKbjujTO7qB5OPj5FA3Ctb0rZSY2vmMewCfRCRHQ
	CuUoi1PNAYzY6uCqoyduXmctt1f6AiQhNAYXb+GDdioPpVo1y+EwBTJ6hKzGxEXmyHY9MP
	i0EFO/JUy+6rT0FkBg0lt5B0htZ85F+9ToNqu/JcVSurMFRVtrLnF3rIz4e6OwxkNEH+dA
	RaQ1Bj9UIGV9+lVeIoRsWucnIoe+tHFG/5m2F3UIU1kc/4h//y5epPFhHsLvLQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797673461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+KrOWVD9SI2AQ7+IjWGAYd5yEBkoSzyqIVkUTiNhwX0=;
	b=xcFI3sUrwfM3j8BBirkwugo7IazIs1PJ0uqqtpxZJmOEHQSw9CpeTDTtoQCN6FWlxfGNYi
	CNVQfOY1pPW3F3Dg==
Date: Sat, 19 Dec 2026 10:44:12 +0100
Subject: [PATCH v2] timekeeping: Validate the offset for auxiliary clocks
 as timespec64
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
Message-Id: <20261219-timekeeping-aux-inject-offset-v2-1-e23ac2911a3c@linutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OWw6CMBREt0L67TXchij65T4MH9DewvXRkj4Ih
 rB3KW7Az5PMnJlFBPJMQVyLRXiaOLCzG8hDIdTQ2p6A9cZClvKEEmuI/KYn0ci2hzbNwPZBKoI
 zJlCEFqWSWmMtOyU2x+jJ8Lz7782PQ+pyI0tzYuAQnf/sBybMuX+3JgSESiujEavyUp1vL7Ype
 md5PmoSzbquX3eDVIfgAAAA
X-Change-ID: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>
Cc: Hungyu Lin <dennylin0707@gmail.com>, Avi Weiss <thnkslprpt@gmail.com>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797673460; l=2743;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=LAIXTPWgkK5VgzO+1v15uzNKkx5ThKqvrOc+mGbSHjE=;
 b=GbMpA8bY5H/RIepPeDyp0DrNNSqSfUXnVJMLyYWIyP3xL348EUoNhKfrNUJ9IgSiBFVLD7TaI
 xZFNTIH6Da/A67Gw7MMFBOVikKqsEbh/UfvHNOwoyOfevokxj7jTYMf
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The injected offset comes from userspace as 'struct timespec64'.
ktime_t can not represent all values that 'struct timespec64' can,
so timespec64_to_ktime() may produce bogus values for corner cases.

Instead of validating the argument as ktime_t, do the full validation
on the 'struct timespec64' directly and convert to ktime_t afterwards.
Use similar logic as the non-auxiliary path.

This also now also validates the new time against TIME_SETTOD_SEC_MAX.

Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timekeeping_inject_offset()")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gmail.com/
Signed-off-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
---
Changes in v2:
- Drop the incorrect timespec64_compare(&aux_to_monotonic, ts).
- Link to v1: https://patch.msgid.link/20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de
---
With this the commit c1b96ba87e3c ("timekeeping: Refresh auxiliary base before
offset validation") could be dropped from tip/timers/urgent.

Also supersedes https://lore.kernel.org/lkml/20261209222638.86697-1-dennylin0707@gmail.com/
---
 kernel/time/timekeeping.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index ad8bae9f1dfb..1f28414728a1 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1775,21 +1775,15 @@ static int __timekeeping_inject_offset(struct tk_data *tkd, const struct timespe
 		tk_xtime_add(tks, ts);
 		tk_set_wall_to_mono(tks, timespec64_sub(tks->wall_to_monotonic, *ts));
 	} else {
-		struct tk_read_base *tkr_mono = &tks->tkr_mono;
-		ktime_t now, offs;
-
-		tk_update_ktime_data(tks);
-		/* Get the current time */
-		now = ktime_add_ns(tkr_mono->base, timekeeping_get_ns(tkr_mono));
-		/* Add the relative offset change */
-		offs = ktime_add(tks->offs_aux, timespec64_to_ktime(*ts));
-
-		/* Prevent that the resulting time becomes negative */
-		if (ktime_add(now, offs) < 0) {
+		/* Make sure the proposed value is valid */
+		tmp = timespec64_add(tk_xtime(tks), tks->monotonic_to_aux);
+		tmp = timespec64_add(tmp, *ts);
+		if (!timespec64_valid_settod(&tmp)) {
 			timekeeping_restore_shadow(tkd);
 			return -EINVAL;
 		}
-		tk_update_aux_offs(tks, offs);
+
+		tk_update_aux_offs(tks, ktime_add(tks->offs_aux, timespec64_to_ktime(*ts)));
 	}
 
 	timekeeping_update_from_shadow(tkd, TK_UPDATE_ALL);

---
base-commit: c1b96ba87e3caaa701d6dba254e58db7cc3c99be
change-id: 20261218-timekeeping-aux-inject-offset-a12c2dd182bc

Best regards,
--  
Thomas Weißschuh <thomas.weissschuh@linutronix.de>

