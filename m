Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613112;
	b=Pr8ojcAYfjbEz3x8c2/uFpdmSNY8ZDEv0AAHNn+BB/QFXxzvr8d+mobi6eRTYmicg1Hq
	 GP68Mc6NQD7t8VznaA9IXr27ZX0ORIjiUtYRhQ/49ZhgBM5zGVEsdMXQ7pOYYdCHQ20ys
	 gi1JtRoRqaFXB8xq/QUIkFE6dCYCNxhDMwlluO16Qd9wDbDi/19Aq8/DGzpUfjS4sR/I9
	 liBVZb9LD1pmkBWgAs4CHNx6hyIpbejjV4k1fEbJ7oYjMcWK7j/HtHgJ0lpkFJQ4ivgYn
	 3X5w+wi3A2MBcmaJmljuPXzgskbbCCGe3Tuf0Vcjttre8gxSmwCEJh3qFuemCm04pwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
	b=zz3LlSttENsY69zICKu9DydYSF9w97/OmnPtpjfnpr3pFj/7irOGo+g/4OG78EUyxq01
	 DoyUe8iEbe8t3oB7mTdlizLfl22GlGcyxKwPz4X6YoocqRMoGz+6AjaTnmnkmL7ZfXRT2
	 TuKGVWw66S+xeuPTXB7c5oejtfmY1dYjq608CQnYgWyN1Du/UpZ7ykb6i6PKEN0L1AavH
	 DmW1+8Ft2NPJF2oD1x25zk2y5LdEiT0r5tM2XhjUGuvqSQ56CN2GJiElSQVYDLLhwGkIE
	 UgFtEKM5CQi23mEXSUXEv50SPlI0D787h4LDAI2FsvA41yPuzMB2WlRWby2zMLL3/AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sEfuqn3s;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F39606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F39606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sEfuqn3s
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4adf4431ca0so581253fac.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613111; x=1798217911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
        b=sEfuqn3soKijE5zeB4cKRJjh00tGzz4ek77Y4UB69PqIEMG7cLFIQUV78RMhcYi+LC
         PRDNWwHzAv3K6NUfb7XzFK35O2TaamXJS8vrTqOXNkVd/MLnYlOh1e+0gqyQUvLqo8ug
         jd+1QbS3Wt6UvHxln5D0d38pJXJSO1GUq0W7BO6wHEazfPyxnIZkAZ3huIDfvDCRqG7K
         bYtYzbhcMdxfV8gQ49KvtAatVOGITvVTTZWbmf79BM5cnkzUw+yLEi+vFxuwuIjyaR2Y
         E0hzfb6k4iaePiY8SIKmuJqSeS7liythIr+/UWnL6pr/54FYVeF9X3Tl3X2OLfzveVYO
         X7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613111; x=1798217911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
        b=Be4fugtdfLt6p2eu4MDUvB+lMi7R4/EA6W39sqnQascOFzApKtH6y+7ahafd3WgNz6
         l/fW7pwiKUYT6hHhga7zuwWFluL9SyBJ1j2qf26o+HmOr57RctJ1wNAea/6m+7HF9V/G
         PLr+N2ZVqdZwyoGvaapR3HYDbMSxHaIS669epAJ7EEGTuFEiLpwGqzFFdlPHddw/0vcA
         ukC6TpBUx3pFQpD+8YHsBtQFcOMuvEVczPVLcs4pR1s+zO7TMTyOLRnyVl2Goq2BUTzh
         8ovlJMOPrs0jEoF7HB6ZFmRSvHnjEN9aj9V9KdWciqP82r7GCGumNaCFAKGv1Vji1Rtg
         /8/w==
X-Gm-Message-State: AB4q+uG0k7RJTRxMSVvJ4Rbv0q6xUd8LSVniJIeSoXl5o37nyoorGGS+
	4bSQR3Xj1XP1F/BotFgOUDIAH5gEIMaUH3VddsFQ3jzIdqp5gEwtjigNl30Dj5MFC3NZhjaJvpH
	9Ke7Xyt8=
X-Gm-Gg: AZFdTZe0//RQjaBjWzwpi416hT1wstVjIqTadwWeEEg7gX5fsQw1Hr5toC9AT0rVL+S
	VfSUQVTK8g0O7BiAJjvumb3eVTocdPtH9iDzh0JsisTn7mj8wcC5FvGsDCIsMnpMaS+D0cgtf2R
	MTXlTlqUSydu+DWC2DKnRj5L5TvfRXRGzImuCSTPXbd7+F12ykCcc3UHT4xPyBveIaVi9O+qP3s
	5tQdbursELgvgXZ7UG018Zz1S2hvg/Ti2eP1SGEUeXmNFdPIXRXw81zCT95qzJS0FmKihojqg8u
	XtSzPSKnfejLYStWj5xFC11snRRbTJ/bAfYOq+6PWYkcT3R4KokDJCHjJ85duud1HcRGnEFtcPP
	eUp/aTtVGawJQysL8jFn8sdav89RP+Ho6K6UuBNCKWKl+qFHlsruHAMJcWx3y4nEk1R6XgCQXYR
	pqoz7ieBe5yBkMfoQPzWFl3NN6nalI/IpLeQupTM0V0O7W9m6pQgCwLu5im6nf7+3mxUCmkM/Vd
	m3ZdtKdkcj2K1WEZaVyAZ6rw8H4btSX0UlYVoHvZh69mkSOlJOsvoMbuSPl19lorv86mo6klpDY
	bw0dVmPZFsyvRxH4iCtzH+9FOgDnamMNBAxHSqVISqemNc2XTi9fLctkTkDIVBUj1lYa1BteAdG
	lTmj7A1qqQlKvYD/ahRAcHnt37IC3biWeHM0boNfkmw9yUeE+ntoW6KVGTA==
X-Received: by 2002:a05:6808:1b24:b0:580:4f2b:c47a with SMTP id 5614622812f47-58271b1ba44mr4600382b6e.32.1797613110983;
        Fri, 18 Dec 2026 08:58:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 4/7] io_uring: zero big_cqe for aux CQEs on CQE32 rings
Date: Fri, 18 Dec 2026 16:58:18 +0000
Message-ID: <20261218165821.1683067-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit f11a16c8200189a3752b5233092f88503969166d upstream.

io_fill_cqe_aux() only clears big_cqe if cqe32 is set, which is only the
case for CQE_MIXED. On a CQE32 ring every CQE is 32b, and the extra 16b
are left holding whatever was in that slot before.

Clear it for CQE32 rings as well, like it was before CQE_MIXED support
was added.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 433826cb048a..56b376cf75d5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -921,7 +921,7 @@ static bool io_fill_cqe_aux(struct io_ring_ctx *ctx, u64 user_data, s32 res,
 		WRITE_ONCE(cqe->res, res);
 		WRITE_ONCE(cqe->flags, cflags);
 
-		if (cqe32) {
+		if (cqe32 || (ctx->flags & IORING_SETUP_CQE32)) {
 			WRITE_ONCE(cqe->big_cqe[0], 0);
 			WRITE_ONCE(cqe->big_cqe[1], 0);
 		}
-- 
2.55.0

