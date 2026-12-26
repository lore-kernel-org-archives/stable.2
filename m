Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254934;
	b=vUSiiXQzHYkIilkRoorCjYdgbsleHxMYwHuaL+XllXjxumxXvYoe2I+JTJdvXm7JwWJA
	 yssFRxGCv0CZ98q+mQeYPx8p1fYbK2I/ZiEm5nq0rj+fcpXdCVyaL8sTM7Z35xoNXA95E
	 HeMUrzF8KHxTJSJo5EVVcGHRsXWzckN5LEqdpyMTl0LfY0x7Xu064W0s8xoMwW/5l75iE
	 VeMnsJwsKcFWqms4ouMm/EJZE2a4bfKG6WXZiFI5WulZ2lhVDCnM/GsVMaMjBAvtyS7a0
	 F52Bsss+eQxCDUJ+5JaL45E9ZDVJ1F2H+1pb/cZzGbYt9rEODh6fVf8AzGa3sRuymsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
	b=5Z7ApvecXqOZlfTEG/La4Bqn62hdxCf533e0rXQ2LkTTPa3lnG9ZZgAs1sPN2syImgdh
	 mHMULfZS8+9oNHK/zp132/vTT3cG25rO3ekGzcq275dzzzUXAhykhymsYakHc5iITPrbm
	 Cq8hFPpgtgNIwzxxMKsi+8pDDwliHZVD7gOyxAdz5T6ueVkmMZ7fiOKrAsd3Kk6dphR58
	 KehrzcqPVB5FsjO6oVVma0GMsm7Y5l4VW5j/vIeFlc7t0/ICUlH2P9YKIOXaLYdz8XOf+
	 vdUzW9KH2/TkiTdOnu84IH1Kt0tfinZ3zTS9zIRBP/VB1iHSydaEh6z/YRHsl38PieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DzmfeeF3;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B975606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B975606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DzmfeeF3
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71dff013abaso1220713eaf.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254932; x=1798859732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
        b=DzmfeeF3Ay1w6HzbL0XPGFajgw1v2P7GtyJEzgx0zzKP9VQXTN42kDxUUEZAdnx5Bp
         pb2S5+dAB7bFfLteyf039rR+RQ0RFHDEcwotClHKb/Njehf8MsdL71m8aCNSwpc0VYBi
         r+sVq10O1LuPHXyN114DZ/zs1hcwOoSjmOkukpTFPFiZwDxKaiyZRqOgUu4o8EEQr9fr
         cmdlO5LHaCwrwzJU7c0IBdE/JSCPrlIhsLyncZoBpFPEKpIoeDXu7FGVZ3n3ihAkWfof
         ZxjWQYmZkignDH5nlEbH2aVJZ/MRKqQf91ufZX6brSjtXpkTMUjIqbo2/Lds98IvmO6i
         0Fdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254932; x=1798859732;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WuClcbOa6DWBnj7rfGU4jFXMV25WAlROICxEJ+Mmr48=;
        b=Pt3CPovTIf/8DHOLffF2L9gcyWxFhghFF9KaS2SeCtwtwnpTTVOxwM4Ckf9geUBRJy
         blp4Kg4tTo67ixq1q19SFNzMwHXj2827E6h2FQ6BmT2X/2b4GrMUFjlJcbu6U1Y6wJDO
         ES6cZLC9EVQLvp3q92KZJd9yEzQXAE6YIMBITkDtLwMMIBimdOrYORcVLQEWcZxEZ5tq
         7CYvkHwdKdcvoQFtGbHXBP/Gfj9iPR6ujP7wuCVG56hPOnJkLa5UykyWO+LOmg/u/Zto
         Mn79L5e5A0d13Z0Dm39s56LPvmTRin807ynapXFBunXCZ4FsE9aGS5Qc/mHIlu/EW0Ta
         MYlA==
X-Gm-Message-State: AB4q+uHq6O4MsCHiPimype2svU4V9+A0DPvsMKZ/yObut1BVW2m/jngZ
	duJQDb6iBbIsc08uAcDHRoNOh3mgTlDEeQ9URnsK85fU63Zsq4EkVPEWfFvs/ixm5hc3og1mU7U
	qNXdt6Zc=
X-Gm-Gg: AZFdTZfDDPIZ6J5ju20bpdaLkzCM0l2mmKS2FA7l1qw3ggd/Be+4kHiLhCGOStulZ23
	14ilAkE65lwngstPiZiIb+2aU/kooz9Ny1co6gca7cgBl5+DMFBSiORF4TNgC2Auys9MIt366c0
	SY8jpU8MD5uS4RBxQIolu4w1aopzgwVnMtN/gBa6MdGDfFxmVTNf+OHQdASIVZm4qNrVxV8/Uq4
	hJAsL06sExDPOZ/4jzw4ezK+vJFfaRqiEiMkfKX5ZgG6phYz0mq3pX5Nnyi4z9G0aF4tSvQToiM
	BxcR1Derdogqn0ZB/txyyR9ervw74VBMmIcrnZC5SlBtZ4waH7DNTmch2Jg7cD6eiZRMpCmK6GP
	kNqqhU3dkW0eaVK45FQiCCMxr4gr+g2t7WgTxcYdcKjHWarCSKFzmQFhKQDs/vtsS8eBt96dQUz
	5EnyDXMIoJcxcdyZPi8Rj8CEj34GYR9D777NHbhJJ78KvfTrG2bEvRWh7aBTTQ7To6bNUWBxc8b
	p1A03EACIIqDb63BZD3V4IRonOuR/148i46TxtLyhATToP85KmK3WSi9dTOaH4lS/tTGLw0TG7c
	P0MQduHAiEKWTrtk5HRoYCAZ3AJ3Zf1oiTtPqy7Qqz+veuBvIzYE0xaC5dXqNc50QgexoT4NjY1
	7nkxpargcLugCS9eUGxY9KRhrGhatiY6oWYPFUgFOa54moA43aF4a4vfqr1F096umHWmUHeqO8b
	gR5wI=
X-Received: by 2002:a05:6820:161f:b0:71a:e6e4:5554 with SMTP id 006d021491bc7-73abcd628f5mr10271433eaf.12.1798254932607;
        Fri, 25 Dec 2026 19:15:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 04/17] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
Date: Sat, 26 Dec 2026 03:15:06 +0000
Message-ID: <20261226031519.3145372-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index 1f95b64731dd..debc1cd2866e 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -210,6 +210,8 @@ static struct io_br_sel io_ring_buffer_select(struct io_kiocb *req, size_t *len,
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

