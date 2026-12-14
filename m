Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797216529;
	b=GcDrcVEKeUusIXYwJJVCrlCwiDnCxsaUM/kREFv5uYupKpROv20SOBrjkfcLr2vZB85Q
	 XSqloP+KJk3aBOb0DsK4jL/G0XS5Gir3kQVptz5eVuYzDE7l1arGgP1M13eQYrRrxZSYV
	 60Y1u02072WG0/fJYDYaSpjLEHh/gpK3CrAkmPXXYqeaPVt+M5A3ZVU5RI+UipEvsllSH
	 kgpuX7Q23wJeGVHjNWNoRsdbECXwSRxTcxTe8on8JRHLM0KOoZ7B1mb1I2FOnWzE6SnE5
	 bovS6EDTDPqBtnI1n5MkitEi91AF324ZSqc8dlSj78QeXoLAYRUvCtSp8bpibkdFJ/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2UYvQA2yFNarEW+kpTqoCV+QQOo8RX18BqnlBcSisPk=;
	b=S/zUmxKs5oSlpdcKeSW2zagQKP/CdwgMf3I/fe40zEJJCNmGUwV6tRhxvDytZHKYx4Nv
	 0cev01E/eNrlJn3HFb1aqBJTU2zCK1JiutjjHA+xM2HR5XTrM4QFZV/GWm6yRzpYDTzrK
	 k7dYdX3aYOvyzM/hdfi/1nF5/SAE65mKY6cb88M3/Dk60KYxCQItzeAizbKrNBhWLi6pw
	 O9adcMzJLtA8B1/oEOiO2aO8ePHMh66DR/jWPpuWxZnumLCymn99wXeXhpONM0cFm/VdY
	 CStk8w3kqwbIAEU6OyXdwGpc+WHpm/Pdk3xMK9L+cej35o74EhiwsmQVb6mryYdDg7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/OqEWw0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B87606A31D;
	Mon, 14 Dec 2026 02:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/OqEWw0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797216528;
	b=ntxvjSq4Cfu7HZKqmFaghXJ2J9W/Z+KxGfe/tnRfPM/HQQP66JALyJ7rolK2PytEx8QB
	 SD1evEaLSivn3dEmxNyQeYRgeZGz8uT0aRsSFp7vKvhbINMJAI9xW+MYm6wQnGvPPyi4l
	 SnhKlpts8yU/xvuMWJjj6bi2rFHkXw2c9dyG0QffVd0aAg4rcBPHqg5B97/XMi5Taxg/b
	 eZDNqjEUgLRkRb/PSqbiokMnQWyPot6BMpBGaH3n3jlFHwHXctE8R2DNR1uiDdvErjW0G
	 IfAfw7BxhBxneteeJwloQn/zqmc2wReOWtwnGJ2T67OfcsetoHaSs0FrRtie95Ic5Yw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797216528;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2UYvQA2yFNarEW+kpTqoCV+QQOo8RX18BqnlBcSisPk=;
	b=ffckdKWu2SQj4fWa772PKpUbpyX94jgiOX4wpXp91TUr3OEYMRRS0cOrBGcMlGXqNw/K
	 R+ftGYr+1yfR2HHCYWn1XOjWzOb45EBxPeGgASaNWenI16fLnCJv/RwfkemptgiPnfFvF
	 LOuSaKWUdsqpzee+wdE49LoSFnif+zzaDR1EHg/SNqCUyrp7o7o0ky+P3ocdcWgyE3BF8
	 ogzsslzD8SFd+16/9Ao6XbfcZFcgaQBg1bNiiw5lQEtz5ngZ0VubFlsXYTk82xz2ok0QX
	 3lhDtu0l7opbz5PxZlevz/RhMO74R8C2XValAaIFRM2jH6MozdzgmOIyMpESvvy7uqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A5DC1F01563;
	Mon, 14 Dec 2026 02:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797216528;
	bh=2UYvQA2yFNarEW+kpTqoCV+QQOo8RX18BqnlBcSisPk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=X/OqEWw08T/ev0dyqtTyPtIH6ILhzgkHnI4E3HU7uyGE1CzZf6vq50cZv82zqpEHB
	 8HmChHuNIRvvY9/waQCmkSdlbCuBywixEGyywnuI2jlxMbGuNKYYxAPJCIV3VSnZ8I
	 q4zQC9K4ASQrNMbKAFIpbI4yC9NpeLclaPV2fUhEBnAdH2caprI4CYeIb87jKWByv0
	 62Ap/0NfLFyAgJINJMt8i80Ucn8L8C7/qMPZLtt6+ejCp6p37FHFNjb8HnQQDX3CEc
	 L31lO6AC0N+JW+TiWF1T0OqFsFlANqEZcLAnxchY6NomTQK++Ns6zR2t21iTHdMvl8
	 sOyqTLexJMFuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EFCFE53861;
	Mon, 14 Dec 2026 02:48:47 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Mon, 14 Dec 2026 02:45:18 +0000
