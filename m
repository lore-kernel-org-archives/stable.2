Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797067950;
	b=S9EvnNj0aBnX7Y61FJFi1LOXH34Ft8dqA9vEHEhrKUN0v0w6MVQ9bF8E+hVvm9xCOGh+
	 Lvl9iizP8oU83mDEPOLa1GejPGr9HqbXwyUIJ2AdVRgxmq7KTzCPbd/6yyjs9ySvojiTf
	 PeN2mbQ7NE6nOnYHrVETot96w47Wpj6UbvgOKiiW5noqtJG5td21ohzrf37wMCcXxwrz8
	 JOwxbm/2t09/5EsuxBvvP28Po66RUeSnzopgUumxmTDhWvmIFAR7c0G42vZZP6jlNkBvk
	 /wRzmpZ/YBs0EyxDTgbrZHvrFwyoUohzi7+yiYbwA8dUsx8hUD6yhJBwfOlWuCytsaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067950;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mBmLvorTJtcWBG8vymKyojIrz6XohWpGB0Z6zkE3D8U=;
	b=BHvjMg95rN2aaTpvW+fBmuwfDQgXSt0zu4370OuazCcL8JAOusOTY1t4SC/852VtO2H7
	 Rvs+c3V2JxlOQ0N1UAIz7A9z71eRNQFvnwwQRbQ+MkCuvVKBndu1s3j4Wkk5L2dda8Ohg
	 1PIxltyhB03f/ViFSF61yvEM6jWjKAAwA/xnSYC5c3iRC71/eZzSvQgSLO7siY1NUORoP
	 qX5gK9l3KyloVc/bStUZM7aGOkfKXnI8T7AJrRawipbKN/FP8tHvGFas03TjV24OcRLg8
	 75TEfUjSnY3qxowbDQHEsvEno6LdQRF9vWMexKQIKUj5iYaQ9gsRmfWUDWVtPRvRCaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIawMqP1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAD4606A32C;
	Sat, 12 Dec 2026 09:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIawMqP1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797067950;
	b=tIZgvgMdTP6/8OIFIsGbFuF123WRZ/IdQXUenzgM4juXhP12vb9y4LAUzIbixKas6++j
	 Kaf8dHqITTc0CqInq5XDyqWD8OYFmUU/1/tJkTuhMdY6qjhUAyWjHd4G8ay3OiHBCb94W
	 ALIUMe1qK0HrGR7ARdVf8HugyNrILLHm4MyJ5aK72jKH8ll/hPFheSOAL+h9ZcKbauSeB
	 O+n8lV/Qv2MQIWlMh35nA2bX4xxm0p+TARaWI423enO/toG4SBD6PXzff0ISxVf5M9MTW
	 zO8TQuTFw6Fj7GfAdsoA4u8ysdplRXpMe+Gm8Bd2DMrjanqXNto8cUMr9cHDeLIGKmA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797067950;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mBmLvorTJtcWBG8vymKyojIrz6XohWpGB0Z6zkE3D8U=;
	b=vIUroImB9LzcNK68FUEnpK+I7gW0L5i33SEX54M8EX4PvwZPMRJCNN8kpMDQx+H2MhTZ
	 aI8PwSOZBsSMtDszI7Z5m49RizBhmK5vkvPbqHQyryKaDa7/Vb3+ATZkygplg0hFQBZmU
	 oYZFs1nQLbjmqgOhqZ8QkqHZ+QWluROjufxktvZmL9am1d60/5B+2B3KjUkyYNEPXP1F6
	 cMUicluICtNPLQXYOfwTh5rpuZXBEDxUeihqXOssX22/ffgOhSEtwzANYMKCU4w28FYtC
	 2D2ZHWRz8WRxeO+Lli8I4QYaMABt7Ve3GdAWq+aK/GddRt/7MocSekgWjrJhHPAkxcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B6CB1F01562;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067950;
	bh=mBmLvorTJtcWBG8vymKyojIrz6XohWpGB0Z6zkE3D8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HIawMqP1MqTHk04O3RLysZZIAbIXwbF5oVkMG3g3u3sPVR2zN+J+NWUrgY6+hbG+T
	 sCp0G5L4a/RALvrceK6z+iuAvnM+gOhzZOYy1AVbLu3hux3J/6kSxXLKU1crpDPYty
	 Et1vIbCbkYLCD0nb39NWqR0HU5JdSD7gaDTDBKguZtJclmL6Uuc04/nME+ktKWsI1+
	 MwwfLtBUQMRxukSCZppRBnimNCw1cVXsdqroUWGkE8oQuVhyTnhxhma5kdI6CEHMr0
	 V26+uUI46LAgxApd2ECm8Dg0DVt47sTUcD9oevB4YZ0+zs9x+o1XjUlJTFpSViy8Cu
	 MX1CMOeIsQerg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0470552D85;
	Sat, 12 Dec 2026 09:32:29 +0000 (UTC)
