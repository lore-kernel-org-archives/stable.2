Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994609;
	b=iKleUNZrFwHJ4BgQ2imfzf2FpOip44tJtN2xn+RqtmpYdIOy3v/EFfYiGtcm8jsHfZQE
	 qo0lMYaRePea7BWb7yuahSGmN3apr3MOw331jRQuX2JXNWe1g6yYSbizJQ0jkRcj+ZSHb
	 1AwdUdSZL8fcmO3SGEkQpgJYaBDWh41/xMJLFBvYQA5B8ilbgbn6LeKVb2gDY12mJbaZC
	 yKdsmF8EZTQcIc7IDwawfl2HEYXp9PsFmWRqLCJZSwp9bVSQxmMAyFkEIqe4aRt2y+xdv
	 n5lYba+jXCg4MHmfVEUCgjza+6PGnG1xtaa4SXCMc1De37QzZ1fAM9ucUwjBmMMdIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NQxBkzBcjKEN8StOZ4ZOK0nQTyqxo60YpuV9NUyLCjg=;
	b=37L/q17VL0pRmZLlb7NJ+6NBjVlCt3jYZNL8swU04f15RsitLKqxiRsPjhams5oXjjRT
	 HHVUOccSzUxm4hBfgssVDI33Vh4OpTSgRTrJtVN8TCaVeySJR6ZdEhAAB3h7svORvIk69
	 4dtjcjx0vng0A7BKWDukLKCqbAXBoD/Jn7qX9Mt89FE9TIUppo+Olie4m3xWtvWBPHDEy
	 6SNHUDMzWND253fAN/C09cH3lnMTLerh1QmI53OM/ML5QN+dMjWslsWTmfyUtJWggLX6L
	 uGraDvtokuXV5Dbs82E5IifwNJSpzTvvOgAGKGa6Xwo5D2d/fw5LYNzknD0N7vIjUNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qhz+8MdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4C2606A31A;
	Fri, 11 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qhz+8MdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B1621F0092B;
	Fri, 11 Dec 2026 13:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994608;
	bh=NQxBkzBcjKEN8StOZ4ZOK0nQTyqxo60YpuV9NUyLCjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qhz+8MdWd6RCFEADigPAbKC1c/mjeaO3BMPkQfOwEE54cn+RQmlZl2P5a5RrZWIVI
	 oOQ6iI2/Ha6LE3k73s1t25A2SXyTmlbU+iSw1qadm1j9PjIln5TwNgr1iUK+hNqzZ9
	 wAn4o/nihYv0dw4WjLxTmRoFKa9LPI2Guk1Cf6t29YMd0yrIdARxYgVaQCceDx/UD1
	 7hqQf6FrD1mkVEWuH8WuORMWy4sxm6e01YV+KWinX8XEs/6MhXe/b+irjcXhue9u48
	 FEynjRnq/PLUDOz9ZMRsDQ/8vNEyeQb5uBnV+JRQFiavWle6Err+7N10Qm/8lU0EEd
	 uxvH0PEPeV97w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Daniel Mack <zonque@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	William Light <wrl@illest.net>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/11] ALSA: caiaq: Publish cdev->input_dev only after input_register_device() succeeds
Date: Fri, 11 Dec 2026 13:07:19 +0000
Message-ID: <20261211130835.3757133-11-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

snd_usb_caiaq_input_init() assigns cdev->input_dev before calling
input_register_device().  Because the EP1 interrupt URB is already
active, an incoming packet can invoke snd_usb_caiaq_input_dispatch()
concurrently with input_register_device() failing and calling
input_free_device(input), causing a use-after-free.

Publish cdev->input_dev with smp_store_release() only after
input_register_device() succeeds, and read it with smp_load_acquire()
in snd_usb_caiaq_input_dispatch() and
snd_usb_caiaq_ep4_reply_dispatch().

Fixes: 3d37fbe44112 ("ALSA: snd-usb-caiaq: Fix NULL dereference in input.c")
Closes: https://sashiko.dev/#/bug/linux-9ea966da-c5b4-4baf-be8e-40c67f5eb818
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/caiaq/input.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/sound/usb/caiaq/input.c b/sound/usb/caiaq/input.c
index 5a415d1acca4..5a658903a6fa 100644
--- a/sound/usb/caiaq/input.c
+++ b/sound/usb/caiaq/input.c
@@ -528,6 +528,10 @@ static void snd_usb_caiaq_ep4_reply_dispatch(struct urb *urb)
 	if (urb->status || !cdev || urb != cdev->ep4_in_urb)
 		return;
 
+	/* Pairs with smp_store_release() in snd_usb_caiaq_input_init(). */
+	if (!smp_load_acquire(&cdev->input_dev))
+		goto requeue;
+
 	switch (cdev->chip.usb_id) {
 	case USB_ID(USB_VID_NATIVEINSTRUMENTS, USB_PID_TRAKTORKONTROLX1):
 		if (urb->actual_length < 24)
@@ -599,7 +603,8 @@ void snd_usb_caiaq_input_dispatch(struct snd_usb_caiaqdev *cdev,
 				  char *buf,
 				  unsigned int len)
 {
-	if (!cdev->input_dev || len < 1)
+	/* Pairs with smp_store_release() in snd_usb_caiaq_input_init(). */
+	if (!smp_load_acquire(&cdev->input_dev) || len < 1)
 		return;
 
 	switch (buf[0]) {
@@ -854,19 +859,19 @@ int snd_usb_caiaq_input_init(struct snd_usb_caiaqdev *cdev)
 	for (i = 0; i < input->keycodemax; i++)
 		__set_bit(cdev->keycode[i], input->keybit);
 
-	cdev->input_dev = input;
-
 	ret = input_register_device(input);
 	if (ret < 0)
 		goto exit_free_idev;
 
+	/* Pair with smp_load_acquire() in input dispatch handlers. */
+	smp_store_release(&cdev->input_dev, input);
+
 	return 0;
 
 exit_free_idev:
 	usb_free_urb(cdev->ep4_in_urb);
 	cdev->ep4_in_urb = NULL;
 	input_free_device(input);
-	cdev->input_dev = NULL;
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

