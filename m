Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576590;
	b=UvipydKR1XaYDHHxoumHh8owJK1e9Rys+BCBELtIzZqCIuPEwOPq1uxMIv72VdIqNeTg
	 JjojzepHcRg+bVu8v3JaBbVC9/SVDDLYHxwJh/vBWc+nHjrx53h6Cu3ELtgpf3MDfNHfL
	 7+UhexxWlDRae/aDyc/hi4Ntl1jo7vXYX4pgYV6GHUXn3R/IcNT01CgI6riKXUGk4//sl
	 veci//H0Pu68ukY2qEzK3xWAFuPpNp8n6stMuA6lzgk5LcUR2RS15A/+RNdkMyRZ95yRN
	 RH/N9oR92Y9+4sktbNkRsofnLs6+EfixcOsR/iEKxc4XtfgkeRbi3ACPqtN4mnGx0mA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576590;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
	b=LKt2RJyN0h4KTwFqyMwYyJcLU/7WtcvZng8gc2mLfseDCgGymgFcOSkR3X19Zaket38/
	 DJl3VLHnWbP/OhhtyTIKWq+X8M+6aL/Hq/A9P/q1SgS4fxvxAxEXV80m3+lY1P9f54YpW
	 X7mygTIydFnM60eVUabw2RanCGqzTGBMu3BBUavotaWC7Wj/NTC6lQqgd9qegKKebBLsP
	 o34yTCyX7OaRMpZLSwjukx+C9gZfj9VrQhSI8vmRLacsggzsR0FmEk0z6EvfkvoMoADVP
	 tFNu2P4+ILPP/+LmAdQ1mdzKP57t3IfhLenZEIoXEKsqS5gm5ljAf2fzMyxGzgu/APw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIa4GNkj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB94606A31F;
	Tue, 29 Dec 2026 20:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIa4GNkj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798576590;
	b=jnLAb4txDsZmjpyZXnBJSbkHUBUvxbg60Jc1Vcdgv5IHnWx3QMMTgMRkSXr86gWzBYJ7
	 rHh2urMpu3pOb+58PkMlxNSWq9pt2LwH2NBl//ObzudlziJV0H3XhMXUf9SiGidzaSMPu
	 KvegCFDLbRco4VgJ5kyh2I1lJH4baS4zAiEWWWrye2TrcCJ13y4jMzFRWxa1TsMtGAyI6
	 0ZS2bzoK5e5JyTNjgVV4icFtH7O7afY6/Pz4/AY/2pQTmVFbXqh5+KDHyUzaSDPfb4Btx
	 ZTLcxEpc/yYkTfIhxgS9SbbH6+AMZsXv05SyT2H21WazRE/truO6phRanyWqvyThm/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798576590;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
	b=Fza7rHl4WTsEwJrvmh+rGyD1XDI9yd1KKN80aDwEk1LCLrlVwdenPgt8RzlW8uGjZEA1
	 gyVElVOIxtB3R5vlryliXSWVdRcGUnkCQWeWrA+wjX+gbIFmY0Bbv87Zeu+334a3AhHev
	 t5r/Xzmn+kIrHZy/rqYGwEtMVAF0M4/ukjIyUizWgW/Ao34Z8I2j3zWi1bqMnxg1aQ6Pd
	 Flhqh9luM4p8fcyKo626KxwMuRWOTZhw2DDJ42IvMjq3ySoV02sw3x7vZ+vU6Y5GNF85P
	 W1cwqQoDA6+mVyVvbMuaIuE31SVzMmLOg23sJilMV9pce00TmzpAO0F4AUg0h9mM4tw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6C21F000DB;
	Tue, 29 Dec 2026 20:36:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576590;
	bh=6mWSrDcGAhNEY3+bx0EvVFFZpYLFgNQVixcB37k1vaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OIa4GNkjrMkxXOIzSQDCXE/CAcfPg3vgKYXOJT5R8ZaidLHQr0EcC080YiWDLaw1J
	 scb9Db8vCB4fofToBV3hng2cWX+zqqM78eoahbGeB9OaedG60/wMWeXz1K6JYyYGmg
	 cb+wZhB8bAnUVZBOj/DkrMqZIy3AsfU/Loj0g12vAonPAHns5GISZLQXJLK4mMgg1Q
	 FSlDMlsUZLVkl5RdYN2slTPviyk+T4Eeb6bw6KZAFGW9o/S7O/zj+P36SB8fdvek/8
	 JGE6dTC0fZ+uZvMqkvhJ+wYvzF3rGACiJCa3Hvc5SbCoaJey1fOUP+eVRIAmP47RzG
	 2kk/pxV3ZsCLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 39445588AD;
	Tue, 29 Dec 2026 20:36:29 +0000 (UTC)
From: "David R. Hedges via B4 Relay" <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:36:26 -0600
Subject: [PATCH v2 1/6] drm/nouveau: cancel the DP IRQ work when the
 display is shut down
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
Message-Id: <20261229-nouveau-dp-relink-v2-1-7dd29fe01bb8@thelittleman.net>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Ben Skeggs <bskeggs@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Fr=C3=A9d=C3=A9ric_Mah=C3=A9?= <frederic.mahe@cirad.fr>, 
 stable@vger.kernel.org, sashiko-bot <sashiko-bot@kernel.org>, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576588; l=1965;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=mqQptOMjJx3yyoaixnTLYCj3bRE2Krtt2OFB3oG4nkA=;
 b=gOxAhkeZ90mOibYwXh/FY3hmSQoDCA3inNmHltUIiGnFeieXHeDveHJUmDNPRWIk9Wqlqphds
 v3F8OgJpbBRCcNpFja8B46bfv8siyqu18u1fI+Q7HZz46LM5BNf0ssS
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
Reply-To: linuxdev844@thelittleman.net
Content-Transfer-Encoding: 7bit

From: "David R. Hedges" <linuxdev844@thelittleman.net>

nouveau_display_fini() blocks each connector's IRQ event and, unless
it's runtime suspending, cancels the HPD worker, but leaves alone the
IRQ work that an earlier event may have queued.  nouveau_dp_irq() can
then still run once nouveau_display_fini() has returned.  On system
suspend it goes on talking to the sink over AUX and schedules the HPD
worker again after it has been cancelled.  On driver unload it can run
after drm_mode_config_cleanup() has freed the encoders, which it looks
the DP encoder up among: nouveau_connector_destroy() has cancelled the
work since commit f60849975a88 ("drm/nouveau: cancel the DP IRQ work
before freeing the connector"), but connectors are destroyed after
encoders.

Cancel the IRQ work once its event has been blocked, before the HPD
worker it can schedule is cancelled.  nouveau_dp_irq() doesn't wait for
runtime PM, so this is safe on runtime suspend as well.

Fixes: 773eb04d14a1 ("drm/nouveau/disp: expose conn event class")
Cc: stable@vger.kernel.org
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-195994@kernel.org
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index 38693432a0aa..c1e36a004a8c 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -598,6 +598,11 @@ nouveau_display_fini(struct drm_device *dev, bool suspend, bool runtime)
 		struct nouveau_connector *conn = nouveau_connector(connector);
 		nvif_event_block(&conn->irq);
 		nvif_event_block(&conn->hpd);
+
+		/* nouveau_dp_irq() can schedule hpd_work, and doesn't wait for
+		 * runtime PM.
+		 */
+		cancel_work_sync(&conn->irq_work);
 	}
 	drm_connector_list_iter_end(&conn_iter);
 

-- 
2.55.0


