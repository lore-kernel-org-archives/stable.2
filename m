Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254982;
	b=EpCIKk9kHOTVZjaZFb8BbuFmubQpCbzqUFZIHs63bqA1CIEkqgUGzcDEshEGneneqYzQ
	 DddG1lM9977D3IASfeD08VwjpRA2YY1gPiTunjSq5j+iZ4EUT6lNqGi7RxSqhEFvxF/Zr
	 RXJjZa07wykbJ/JuGDlab2GfmWyESipWe5DNp0wt/MJSuLTqJ8Lw6cFPKQV2vdBtImTU6
	 mHhrr+CsDiZa7Z9KRE1N4WPbu692Est4WW7/2tXqdm8BznDrvk7z0VWZIXvkJa+48Lyu8
	 QbtKSyv11g9LeWF7l50IwAZAvLu820UPTjxoB77iZ4ebhKylmGkdycj4fX1j56iD7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
	b=lRIs3rKXSx+sKmdcCD6PE7p4Sn2jvvDGrXdbHI7UGpilFrD73CI36w//zyy6uH3DjV27
	 PA/p1HgUmDCKn1aGCgUs6bNt02grN81GVdT1iFkUpfc3StXuNKM1lgjeX04oLkrc3+g9w
	 mFSMIkaWLFpPpNQD4IlfvQAMJqHblzLnu2zsUpcKBQoeqrE/rjYvKWGMpaQ76Uygn0AcO
	 j5ETxB+tBR73Ad3O8d5eVaO91pcgvaVmao1MJFNcU+eLibnRzrp63lN8fncH/WAXK19Eb
	 NBc47v55zUVRDSt6slJykKglWb9SK4KONRxcqNfSrBu9SyRR9qJ+Lml2N7MDAiShc3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zTtigcHE;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E036606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E036606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zTtigcHE
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86579a5c818so2653407a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254981; x=1798859781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
        b=zTtigcHEHNzlTcI70U2h8fkBkuVVULU9VLTWco11CQwYCBy4haLQkSgj1qNKzG9jFB
         ivOwKkGYz9GcG9mNtlvU4vkQeHWitYrQm+sQ0MVcSpfgKAE02y1SdDG8B14uFuRfVbCA
         NpcIiH1ndsR3/cH6VJvkvRiPXEe4gID23j94QMmBfNKqOPCqoeznjjip+67pBN5Zutt6
         3Ga7uMv7kcSXizAHUiCoVZisPJtngwtIbuBVeUGkEQg/3WvEfHAsyk96AWZp6hIw1j5+
         3dBnEKbFeuP19jIjiwa7v3DZ5rbhZz2patmDGzlDhd9XPkczfulRNN3n5N1nfbilP4FA
         OHfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254981; x=1798859781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RXQLz8RcTjno+PlGm2VsSMRtDZADg4bAetnt3EHn3N8=;
        b=BFbd3THxeIr99AugQO+de3JoiO2u8qX04uoQ1ukWJOFjR3MBneghDM11KZyZixmuvp
         bhpfr70rzGhHXOeQmeWSAPSvETOsHARkz8mahkIS6L5zhMt2p9vsGR9mfe3HYBXBu9kl
         OgStehqhx3E1KJhLmJjmNbAoG+nE9wCVZfUTsUi1aN6GmlbD9v24A3SUehcnUUWLjN1+
         YfXXTlIjxKiKOB3aO8yXqNty+gzxDKXuqBx9BVy0S/nMM+koFuWs6d3SNfs9lkHVUQ9a
         7oNWzT9bxvNsxYndR9YJx7N2KrNz1gE1Uu9T/kF1P3gEmEXmb1OpmRneGL51fGWvg62p
         b9qg==
X-Gm-Message-State: AB4q+uFYyaUsrpm5YH2WSbmOvmp9sy6blpxpRW3uJecMblutyYHvLQRz
	7cMLVZ8w5UaX2dMpgf5MKggAAWKEEkn2jBxwpmBC8zxHBsIWvzZdTJqoidS4ulU1OlUGeGk6gI/
	2HEr8XBM=
X-Gm-Gg: AZFdTZfz+Yr3FMkT/OKEcXFYHf8yBjtyO78IuOch9o/hrCw4qsy5uCkhmq7iwyYyKpj
	cPyNk8CvdN/pLMgWtQZY2SNS5cway3IU62/QTG18oWAh+Yi0ObChlXSH+6Z6994x1vJwNjFZTPK
	C2DhxypSdf/AO3LLA7DdXBeVJjT8k5F9nZsHvfIItIZnGOsSkKiKDFEfK3owWaDO5NZ4xzaUGhv
	BvhGVb0E4mAELp1DiOHdioa8Syf2qz7zw+gbXEtYV0pKA9UDdZ73GfEuk5LpSOLOp7Gi+aK3lts
	n3JFgN1DmmsLL/pl46u+0YIvZtUbp5RQP6yYCRstFihykxP+otUDL1frfe1xvWxRw7KiDMK8hnw
	syvYhSOoxx1+W9ajYMsLk6wopZU3klvSac8+oLrJ/Qjh7hZyFQKAiKi0zDCKJRoxyPCeRVdRDqK
	qD+Wp5D95IGoKkjDfTgFlDw76kbHtztteyDzBx8IOvaVcJ1Lr83U08kQ5R2cLkEnp8owt5cIO9Z
	4R6vj2uEpE0MM1yK1t/Jzdr7A/RWjhyCeYy6mccOdf4XcNCElJi2YCLJkk2tZAsFU+j4Pk+jzW1
	+rLC07Hf9nsi5xpcK5sCOmigr9iTNM43Zfsr3DS7cAorgchoXpoW8PVdIGAy4MiU1O0tRPsHiJR
	XcWjRqYES7NH25Os+3xdbPFn/oObrrIRDKH8zBHHvt6+f7puPABzZxHUq3Q==
X-Received: by 2002:a05:6830:680c:b0:866:6ec4:db92 with SMTP id 46e09a7af769-8668407a34cmr11171254a34.30.1798254981380;
        Fri, 25 Dec 2026 19:16:21 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 06/13] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:16:02 +0000
Message-ID: <20261226031609.3146085-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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
index 22c0da122827..4bc9202eb4a9 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -188,6 +188,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
 	buf_len = READ_ONCE(buf->len);
 	if (*len == 0 || *len > buf_len)
 		*len = buf_len;
+	/* ring provided buffers can be up to 4G, the commit takes an int */
+	*len = min_t(size_t, *len, MAX_RW_COUNT);
 	req->flags |= REQ_F_BUFFER_RING | REQ_F_BUFFERS_COMMIT;
 	req->buf_index = READ_ONCE(buf->bid);
 	sel.buf_list = bl;
-- 
2.55.0

