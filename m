Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994561;
	b=vSuWiO/+n6rVWSIN3oeK9o4cLAsONGrDSDfPUJ4hBngD1T7h5Eqdk029KDVz4da3XQZk
	 BIAevqyCnU3MbScT+HyqdtUtVf4OlLw0mpysHy7sVItiAIYbDk/BDBmcRQrK+CE9cCBMR
	 VSqI0q+cpzBF6AUA84YAr4TlISAYdShpVvH46gqZCmhJiIsycXMVScz8Uv5xMJQx3hQO6
	 8C/5XuFhFe/yK4YCiDXVTPokkfTCKvQdFYF4KHWy80M5p//bSj1TNICdZu62Y9w7kl61s
	 mkcD+v3GvoZkk7Adq0H+q6/mtxXHieGyAQNHg8qDCq24iWD2cRTGO2clLCwjh1qKdkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wz9jDEsdWVh97pDZzNeJgrLH8d5dJmic4+Wf22VJM+E=;
	b=JN4kHj7zvGjnXdrGSsUeHtkr7wQwflGbBi8zYJfxhGgHGJnE3rnn/c0Iw2PEH+8hGfF6
	 dr/uyrQBRwa7/UcRehaHMF0X5ROd1CiRehdJH74H5CmyxBQdPr+XwqwFIA/ERBHjx4L9A
	 NNNiFEHS2KhZ59ALC9FDa9ehgjGhLvT6oS5+uSjR+74sac8XJ32bBEvz5llB3QS8PJPfu
	 QhQ+YFxowFJChd6igQqubD/5rehHpybK3GI2RIEHPTdwWylS0np+hM5PCBW48UY7uUfy9
	 byKbFtwo6iu0rVaqv6TAFgSTjmM3IkrG9Rp1nUKIzkPa7hGTPS1zdBx0AxlvPbckG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC5E028L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECABD606A329;
	Fri, 11 Dec 2026 13:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BC5E028L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 954481F0093B;
	Fri, 11 Dec 2026 13:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994560;
	bh=wz9jDEsdWVh97pDZzNeJgrLH8d5dJmic4+Wf22VJM+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BC5E028LNKGm+PiCyaaqCKSqhxvbjeYdoL4fpMupVp+iswtICNhsUDUuJOx/edrDu
	 5w8GD5gZWojDkbwgfxdPQzFUBPPbZ+JkRHplR4/VjHjZNh7wvf+kiP1kbDQZH+Qzsf
	 JhXcvCmCYCpteWs8rEEbKGKP/KSne7GjwphCpkL3a9m0k4PaZ5zEbxqqdNBihog2d4
	 GKU8k3uQUHtcgI0YEburFO5fdhBz+Ka+KEayGZjp/6av6P+L6t4ZM/kg5V63+4A9mB
	 TSZ+w2JcofjlZ7aDyiAH4sOOzByAsQYB3WkbdlJgCKwML9j9jZvXuJBOymdzyLrwe0
	 59ryH50rxYVVg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Karsten Wiese <fzu@wemgehoertderstaat.de>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/11] ALSA: usb-us122l: Poison URBs during usb_stream_stop() to prevent resubmission
Date: Fri, 11 Dec 2026 13:07:14 +0000
Message-ID: <20261211130835.3757133-6-lee@kernel.org>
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

usb_stream_stop() kills inurb[] and outurb[] sequentially with
usb_kill_urb().  While a higher-index URB is still completing, its
callback can call submit_urbs() and resubmit a lower-index URB that was
already killed, leaving URBs active after usb_stream_stop() returns.

Poison all inurb[] and outurb[] entries first so callbacks cannot
resubmit them, update sk->s->state, and then unpoison them so the
stream can be started again later.

Fixes: 030a07e44129 ("ALSA: Add USB US122L driver")
Closes: https://sashiko.dev/#/bug/linux-96e6fd24-5d50-4e70-8fec-33565e541a2d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/usx2y/usb_stream.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/usb/usx2y/usb_stream.c b/sound/usb/usx2y/usb_stream.c
index 19708f9482bb..c2380be29c35 100644
--- a/sound/usb/usx2y/usb_stream.c
+++ b/sound/usb/usx2y/usb_stream.c
@@ -770,9 +770,13 @@ void usb_stream_stop(struct usb_stream_kernel *sk)
 	if (!sk->s)
 		return;
 	for (u = 0; u < USB_STREAM_NURBS; ++u) {
-		usb_kill_urb(sk->inurb[u]);
-		usb_kill_urb(sk->outurb[u]);
+		usb_poison_urb(sk->inurb[u]);
+		usb_poison_urb(sk->outurb[u]);
 	}
 	sk->s->state = usb_stream_stopped;
+	for (u = 0; u < USB_STREAM_NURBS; ++u) {
+		usb_unpoison_urb(sk->inurb[u]);
+		usb_unpoison_urb(sk->outurb[u]);
+	}
 	msleep(400);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

