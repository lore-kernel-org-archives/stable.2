Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254888;
	b=QZ7nu61oPgx5QSedRFbnZSPK2kpd0X/SrEkNMhnbQ1wM6GVEO7exF5u3CSp7b4z54kEC
	 b2xYPxlIetBzQXKWFMZ0q4wE6U/63zOiMDgUA1+oYW72xh2tUdoZ3/0HTtEBHj1ZLOY9R
	 XyD1xprtR+irFdADI7hbvEJVRPlS/HmgdDB+jFSoEpACavbugnO4lbnSoSnFqW6QG7rvc
	 H3rmXa6bIqj7y8vA79Sy5cuUIh9sgp1tIciIu5oktbJWkkbcUxJBAjDEcHII6Bekm4e6e
	 T9R6qGdfEpge4uAHOegKLrp5Uj0cxtt+BldA0akBgsMNNbOx4p8cfrhGnHCpbkwZGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
	b=t/tK+1eEG9jg1sFu2PNqSmVh+6AfITV4pyg42bOKKQk+tLsQss+Jsq6z+PFeF19rSRX+
	 r9/8X6Wa/Qd6/Apjxqs+m1o8xphkTvebkttbkP7yjHgwWrBvfYZRG6VHNkvFWvXdGtSQC
	 Y6IspMM4JDNcbshW0h3bDwBTgCHgzMiw8zVZ3fe/efjq5TYvovfrky4waduf0pqwU0bcT
	 wgqpzLUWT8rJhN2ATSxSL4pE4KQeYAhPVC1Hn8blRwi1AQpAfBqcXcJCwKvRq6B7EIHOx
	 Fpd9ZCaWJB3bGx6kcvhf4EVQm6Ed5ufsUbsDN6+WpGj8DZHRizkxE8S1r8/EPBfOJLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="u/s9Ha7Z";
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EAE606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37EAE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=u/s9Ha7Z
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86579a5c818so2652839a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254887; x=1798859687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=u/s9Ha7ZEzlKx5aXOF+OrxrCldIXp/g2tapr68gMSWNAUTD5Ld13R0e5SGzuHzvd3j
         qTED4MCHCvuwujof0zNdC52ywE9p560rAwcIQnLMtQd9xCtDio7QMVNFx73Xr77YGuat
         ExIJ29P6xhZeithrrNWKhnipgHQ6xe6x6JvatQ5YPo94MHIe9AVWc/6HiDMKJJ2MFmDI
         qT/Hh2cgq6gJFHtFzFuo7amq9NdAyP3K1lQt1VqAzeWQqwFvJwP1NxDfJnnnESb5MXi2
         sfKIcCYbuQTVGBHch5woRm8sxtaCrXMNvIHzuATf61ZPkdAeK1b4fvgmtm1Rd+NfcxMP
         HQbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254887; x=1798859687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=GEhTOMy5lyPAZ+HSFCfZ6KVwRUe2ui+6sZS5txz8jPn9oWhxsFaqrz/zhlO834qsqJ
         OxYdXb3lx9TwDbo3xvawATkfFvgwnUiwduYM7L58gC6jXGsayJGARdCfKmNmTawpeGtw
         oqkYrznUjAzybmReHBiWsnL0r7mng04w0Nvp8sse5MaW+tyhkjYHdLqbACvuI8wJkQqX
         ySfSwJBrOIbNDRb78pDYUYCVnSEsYBExbkInKxiPfdaR1qAr8zgP4fx0WBeKKI3tAA1u
         FrnyF866FAS5hABCW3FwZdzQWe1iXf4m9z0L2lKdo5yEJpaM6w7O2LSMumlk6/V6kJVQ
         abyA==
X-Gm-Message-State: AB4q+uFG255GewPiako+zqZpYZW40/CLO2mNIyDy1enPX/Gy8viONxMS
	fgWzu/B0Y7Qgc3fZwsN/xCZdmBPnyEWSw3MIt7N/wWQwBRAdAUZhOt9yU/4M6ng2o8mSQHiadiX
	W+4Zn7Nc=