Subject: [PATCH 6.1.y] ALSA: ice1712: Fix the card leak at probe error with
 the auto-cleanup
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-ice1712-61-v1-1-a226ef76dbe0@certik.com>
X-B4-Tracking: v=1; b=H4sIAD5YH2sC/0WNQQ7CMAwEv1L5jEud0iDxFcQhSQ01QgmKCwJV/
 TsJHDjuaHd2AeUsrHBoFsj8FJUUS6BNA2Fy8cIoY8lgOmPJ0A4lMO3JoCX0/UA0mJ58F6AM7pn
 P8vrKjmBbat9w+mF9+CuHuYpq0Ttl9NnFMFWkHMc5pRtWvv0fwLp+AIOrYhCgAAAA
X-Change-ID: 20261214-ice1712-61-b35115231b0c
To: stable@vger.kernel.org
Cc: vulab@iscas.ac.cn, tiwai@suse.de, linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797216318; l=3236;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=GPPeBhlSA0NVh4qJQ1xhu29o2utYNkKXEW3N6o0QE6I=;
 b=oTjRWHokMFVvo73RxgRpkmfAV5nlSghhZo2sd3zpGyYiGCc5TBbHw6gmcAkJXDc1b4s0IHoPT
 KKCNsPQ8AhnB4cee8cGIZ1seOi2SzSOteeNz9ZiXdGBrqP9AnGNYsPq
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Haotian Zhang <vulab@iscas.ac.cn>

commit d736eba9c453fedce664fdf592c8b71ecff1932b upstream.

snd_ice1712_probe() performs multiple initialization steps after
snd_card_new(), but directly returns on failures from later steps
without releasing the ALSA card, causing resource leaks when
probing fails.

Use snd_devm_card_new() together with scope-based cleanup
via __free(snd_card_unref), and clear the card pointer after
successful registration to keep it alive.

Fixes: ca642da4b33d ("ALSA: ice1712: Allocate resources with device-managed APIs")
Suggested-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Haotian Zhang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20260820014117.14044-1-vulab@iscas.ac.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ adapted to 6.1.y: use snd_card_free_on_error in the PCI probe wrapper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1.y lacks the snd_card cleanup helpers that the upstream fix and its
follow-up e6229c0402ea build on (6.6.y took both fixes with two core
prereqs, as c5c7c7b6cfae and a2047aff72ce5). This uses the
snd_devm_card_new() plus snd_card_free_on_error() wrapper that ice1724
already uses on 6.1.y, so every probe error after card creation ends in
snd_card_free(), which also covers the disconnect case the follow-up
fixed.

Tested on v6.1.194: allmodconfig W=1 build of sound/pci/ice1712/, base
vs patched, no new warnings. x86 QEMU/KVM guests booted on both
kernels. There was no Envy24 card, so the probe error paths were not
exercised.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 sound/pci/ice1712/ice1712.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/sound/pci/ice1712/ice1712.c b/sound/pci/ice1712/ice1712.c
index ad21806591875..63494b1c032fc 100644
--- a/sound/pci/ice1712/ice1712.c
+++ b/sound/pci/ice1712/ice1712.c
@@ -2545,8 +2545,8 @@ static int snd_ice1712_create(struct snd_card *card,
 
 static struct snd_ice1712_card_info no_matched;
 
-static int snd_ice1712_probe(struct pci_dev *pci,
-			     const struct pci_device_id *pci_id)
+static int __snd_ice1712_probe(struct pci_dev *pci,
+			       const struct pci_device_id *pci_id)
 {
 	static int dev;
 	struct snd_card *card;
@@ -2561,8 +2561,8 @@ static int snd_ice1712_probe(struct pci_dev *pci,
 		return -ENOENT;
 	}
 
-	err = snd_card_new(&pci->dev, index[dev], id[dev], THIS_MODULE,
-			   sizeof(*ice), &card);
+	err = snd_devm_card_new(&pci->dev, index[dev], id[dev], THIS_MODULE,
+				sizeof(*ice), &card);
 	if (err < 0)
 		return err;
 	ice = card->private_data;
@@ -2670,6 +2670,12 @@ static int snd_ice1712_probe(struct pci_dev *pci,
 	return 0;
 }
 
+static int snd_ice1712_probe(struct pci_dev *pci,
+			     const struct pci_device_id *pci_id)
+{
+	return snd_card_free_on_error(&pci->dev, __snd_ice1712_probe(pci, pci_id));
+}
+
 #ifdef CONFIG_PM_SLEEP
 static int snd_ice1712_suspend(struct device *dev)
 {

---
base-commit: 4560fa720c48d7341a248bbd0d722db71ba6b421
change-id: 20261214-ice1712-61-b35115231b0c

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


