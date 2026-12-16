Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797390644;
	b=iVABXxJsQGdlgmkP/0k/wPzmAr9ggwN++0+FMCnvSFcoeZee37/XGP1VM7lXV5Il+ugq
	 2+llb9k5mDEQn8zvM87A+q1WPpBKALoDciTIrd0Qs+V/jKhQrdkJEiw6vud8rg+oV4gQ2
	 9BbYqAxWOl7a2Ka3io4wuq8StGbedVtzbfQTPXqp5Dd7pWn78adwPma7qu4xZv5A8OZNM
	 LRa7tHkBV/O+J1H3miGEIeyMakaOe1JWrkq9nD54F8bJuxe7PZRsM4iyKF2Np0hQwkweg
	 VdXIK9xv40GWj9ur7+gs3KciNStQrJCp69Vo5UFZmzIzUX1CtVpdvNomsNyEIGPT7dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390644;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F+pjKXlioJfRURXHObZp6SaqMp8praW6h43IwqRFvQA=;
	b=0bmlfVeLed0ZjRqHqJZdIJywgjWKYv/LffQi5j22dSM2a1jIvzpj+R7Wazz8zA3Ssb5K
	 8IaurUd0kG4gCAP44lGMerM4LR6KTneWOEGzHZ7Dr3aeBPn1n3WlhX5tjnaRyOmicxapT
	 KeOyccvfeg6ngyH0vNMYDJChCfY3oHBI/JpftyMRweeCUPZZlC3LSJIywb299MHbsbGqg
	 8+GEyfWI5RDBLYT9HoErFk1oaycswGy3IkKqw3Lh20S6BSZwHO3vlZnQl7Ocs/i1cStXZ
	 En4pBVt8jFt2LksAfSPE1VGXS/GtyaceWSBZzqfyV+FXTID1rsH3ac1OjKI2zr6aU4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEuiy31o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E2F606A33A;
	Wed, 16 Dec 2026 03:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEuiy31o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797390643;
	b=ok+BQNyS9EfDmke84Y8xuacpLTOpz96mE2QkkKpPAPxhwC1JM/uZa0j9TvSI/+31AcHl
	 taaTjuSfAlxADn8pkRJrk9AXwD8bw0AD7Zla23+lkeaxhUnEqtd9C9XEH3pn8Jh7FVESp
	 qb0lwoxlBqqM6Dj8A87qKwMw07apjMoMdm24F3pwyKZLJpxN/h7kz/tfkUShhrqi0lmVL
	 2c03TkpeSWL/tw7yLzyZGnisfz0cVbfjq5LNP08vb77T5HsmibSIJsg8t6jfSfY9qqBRL
	 WT48IzWZp/XNmhZ/nTMaCKojf9eMoXd7DvqTF1G37BjZB2NavKCfPq5zPc9zN8lGYfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797390643;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=F+pjKXlioJfRURXHObZp6SaqMp8praW6h43IwqRFvQA=;
	b=l6h/TgZZA4PhDXcUaH+yi4up07syYysKXfapeitM5DGYKTBLOKQl6cNgAdU0thCoDF6D
	 JHLppqh9YNS0J/5n7MTQVes37PA3Kfro8n1px3f3/MfDJPJH6mPBghv9vIP290AD358KR
	 +Y48dV+1sD5w+8kB51tPKOfPx8n6r1O9lrjX90LPfhuniGriPk4X45+X6Pb7JkA/IE97R
	 uga8bFfZEwYeV9dqYLH2cHTYVXT+YsWTVeOPsfcTb2H877YxTAusgOSv+mb3eKJctT0yn
	 a7VRvSPx1z2l9bULgTTqJceKLaWmZecEO6lHrYVWVsDBgcufwWge1iY2f+hvs7jU4yQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A0211F01568;
	Wed, 16 Dec 2026 03:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797390643;
	bh=F+pjKXlioJfRURXHObZp6SaqMp8praW6h43IwqRFvQA=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=OEuiy31oQB92XK/K1QcvetlRglNAJ7IGHR5S5dTaF+EyS29yqZTWZE2yBg+qkRMKd
	 f7qgUHmF3ftPA1SSJDHcs4RV12eVI/ZabEhaKlNqFgQ1K3FjDS2+1f4gwyFCxblIew
	 gx37UxuXgH952dpwuHSv92p46Sz2E3IVJ9qxM2H+MBIuVF4hNrUC+Dq8agIr/ZlzF/
	 qtPp3Xza0jzrDBifR/S3gmNEAmqdqN3w30n9rUG79kRxg5dCMBwfJRWbR6IJfz0hbQ
	 0BcKacf+iR42RKtC173zGW8AVyQsv6ct3NTsV7qSMrETD3q5rG+c0q0H9QHe2bhRUz
	 EYUg9cyLrP/nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9DF6B54484;
	Wed, 16 Dec 2026 03:10:42 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: David Heidelberg <david@ixit.cz>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH net v5 0/2] nfc: rawsock: fix teardown races and
 destruct-time deactivation deadlock
