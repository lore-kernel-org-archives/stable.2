Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254948;
	b=loev5mt+xL5Bi8Mv1Oo4uTVbC1Kfef7+dj/C0kXTt9u0k9mZbGXo8UgNzHG/nNQkmF9Y
	 7+pxbrJLhyNSzN9mgmYfvwV10t+5xed5oMYkZ0REQU/NWsBNvGw1M7SzA4la83ZNQ2B+6
	 LR4QzxYytWblqdnlJr1jABJKgXvbLmI9TRJrsSO5Lra9H5MkYtyJX5Hav4DjQoyypUSdt
	 0HThy9Afie5mEIfsP8abdOFYlJvX7K6tbyhovpaaspFrBsZx/dq6elV3KoYqQORt6392C
	 eygNjVr1mF3pa/Gk2/O4/N5KgkuH9dhsYTcSoFAXWwkNbqtkSiKcCof8U30Ez3e+lIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
	b=Zb6P1aktP9XNWfl4PKdQU8uT5jxYRAkUQwRswAxOXD464oxXKZw31iry1dU41icgiGcF
	 wbnNGHe5taOx8BsJhLxgBpkjR8TPVv9+HGzU+GBJtTyzcPBgVEDmUHG1V0RwxNn0Gzoht
	 +FiQ/waTMb+xhKhRYNxAO1i83o2m22PPfRbs4uuQNknNtTkYoXWoyMfql8DQhyXW4ATgf
	 p5DZKHinor7PHr6KjRLvSHNHReK9JTmVgBo90uNoxpTVNbwO8pSziILq3OwFXxx/nQCS9
	 GpEMbDsQ2F3xymu95ZflIKUj32k2msEuhYFG2TIs7FS9B5keglc8t2OI14R70GjfgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=M88wMLZG;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71818606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71818606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=M88wMLZG
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-7324cbf4783so2435937eaf.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254947; x=1798859747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
        b=M88wMLZG2SRTbcr3zU+1y2txI07uAPzoPIbq81pVWCrOGDV4ewn6Dx1zGYRtBOpog9
         S6cz8Zv31MHg71P7IE/xh5K0kxqYaNexqmOqT17y+dnsw2YR8xjBFdVnWQMyyagv/S2Q
         6S8gnbRkY12KbdwyMokBV5czY5GAT+zm94X8iLkrYMJhccGrou83hvkdOlTSIEXjCBLB
         VXLNFI1W1Zlu8G6ZguD0ws/LL3ZyBjXuSrG3/NKHp/tnsSmlMiXi826HLwSafntCEGe6
         okHVbLwSwV6k6DRAWVeEimJtjVrxweMakDt6lQuZFJNoWAO16h9XFpRLxyi6sBAqaKJl
         SSXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254947; x=1798859747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ge4Njga+iymO5MXmKVKcbhoXEBxBSznuY0X1IL1GBtk=;
        b=VNx17d059yWwh0o7GWNq4tfo0yXFCxjQbwFh2gmUdlZofJUemqpYMWofcATAY+3rMN
         kl/HCFJHQIs7vYCwZQlGOXkp0Wflg5Z0+9DJbZcr+KC3iBOqQR4xeGQQe0QXeOw9c4bD
         FI4izBh8PsHUbeQAXsq8neZD3J9EAdAXCVBGdkmBeJE1tUnhElaVinFH0/6Ae5yHVnY6
         oJa9gO2XWGC/q8AxhEPYBYv3NIKehcxArPt36Q7PGzStIgXbhAkfI2wB5Q84X7Twwa2x
         mOihKk9mVtTKme3h5N0GS11HHHggc05U1phpexyHtthxl9DE0jhCID6fTlYnKrRGuxLE
         DFYw==
X-Gm-Message-State: AB4q+uHHfmL1RVW276bbHelXGZX3wSxJRurIudDkT/V1856QXVhiVEnH
	Qymre+4BfXADWcEx9bphkhzDg4/zMPKqDFaaEjl8PfUMiDCHe8rHOwKjG12implGwC5kIqpd6pl
	b9AFbP7Q=
X-Gm-Gg: AZFdTZfQX1clDDmv8BJc6ohOkPetMmt3ndmp9luFcpDHm55BIUYBjvQsQliad41DtIG
	bec0E4qhbdpxSDT3cq+M048sHIiSHuDyNkRV+GPXDHj6dmOmnzsmr6CMpUqWjW+MFQ4xOFGY8ZZ
	wOE+ulL+fAWQoWoW4l2IDknEvlSGfpkPGMv57/2goY/QxY/I4mX0W6JxO6X73k2OnReh6KL7Bsp
	T2oroJ4eYRysM9KvKnMr7UsuUj1BqNJyhzn/UvcySzswoolv1Nf9MCiLgP6x1ghwAfcTOjzoAmG
	v+fMK84Udn/G/Slvy8rilqv0HQ+B8umpaVnuPVYLugXoQYM7HttH+CMD+YjwgWWvVBJkIktRtiU
	1ScgMzaPb+S9bweMsWSE4aGTG+y1WsIH80PNg56JtvpsXx4IS7gKaj15dIGD9X7gevvzovxpwN1
	F9aV14f94yEItALb+XOJynqtjYXD9wcP8Ld8C7p88fi/glsSq696iJQUs/j8gZSYKjfNjeoLGC7
	EygI8FGakFuToRugOxfCp0v+IoR3wDFGkByPEm98FHZN7Zxhs9h09uUjaTNIMlVWwzXk9pNeQhX
	f39le/5IzfuelFLVFxQWCS8bpqBOEsD/VuM64iWhMN1S0VNVa8/cMXu1HzF7RXMOWLVm56SIDmr
	Tjd/6GxOSMiptQET/l9NNKOs5FagAxJ4BqVxx4JHgNgRwbkV01A9SvJqNGA==
X-Received: by 2002:a05:6820:60c:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-73abcd62b47mr11148021eaf.10.1798254947341;
        Fri, 25 Dec 2026 19:15:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 10/17] io_uring: restore fixed files when pipe setup fails
Date: Sat, 26 Dec 2026 03:15:12 +0000
Message-ID: <20261226031519.3145372-11-axboe@kernel.dk>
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
index a7ad98952d0a..a5d77870fad8 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -336,8 +336,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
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
@@ -346,6 +351,17 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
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
@@ -371,16 +387,29 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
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

