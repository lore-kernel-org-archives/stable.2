Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776913;
	b=ZTwQnNLp7N22e8mRjfZjTW+/d2VvapvsukPriGIyl9o70V14By8TiPh0M1aWL5HRXP/X
	 Xjc1PbNMW6qhQdSEf8IjrpQpQ7siONn9QXkA4khs0BtApm+uK/Yp5e3nclRr+MVNccTWX
	 PRTPItxrXeY9KAiVfvguqO+EnU/JTTMdfrQFizHi955nqkD+J9iE3h4QP/hbEbqac8kPf
	 TA3QRZcY2tYNW/fQs/9ATohZ4e16jcb52p/apvSg6/NCzt6zeVnZ4Dy0xNcQjS0QRvSX/
	 5JPErcIqMpES3l7mDiR1dk1m5IP9PGi4Zb7PZj+XBhk9j02y2zPi0Vo+SUpsZhES8sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776913;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JrFFjR2kTqr9Xi9Ab4muxeKH1nIAVv3XW3erlNS1v+k=;
	b=FQDYd2VsCqb12qatoYwnMFY/F4LSKe6hydD076fq61kVPSRniKQ5qZ58RqNyod6HY87g
	 MWs9IbJZelNJTg/esTZWbeS/tBux+cPLKLG8zydShIXUuSMxGQM00mrDp1kHgLlJVQ6yG
	 lWG6Blj8sYSI5yO6EPRIHcyaeJ7MgDUJ5duCPP21xZBT0BlX8t9tK62X7oIFZfR1NPxf6
	 kJCKjKLOpMiot3/YiqYwuYLEV0gqZYk/+UI4pYWUP9ef6QnbKfhJk1VPsiWV1F4caixHW
	 jCZaokvMuxCIRRSNlkcGxhY7NVk0VhBiMTLGDeT9KwwsL2ssy6P/WThE8HT5kCAkfDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ4aJVuT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3026606A692;
	Fri,  1 Jan 2027 04:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nZ4aJVuT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798776912;
	b=aUaY4h7UUgVKD8x3T/XmEXex5FuOpmHwbSt5upN5eskkPEwXhX4sdwvIjpWNg4Nl6Q1a
	 3bJf8ntBafPCEwBx0gxwesRqkUbcAqyeKLmHGp+CQLdbQcg7HGsB3z5TMhlgXENF8OuHm
	 c8r+WDMewZt7hGnqUzvPptuUoHlQpNb3HdT+PK4Yq7S5bywCjJTSd0JF/1VSq8VZ+TkEf
	 yACKOa3j9Zn0Xomd5PgBr1I3EhPWtizxI06XmjZm9iYdUY8W/jdi7fh93TenEIj9szMGR
	 4keImhJrQxHXOjw6esaE6Ogt3lvolpxyvduhmWzdGzpMV8RGkYG277D5z64KmagNojg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798776912;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JrFFjR2kTqr9Xi9Ab4muxeKH1nIAVv3XW3erlNS1v+k=;
	b=cKgvKy9Tog07AHUBtVuohF25meqHVWKsV88uo4haS+VwzPgpcXZHQ0T2FVKyOqaxmAzO
	 tVErWPiPIyTaLvcwr3HM/oS/9Vr5wGZprg7ny1UyHpHEI9wWzMwQklnqPmlLe6VV/I7hl
	 H83vI5eAFcrqGRK4A5kOJYMWrwhEIcgqdwu3X2vHHF2D3zow2TsThZZGSuSSDtX+MEsuJ
	 TP35ARtJqY7aX/NWvutnTM1NRaOn0D57WC8/M1LxkUabWDcR50J2n/VJjcYTHhe8qF9I+
	 etsGlcCzboYjg0URbYYU148owDQ2RZgZK9snf7YcvQqinIM05RzwFFZ/IdSvcwgfgLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 414DA1F000E0;
	Fri,  1 Jan 2027 04:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798776912;
	bh=JrFFjR2kTqr9Xi9Ab4muxeKH1nIAVv3XW3erlNS1v+k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nZ4aJVuTa9dv62eaG/Z+UCuoUy9NWZak92X6SSSd/R89uPcdVXaYXg/2vqwPr9EEG
	 +dJ/7xLMIQp578+gbhFrNjfDYJr61os2cX2fwwVo9ezMXhbC1lowh5gVohx5FAuAxu
	 O17xtIGhObt/pAmX3F8rTj/hXaz3mOSQwoeXWasJ6w6V37L44alt2C6glUMLi6AARa
	 qXtxATwnSIZrktNRqGfpYKO5rmjEiyRml8VFLTzr3f18xjHb0heSaL6GBM9HABQ6El
	 JUBqitX4Sx+ueb8DWOfCND4jjk0hzVcZkUo0PCRoppid8Cu8bRLeJXi5xh2VwW/IE8
	 E3Vq73hS1vkWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C010454FB9;
	Fri,  1 Jan 2027 04:15:11 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 15:14:57 +1100
