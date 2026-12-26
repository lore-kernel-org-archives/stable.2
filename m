Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256583;
	b=u/wR5fAG+zGImYTV06maOHsYhRv9cLmS3zyLEG74nhEGKzBYJfK7gNeB/J2UFYOxepnS
	 fmHvIemd9eGHtdeJGYWUbGZLHKGBZFotpq60LIOrzkZqouriaimvUXo5OV397hWsz3eix
	 KzNv6jDI5gwvtpYDZIPq9bB+lg7zShfIQv+HakBZv3KO9EZ61ZzQeDo7CBRaMQ2/sfp9v
	 YU5Y06fDACGaxHmMH46hug//OuTi0KHG3nBDQ4JFlzPWpSoKoCJ0GZfrcuWwWJrYg1BfN
	 B0VrZQ3PoXqUTGNtWvd+lPXsn1jQ+LbcylrFu6ZLhsV/vSP+pbSwMpOA8GBjXkN6cnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
	b=Df3vRItPtKsN7btR0uCEGY0OJhoyoAqAJeNcNUXgoT86wyE4OOJ1paNjexBO0ZYRSXWS
	 KVu4fGYIE+IY0m9ms6GN1/2h2lXoSZn145GfgRQNZc6dVJRFrtlfKdEqhmL/pdY11Cy09
	 CIIXqm7bqcWGQoMnpXW7dWkwv/suBEU1eAH2ZGD2ZjW+YN8pWpg/fvqbpfLTqQZoqxs1q
	 LUz3cs7KAIWwbiksFbDn9HNWSx/xgt7Wy3i+qx3m2lc246G1MK1LkZLghKHbcWbXgonaX
	 aquTLUU0pUeoP9Fayz40dYgh3oia2MTtL0NKaOBZkDgN3YCuuM0G0XLPCNvbeh4JZGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ivhIqUXC;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F380F606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F380F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ivhIqUXC
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86649c36fa0so3560161a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256582; x=1798861382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=ivhIqUXCjWZAB4JDa2uEGRkxTPnmB1cD+m0O+zD9yoWWC3PwHmf1oGkuIMwNy7n8rQ
         T8SXcFoUEQgtj36DQ48IAUnGaplQTbXxCFVZziumbk817XcQl2vvXlJEiQIIxaDoQZP8
         BksvxOx7Yp4CnMaRQ+isK7tiQrSbK3VJ6RKQ6RDwOU82rQsf9/yy+M7pTZnpsMJyOFIr
         DbhUt6FuHs8Z3a6+arPnPd4TgdsdBD3+hpwS40b8Jeqf58gqzfUTpJBDik1p0EYvrM0q
         3Y1+OescgxNIUEX5/UP7eDKwsv3nDngZzrsD7WRp3YvHS5QpG9zOdYD+d0TOrPtoEBZM
         Z+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256582; x=1798861382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=Hh7XW9n2J+j0+bYjTPobveHKtCwdx1CYRJRpkW+Pt9tGOmc9NNDUsDUu7VnUKufkG6
         0zdjOdV6OxSznc3A84Q7rBveclZX7UMrsHAK+/J5Sijy5r7/R5YDFiCHn+yvkD20c2Rw
         akbK5tEMEYquJQN0yTnUdKku+/mCm7v7NQEKVNUIaJp6rBO4xiEhUHCx7TzCRZRCLOow
         Pr+qDpCEcgD3g2CNNpVuYROcFIg+o4MgEuWjCXdNVYpPI16g9n4YcTR1vKR3E4cCeFl3
         vlYhTIOGi1+pxvf6W/y5ZUVD3DyCyCYpNwJF2x7LNYjW4UAkj2i7Xbv1hGtgldn3UK7I
         BIYg==
X-Gm-Message-State: AB4q+uHr+wofJC1FNiXWgac5Eh0qBlQa1ojDQBIn1d7T4mhP+MawQ8ql
	BkzcobS4wijbl6XNf5qAnzc4WTYrM8U29tfRwrH8k89CKVBJU8ShmfgC5xa/YfMjsJx08sGkQmM
	j5p81DGc=