From: Felix Marti via B4 Relay <devnull+felixmarti.microsoft.com@kernel.org>
Date: Sat, 12 Dec 2026 10:32:26 +0100
Subject: [PATCH net 1/4] net: mctp: pin bound socket with
 refcount_inc_not_zero() in lookup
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
Message-Id: <20261212-net-mctp-core-v1-1-3c9878fbb4fd@microsoft.com>
References: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
In-Reply-To: <20261212-net-mctp-core-v1-0-3c9878fbb4fd@microsoft.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, 
 Matt Johnston <matt@codeconstruct.com.au>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Felix Marti <felixmarti@microsoft.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797067948; l=3496;
 i=felixmarti@microsoft.com; s=20261211; h=from:subject:message-id;
 bh=J8KNr3NX/umnzr9hhfg8iKuL644Hf3Kua+EOR+ov6oo=;
 b=/surAix/ZEeR8sPcnnmQREIbnaPeyuj3fAqw6wc2Iw/5xqhtU+lVwj2zYeRbUt7wj7ql4eT93
 qq9IrL1YgS+CVn6G+QTaVpJZJVhrX91osJOFrWx+Y/qyvg5+83aW30D
X-Developer-Key: i=felixmarti@microsoft.com; a=ed25519;
 pk=hM3A8+GJsEIu770/9ZWbWxHKcxd9MHxxBWFymiHoSWg=
X-Endpoint-Received: by B4 Relay for felixmarti@microsoft.com/20261211 with
 auth_id=1850
X-Original-From: Felix Marti <felixmarti@microsoft.com>
Reply-To: felixmarti@microsoft.com
Content-Transfer-Encoding: 7bit

From: Felix Marti <felixmarti@microsoft.com>

mctp_bind() sets SOCK_RCU_FREE so mctp_lookup_bind() can traverse
net->mctp.binds[] under rcu_read_lock(). When a bound socket closes, an
RCU reader in mctp_lookup_bind_details() can load sk from
net->mctp.binds[] just before mctp_sk_unhash() removes it and observe
sk->sk_refcnt == 0 after sk_common_release() drops the final socket
reference prior to RCU grace-period destruction.

mctp_lookup_bind_details() currently returns a matching mctp_sock
without checking or incrementing sk->sk_refcnt. A single-packet message
can then queue onto a dying socket instead of falling back to a wider
live bind, while a multi-fragment SOM message passes the zero-refcount
socket to mctp_key_alloc() -> sock_hold() (and subsequently
mctp_key_unref() when mctp_key_add() rejects SOCK_DEAD), triggering
refcount_t addition-on-zero and underflow warnings (and panicking under
panic_on_warn).

Acquire a reference on the matched socket via refcount_inc_not_zero()
inside mctp_lookup_bind_details() (continuing the widening-scope lookup
if sk_refcnt is already zero), and release that reference in
mctp_dst_input() once sock_queue_rcv_skb() or mctp_key_alloc() has
completed.

Discovered by an AI code review agent and drafted with assistance from
GitHub Copilot (Claude Opus 5.5) while auditing OpenBMC MCTP socket
teardown; the live RCU unhash race window was not triggered directly,
and the fix was validated on net/main with the in-tree KUnit test in the
next commit, which forces sk_refcnt to 0 on hashed sockets (all net/mctp
KUnit tests passing under ARCH=um CONFIG_KASAN=y and ARCH=arm
CONFIG_PROVE_LOCKING=y; reverting this fix under ARCH=um triggers the
refcount_t addition-on-zero and underflow warnings).

Fixes: 833ef3b91de6 ("mctp: Populate socket implementation")
Fixes: 52024cd6ec71 ("net: mctp: Set SOCK_RCU_FREE")
Cc: stable@vger.kernel.org
Signed-off-by: Felix Marti <felixmarti@microsoft.com>
---
 net/mctp/route.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/net/mctp/route.c b/net/mctp/route.c
index 96fd75ea791b..1a3c8f6fa488 100644
--- a/net/mctp/route.c
+++ b/net/mctp/route.c
@@ -72,12 +72,16 @@ static struct mctp_sock *mctp_lookup_bind_details(struct net *net,
 		if (!mctp_address_matches(msk->bind_local_addr, dest))
 			continue;
 
+		if (!refcount_inc_not_zero(&sk->sk_refcnt))
+			continue;
+
 		return msk;
 	}
 
 	return NULL;
 }
 
+/* Returns a socket with an incremented refcount; caller must sock_put(). */
 static struct mctp_sock *mctp_lookup_bind(struct net *net, struct sk_buff *skb)
 {
 	struct mctp_sock *msk;
@@ -436,6 +440,7 @@ static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
 	struct mctp_sk_key *key, *any_key = NULL;
 	struct net *net = dev_net(skb->dev);
 	struct mctp_sock *msk;
+	bool msk_held = false;
 	struct mctp_hdr *mh;
 	unsigned int netid;
 	unsigned long f;
@@ -503,8 +508,11 @@ static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
 			}
 		}
 
-		if (!key && !msk && (tag & MCTP_HDR_FLAG_TO))
+		if (!key && !msk && (tag & MCTP_HDR_FLAG_TO)) {
 			msk = mctp_lookup_bind(net, skb);
+			if (msk)
+				msk_held = true;
+		}
 
 		if (!msk) {
 			rc = -ENOENT;
@@ -623,6 +631,8 @@ static int mctp_dst_input(struct mctp_dst *dst, struct sk_buff *skb)
 	}
 	if (any_key)
 		mctp_key_unref(any_key);
+	if (msk_held)
+		sock_put(&msk->sk);
 out:
 	kfree_skb(skb);
 	return rc;

-- 
Git-157)