Subject: [PATCH 2/3] ASoC: codecs: rt5682s: Don't reset the codec when the
 card goes away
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
Message-Id: <20270101-upstream-rt5682s-card-rebind-v1-2-795f0f015a4a@retsim.com>
References: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
In-Reply-To: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798776907; l=2082;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=Vo7QhxOytlryS2tE9FqRghwT/OjKK4PgZ821Z1knE6g=;
 b=c2kKfI/F2HaVRwmFoLyjWturPSW4j57Pu3Ma9c7w7AkhKg349fb2GvAxSZqifqdgH4w7rZ6Hn
 J+m+n2+VgkBDA3z/iKEYe36PSrL/x1ksFh+K9mzIuFwJU3ajgiKJWba
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com
Content-Transfer-Encoding: 7bit

From: Lewis Lakerink <lewis@retsim.com>

rt5682s_remove() resets the codec, but the codec is only set up in the
i2c probe, and that doesn't run again when the next card binds. The
reset doesn't update the register cache either, so regmap_update_bits()
skips writes that match the cached value.

With the previous patch applied, 40 of the codec's 366 registers changed
after unbinding and binding the card on an MT8196 Chromebook with
nothing plugged in, and the headphone jack was reported as plugged in.
With this patch none of them changed, and the jack was reported
correctly.

Syncing the cache when a card binds fixes the jack detection, but
doesn't restore all of the registers. SAR_IL_CMD_2 and SAR_IL_CMD_3 are
in the patch list, which is only written in the i2c probe, but they're
volatile so they aren't in the cache.

The i2c remove and shutdown callbacks already reset the codec, so don't
do it here. Turn off the headset detection instead, like suspend does.

Fixes: bdd229ab26be ("ASoC: rt5682s: Add driver for ALC5682I-VS codec")
Cc: stable@vger.kernel.org
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
 sound/soc/codecs/rt5682s.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/rt5682s.c b/sound/soc/codecs/rt5682s.c
index bace0ad463..ace7451030 100644
--- a/sound/soc/codecs/rt5682s.c
+++ b/sound/soc/codecs/rt5682s.c
@@ -2874,7 +2874,17 @@ static void rt5682s_remove(struct snd_soc_component *component)
 {
 	struct rt5682s_priv *rt5682s = snd_soc_component_get_drvdata(component);
 
-	rt5682s_reset(rt5682s);
+	/*
+	 * Don't reset the codec here. It's set up in the i2c probe, and that
+	 * doesn't run again for the next card.
+	 */
+	rt5682s_set_jack_detect(component, NULL, NULL);
+	cancel_delayed_work_sync(&rt5682s->jd_check_work);
+	if (rt5682s->jack_type)
+		rt5682s->jack_type = rt5682s_headset_detect(component, 0);
+
+	/* jd_check_work or the IRQ may have queued this again */
+	cancel_delayed_work_sync(&rt5682s->jack_detect_work);
 }
 
 #ifdef CONFIG_PM

-- 
2.53.0.697.g625c4fb2daa


