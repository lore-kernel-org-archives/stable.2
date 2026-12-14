Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272017;
	b=oOdkBwXfQaMrrx3lOc4GvwQc/9p2tJJ0hG0rh+4V4M46f1bKqIg/2rIxT1T7LOyWtM2e
	 x23rdMD/Gh9EK+ITEIGHxrC/btygiVYxg0n+S+vGmZen+LWSKULqgNb/9JtJi4/BzVZCS
	 45M2++O2i5YKesGgq5CJJvSSOg7eb3mfJfUaLtB+XTHP0UCEDOqNUGvDowo4ANcEGlXv6
	 4TdvfVVKrphS3bQD6DRb6DqhtOOW0vX0mkU/UCjYvJxv94iF8zgxoSWZNUM1+yhE0OPTb
	 E9s2udIp8dttD2B6GUmUIjlKPY1jclUpX5pQ1HmNUzCjOVHdL4X2h64+l2tfWIu2Qgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
	b=h7XMBTwjuvKSYS+gfQEFVIcGn7S7ZarTcEHzJuGatrYx8nPfeDQM9q6ZymglSrrbHlUi
	 JF+8i9Njf9WPaOUV6Mv7jG0jQJ8cWNk+w2L0V+oTs1S7iPZarUjDzLZO/0oppPIH+kCI8
	 AQXqxBb/kJhHNE3I9BMUEh40fyRYhLaXzb/Np3w3bYIhuq740OZxlgtUrhbnUk875y3Hh
	 Bq4k+ZIRl8VzJHn3qr9pHRunuRE2Xj/2YRMdB8Dk7N2Yjct2N1EYM6nwXjj7e0hKW1sAe
	 1LgZ/XwCNDVqX1JHv50ppkNUJHyOrceEZFxwUIUo7tKbLTSRYpC6CI6BJpRhQj9PjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmT3DyKS;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B064A606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B064A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MmT3DyKS
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8628955a085so4655969a34.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272016; x=1797876816; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
        b=MmT3DyKSv+RRWEUf/BfBon7IoD5U5X6NmRAsT/lEXPm47t0Fcwerw1AgheaxO+UDQt
         ek21l1AN9+K7KLZKOtKqpcmx1O3+pM2oDy1+rGXXo8wn6jp4NLXzotlnkMow1USP6VO+
         l7WSaEPwXVBb4qh9J2/s5bNCTXLD/IgNiaHOVF7q7KGzvu3+QOBQojUdsoauz/pEs4YO
         vflkbxzC2D4DjpZVl6edZa7EPiPpkO/O9UNyAj+7n6cRLmjtVRcrWELe6942hxJJg9DT
         Zv7ZzqoDFyXj7tPdFT+Zvil/6wx4NeTrSbw1EJihIWRXwu4K7OXZZHWBg8Ziq5e39qIr
         slFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272016; x=1797876816;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EO0Bd8E8j0+97jvzbo70quhrADsBJ7PCT8WqR0wA7uI=;
        b=RhDV0sSiq5SpJFo/+WqhkOa3xme1/whQUs7cxsMeijCvSSF6hogAKviKG2In4XIJU7
         75ymhLiriRrCko3jaJLYwJSZhbGT97TCmCBADhofZtyS1Bt9hDpoEwc3DqsX6hUXVAdr
         Y6abS0JpxN0FQy8UeY1Mt63/xrZ3jWXqBpQOQc+kXun3Zd7pHoVwqTIHRpB1ZJzsACTq
         zmIZzCVEcCCy9Gp5nZkFsFXWxgdoKbMHYyLcjtPJF6BKyGxSK+1dOr9T1l8yVJ/JKN+9
         6uiz16eLHbXQDqC76sg4+PWrMmNWkMJ/r5YVQp1p6OEwXKGJagwB8hbyLgEja6Lo1a4G
         cOoQ==
X-Forwarded-Encrypted: i=1; AL+hErGXzImXAD/rCBL2VPOtrSr2ATHDWLCu9PtDo42CM153ffeqipKLc+L/Dl119zxjQQJtrlhhxJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FzrE9mITziSRSECQNZAwG8BZ9HuIg0gjCiDR+f1TnSu/jrAQX
	7HTxbSDkfdpjbFydeDaBvHu8JBExmoEJ1vGN8HIMvWUniL2opxCop5egaPQsrUrpSVI7s4eDBqE
	8/A81CftZ+w==
