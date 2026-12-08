Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754382;
	b=zCG77OtjW7y6B4dWJ+caNjFxZqYnMI7uutS5axzjNCXkeM0Qi1r5IRroQJUL3WyS7lbC
	 qb4WkkG4zVCxhsTaS0D9ZfsAMARMc5UYdMRfN6PMpF6vMLsav2osHXha26TzZbH8dsThT
	 x6f0f7aRxKbaR8dzaCwItQYMUBjshnbSxusarbv+BW4c/JjLr6eCtGN5cz25KPZQrzRZ1
	 RI7ex3RcOtKtqiQ0VLXSGMdEcWsF3rVwdCYX0mr+rvoNUErG9xLtQe9PCADGFbNeCrAf2
	 II5TLYm/6nkhWMtZFa0lpvV9apcX9WS6QLT5CQIlzMgbtdYNQ4khoOblZ3lfQzSAYbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FXA6PG+WIcDXUESjSoskp8rm2DO7qtnrIF0Mz3iFqBI=;
	b=4C8kOIhUrVeVa+DYpSdhk1nvYm3mNhiTPhU2mThmRWbsahhWEJz/I8MSiZ2Jrwfnhkjh
	 gGOIQEcNC1qMPezvWl35Zap0rNTb+mIXpglVkLHOcr6VexIugOcb5bFC7JzDV4AL8uTDs
	 +Dto9Mr+Op1ukGmweqQiYwtCS5kYil3aZXF2Swn/dOlnK4jxwtuGXxDWdqy+DXQzCCGnd
	 WVpRF2eGDR5Fv55Z7WD0bBnrjIadQqLiwHwwjpJMat21MJXc2BaZb1/rmK5tWPZ0YaR2d
	 ZgGUiV2PbLNJ+j7Z7tP/FlEFsuDMuso1JEwA4gyMVCDyCM7Ilcgs7jAQtQFJ6V0KAiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru5eVDeU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72CB1606A685
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ru5eVDeU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933531F0092B;
	Tue,  8 Dec 2026 18:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754382;
	bh=FXA6PG+WIcDXUESjSoskp8rm2DO7qtnrIF0Mz3iFqBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ru5eVDeUO4KlSNLGjoOYZ+ULFiOj7iO0Jh9DthGthKOwoum+oEwizeNf5DHbdLImL
	 CFDmPWomIIf5Ae8DL27btudzRATw3InWG1xIDrUHFjNWiIl5nB1KOzjB2M8HQHvCjo
	 kh6bwO12Pyd/s0YHU/FB0kA/QoPyI3wWqCD6JqPa13jer0T9JRPrt1YKzV6ch/hloX
	 CfnCH8wckSdYsDH2Wk1bgo3CjLrlLWz2IhMPCnMp+Z5JyA+0XMG8X4lZr0YwQiDN73
	 vtkfSAMnQwG+5kiaXWiFM57QdGRVZUMMzoFxvs7xpqjQrZVleYH2evWC2gdJ8XRXiZ
	 lCoJ1MABtSfDA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Guan <guanwentao@uniontech.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] inet: reject unhashed sockets during timewait purge
Date: Tue,  8 Dec 2026 13:26:19 -0500
Message-ID: <20261208182611.3355102-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208182611.3355102-1-sashal@kernel.org>
References: <2026120821-duffel-stallion-a850@gregkh>
 <20261208182611.3355102-1-sashal@kernel.org>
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

From: Wentao Guan <guanwentao@uniontech.com>

[ Upstream commit 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea ]

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index ed4ebae379cb1..aaf4c012d4e32 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -313,7 +313,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
-- 
2.53.0

