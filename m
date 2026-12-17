Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797495522;
	b=Dy9uQ7Qqx0r/X8S/tSuBmeeFILjDK2GJnZATBO0/HBNzgH1EgD6FYG30+N04CRXUrdxk
	 +xedDzrOoU9Mbk7QVsuM2djjuw6bs9CfgAH2d9smmJpVCaGoOYoCOdZ5WZy6CwKo6cYiZ
	 CMDbWl8Lx1tWZ8wQhiGMzh7jbZgdUnKqWO+E7CZNN584S6yqNh+dMvp6YsnlO1STxy7Ul
	 X1agLsBvF+j09vH8x3DOAQC3ygmzkOAudzI6nct8/PjP2owqnmX+jMUM0weBls7rQrmRe
	 N87oxqq71GvxiK+5yvLk0BG8WhHSivDunK+kUdZfWQq2XmosiUXBZ6PXs2cOEFA2llA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495522;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wntTD4+IchOzUiWzYvw0szSZgHpOziyYEtVGOkxWEiQ=;
	b=Us9iqGZO4kYWFCTs4ubyDO4aNJjlNQkzRoigkRW74NAK3vE0XMR/mP3tfr6iJDypXWE/
	 wHyTw/KCnxH/r9wK9PX5ZCXSrdPjavDOpO5IDaK7jUMuTiwhvvRPYo3LHvAu82KbwtkGf
	 icpJ9PNhqr3b5Nps5vHfPNroIrYriohWuki/1RM+HgXYHGWNIstNXEVwheLN2Ag9zCYye
	 Xf3QwpsS3m2JVd1P4EvHUQpC6CRLwNiOv/ENxeeC7bsIQPBrcCncsWf8a1k01Fg4m71VF
	 iSCaygF7BizfUL/+tjF16TOS120btXtdw+7rDg712o2Rh6uE0hzBE3tcUIxW7JVU7pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEYmcL+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2B7606A32E;
	Thu, 17 Dec 2026 08:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KEYmcL+R
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797495522;
	b=WTVERgEzdHXZUiJOnI7GOUIuOg1aa7ftDjKs2EOziNtrXZQwdTktyqPl7DUfZ/w768kc
	 uu5GmklWCUqupNFOwiTra4Njc/2JiVqksHy4nuermA2qSwm2Fq2+f1f6eGJnCOUGcxAh/
	 xZv7vAefyGyTZ3cC5wicOQYoYOVl3Jic1LIvNPRPp3j93/GN67Gqch5SAZCKNDhAhu09H
	 4pCRcjULvS+mP9y3vQtV5CfWePyNk7BKNox7t4o7BlrEIzdHwwoTwRHwna7R9i/1ECRrb
	 QHdswp8xeLPdlckKS1u/JCQJRXMJ8uyXtD6Nl9nbhlcoDU6CYUs7uZU2Qf5JeY8Bm0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495522;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wntTD4+IchOzUiWzYvw0szSZgHpOziyYEtVGOkxWEiQ=;
	b=A9sLpGyfDWp5lic1RcPdrg2vLK1U9vUiNGZB+g+SJOtBIVdADqbunEJjcKd971d+x/Ze
	 cWMaJmCyhNHoC+aK+/z3zGc5wpgbJuptCA5KwPhQj33Ib+Mi9BNaa4RBfIbqVvw/o/D+4
	 60puH4xM6bdj/MwGbyVVxMI4zQR5BGs7RTFGShn1tiAx5bnDQF59zm2Jy7gkyRv0Wp3Ux
	 MxfKNWd/yfImhrYDvuuBcmD5PKnwhRZ61iHglQeUYK48M+5wV+4t6X7ZdjT7nk+wFH8zz
	 bErZdNK/s80AjdiF3JR6VVwQs1x+WYczKLuc5qNmJMKe+pHpx7rMIm+4QFZTJt9yDaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85C4D1F01564;
	Thu, 17 Dec 2026 08:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797495522;
	bh=wntTD4+IchOzUiWzYvw0szSZgHpOziyYEtVGOkxWEiQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=KEYmcL+RdSYdBQ/fSHexF9f9lMJ3j91eOuRsuS9HuwXXKYi0Yg0GoH2IREnyItw4C
	 w4FGKUN12pwtVxAZR/RsG7kokkBDtUYnZAnawEb+fvRMRuT+1PkNiyLpuUxuKN5a1n
	 O7cID009iIgXiWLEHkmsdq8lWQLA+/PilVtSzpRC9Q3keKhf+4M5dPmUYK+eK1CHGg
	 Do4lNGQ7WPubCxzGDPJrZho5Cx+Boc6PCffqgk/Eg1b//HcHUTgfhtzmeWPekVElHa
	 /qt41y1avhGq+LXzizpAGuTDHVsHuk7qbXyxbsDXtNfWMQR2qd2ubGTpdkHAH5Jzy3
	 LPY+Nkmcs2dGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 12E2E54B05;
	Thu, 17 Dec 2026 08:18:41 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Subject: [PATCH v4 1/2] ALSA: pcm: Add snd_pcm_stop_single()
