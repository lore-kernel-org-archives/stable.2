Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968339;
	b=ZQW2NltiqycLOEH7SRWYSqgXv39E5KUZc7JOZAnWBaIcg/23IA1gQT/Iwri37GVw7UG+
	 EmuU7oq8g0Y4+/BEKfNk8osLAmsgSQQdXVj7D701rXLuTslFsh8Z1VrIM7minC4pqEx3e
	 QLtB5WD/thnmm2EI0dpgb3m7nGnPxZSS+XJU4DC3VUKNwM82eJ1yfI8xCtH5gw5i8LkYX
	 s+fgIZ4tk/gSfGaSZlxhTnOpuJDSDcYHS5KP8RYe1tP98Do1/5clzDomENvbBajda9q6x
	 ukZS3UdVcKVysMr++5uGSAmapsB/L8GdfpgskipMPBaK6HJQbz23LWzXPRagm+lfiHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968339;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bDeG/pRTSveGDAAwnhkPoLHpZcNECnYoYH/SRn+xzts=;
	b=IPSwXoJEedpQhpGtPQeICVieaJTF6bNPHEuBn/UWaTSOd8lxzljzTKGFiFyT9pSxVZtB
	 9hJbIel3Z3UuQ2ECqSwQ4PBFSKHYGEXH7UYFRuuMHYuL9AdfSC4NLXI/0CAd91U0lDUBn
	 i8p/m5jU+nKDV/YQmuPqb7VU0q5aTqEDuEAkVOWDn2z9BNvbPWLwyRiT3wZiW/iFU90zR
	 jQPp4qXh5GKulpaneVFpa9HJsVaL+fm5v+tNkEVN5zAg5UoufDVMjfEJX+jvU3E/htV4C
	 j43m5QYzJ8x0sKVE/QbVgdWL6ApSpXWYZCyw/s/H9RAOfNfSSMbUiQsEG2SBxB0PFhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PLe/su91";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66800606A325;
	Fri, 11 Dec 2026 05:52:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLe/su91
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796968339;
	b=mXezhSTjDvBuQkWChA1PZZOsYpxQTydKQ61hE1yTPk+j20cIN5MMAPEod75YJyCXI6Zi
	 zgtwLaWUqnX50nIm2gfTGjLrGlqdCBCfqCi/wb7aVJPUUXlj9ZyzIRT14CAjBbEUd9ClQ
	 5ldp3FWpJerWRV9C7JLN2fg1w0TysNSoZj3yK4/O4v2OYB6BfGt3Ho03hs9frOFG/o+Ns
	 7rbO8PewTxPF5Z/N12eRFkD06TWt/RJCtel52ogdWZ7w0KXaxf46Z8goyO5GCDlX9AH6i
	 6cTB+WH3zA9UXsHDDxPDuc62WQH99EOIo29wbnggBnsZ9hKwCSl3SLta1Z6Cf+ZvYVw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796968339;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bDeG/pRTSveGDAAwnhkPoLHpZcNECnYoYH/SRn+xzts=;
	b=OCEKr6CH9qQe0OX+QN0SGdiQQ8yraRN4hvRk8XxdH6deGmCvrQP8W3UX2MqcSihxC3Be
	 AeTd21X+B/yLDCblx9R2EnqJpkBNCjf+8kTboxjTWbTQKsDFI89HML0b/8gvXccn3KTwg
	 WQUt4S4ATaD/aK5LlRK36h+HEKTV0n+MF60ZqhX43tFPH7K6x4vxkeuYbu8And64N6WGi
	 j3xfqBdVXrqDs4kPes+VnDyNclHbsTGkSD9Vs2p4WsXBrjRPN1IzqgfDkmSLGXG3A/xv+
	 C1FsdwOrQ3XDoWKS8uk0ZYxQs0Em5Mb8NQxwgAACnw57qTk5Fy2y3YiBeiZMZGAAanQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EBF91F0092B;
	Fri, 11 Dec 2026 05:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796968338;
	bh=bDeG/pRTSveGDAAwnhkPoLHpZcNECnYoYH/SRn+xzts=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PLe/su91HNki/iZja94ZzUXIrrjUg2JJGem9Yuk4ZQSV1s3rLRaG2VyWw27YyHz7T
	 /0o8+ZOSAQHK02qvOWLeJMYuGLa+YHXVYY4wlMGjPE3cfXNLa3k74lhyuu+yXeXhfT
	 EVyc3b4cdwTbVuC9IVdAw5gEFUqDO9ym7lXx1LRX9Omudjds0s3uercL4xaNAjn5k8
	 TXzSLy5pIU1iaaKEyySRFb5hDgmAqx5mCzv2Zo5ktyqQTOqerslT0GZGDBJceg/rSA
	 peitUSQlBX3zghUnbvRwvFxXzHp1bZOwgpUHcQRpDnX0QnBKUN1F1jaEWtjFzyNOnd
	 DMdndJLvppQHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C63C5251B;
	Fri, 11 Dec 2026 05:52:18 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Fri, 11 Dec 2026 05:42:21 +0000
