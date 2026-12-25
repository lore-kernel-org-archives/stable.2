Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199213;
	b=pCPd+xqS3msZB6/VWOGIMOmdQOnvaMORCkKaMhOUZmYfJbQCoFCL51Afgsfl1LcceRVM
	 nq5B9LQm2QsWadZwlPx95D8DaLUAGMsUBcESZhBqtygqEiH1qEvEHa1W5J4Pf/jvfTRXG
	 MnkOW3YAVGptgumWlaPv1QswHCypfDKRO8dB4d5b9gLFHOmxFpoiSi3KkhX0YPLsML7gg
	 miohQXWpOzdsZ43jxj0rXoopFJiBjxHpbwI0pbVyXkRxGq8pDIAGXWaHppJjV4q24rd31
	 KL6d1Hofwy8jujnYfqEMtitBygcb8BEeKZPjVR40+VaKkT2WNteg8zCdZWLoT2RK9pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199213;
	h=Received:DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:
	 X-Mailer:MIME-Version:Content-Type:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=FfbMbK+W78s4DS9EM9u4gxsgZ6OmOz4Ao+A9NSgiXi4=;
	b=FdTiv+vKYAJPN7EgX+Kwh3+nhEsf1fpLWMfKSdetEVpK9hugSRso4zCrr8/UIULGIoP1
	 3xmoog6+9GsnVn9Hi2+25BU5fKL4cn8tIVHiu8IWsBwIdA0eWhOrOXHYAfpTO49U6NYyq
	 K9VdJ82YDQpW1yBOYg97KDlp5Xl1MVPR0rb/q0LqR0yJj80K24YdZ3ox00vaLTEczwW1v
	 OTr+EEZXMRLhIt3xVJp1IlthGcR+p55yZ5l/p//AmMPVkSGILHSTvQonm5iZ0QQ3Lqwho
	 QoyZeMzBNUPqG6NFiEcF9wjsgfkUayVbIxCsUsae1DUGWBeBArwOLB1EMKct4CGhJog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVYCrU0+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B523D606A31A;
	Fri, 25 Dec 2026 11:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVYCrU0+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199213;
	b=lfglXZ2Rk7+imh2GT6yfoq0WA59vofjw8MyrZZaTe87v80edAN2TB9k+0amd7jZ/Z7Ae
	 2Q+QcJXud0kxj2uS6QTvncDafafbQs5qdhXp9Pp7LZKeNhG9uaKR35bNkWOGomaGH3jHi
	 HR915Zp2vB/H30lCjS6Svc4MgkN8NsmaSaBSXRbF3YeN8P4zLWLF3QGCdqMhY3fwAze/s
	 zD+N6iNB6F+nov5ZSo2UtGRgohGJyUx05WnY+40XSE0BDrDOWBL8BOL8bNq2qy5a+Qb74
	 uzR0AFG+yP4s+P5EVjdK9ndi/pM2bP01S8wpwu6XF2elXQF4jcnjAHnGoB7+lghzjuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199213;
	h=DKIM-Signature:Received:From:Subject:Date:To:Cc:Message-Id:X-Mailer:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=FfbMbK+W78s4DS9EM9u4gxsgZ6OmOz4Ao+A9NSgiXi4=;
	b=polQOaKdqpxYpPVMPlBgq6jgHMwnXTKqMVgLqOdSyd9lcm9OjhKbmOO9spQOO9/Vxtkr
	 FuPhT+wU7nw/ssfFmi7vDONG3gVQflUxtIkhvqsYjT7OGsruSNNAcJAg2SKbe3bpZtRHG
	 df+tS4ZycmtFBRbLtHXnwC+5ev6fgl6aFVGtzRE46msQjnKABhTj3sT9brED0JGgohxtw
	 DTRFF5+KCVaiLfA5WQW/xHnPPMvr7XnFn8RTOSyRZgUCtfzUHzWYg6ulNtxXJsOfjJxAY
	 C7uI/pnGw7LRSsJfbHp2oy9fUhWCxkmkLkJvSpCphsYDAWMf3NR3mAWNi2uYNv71Ziw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3EF21F000D9;
	Fri, 25 Dec 2026 11:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199213;
	bh=FfbMbK+W78s4DS9EM9u4gxsgZ6OmOz4Ao+A9NSgiXi4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JVYCrU0+N4mF3oEGULPfOOFNt0Mye1685KNxtqyzp3mw3GuV38Nud7Bu0otewcemB
	 qBcsmsZ2pFpcQpwNOaTElClbfgw8tJketuqVTtqEu0rLVMR/bePfEjoyx3b82NOlCc
	 4dk/YIg0nLIK+qqmuEXT/12GXOL5yCabwvH6i3ZFgEL+TT4Lh9zbpz5U/nkpfQkKJQ
	 mf7a0fx/iiAiw4/aMdr0VW+yK75G6T7XK90vFLpYoxBsT/Dl3htIz/qNF6lvIXvH3n
	 4ie8e8iWUOeUtlVvaa7i7SNmX+aC2pLBEF6GrmLAEgjaq8ddzt90qrP/qnhhRRwtJQ
	 h6o+dWnbcXGnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 106FD57936;
	Fri, 25 Dec 2026 11:46:52 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