Date: Wed, 16 Dec 2026 11:10:39 +0800
Message-ID: <20261216031039.478-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797390639; l=2383;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=FUSuN+VtZqIdvcCr0LhS7fgC2fomUA0uJsHHQvU04uw=;
 b=7lDMqrMRZhDWF8dn71oABVU9A/0S68xpyinydytk208ncX20dMlOx2Mnx+o8Kg5fTbyMB1VK9
 UBCMIyIBShEC/CSfueVYFZMC+rQbjriJBWfoxieSrLArD0quRHoG4ks
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

This 2-patch series fixes socket teardown races and a 30-second
ndev->rx_wq self-deadlock in net/nfc/rawsock.c:

1. Patch 1 serializes SEND_SHUTDOWN updates/checks, write-queue purging,
   and tx_work scheduling under sk->sk_write_queue.lock, ensures
   sk->sk_err is written before purging, and reports sock_error(sk)
   (falling back to -EPIPE) when rawsock_sendmsg() observes SEND_SHUTDOWN.
2. Patch 2 removes synchronous nfc_deactivate_target() from
   rawsock_destruct() (which deadlocks when called from ndev->rx_wq) and
   tracks tx_in_flight under sk_write_queue.lock so close() deactivates
   synchronously when idle or defers deactivation to a dedicated unbound
   rawsock_wq work item once the in-flight data exchange completes,
   preventing any race with driver completion handlers (e.g. pn533
   resp_q).

Changes in v5:
- Address review feedback from Simon Horman on Patch 1:
  - Report sock_error(sk) ? : -EPIPE in rawsock_sendmsg() when
    SEND_SHUTDOWN is observed so pending NFC driver errors are not masked
    by -EPIPE.
  - Clarify in the commit message that the locked __skb_dequeue() and
    NULL check in rawsock_tx_work() are defensive hardening.
- Patch 2: no code changes from v4.

Changes in v4:
- Resend with 8bit transfer encoding; v3 was mangled by quoted-printable
  encoding ('==' turned into '=') causing NIPA apply failure. No code
  changes from v3.
- Discovery & testing note: found by static audit of teardown locking;
  Patch 2 reproduced the 30s ndev->rx_wq deadlock live on unmodified
  v7.4-rc4 in QEMU KVM (/dev/virtual_nci), and Patch 1/2 were verified
  with 600 deactivation cycles, 35 boundary checks, and nci_dev 8/8.

Changes in v3:
- Address all Sashiko AI review comments: defer deactivation until after
  in-flight driver completion finishes (Critical), set sk->sk_err via
  WRITE_ONCE() prior to write-queue purge (Medium), fix race 2 commit
  description and Fixes tag to 23b7869c0fd0 (Low), and normalize
  From:/Signed-off-by: author metadata (Low).

Bin Luo (2):
  nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
  nfc: rawsock: avoid synchronous target deactivation in
    rawsock_destruct()

 net/nfc/nfc.h     |   3 ++
 net/nfc/rawsock.c | 115 ++++++++++++++++++++++++++++++++++++----------
 2 files changed, 95 insertions(+), 23 deletions(-)

-- 
2.43.0



