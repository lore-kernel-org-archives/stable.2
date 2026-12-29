Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548433;
	b=b0KXFhd/nKiWtVjzQNU5xCaWD86YAGpULsECGOB4DAVVAWZTAcbU4+0bO+SSCvjff2wn
	 oVLA5gZ5zdHc9SrGyr0NvJsG+5B5E6NyWDGduzYkdKqY8/bjjwVFGH43Na93XyR/gmBUx
	 c+MS/1WW61GuCNJNaKPGtVsfHuhOneNPzBA9RfHpUSI4bjsURCliXWGXVbKTRXjnBB7fP
	 AdmcQppQb07vQLbE3iw41JIOeQHSITWzVVe43ADZ6hYQZjbvbao/aA3+/BLYhxKQ7t4tn
	 XtMZHw83o4/gtUQEpI+rkpq0qy9+nrVgZ/U+SgbW0cIZENQGhuITJUziElG0zY+qsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RixpE+Wlo37wsnMqGsXr304lQs9YSt0Lcv2NfYkFtvI=;
	b=y8unz0IvBKXnAuJ7OR99rKzndcMrEy2pEMSEctPiRJ+hkwUC4WLsAE9JBWgt32HhmCNw
	 bjbh8EbY85RJfaNkwPzVrN5Sb1eyFTZ8eSaGjH1YUuoE5Aq5EeG3GMlveYz4k9Ee42pmI
	 hyzr6Cejd88b/6kaon+lMn5aYtPJzMj/WU2WSMAjAwXHUEAaE2Gb+owm4mFN1efgJK7Hr
	 TV5Cz8ghTl1gIrknTdclsKkX9X+x1a29LcbiuV2J99bOBF2gum6bywma2VXwrZ/g2Y1PD
	 0rmJPIofdTEAj6HE3haDS278KyoHkKMSS2s/JWnVd6gkaTtSyd5FB6Yc/PbyLLZDg5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6a8BXHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB34606A31F;
	Tue, 29 Dec 2026 12:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d6a8BXHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC191F000D9;
	Tue, 29 Dec 2026 12:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548433;
	bh=RixpE+Wlo37wsnMqGsXr304lQs9YSt0Lcv2NfYkFtvI=;
	h=From:To:Cc:Subject:Date;
	b=d6a8BXHnpyLmBnU56JssYvtAIesaGxcrsCJraSY1jsXr8AO1/EV5jZuRJG8D3RgOC
	 zHKY4FMhD9hEw54e1dBm1tQVMYkYRXRuGovVoFfjuJaCHvR6Ms8iICeAxPDBwNjlE7
	 dmJAq2+zWDfz7teUOgg4enHyhIfrQScaEpDJmyyq6GjWWDdQgUOamqNoBAe53buJyt
	 JCnrqGc1MFCXMkp6r3p4PD1yTL2dRZIkwyOOHY75/zoAgjdQxO7x77h4S3+gt6gqVo
	 qRASLOaTZZCJYI+t3o+AZ/LpsW+C2uMzBnhpkn2WSP1q/r4FQvUBvhBEggJkwqobif
	 ooyTpFcMMu+qw==
From: Imre Kaloz <kaloz@kernel.org>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	printk@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] printk: Don't warn about the flush type on !PRINTK
Date: Tue, 29 Dec 2026 13:47:09 +0100
Message-ID: <20261229124709.22503-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

With CONFIG_PRINTK=n, nbcon_get_default_prio() always returns
NBCON_PRIO_NONE, so every console_unlock() ends up in the WARN_ON_ONCE()
of the default case in printk_get_console_flush_type(). With CONFIG_BUG=y
the kernel is then tainted after boot, or panics with panic_on_warn=1,
without any text in either case.

Return early from the helper and leave all flush methods unset, as the
default case does. Returning NBCON_PRIO_NORMAL from the stub would
silence the warning too, but would send console_unlock() through a flush
loop which has nothing to print.

Fixes: 6690d6b52726 ("printk: Add helper for flush type logic")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 kernel/printk/internal.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 85fbf1801cbe..93790428e30c 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -195,6 +195,10 @@ static inline void printk_get_console_flush_type(struct console_flush_type *ft)
 {
 	memset(ft, 0, sizeof(*ft));
 
+	/* Nothing to flush without printk. */
+	if (!IS_ENABLED(CONFIG_PRINTK))
+		return;
+
 	switch (nbcon_get_default_prio()) {
 	case NBCON_PRIO_NORMAL:
 		if (have_nbcon_console && !have_boot_console) {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

