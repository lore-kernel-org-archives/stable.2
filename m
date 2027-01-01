Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833809;
	b=h0PikrEqwTCpUOfWiR+EhPlz/hwRj/r5jkBt34dWs19fchrJcxS/YB1OQJQiRFiSNNWL
	 Ywxx6Ra6lkCBYcdzNKMtiQZdUhFHBS29TAYkIozeIwJOA8K8qmJGy1KYtApfHUdMU9X+C
	 zgt+KtMzfLgS/0Ff/KN1PA8sdQ1Bts1Xx1X5QSLT9SRqvk2CapYnN8FqajQq6wOc5I0n/
	 +1ZEfzQ7YrPpGFzx70E1huJBXgAbAAnV3rQzCo6rTZpz4NFsxJHZRazc93RHPgDPC4TXN
	 +ZGktVzD1ktNFd/vXH+eukxOVgidNwoDP1P/iU2pGKbvJ5x1WMArfkczOg6j05XJ+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
	b=5FX2QscTRoMMLzzvJxbOurvR/gMD2jSYOkGLlQdoIfNvKlURsQZyteknXG+552ctu44q
	 1lFcGx9Ur8MuzPA4ni+iuCr0kSulA1FBIgpqMnAC/JgK/6wWK4uo2emWSs1l0IN1o4hCW
	 aFx34jw6vNH2ZwiY1sIvansPs8m06koLPwCu2vvOZVUNVslw8k/UmPE1/+SQIlrQyD3mN
	 B//cyPNj0sZDHOPUzNgU+uQYTT5b6mT/FMnzTTlj6jm9x9TFoffpp7tOv9lTQWNaZ+6PX
	 pXtkys3SvCn2APf0gKwobAZuOXvPN2K0Av+ohMcAg+B1hTLvJYzf+Tp0QcYmwPDyatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImoWzlpM;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761D2606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 761D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImoWzlpM
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-52573bfc96aso5374411fac.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833808; x=1799438608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
        b=ImoWzlpM0HTS9bfmzXLYbvWkr5q99qiZELPZ5Y/12DurZFmuoM0ipYH0InZOCIyP7i
         hHxxvd0P5Hf+XhMtEXHbiYINCjk2FlROmGf0d9ZJrX3yj0oM/35krBfZir0urzZzMtbL
         E4grGy+hYak4INqqHpfOTpopNTQ/b9nsneNZzJjGje2LM8jMfp3Y8DxHbXiAQLjRBPZS
         xB3BU/Aqz6r7p4T7u8gI2ToRaFzVaf6JznD393x2uXghPzRaY/Il8qTTHhV1uclNQCKI
         oTH4dgA6o6iw/ax1DJ7vap355MiOhaT0v1wAteYZZbrguEiyRDQHDu8wGkiZiJSzNZch
         8RBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833808; x=1799438608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
        b=EKULHiPGtCNl/3E+EHH5i1hBNkVLvZGnWMKIshBa74OJchmMqhbzYtR1Xom/8+q4AG
         Tq0DEIjRswtQvdw+M+eGMhF3EZMVZKqNKg77mzRgB3Vo7mgO/ibJMtxLiPpd7Z/o1g9x
         A6sG8NFDm1ArzMc4p86Nrqt+KXNd8FBhdJ8mtbBVbgkdZT9tnNxI/JKrmH7QWJ49Rdv8
         hV1mXPq0exnYPmW5lHlvmfD9HuctM2qL4sJgWxul8iZGsrlxf+UMzJJt4tor6hQ7iV/0
         tBFb25mb0M653b/1siulL5szE1XkM0FnEAq8slBBC6MHVpkWIoXzdMDcFhs7MRZi2beD
         8G3w==
X-Gm-Message-State: AB4q+uFNDU1hKA8GYc1bPWQmpJvxe0PKIl1zH+6fyGuoV2yJeJY8TB87
	JpbQr7siKEicG8BC7XkIi8bjPVKoyr6b4eN4wNHXLLGTNktBbnZU34nyKoJaIINm9Y1nPRunjTq
	QiBM0N2M=
X-Gm-Gg: AZFdTZdva4jk4b9EsajtEUYc9a04mj7c41AqSfjZkhPUpmlgm9Vim8I7l8GdXGWsyEu
	WPtTVTSItjROJlJaZpHeZKVZOKXACy2OtP0I9leC0b+CjWFKVdsm3k9WWzdaeeXFIi0JpK50dYr
	ONwsYhxEzCQ9y6KtF8nGMPfyZVnaHVTuLA3rVZPvIjnnKjzhw2okkkMFQ7hw4IDqCRqX9fXcNdl
	s+EVxYJns8nntr99DczxYTytpDStMUJLkl/ZXgvwhrqNfh2z70jMWxkPOjs1Oit4ka0pCmTISZ/
	kLbXj0pnO2GqHN1E+dH3PCo0ort5+ZnSBw3l5V+S9VvPpl4Ya+OlhHB7YWXK4NaPGeBVKICADf/
	od6uhI+MU7/gs+EQSNVlDP5TL6x7UiUOCNGGgf/dQm7abQfyJmqjaWJotr6uWisDW8c2G0Rtt9k
	g975eEhPygbIeE6x8wDgl1Y+0WnlATpaVhYc8YyROUuTISB/vEVJX3WdMLcW3HHbs/OibbnruG3
	EMpV3I/J8p+HkQHiaSVmts542ZdNUm2kValkZkmgJQM2odT+jIBdD/ZVkYtzuTgjJnyle9Y5hBF
	M7h4Z8m3Zl4q0fBBe7nUpwC+KgE/wH4kspR2V+gjVfWwiPDAGsQWkAJGBKT9XjxkjgWqLxx22m8
	VMiQ/dM7r9mQTKq9fRY5RuL6Ti+C13VK5VNV9C6EZ/Ejvz+totFQQkqAUfw==
X-Received: by 2002:a05:6808:1207:b0:4d6:9133:cfee with SMTP id 5614622812f47-5892e28e6f7mr23115608b6e.51.1798833808588;
        Fri, 01 Jan 2027 12:03:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 04/10] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:03:12 +0000
Message-ID: <20270101200318.2874063-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index fd73ee28c839..721b64933778 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -451,7 +451,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	if (sr->msg_flags & MSG_DONTWAIT)
 		req->flags |= REQ_F_NOWAIT;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		if (!(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
@@ -866,7 +867,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		req->flags |= REQ_F_APOLL_MULTISHOT;
 	}
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

