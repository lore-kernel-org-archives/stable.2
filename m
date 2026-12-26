Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254902;
	b=Fl6Zx+d7NV7968ZWsOms+16SjBH+j2u/NKKkKXxY5zKEZQifJFsvHIUv3B0Wi/NFFvD8
	 uEhHJ44efEzfJkmtSsT6PZB5MSm1ruoWFIkE7C3yq4trvSUJhDJji4mx2VkZelm46gelH
	 GuynB7K9j7gqOkpcxBK8uvHRBfeaMfZ2kIcQAZbGP9ijzApnfNIJTryVSUBxWMn27ehfD
	 OawkB+87SqvMnqjTtfDNvZzhPFuKi7TK3iorusc1spDb5wALvpg1zPUUoARNpGfmLh6I0
	 ppV7efuAKAQ1SKVLbWNSkzwQQmYQJkwskHFq1raJZUdwcCIg3AJnNcrIwELikhsJQ/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
	b=aDnjFyT+dp5wCb1c7ziA7oA4r0n10tTBz9zuvmvdAFXjVZ7A0+k4l90Xet7Np0d8UD6/
	 0VQ/KhYF91E97sCMaTVLQEt1/DpZEeo7u6XW2AIJDCG1nmZALMvymwYMPQ2jINP6P65dM
	 NqUXk6y2HkGZj0yO71iCumtWz0uhYAbFHOUXpd2WWUSoh92IoQXJWr8QbznklFHwKoL39
	 m5wBePjkaeh+Y/SIiGFxrqdxPlJzLfaD2lHfYBBcGXuA8RHlosvJCXdu9huEYemHopaWl
	 6zGCl/HMvGqhZ3zbRUirE1VtqGt5XiOHwB5fAdhhIxN3VVwbUPskKlH1c0y2UUjxZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ShijuKt8;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F661606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F661606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ShijuKt8
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86611ce2fabso2417527a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254901; x=1798859701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=ShijuKt8V0RXq0+tEvPqg/2v0nvVAWwMbOiHgcfTf13V4lBfwoT/FnIhoOxRlMhkPC
         aKJrk9pqgS+54B1s0XqtOEbv2MIK4+z7NWdbW5MSvmr9UGdRubeHULysty9RUHVWWOzB
         2VZWPm98IurWyJ2LcJRbERMctVGl/u/55kLfOn9pyiWuiCJlvBVr+qIAzEm5Q8Dke+gJ
         BV2UXAXwQy7MvdTmgJul1KNPmViUbjQIZWMEt8twe5IiCSUzuEdu89QqhSCjYezFh12f
         jglSxdW+/r8W0u3t3R7AsLsmJarVwS55Kll027Jau23C6fsJ8v/L2ORlFtNavbZseUwR
         9r+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254901; x=1798859701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=x2telEPmbaV/nqaBUA3MbMcNP/DnQQpkVnmc9uglWc+jShzpmj7HDRCq+Je4aj/npv
         oaAN6r0VoyJUTIl5jeNL8SRRgsG8//ic2hR7nqGWZfysSQuCGVSsgTV1/LiVBFNTPqnJ
         dlQeozY1dkjJgcqPnY/py75SoFfspei9dxkrBpSlnL1Vd+GdIzRONHEHNUpnYOqL1QaN
         PfXyryTtSBdodSfpC42D1GqgPsgXr9pckPUIHKsJNLkOR7KXFu/vtbCGDLLV2yEKzrFm
         /YZWAfOe90815AMLdxDDnvITZ2NJ0olMpy1WqCMWIjFO2tapctEwQK0sACHOfa7idsap
         O2Vw==
X-Gm-Message-State: AB4q+uEVAXXN0nAvJxZ56N5q42a3tgZWaIO9fbMEv6u9LEI5zMN714BY
	hzCmVpLX9bDMLgDy0nWB9Y4CKcZGcWeJaRQ47cfVMy2U0WLSfud3zdMd4UWv8KwuEypkkgucF8u
	LpG1BNfk=
X-Gm-Gg: AZFdTZfkLOWRoGp3n5NBsm5mwjJIdpO/jpQNN1B0pUUS62cXbsLMZQ5WNhTtmbwa9aQ
	gIAEWWykKwAPCLJ93VPH7KH7wxM9GBNdYda4xSHlfC7eUhF91vyI8lzzoJwuzcJyHKkjnTCgS8w
	jvePUcr5fpAsH+jGaFMXAGTSy//5YdpEshsOt8GqfofF+RI581JY/Y7AshOnxZqEpFT8TelqO5S
	Ku+yaVN8TDprgKskMPK5lN8C4whbQlHU4464U1UzyvIWSANRZ+q+r7F907ftcr/xBlW+zEg8+9R
	oIXbATHYyXMkLrOZHrYtKQ9LSKxW+el5T2up7gaVhyxpZonNcJE9aY9LUCOO2odJKE8YllCHQ1c
	8HaRWEhbexgb7uKUjhRkaWh12v7IRbjREjNtO1LdYDtIU5cqIxFK6e09+7Hlm/mexVpyXkYcqd5
	PAR3JeTuAwKb4SpEpF5aRg3zPtZhmRbnaZBdBpHmDWrwQ6uoihP/JcLpin+pOwlJWxHf23ff3CC
	orNwFH3A9L8zYmnVxAjcNYOE/uhhuPpbGCUryYCYNpLx+Q08y5TDgGeIMcLIIP4e1C25MK1Od+m
	MMYulVey6ZWHv1zAX+AoX+6FnD36nzRf30EkzfwckOk0m8rPKRe8D6lJ/E6kCEzWoEtZ8eG7yp+
	0alzGGmjdaE8eYKxIdIHlMOLEFMfXrGnXEq9nvv/uAgJHAtloXVMoD+S6nw==
X-Received: by 2002:a05:6830:6410:b0:866:c99a:e2c9 with SMTP id 46e09a7af769-866c99ae707mr3690262a34.23.1798254901177;
        Fri, 25 Dec 2026 19:15:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 13/21] io_uring: restore fixed files when pipe setup fails
Date: Sat, 26 Dec 2026 03:14:25 +0000
Message-ID: <20261226031434.3144574-14-axboe@kernel.dk>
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

