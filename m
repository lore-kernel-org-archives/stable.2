Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753781;
	b=tZ/PjuFafswrAZ6a7m5EAlYCfyuyYr/06hbLOHm6ppsv6zB2yco9us2qsNunhN45xO0o
	 SfMrJiKrgqbQLHrHBf8Wj0t8d6XAnGUXRV2G9BsE/BTulcVEu4/eQnxVUMQRr35U/ndNd
	 4MykbFgaKG/ABBGFuzKlvjFsdAL3oj0HqUbST5oJMpi5oX4FFkeRNacXCbnPSIIvra2ti
	 z46BJnJmJi2J33w9m1olT01+34cWQfG/eSifau/5KjY7h/xGi72ZWVdoP81/jJwB8RbTx
	 ARG5UL1ecHLuH1OjWo19WfJdkFbFeQWT0lMJDCZHnxeYNtuHVstT5UIdCvJk+4eEs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BWeDMpijeEdsmicW9NbDbTKMmVFPhdC9w0oZ47jqu2U=;
	b=e0t1pgRXVm/MN3EmNmRjEaZHdl4lRR8L5jMhcHmyxsVSTKCibKVImSg8RcxMnUSCf53L
	 YTVhek4Va2g0iWvC7kuxuRIfqBo9oCb3JODUyHHdByqk+ECEvZz5ItdCeMoz2kzwFKU3/
	 bXaSCZC3pvlfZs7fuNSWHK8zLJAN3LEUr3xKrROAbmLB/dhFXM+n88xc/VurvXkBtynDy
	 CEJjjB+1HQ/PG3clgRt3ecVo5wtyikBWnjye7xf0iyVMcDDW1Z44XZDcSYkTDHOIJBJ6k
	 jlyhpgc6I9tOt3BMqtPYlsDHuJHzPQU07LAIoWNyG64Sz8HEZZ4bctow4WTiT3ACdzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2RBW9hV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE5E606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2RBW9hV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BAFB1F00936;
	Tue,  8 Dec 2026 18:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753781;
	bh=BWeDMpijeEdsmicW9NbDbTKMmVFPhdC9w0oZ47jqu2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j2RBW9hVfxWpsczMFMM8g3KKL/Et4enXWyVB7AV/61QJKUa2L6BcvjvxsWNb3X0Ku
	 m9hsbf6OzMAPhcUkZ7MX9Ng+I6P2CQaxOgM2hecQlOvO5LLjp7sKn3NGjA8nwJtr32
	 vwK4sZJMjAnVtFlWjND6t9PvbX/UCVRj1RbUyxdqOW9R4hFfAH9ED9TADs8RiBM2rH
	 ERi3b33fGvR8cAxJwRifVRw/T44fWL9XNS26Ei+5e3WlXm+16n3x69CYj0YynkC1rD
	 saOm1j2CW+A4ITiHkYYAkHnOBhFZsUfvQF63G6DjauWRAacbnDfwM/CDFHH0Ge6UZ3
	 RZtWzeiLA22fQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wentao Guan <guanwentao@uniontech.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] inet: reject unhashed sockets during timewait purge
Date: Tue,  8 Dec 2026 13:16:18 -0500
Message-ID: <20261208181609.3325209-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208181609.3325209-1-sashal@kernel.org>
References: <2026120820-heroism-resupply-5e7e@gregkh>
 <20261208181609.3325209-1-sashal@kernel.org>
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
index b4aa6fcea0313..24f46e8f411f1 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -329,7 +329,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
-- 
2.53.0