X-Received: from oaciv30.prod.google.com ([2002:a05:6871:cd1e:b0:4dc:6ca2:5869])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1787:b0:71b:b200:2532
 with SMTP id 006d021491bc7-71c5fc1644dmr6845289eaf.81.1797272015483; Mon, 14
 Dec 2026 10:13:35 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:32 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181332.532193-1-irogers@google.com>
Subject: [PATCH net] mptcp: fix 32-bit jiffies wraparound in mptcp_reset_tout_timer()
From: Ian Rogers <irogers@google.com>
To: Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Geliang Tang <geliang@kernel.org>, Simon Horman <horms@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, llvm@lists.linux.dev, netdev@vger.kernel.org, 
	mptcp@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In mptcp_reset_tout_timer(), `icsk_mtup.probe_timestamp` stores a 32-bit
`tcp_jiffies32` timestamp (often in the past, e.g. set via
`tcp_jiffies32 - (mptcp_close_timeout(sk) + 1)`). Commit b169e76ebad2
("mptcp: fix possible integer overflow in mptcp_reset_tout_timer") added
an `(unsigned long)` cast to fix the non-wrapping case on 64-bit kernels:

  close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
                  tcp_jiffies32;
  close_timeout += jiffies + mptcp_close_timeout(sk);

However, promoting `probe_timestamp` to `unsigned long` before
subtracting `tcp_jiffies32` still breaks whenever `probe_timestamp` and
`tcp_jiffies32` straddle a 32-bit jiffies wraparound (which first
happens 5 minutes after boot due to `INITIAL_JIFFIES`, and every ~49.7
days thereafter at HZ=1000). When `probe_timestamp` is just below 2^32
and `tcp_jiffies32` has wrapped past 0,
`(unsigned long)probe_timestamp - tcp_jiffies32` evaluates to a positive
value near 2^32 instead of a small negative delta, arming
`mptcp_tout_timer` ~49.7 days in the future.

Read `jiffies` once into `now` inside the `probe_ts` branch, compute the
signed 32-bit difference `(s32)(probe_ts - (u32)now)`, and sign-extend
it to `long` before adding to `now + mptcp_close_timeout(sk)`. This also
avoids two separate volatile reads of `jiffies` and skips reading
`jiffies` and calling mptcp_close_timeout() when `probe_timestamp` is 0.

This issue was discovered by manual code inspection while auditing
Clang's -Wunsequenced diagnostic on `jiffies` in
mptcp_reset_tout_timer() (with AI assistance). It was reproduced and
tested in QEMU (x86_64 + KASAN/UBSAN) via a temporary debugfs harness
calling mptcp_reset_tout_timer() before and after the natural 300s
INITIAL_JIFFIES 32-bit wraparound (at uptime 361s, jiffies=0x10000e4e0,
probe_ts=0xfffffa7f): before the patch, mptcp_tout_timer was armed
4,294,967,295 jiffies (~49.7 days) in the future; after the patch, it
expires immediately (delta=-1 jiffies), matching pre-wrap behavior.
MPTCP kernel selftests were not run against this change.

Fixes: 76a13b315709 ("mptcp: invoke MP_FAIL response when needed")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the arithmetic and draft the patch.

 net/mptcp/protocol.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index cef861ea026e..12ef18ac4734 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -3123,19 +3123,23 @@ clear_scheduled:
 void mptcp_reset_tout_timer(struct mptcp_sock *msk, unsigned long fail_tout)
 {
 	struct sock *sk = (struct sock *)msk;
-	unsigned long timeout, close_timeout;
+	u32 probe_ts = READ_ONCE(inet_csk(sk)->icsk_mtup.probe_timestamp);
+	unsigned long timeout;
 
-	if (!fail_tout && !inet_csk(sk)->icsk_mtup.probe_timestamp)
+	if (!fail_tout && !probe_ts)
 		return;
 
-	close_timeout = (unsigned long)inet_csk(sk)->icsk_mtup.probe_timestamp -
-			tcp_jiffies32;
-	close_timeout += jiffies + mptcp_close_timeout(sk);
-
 	/* the close timeout takes precedence on the fail one, and here at least one of
 	 * them is active
 	 */
-	timeout = inet_csk(sk)->icsk_mtup.probe_timestamp ? close_timeout : fail_tout;
+	if (probe_ts) {
+		unsigned long now = jiffies;
+
+		timeout = now + (long)(s32)(probe_ts - (u32)now) +
+			  mptcp_close_timeout(sk);
+	} else {
+		timeout = fail_tout;
+	}
 
 	sk_reset_timer(sk, &inet_csk(sk)->mptcp_tout_timer, timeout);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