X-Gm-Gg: AZFdTZcFhQEoCo1teacXhqIMUCiwNfpEuyBvEWIKcjLl6eazGy/4PFq+h9eaW83vUy+
	lkXINhbqygCdBEBvdr44qbvk+C3V2dWZ9NiIXLpVrsUdJMaMD56YDIDo1FZuj/yN62a0h7T1wFh
	sVxVetTCMjUbc9Kr9Niy2oBVTvxMPmD3lQraYQCtJu0ai1wyG0GzHPhHzrr2QOu8jZLC3PM3hrR
	31wu6RAciuCLrH3aMbD75xfGfc1CSiPJVQZ330UgsOAw2SGcfZkv6touVFLGS07AvBBpH8Xmi97
	BMq8W2FdJHgVq0rxKFzRFtcepjsLLdRNVCvG91uzPxCxYW/mWhmt0sllwPz5hGLKzDEBMuZQ/Nj
	TjNlP8ON5EWwmg5Q6F2XWagc+oCsToL9V+SCiTt5XM+Z5Nva7O9a2DCJBw7kwmJTgtraoAxtfEE
	nCl6+P+4aVQlqnZj73UefRJPQ8qdvwpBFQe2f1erX3nlYx0LgawFZpjJ3knzUYXmUIFr8NQceFH
	O+bQ9qcE7aygXw+DD951A7/ynkK2bmG0mFhHSyhrsaX4+7X36/8SaXSJ5X8k6mDFXSGfUWTT/dH
	iNOhgGGq6j9suAZcAbclyW3Stjo8Xivl68bIXUKrh30ut43RqvaRx2ZTrXhNICFU+bKOYzy55BD
	FDJIB3B15/iPfZNKnh0YYP/I3lQwE7bcDD6uQ2O8lqUaKAnpnutEa4x5KLd0eMLiRuPWZZw9APv
	dwIuY=
X-Received: by 2002:a05:6830:90f:b0:864:4f3c:dbdc with SMTP id 46e09a7af769-8667b508f09mr9986905a34.23.1798256582098;
        Fri, 25 Dec 2026 19:43:02 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 14/24] io_uring: restore fixed files when pipe setup fails
Date: Sat, 26 Dec 2026 03:42:21 +0000
Message-ID: <20261226034232.3326424-15-axboe@kernel.dk>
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

From: Shawn Shao <shawnq1@163.com>

Commit de2d3e9987c79e8ba896ad99e94784a6a197165c upstream.

When IORING_OP_PIPE replaces fixed-file slots and the caller supplies an
invalid output pointer, the request returns -EFAULT after installing the
pipe endpoints. The rollback removes those endpoints but does not restore
the previous resource nodes, so subsequent operations on the old slots
fail with -EBADF. Failure to install the second endpoint has the same
partial-replacement problem.

Keep references to the old nodes until the operation commits. On failure,
remove installed endpoints and restore replaced nodes and the allocation
hint; on success, release the saved references.

Fixes: 53db8a71ecb4 ("io_uring: add support for IORING_OP_PIPE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
Link: https://patch.msgid.link/20261214055756.835175-1-shawnq1@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 29fe31f16a2b..6f8a14f5ce59 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -348,8 +348,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 {
 	struct io_pipe *p = io_kiocb_to_cmd(req, struct io_pipe);
 	struct io_ring_ctx *ctx = req->ctx;
+	struct io_rsrc_data *data = &ctx->file_table.data;
+	struct io_rsrc_node *old_nodes[2] = {};
+	unsigned int old_slots[2] = {};
+	unsigned long alloc_hint;
 	bool alloc_slot;
 	int ret, fds[2] = { -1, -1 };
+	unsigned int i;
 	int slot = p->file_slot;
 
 	if (p->flags & O_CLOEXEC)
@@ -358,6 +363,17 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	alloc_slot = slot == IORING_FILE_INDEX_ALLOC;
 
 	io_ring_submit_lock(ctx, issue_flags);
+	alloc_hint = ctx->file_table.alloc_hint;
+
+	if (!alloc_slot && slot > 0) {
+		old_slots[0] = slot - 1;
+		old_slots[1] = slot;
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			old_nodes[i] = io_rsrc_node_lookup(data, old_slots[i]);
+			if (old_nodes[i])
+				old_nodes[i]->refs++;
+		}
+	}
 
 	ret = __io_fixed_fd_install(ctx, files[0], slot);
 	if (ret < 0)
@@ -383,16 +399,29 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	 * they must still hold what was put there.
 	 */
 	if (!copy_to_user(p->fds, fds, sizeof(fds))) {
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			if (old_nodes[i])
+				io_put_rsrc_node(ctx, old_nodes[i]);
+		}
 		io_ring_submit_unlock(ctx, issue_flags);
 		return 0;
 	}
 
 	ret = -EFAULT;
 err:
-	if (fds[0] != -1)
-		io_fixed_fd_remove(ctx, fds[0]);
-	if (fds[1] != -1)
-		io_fixed_fd_remove(ctx, fds[1]);
+	for (i = 0; i < ARRAY_SIZE(fds); i++) {
+		if (fds[i] != -1) {
+			io_fixed_fd_remove(ctx, fds[i]);
+			if (old_nodes[i]) {
+				data->nodes[old_slots[i]] = old_nodes[i];
+				io_file_bitmap_set(&ctx->file_table, old_slots[i]);
+				old_nodes[i] = NULL;
+			}
+		}
+		if (old_nodes[i])
+			io_put_rsrc_node(ctx, old_nodes[i]);
+	}
+	ctx->file_table.alloc_hint = alloc_hint;
 	io_ring_submit_unlock(ctx, issue_flags);
 	return ret;
 }
-- 
2.55.0

