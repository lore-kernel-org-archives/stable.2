Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834057;
	b=ygUx0NgDw+UrMxQ5vbJLIcBXg7yRP78RqNjYBeqwRsJvdGR7tNHFlAOyN6bXdM/opgmK
	 7foAkQOG/9A9deJUlOwS7NzTI2X9Vn++oSURoTBf+ReglY7wOjT9oHMHbOsvpbTgGm1qJ
	 fjDMmPoemb0FLMw1mP21TrBRv00zVUPKsTvwyJPVsxF4z8d8PJsynAMkF9Fmn6fuZRMDT
	 1xFw6g4rNueR0+GC26SCOL0uylwEcaQLpo4Q7HSvMM45kCx/plkghNJs4/SbWOOqvh96O
	 4msmWYJKvUdjI9U2yKrR9p5PA3U8nrKkepNj0hj4xAlMcHRbXAATmPx8O4zSjMq/3tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
	b=wwcdWjyFF8y8szpUiL9mXjL+oWDS6/bPVunCZ1wVfjNoQ9XIdSjUJnu94c+lKSrPiLcz
	 XNxLQUXSYfLarkluFCzyJxphCh29sFMKdJV1ZqKq4jFNL9jjbfQmIy+bUPVwLM7qYzGlz
	 4hq4kpA2OtyFvq/mzxqxsgr+UhIsSlJChrj0gQg7bdhpR17Bx2jtXaegh2y6fEDs2QDte
	 rzwyC0BdKbQ/RnlN5+VA/fakcsj2LuZ+lJD+WORwNVTH6mu6FiNY87OIRmmVECDL8rLfc
	 TLCLtps9s9wWiAkYchSORKk4Y6hzYQy4Phm6LFcq8D3xG3ofPhhQ28p4a0Y7VQNjZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D79606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CrPCClo5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb61185057so7572435e9.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796834055; x=1797438855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=CrPCClo55ODSVJTw7mdrj8yYpmk6v3HUNUyQZMLp+5Nrun2kxlpDJ15pf8kJaL3kBr
         jDfl5PBwmFqOQz2VaghII22zyaJq8Cdm5B+93RDPT9QheOm7VDgyNT2zfziltNpE2y6k
         AP3WTqrK13Ans35AEHQJqgqu5847ndq83Dw+fQWGbFcu8bRrlZ3A0qNKM2GRaltjhb+r
         QIU8Yeq7WOrWFPGaNOZJcQ2TmebEpHadNhe8sV3zGo6JgJBVfKxS4oWEjMCiId++SOmP
         JVDvZH/lPJ2XrKgPBx2aoNVkbzNJ4kEA3f5AA1lZf08tJ6Z52rre7UqUc9oiRgjwD3f4
         /F9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834055; x=1797438855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lv0B0kzWojVShZklQ0ixHTmJqDC8x3jyMFKHbPV10Tw=;
        b=YlbJxKwGzWbsLsc1iZHcIpwYevNK7KlxTGvHNf/ApskmRkPL33DSgHI0rVWQqVnI/z
         63MmANJpz/neELL/jPSFew5ASiEP5SsYjpEfCUrCoTmiKKhCN7AKZlBN6Rq9ORnnwCc0
         yt4Pi6e90/SsYMi1JfSojAfghdYidEofr9+x3S/ee+zLpA82ScYp4A1KyLoFes/rbGAk
         YtPcvLfU/mCqJX83wuvDZjwKNVZeghKBVmyVHepupU6wtJYgBAyDdrpdttJ13bJzzKDU
         BVkHS8Lr35NV1lLoRsUZVpHT0/+ponZ5RMI5FfzZgZiCWGfnFGyzwWDDTG1E5A85pS4v
         C5vQ==
