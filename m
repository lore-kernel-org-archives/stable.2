Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256565;
	b=c/DA0ddH5ypyJGLLJl0AKu+5EpPiuGnN3cTm+S3622QfvHvmiXhtGCL0ZP6YccWpKGIM
	 6PDUbMiOejIA2Ebrl4EMFmDAQtQhzY4zNJllKicNipF5HUfWzDqnUwtXWvyChfq+B4Q/u
	 JWd8QK0nD7q+W5IJgps13EmlWsztb6tOlIXNSsJaFd95JCqkDA4NRfQ7YgvGcs6sRGlq0
	 oY/zKXnWGX8oS11yUlQEVs5+5YW77AmsSwN8HO78faLSJ2Gca6GLFz87xGDjbo5TAW84A
	 lks5D/1u4gih6lhL/1/PsvaQFBCZ3jYrhkTCXeRxMv2h4VEOx7gQdj/k01kL4S+xQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
	b=olDZfLjFNKocqSL06+eHB5I9+kNOqfKzMFh12kLkbx1RkaRvsTfTctUxVCa5qvdTCi7H
	 7+xSJbKtMzm7fgWgRMKAmYyIM+hag/f9ccBBWfBdNkyQnxvkFO9gj2Adi5TTwj9neYKAh
	 IXm4V8gB+I9IMiA00HAYsUB8sQ94dJetqEuzeQsqWe+H3wNsTCs0smWy12uWu3B1iOhn6
	 mOpk8m15ZnTw2KmVh/4q0yLX6CdDAGrxY8Fn1eKRp7+fakrUWcu+zcPVv1AmRwHz7fpCY
	 5BrGyEQPZP9YBnHgmb5Ahd7PVjyl3a5CbrOqWgLbUcZZpt6Mbdp5jhuq4CHhOJrEPXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4kYfsKm;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE52606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=t4kYfsKm
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8665b74fb4fso2330372a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256564; x=1798861364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=t4kYfsKmQqsAsrCo0ab1TxIg10B2Hn6Sd2V0HC8dRJ4zXortoiG6yzkBcILtF0kIdG
         EQzh79ZzxsdjQtZW/r+rNRw7AQHFCKBZHQE4YyCICjCP72CjDb8AiITP/m4TVM8xS3f0
         68pDJHzMdk5rWPSoxdEo12N4UAuYQZ1GL8ds45zebvAx/AmgLc/Hp1KHsisZQVuCboJA
         kAv6lnWwgPdsM38GPwtfWqcc40959yLsYsvhX1GmEBNef+K7EoCHO2b4Ho70AE1+y81X
         cMG5ph6il9kDnvV0mnr8dxrYXIx5HrePL5e2oKNd1RvvC/l0HPkyePMt2qPbBJ33MhHk
         8nrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256564; x=1798861364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VY2df8qQdMALAyGZpVJNa8lj27v00iX1BdvSFY3KiC4=;
        b=Mbw/KBUuKChw5AsSCuJBK6USDe4/6fSlcRNJEd1M5jPowXP23W+QYz1seVKHUE6Ssg
         FzLTvuNR6ecdzVRrqdvI9PjYyvnKluU5S0bfYLP7XZi02FdvVFAB2jManLQYZixBMliy
         d4IqjBEU7r/I61nROQ6T6pXJHHsY4gyLyPj2/AZdg4cAa5eRHFeNuwww7einNhky4R7F
         H1ZsIn763h/UffG95U/OI4z4sQX06fKX7/5cpotMs3jI0oRH+MB0WYdAx36CjlvUIMtd
         VyZIofQdQ/cjAiBVIbuQxJ0ze7azTbFE4itWTve3cJAAx/cPTEUWXMJa+Zb6eXD131+s
         eGgQ==
X-Gm-Message-State: AB4q+uETo4AlOKviyTe1LkVDjrUBqv0DOukwtr+70c+I6vJHhbKCl+jk
	TzzLj9r5CULMShWLy+Iy53Lx5LfLdT+sZplt78mpNVknsVRbGrbuDubUx5vUdcwwmqyQFbiElWb
	j6+oNSSM=
X-Gm-Gg: AZFdTZcDHcE7vfanXlDhx0QfiH3Jo2j2mwaZbbTb8v5SZCAnkdsPiF/h8NX7+p5qWzw
	Poy7pDMkt1Rnxyi7DtlBwrCrsDkfud9nHRZyj7l9Ad83ncCjgRPcvGov63Y/sLzku/mk/xXAq/7
	0NLAVqiIvL7ltIQnovBygUOYa8vpasOMtg9wyy1D7JpHqFJMskA6giVTPlp731Uo8ToO7iqPPC1
	O72XEhJ7h97q7w83spbAyxgVDn5RShalm2FWkzNEH5zX1rLv5lGnt0UQkpEKnYU6Z5BiTi/B73Q
	LZLsjDJlWYG6oEV9Fal87UgyUmNneyn3HRC4ofJnl5lmv350MKHrmlcmXIIuNtPYO7Hiunp0Thy
	TeAr5vlb9FwAUVLEuxrUjmRYBqhW1lo1vK4Jam5M9IFLQd/4FjebgSSJSJsvbLZyovHH9T15r7f
	Qam+biqP337r3G0FlOcmqz+vyzmCW1IA1fgDypF0i57jwOdRI+j2Zaw9yCYXbbzFobylxbRVsJ8
	j0+7CICqiuLN2EFwLxKQr2LioIbu9EykSCN5aj/3+5ubUVVic3mJ1cgGkdMvK8FgBSKntP/QY1J
	6jcSFCr9IUoi6PXpZfLw0rmGVc8Uo1twAWf7y7xOgH4LF2NIeU8PL+PX1R5utBIQjEaFQqjyHZB
	IacXC3s2t2GnW0f9PRVxlWo18/kEoMK+5HBSzzlW8U5pHOJAfvOGw82OVy4E2TmQmJSrj6A+V7L
	h1KS4=
X-Received: by 2002:a05:6830:7188:b0:866:ac0b:1d10 with SMTP id 46e09a7af769-866ac0b1da3mr6973113a34.23.1798256564338;
        Fri, 25 Dec 2026 19:42:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 05/24] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:42:12 +0000
Message-ID: <20261226034232.3326424-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

