Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815856;
	b=Jdze1EE+iBJk5nAq+d3/vURO17GN7BbNrFOmMpm5jijYvVu9vnyF5XYUgriY3pDNLHTn
	 NdtOG9tg/7NYbbNMsuQIkwCEsV6TMTw+OlQozKjpIBm10/fVZbR2ixeeCFhN4fHvB5dQS
	 NKAu/6e+Eue+qBnf4SPn06FRFSpmngmXaaDxi2INdl8b+SoVOM2V+fZf7zjoYqnhGOp4U
	 WWeGTOdXjSUnzzFaSfEfJsi5+nzNYrwfB4YErtBOUz8Unnh7MziwVF+GF/DFfyh9H73UM
	 CCQNNEY3egLSj7vAIj9ZuSVxi2x5Vt73OrJjW8fDSA1oxZnbTU6mBeuH/KndAaiWEgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
	b=bWk4wLshOElkmuCPD/3SgngsJSYTKM0hJ6UtwjGbxP7/xdkEkVG6Kin0su/b/pwLYGi+
	 znijx68/ZMdzikp98c0jhbG2YiB52TItFXQyrX9TYbMm8vNJ3m0LmvgbRhRyqyr4Rygo7
	 h2mQp2NtiPOIxi417cDeiWLzNtPlW/8gzJ80AW5mXpiQ+/H74ke9Uwrjy//Q2FDKkkIVm
	 1MttCCdbacT8bSurHcBD9Ykh1se2C4lhnI2psxnk/GcJNBrNuGgys2iIVNEGp19FoW/Ln
	 EtRMdmaXkF2DjcXYstvINovOAiSQSLCPhcZP7HSTqwr2dL3uMiuwsAZZZgWj0VN9cxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0xepd+R;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87143606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87143606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v0xepd+R
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56036ab118dso31863891cf.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815855; x=1798420655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
        b=v0xepd+R2aTyspgeCe2EdBaYgqt2a+MfKqEiKb4E9+qDZjrbI17ziHlIFkXpeDkBaw
         oIupeJ1hhf+3YxJrEmgjBdny3lt2jE+LyEz4iye8YFaHe5l7T7RuGZUX1WU//UxX2qUc
         HY/kJFC+LG5wzbeuLJRTtTsQjmnfCB25rmGrKzcjuqQE7H7WevEWxMIrQR99DzfE+eBy
         6j6NDHaF99TzMOycxtap0QttqgepsLxC2JgCXE3kv3Ceb5u+uml35akRF+QGuWwzI8P2
         YNIgtSJgJlU4mJWaghjWi2f336DRYBLMdSo6kulYUOgSUrOWH7uTzjZB6nrHMnur5uVj
         ZrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815855; x=1798420655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yaSJvvwBqQlS38gt2dbXa7nzYe32NHdaSCUr5LUQRdw=;
        b=xDBqimgvAHCYxcVblvb+navhrvR2AGTxa8/O3l0tOFCEBTUAelMEXLxYMei6FwBD4U
         WxpF2WxjlFhqCrk0B9BZUxP12gFAAWEPoLpa1LQdqWs2V7ezd/5uWjC3yylWFKpHwMbw
         bIrREUC35cxNJSAqDQ/sM0NiBqW+DTUX5OEEm2lF5Akc226czz4l9CIU+NsJ8SIsyCBj
         B+4EOvzo3zOAgsjwwt2n3m1BTtGz6gmUfh/4uBJUJ8p27sTuRPe8S6wc+LrP/GzOCLtT
         t770jzdljoKVFtbKuVrHxvNH7nvKpTKkM4o/dq7GUtA9FCROEzIavoLaL7PpQcAwVZH3
         pHTw==
X-Forwarded-Encrypted: i=1; AL+hErGTPISt6lBPoIrQ4O8Wc1MiRs9YTR05cFUfVSZQfQ7w3udyDH3RI31ZvMF84jtTCekzq7dF3ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGupx2GiATTFc4KpfXBFbrULv6YmpiGyC5Qs/GW4H6fK75bXEfz
	Zqhm/ncSVPzmT0f1sEPNDHjqryrCCzhxVjN5QY+8GX6hSQ5r6Z6SKwJ9
X-Gm-Gg: AZFdTZcjwj8KZCwisR+8fxaruZucEQWWZjlHrVVL/etEUjnaNw8F1yR7ngNmuMa5N+i
	yQoI6yS2GMGQRZVNioUbEzyX+Z7XgHwWKoy4FdgfdDg72XCLK68w0kJuNg5G656BzZOgvdvhlyV
	ZUgW58SRZEHn59AjgAyANV1PR4u1tHF3XvTLzLJVpA37wyq4eRe7PUQv+OHCT2XyJZ2kUzZXdp3
	y2PKG6SslW7cHmUrNRhnTnh/EtEcYN8pMrOUGNtcWxkvF/LW4+sGz+P0HhslNx8uecVgcvFzPUY
	9O5GDY6x72YMF283N5wpawzVMVwXm33rl6fQ/0i38x6ZMsgdnCKGfXVbuW04x/qMWH/nCKSRtA/
	avtRqy3KyPDynMH42XgD+kYYQWyUdiI9qiGVR/MV5KbVMUUN1XRcYAN7Ns2IeY1/jGp+Vsalp3K
	JrdvBSe4jxUKGIVDh8cEl83/rzri278QA2/lQyD6qA81gB0PmgQv2hDW+AYIh3TDiinRGTIAbHJ
	fUx84mwAx7NZuas+HiW/J+JlbVbqhspQ3HqvkvafD/eWB6ZDmOh+Fc5LaRYvf2KfGP9hs7dC4Z4
	MjJg8Ptvkv95t/IjhcWcg8WVXXYm+IzUfu4v3g0iz0PxM5lMKiha5ijvPCgPk/B+NbfwvP5LYzv
	iQyZKcQ5aJnex0MOtPneYqM7jD0wOew==
X-Received: by 2002:a05:622a:313:b0:55f:6bad:5982 with SMTP id d75a77b69052e-5606a6767efmr77972251cf.25.1797815855457;
        Sun, 20 Dec 2026 17:17:35 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56073e16097sm36347591cf.22.2026.12.20.17.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:17:35 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] ALSA: hda/intel: Remove the chip from card_list before freeing the card
Date: Mon, 21 Dec 2026 01:17:17 +0000
Message-ID: <20261221011723.18120-4-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011723.18120-1-gyf161023@gmail.com>
References: <20261221011723.18120-1-gyf161023@gmail.com>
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

A power_save parameter write walks card_list and the codecs of each
chip under card_list_lock. azx_remove() takes the chip off card_list
only in azx_free(), after snd_card_free() has freed the codecs, so the
parameter write can use a freed codec.

Call azx_del_card_list() before snd_card_free().

Found by static analysis.

Fixes: 65fcd41d371f ("ALSA: hda - Check the power state when power_save option is changed")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 sound/hda/controllers/intel.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 5db800f48..b50c2790c 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2483,6 +2483,12 @@ static void azx_remove(struct pci_dev *pci)
 		hda = container_of(chip, struct hda_intel, chip);
 		cancel_delayed_work_sync(&hda->probe_work);
 
+		/*
+		 * Drop off card_list before the codecs are freed by
+		 * snd_card_free(); param_set_xint() walks their list otherwise.
+		 */
+		azx_del_card_list(chip);
+
 		clear_bit(chip->dev_index, probed_devs);
 		pci_set_drvdata(pci, NULL);
 		snd_card_free(card);
-- 
2.34.1