Subject: [PATCH 6.6.y] af_unix: Return immediately when manage_oob()
 returns NULL for 0-length buffer.
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-unix-oob-66-v1-1-3cb8db9ca030@certik.com>
X-B4-Tracking: v=1; b=H4sIADyNG2sC/02NwQ7CIBBEf6XZs1sLKlF/xXgAutg1Bgzbmpqm/
 y7oxeO8zLxZQCgzCZybBTK9WDjFEtSmAT/YeCPkvmTQnTZKK4VT5BlTcmgM7g+2cyHsTt3RQlk
 8MwWev7YLmNa0b7j+sEzuTn6splp0VghdttEPFQnFfkzpgZVv/x5gXT/jKgyEogAAAA==
X-Change-ID: 20261211-unix-oob-66-45a0bff3908a
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>, Jakub Kicinski <kuba@kernel.org>, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796967740; l=1963;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=dkiJ1tuDdRr3uBU4FciJnWEppw+KS3S4Np2sCQiA/3g=;
 b=XA/1Gjcw9IsUZIxQ2eoJfnHzcFltRawT1sdkqSPCCt/yAb5RX061muJcip3T8yOOikwo7lQWL
 JJ+sVYuQOIWCFuw2GzBDPjoD/yZ/doV9515SrxjhUAHQ+Gsk5QVlrTv
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Kuniyuki Iwashima <kuniyu@google.com>

commit 6e5ee08eb5858d175da6768d75d163817b6a9d4a upstream.

Fahad Alharbi reported that recv(0, MSG_PEEK) triggers busy-wait
in unix_stream_read_generic() if recv() is blocking and the last
skb in the queue is MSG_OOB skb.

In such a situation, TCP returns 0 immediately regardless of
blocking or non-blocking.

Let's follow the behaviour.

Fixes: 314001f0bf92 ("af_unix: Add OOB support")
Reported-by: Fahad Alharbi <fahad@codepure.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260902202202.892676-3-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
Clean cherry-pick. 6.12.y and 6.18.y already have this fix.

Tested on v6.6.164:
- x86_64 W=1 build of net/unix/af_unix.o, base vs patched, no new
  warnings
- base and patched kernels under QEMU/KVM: a zero-length MSG_OOB peek
  hangs on the base kernel and returns 0 on the patched one. The
  existing test_unix_oob selftest timed out on both kernels, so it
  gives no result either way.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/unix/af_unix.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index 8aa73ccdf67a..dad46d994bcf 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -2795,7 +2795,7 @@ static int unix_stream_read_generic(struct unix_stream_read_state *state,
 #if IS_ENABLED(CONFIG_AF_UNIX_OOB)
 		if (skb) {
 			skb = manage_oob(skb, &last, sk, flags, copied);
-			if (!skb && copied) {
+			if (!skb && (copied || !state->size)) {
 				unix_state_unlock(sk);
 				break;
 			}

---
base-commit: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
change-id: 20261211-unix-oob-66-45a0bff3908a

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