X-Gm-Gg: AZFdTZeEZzO177IqpA180bX4SlpjXaLSGpwsyP6GjIJ3mtsUrRhSGre6XecQXiDBU0i
	h5/8nKe1Ajt5w9aBvvJzq9WcPTIn6C/N8aXdgv4NpnbOCaXzlUvB+8sjVK9v8UHVTpSnkIzKfx+
	XI77OcGVRaON5ECnbmWPP3Z3n6HLEJ4xH87LGvjpQ1TkJb4iDDe9Lm6j93IOXUIGHslh+N/pZ70
	hi4zagemCD+3cYJRXEDadUDoshN/vOR3LbuAvCz+4zh8Cnl/u+z2XJdJndix5Ozwy3Wxy3PD/4/
	huopFo5SZgDxTh4VLooQP2CBriwi3ffYmcEL8NQ2ut30kj6Y7KL7KMfUu2MUNuLPsKzJTZazUtN
	tcD9zggswela/MzmNNMXMXkASWP22WXHVboO/G+wEVly/xGr0d1533g0y6qsa4aEV1fyTNFE3TE
	GXbxNSdCX2k1vJ14MCHZ+Z7+BuFo6AXqr7j3wgrIeSMrA52rQOE0n++N4l9vegVLjky5OGIX33b
	Xa9C5shc0FTjKbF/u8O3x3xaOkVSNeY722N+/A/Kq1OsbGebJfGCt3+UtfGEdJuct+rXEe1vB3a
	K8B0omrsb2WEUetRMJMZPL4hdWiNTk7kApixUm5YG7D7xA0VDuP20/GwDn3vOWAVHxXsC2d8eDb
	ws66Tte8dLTieb8/D3Qfxv9TCQ5rrHYxdIkLSrDz/XcwiB4qGbjEdf4Pujw==
X-Received: by 2002:a05:6830:640f:b0:866:86a6:3b53 with SMTP id 46e09a7af769-86686a63e5dmr10356878a34.15.1798254887194;
        Fri, 25 Dec 2026 19:14:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 05/21] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:14:17 +0000
Message-ID: <20261226031434.3144574-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit b6fc5e287c18cd1c9b5480c76dd0c6f44d0dee6e upstream.

io_ring_buffer_select() can select a length of 2G or more: ring entries
have a 32-bit length, and a request length of 0 takes the whole entry.
When the buffer is committed right away, for a file that can't be polled
or from io-wq, io_kbuf_commit() takes that length as a negative int. It
then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
next selection hands out the same buffer again. With one 0x80000000-byte
buffer in the ring, two reads of a tmpfs file with a length of 0 both
get the same buffer ID.

The recv and recvmsg paths clamp the length only after the selection,
which doesn't help a recv from io-wq. Clamp it to MAX_RW_COUNT in
io_ring_buffer_select() instead, as io_ring_buffers_peek() already does.
An incremental entry longer than MAX_RW_COUNT is then consumed
MAX_RW_COUNT at a time by an early commit, as io_buffers_select() does
for sends.

Found by Andres Berbescu with AI assistance; fixed and tested by Claude
Code, I handled the review process.

Suggested-by: Andres Berbescu <aberbescu@gmail.com>
Reported-by: Andres Berbescu <aberbescu@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAAOipkZW2sfxsnbXemEdxENHr4a0rKOBGPkUn44xsNbmarZpBw@mail.gmail.com/
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206093502.2059824-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..1ee021497107 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -211,6 +211,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	sel.addr = u64_to_user_ptr(READ_ONCE(buf->addr));
 	if (unlikely(!access_ok(sel.addr, *len))) {
 		sel.addr = NULL;
-- 
2.55.0