Subject: [PATCH] leds: trigger: pattern: Reject zero-duration step tuples
Date: Fri, 25 Dec 2026 19:46:51 +0800
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, 
 Martin Kurbanov <mmkurbanov@salutedevices.com>, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Message-Id: <20261225114651.400-1-luob87709@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199211; l=2439;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=wiljVTJ1JIJ+BokptO1YxVVNBDQx2ghhUtWAafYY/Y8=;
 b=uLNIhZu/rScHc5se5Z+V2op83S4+PU7kj0BeaGvrh8nzlH87qa/z8HCQ9a76e3KC7opsNxmRO
 98gLB7YF/GjDVHKgV0j0WA1A5fW8xcys4shZwey+ho0NKTgXTZOH2io
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Luo <luob87709@gmail.com>

When pattern_trig_timer_common_function() processes a step change
(curr->brightness == next->brightness), it restarts the timer with
curr->delta_t. Commit aa172ba73948 ("leds: trigger: pattern: Add support
for hrtimer") added PATTERN_TYPE_HR using a hardirq hrtimer that calls
hrtimer_forward_now(&data->hrtimer, ms_to_ktime(interval)) and returns
HRTIMER_RESTART.

Because pattern_trig_store_patterns_string() accepts delta_t == 0 for
every tuple, writing a zero-duration step pattern such as "0 0 0 0" to
hr_pattern causes hrtimer_forward_now() to clamp the 0 interval to
hrtimer_resolution (1 ns) and re-arm continuously in hardirq context,
locking up the CPU (e.g., triggering "clocksource: Watchdog remote CPU
read timed out").

Validate software patterns before starting the timer by walking the
reachable tuple sequence from index 0 and returning -EINVAL if any
reachable step-change tuple has delta_t == 0. Valid step-change pairs
like "0 100 0 0 255 100 255 0" (where the zero-duration second tuple is
skipped) and gradual dimming patterns like "0 100 255 0" remain accepted.

Fixes: aa172ba73948 ("leds: trigger: pattern: Add support for hrtimer")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/leds/trigger/ledtrig-pattern.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

--- a/drivers/leds/trigger/ledtrig-pattern.c
+++ b/drivers/leds/trigger/ledtrig-pattern.c
@@ -167,6 +167,30 @@
 	return HRTIMER_RESTART;
 }
 
+static int pattern_trig_validate_sw_pattern(struct pattern_trig_data *data)
+{
+	unsigned int i, curr = 0;
+
+	for (i = 0; i < data->npatterns; i++) {
+		unsigned int next = (curr + 1) % data->npatterns;
+
+		if (data->patterns[curr].brightness ==
+		    data->patterns[next].brightness) {
+			if (!data->patterns[curr].delta_t)
+				return -EINVAL;
+
+			if (!data->patterns[next].delta_t)
+				curr = (curr + 2) % data->npatterns;
+			else
+				curr = next;
+		} else {
+			curr = next;
+		}
+	}
+
+	return 0;
+}
+
 static int pattern_trig_start_pattern(struct led_classdev *led_cdev)
 {
 	struct pattern_trig_data *data = led_cdev->trigger_data;
@@ -183,6 +207,9 @@
 	if (data->npatterns < 2)
 		return -EINVAL;
 
+	if (pattern_trig_validate_sw_pattern(data))
+		return -EINVAL;
+
 	data->delta_t = 0;
 	data->curr = data->patterns;
 	data->next = data->patterns + 1;
-- 
2.43.0