Date: Thu, 17 Dec 2026 16:18:39 +0800
Message-ID: <20261217081838.453-2-luob87709@gmail.com>
In-Reply-To: <20261217081838.453-1-luob87709@gmail.com>
References: <20261217081838.453-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797495518; l=2911;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=eYNY2nB8B+y3uhTyZ/0Zwc8c3l1n15OGBWarKWWA9tA=;
 b=d6c9NqoLaR3g96T2cLCuk1X/HSfuC/tAWqvxy0VeLCb2jxtZPSOAXRwjeMuOAEthnj/sJ6VfM
 AsU9WkARfOyCMZn/C53LYsiXCKMc+mOlPj5ZUldFgYtOC15ednakm4q
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

snd_pcm_stop() executes snd_pcm_action(&snd_pcm_action_stop, ...), which
acquires the linked group lock (potentially dropping and reacquiring the
substream lock under contention) and stops every substream linked via
SNDRV_PCM_IOCTL_LINK.

When a driver such as snd-aloop needs to stop only a single mismatched
capture substream without disturbing a linked playback peer or dropping
the substream lock, snd_pcm_action_single() is needed, matching what
snd_pcm_drain_done() already does for SNDRV_PCM_STATE_SETUP.

Export snd_pcm_stop_single() for callers that already hold the substream
lock and want to stop only that substream into a target state, and have
snd_pcm_drain_done() delegate to it.

Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 include/sound/pcm.h     |  2 ++
 sound/core/pcm_native.c | 21 +++++++++++++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/include/sound/pcm.h b/include/sound/pcm.h
index 1cf511f..fb4ef1c 100644
--- a/include/sound/pcm.h
+++ b/include/sound/pcm.h
@@ -588,6 +588,8 @@ int snd_pcm_status64(struct snd_pcm_substream *substream,
 		     struct snd_pcm_status64 *status);
 int snd_pcm_start(struct snd_pcm_substream *substream);
 int snd_pcm_stop(struct snd_pcm_substream *substream, snd_pcm_state_t status);
+int snd_pcm_stop_single(struct snd_pcm_substream *substream,
+			snd_pcm_state_t state);
 int snd_pcm_drain_done(struct snd_pcm_substream *substream);
 int snd_pcm_stop_xrun(struct snd_pcm_substream *substream);
 #ifdef CONFIG_PM
diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 5d80b56..69ef4f4 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -1649,6 +1649,24 @@ int snd_pcm_stop(struct snd_pcm_substream *substream, snd_pcm_state_t state)
 }
 EXPORT_SYMBOL(snd_pcm_stop);
 
+/**
+ * snd_pcm_stop_single - try to stop only the given substream
+ * @substream: the PCM substream instance
+ * @state: PCM state after stopping the stream
+ *
+ * Unlike snd_pcm_stop(), this affects only the given substream without
+ * propagating to linked group peers or reacquiring the group lock.
+ * The caller must hold the substream lock.
+ *
+ * Return: Zero if successful, or a negative error code.
+ */
+int snd_pcm_stop_single(struct snd_pcm_substream *substream,
+			snd_pcm_state_t state)
+{
+	return snd_pcm_action_single(&snd_pcm_action_stop, substream, state);
+}
+EXPORT_SYMBOL(snd_pcm_stop_single);
+
 /**
  * snd_pcm_drain_done - stop the DMA only when the given stream is playback
  * @substream: the PCM substream
@@ -1660,8 +1678,7 @@ EXPORT_SYMBOL(snd_pcm_stop);
  */
 int snd_pcm_drain_done(struct snd_pcm_substream *substream)
 {
-	return snd_pcm_action_single(&snd_pcm_action_stop, substream,
-				     SNDRV_PCM_STATE_SETUP);
+	return snd_pcm_stop_single(substream, SNDRV_PCM_STATE_SETUP);
 }
 
 /**
-- 
2.43.0