X-Forwarded-Encrypted: i=1; AL+hErF+5EBGuUEOgENwZycPVTNaHU2CZJ5u1MKVc2BhFZTcFPrz7MT9InshXNb7NU0lbx8LhbAQRRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z89mhx6zPvdq+MLNq/VorozbmnJoed2esvUbnyalDLncAqoo+98
	CyubyacpTX9DVJNrK6q/WP0BFds5ztqbnApAauEPN37ZJcHqrvY6QekRqdPMJJ6eB/g=
X-Gm-Gg: AZFdTZcyD9S4UF0VOeGVxeVis2FFhgZB2iLAqLxfIWULcAIC9PnJa1jc/l4snEtQewU
	Dx9+emg9R3T37uhG1mcG9L44UOJ9LNXJKeCKr4Cx+GOxs3IVR7eGMdfHUVEqQ+n2WwxZDooIKoX
	dn3WEExTI0S+T+F9vaM309KL1FDoKmukHrdF8YGV5OZBj6emKP908B9DTHT4YylcOOdX7+ZqiIY
	55KlgFI4gqhmf+T1y42NODlGQyIHwGwU/O7QSkZbIEjZNbCYXeDaSlB1e54QmPWqxk69nVM0KEA
	RpB3h/9UU/mvqEyoC8FoGGIk7/Q/pSv/gPD3APAmqFQ6rCoXifTnldssqRQ9q8GJbc016xWCmAV
	pggLjBukZ+ELOC+YRj0gBLC8dBMPdGnxYfMa9SOSTmF2TjI1V4SxG3sT47NrD3REXN9ZVV5T39e
	EH0Eg+WLavqJ+LfDygHZmgR6l3AkoYKAabIFjJyeCQxpyz0pEwrVgZqEXuZYQ/5O7c7LWX35TiI
	+AUBbRVCJFSS2pPLTid/cRC+fuwi0hKo8wB39LYXjWYA0OGQRoU3iNN/9d7dUwq54KKzoQtQbmT
	ndgYmagofcYb1jOxR6VD5UyAUynlF7twv/I0iPQe+NdEry8=
X-Received: by 2002:a05:600c:4e55:b0:4b8:4af2:88b3 with SMTP id 5b1f17b1804b1-4bc0ed3d200mr64819195e9.22.1796834054876;
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm7866027f8f.46.2026.12.09.08.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:34:14 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Gonglei <arei.gonglei@huawei.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	lei he <helei.sig11@bytedance.com>,
	zhenwei pi <pizhenwei@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: virtio - restore the IV of a request the virtqueue refused
Date: Wed,  9 Dec 2026 17:34:00 +0100
Message-ID: <20261209163359.601162-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

__virtio_crypto_skcipher_do_req() replaces req->iv with the output IV of
a decryption, its last ciphertext block, before queueing the request.
When the virtqueue is full, crypto_engine retries the request (-ENOSPC),
and the retry decrypts the first block with that wrong IV.

Restore the input IV when the request is not queued. Updating req->iv
only once queued would race with the device on an in-place request.

With a virtio-crypto device throttled by QEMU, 4432 to 6522 of 8192
concurrent cbc(aes) decryptions came out wrong, none with this patch.

Fixes: 4e0d352af04c ("virtio-crypto: enable retry for virtio-crypto-dev")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/virtio/virtio_crypto_skcipher_algs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
index 3ca441ae2759..53995b400834 100644
--- a/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
+++ b/drivers/crypto/virtio/virtio_crypto_skcipher_algs.c
@@ -455,6 +455,8 @@ __virtio_crypto_skcipher_do_req(struct virtio_crypto_sym_request *vc_sym_req,
 	return 0;
 
 free_iv:
+	/* Not queued: undo the req->iv update above, the engine may retry */
+	memcpy(req->iv, iv, ivsize);
 	kfree_sensitive(iv);
 free:
 	kfree_sensitive(req_data);

base-commit: e1ec0b1e859b0f2261d64b3db95991c2da627af4
-- 
2.47.3

