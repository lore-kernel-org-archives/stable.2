Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326015;
	b=iKqMhRpZ+cTtfj//HSGCgWw8S5DIv1PWQzCRonQCDjp3p2dF0DrzVy7YXJSJDSSiQBdd
	 zD56au6FdXKzOMzg5A+lLAO+nsSQ5KPA+Sel9yPTaxcFGCzSjzPN3EAskzasghUHoVqZ5
	 RmY1XWWwU06snUqkn5ZIOaVKbPzuhl+0snRg/cdpwiSuy7jLygCNcxj68jjHnb2c9J8/r
	 vgpB48LIH2/O+auwkrbqZ7dDIrPMa9QD0Z+zICvC15xOAnZvR4zaHYM8ko77zBNgc3HlL
	 phXuqFiWfhOqo5Tu6qlFHcghv/DDlut+0ucceJr7MUNv8DVqfCy6M5EE5GM6u5FuVJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326015;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jZyaaAXV3ZKZ3+cLUzenWUCukjJC9ZnM2UQOdc20mHs=;
	b=EtW76ZW4h5/8Wa94AaC6+SjA1iEYz4x8I2tB1P9+GeP/y6nRe1FikKBNt9BB+8Hdyhg5
	 0TsoBJyZXc+a9FqoCOlVU98fgUb7LzrwfDHhWAr7zgVbJa3s9V43oRR7sKydUQPDTKp9Y
	 XdHjgy7EHiSGhxxgEezALFY/O0MIc71xF4ZBg9E1SMrroLHBnYMd1nQ524vJthfKxueNl
	 v2tXI5BzbpfkYk402KLCkDpqsakQZs+liIZQrq9xnRj4Z9hWjEc23oDL4boeLkrrFwr7r
	 xgcZL/9OEonHeHzay+CwKWwM0u7kNXwFvB7GFfFxJEP9pDHfO4axKfkQCzqY7nbraJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=umb5Gt5P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=26PKvMYW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5886606A69A;
	Tue, 15 Dec 2026 09:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5886606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=umb5Gt5P;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=26PKvMYW
Date: Tue, 15 Dec 2026 09:13:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jZyaaAXV3ZKZ3+cLUzenWUCukjJC9ZnM2UQOdc20mHs=;
	b=umb5Gt5PIEVSdCXhrsaU/ApQSLt8v0MwS10hhuFm+UHsoIylIfODx0kWikhUuKQFpjCSwa
	TrvHlOPhy8G8Hhf4igGRRrygJ5Rj/LQDYItQLieFDoEh6l9nlrD0Twfuhao3O5lEZHH1Nz
	KHMaUH0zaPrFQif7ApWzDKYY5Azhsjis68JMQFQiKYPZN+bBBUOkSo079uPBhKmgmFqVuu
	7guNRHKT714yAgz0ifFJZOelelWnqVIaeE5TflxllSIWNDmNEivdvJEjRiWZMCIr7CZFyJ
	wH6hpyDNGO8geAAUK3DLmQ1U4yc19mJEla2sSJezIp2dORLTZZSyORGqth6FWg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797326008;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jZyaaAXV3ZKZ3+cLUzenWUCukjJC9ZnM2UQOdc20mHs=;
	b=26PKvMYWo89GM3GHBpC8AZXzQmsm69KZWNboAhZzWlznWhD/tHWT3T0WkwIJCWY4vSsfd9
	83Zl0J7sNCl2N8DA==
From: "tip-bot2 for Ian Rogers" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Fix stuck rotate_disable on fork()
 inheritance error
Cc: Ian Rogers <irogers@google.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214143451.3517877-1-irogers@google.com>
References: <20261214143451.3517877-1-irogers@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179732600815.3375513.6174495137724048324.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     89c272030b677ec2ce0c61030f825ef92312ab4a
Gitweb:        https://git.kernel.org/tip/89c272030b677ec2ce0c61030f825ef9231=
2ab4a
Author:        Ian Rogers <irogers@google.com>
AuthorDate:    Mon, 14 Dec 2026 06:34:51 -08:00
Committer:     Peter Zijlstra <peterz@infradead.org>
CommitterDate: Tue, 15 Dec 2026 09:09:02 +01:00

perf/core: Fix stuck rotate_disable on fork() inheritance error

Before iterating parent_ctx->flexible_groups in
perf_event_init_context(), parent_ctx->rotate_disable is set to 1 so
rotate_ctx() will not modify the flexible_groups tree from interrupt
context while sleeping allocations run in inherit_task_group().

If inherit_task_group() returns an error while iterating
flexible_groups, jumping directly to out_unlock skips resetting
parent_ctx->rotate_disable to 0. Because the parent task survives the
failed fork(), rotate_ctx() permanently returns early for parent_ctx
until a subsequent fork() succeeds, starving overcommitted flexible
events on the parent while perf_rotate_context() continues to trigger
on every multiplexing tick.

Break out of the flexible_groups loop on error instead of jumping to
out_unlock so parent_ctx->rotate_disable is always cleared under
parent_ctx->lock. On error, inherit_task_group() either leaves
child->perf_event_ctxp NULL or clears inherited_all, so the child_ctx
cloning block is still skipped.

Fixes: e7cc4865f0f3 ("perf/core: Fix event inheritance on fork()")
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261214143451.3517877-1-irogers@google.com
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 14ac87e..d603784 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -15318,7 +15318,7 @@ static int perf_event_init_context(struct task_struct=
 *child, u64 clone_flags)
 		ret =3D inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
=20
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
