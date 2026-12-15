Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358058;
	b=JIFy3Npx11JkpbMXZSVB2/MBGv9Fu6bdsiaGq8410jK/p7tu6COXHr9F/A64cH0mG6XO
	 s3cBacux0y/kcXS9GMUHSLzVWyIHWj1EhH3EqlR1EokSHZaxaglhTDZ6fNCgnUZZjcOx8
	 ioHNZRH5DYMcPNuotDie0QDBnwNmXUUnaAed2QnGvpAdsCAFiu+EsBQ5ZPC+tT4SATLt8
	 TUQM3iUyCBos/exoH2KRroQoTCQPJMtgoWXjXArkTT0EwvbUstUdqNgYS97t1pQ5L0/s0
	 dA0AIZn+1iqdXa+LjM93V4NGglZ8CC08on32fOT6lbIBzzBOfxUyoNFMkLBYsviKSrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358058;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=esMgLPMyL5jGzR/JnvTnFqGvonFOeJ80GQ3zuVnxvjM=;
	b=2riKvTtcE2k+eOTfnXbPas5NzJ5wVmWgV5DJtmtJ9rAsaPW4OQhnXCYZWQdzlqPGbIuP
	 iCekY0f9tvhTthwxBJnCXRp8A/z/LvOQkxS3DXJw3SWPXN8xIcXMZjdwEOE9FGck3Q4gX
	 lpL4JNw0Dx97sPH3YqEt4rF86RA7kYFXRQi+/UV/SmfbkzCAWOuv9G0eV6cQaRicI14M0
	 W0mbVMlYX9QHri+PxdgQgoJVMy5qXoH5qvgfjEREwBinDRlPSwv+aWfxIvQN/C9UcA/N5
	 2l9QIZUZOhLoT7zK64pxqYtYzNYYAlQ+c+Ac1VEDq/Z8mO6wsQaPxop1VWPJsJ0Ic4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yC58auZ4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xeVD2Wo2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BDF606A327;
	Tue, 15 Dec 2026 18:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BDF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yC58auZ4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xeVD2Wo2
Date: Tue, 15 Dec 2026 19:07:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797358055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=esMgLPMyL5jGzR/JnvTnFqGvonFOeJ80GQ3zuVnxvjM=;
	b=yC58auZ49U0GYtEI5mWCE/EQh41xvJOoOydXLACToWo3AOI6yDuPyALS1u+ddlyYxTBBWa
	cl74hSATbB00FuSwvfPsRP8ZsYf1YkGhKrJ68HHWA//NFhrSrw9sALHTqQEKutq5hP8U1I
	oUob6TzqjN7bMvTIOT5EZ7pfG7kdnxHwowIvsoXhBbeaegf6xvy5aMP4UGEFkpvsBpQL8L
	gqGzQKt0yL/XTJzWqWPRKcZ/ZSGHAZDzgBOYKmYkdX+XmSmctUEng/PZU6v4R2I+iUBA8m
	QlUXpxpWLAnGS9JmFAm6/hz2jTJwT0WKCZgZCgTNjfK3W1BpHMXdgnirpKJFEQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797358055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=esMgLPMyL5jGzR/JnvTnFqGvonFOeJ80GQ3zuVnxvjM=;
	b=xeVD2Wo2aZX0GIr+kzoBqZjdzgGG4yxMbfLy2enO5nVR6H2cJ4+eMeZxNx7tP+lai9aPM6
	s4R1RwIMp/YTr9Aw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org,
	Victor Nogueira <victor@mojatatu.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
Message-ID: <20261215180733.ntXzcWsr@linutronix.de>
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>

On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
=E2=80=A6
> across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callback
> calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mirred
> redirect and can re-enter TC egress on the same CPU:
=E2=80=A6
> - on non-RT the nested call overwrites the shared state, so the outer
>   fragment loop resumes with the inner call's dst, cb and L2 header.

Is this also an issue for non-RT? It overwrites the shared state, so
matters or no?

> The Fix:
> Keep the state with the skb: sch_fragment() puts a sch_frag_state on its
> own stack, installs its embedded dst as the fake dst the fragment loop
> already uses, and sch_frag_xmit() recovers it from skb_dst() with
> container_of().  Nothing is shared, so re-entry and another task on the
> same CPU both work, and no lock is held across dev_queue_xmit().

So you move everything on-stack. Given that the largest part are the rt*
structs which are already on-stack, these few bytes aren't that much.

=E2=80=A6
> Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_data_=
storage")
> Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260827092345.2301937-1-fouriezha=
ng@tencent.com
> Reported-by: Sashiko (nipa) <sashiko-bot@kernel.org>
> Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/QDISC-R0QC.v2=
=2Er0.20261210030600-1%40mojatatu.com
> Link: https://lore.kernel.org/netdev/20260827092345.2301937-1-fouriezhang=
@tencent.com/
> Link: https://lore.kernel.org/netdev/179724002276.3136.131362760413530522=
47@kernel.org/
> Reviewed-by: Victor Nogueira <victor@mojatatu.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>

With the reproduction notes before I was able reproduce the splat on RT.

Tested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
=E2=80=A6
> --- a/net/sched/sch_frag.c
> +++ b/net/sched/sch_frag.c
> @@ -8,68 +8,77 @@
>  #include <net/ip6_fib.h>
>  #include <net/ip6_route.h>

The following isn't much, it is mostly micro optimisation

> -struct sch_frag_data {
> -	unsigned long dst;
> +/* The state is embedded with the fake dst installed on the skb, so
> + * sch_frag_xmit() can recover it from skb_dst().  The dst sits in a full
> + * rtable or rt6_info because the fragment code casts it to one; dst_ent=
ry is
> + * first in both, and the union is the first member.
> + */
> +struct sch_frag_state {
> +	union {
> +		struct rt6_info rt6;
> +		struct rtable rt;
> +	} u;
> +	int (*xmit)(struct sk_buff *skb);
> +	u8 l2_data[VLAN_ETH_HLEN];
>  	struct qdisc_skb_cb cb;
> +	unsigned long orig_dst;
>  	__be16 inner_protocol;
> -	u16 vlan_tci;
> -	__be16 vlan_proto;
>  	unsigned int l2_len;
> -	u8 l2_data[VLAN_ETH_HLEN];
> -	int (*xmit)(struct sk_buff *skb);
> -	local_lock_t bh_lock;
> +	__be16 vlan_proto;
> +	u16 vlan_tci;
>  };

on a x86-64 allmodconfig, if you re-order it slightly,

--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -20,12 +20,12 @@ struct sch_frag_state {
 	} u;
 	int (*xmit)(struct sk_buff *skb);
 	u8 l2_data[VLAN_ETH_HLEN];
-	struct qdisc_skb_cb cb;
-	unsigned long orig_dst;
 	__be16 inner_protocol;
 	unsigned int l2_len;
 	__be16 vlan_proto;
 	u16 vlan_tci;
+	unsigned long orig_dst;
+	struct qdisc_skb_cb cb;
 };
=20
you fill gaps and save 8 bytes. As I said, it isn't much.

=E2=80=A6
> @@ -97,40 +106,33 @@ static int sch_fragment(struct net *net, struct sk_b=
uff *skb,
>  	}
> =20
>  	if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
> -		struct rtable sch_frag_rt =3D { 0 };
> -		unsigned long orig_dst;
> +		struct sch_frag_state st =3D { };
> +		struct dst_entry *dst =3D &st.u.rt.dst;
=E2=80=A6
>  	} else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
> -		unsigned long orig_dst;
> -		struct rt6_info sch_frag_rt;
> +		struct sch_frag_state st =3D { };
> +		struct dst_entry *dst =3D &st.u.rt6.dst;
=E2=80=A6

The original (before the patch) stack consumption for sch_fragment() is
304 bytes. With this patch it is 368. If you move st

diff --git a/net/sched/sch_frag.c b/net/sched/sch_frag.c
index d4ce1e4961e3a..f53190a57eac4 100644
--- a/net/sched/sch_frag.c
+++ b/net/sched/sch_frag.c
@@ -98,6 +98,7 @@ static struct dst_ops sch_frag_dst_ops =3D {
 static int sch_fragment(struct net *net, struct sk_buff *skb,
 			u16 mru, int (*xmit)(struct sk_buff *skb))
 {
+	struct sch_frag_state st =3D { };
 	int ret =3D -1;
=20
 	if (skb_network_offset(skb) > VLAN_ETH_HLEN) {
@@ -106,7 +107,6 @@ static int sch_fragment(struct net *net, struct sk_buff=
 *skb,
 	}
=20
 	if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IP)) {
-		struct sch_frag_state st =3D { };
 		struct dst_entry *dst =3D &st.u.rt.dst;
=20
 		sch_frag_prepare_frag(skb, &st, xmit);
@@ -120,7 +120,6 @@ static int sch_fragment(struct net *net, struct sk_buff=
 *skb,
 		ret =3D ip_do_fragment(net, skb->sk, skb, sch_frag_xmit);
 		refdst_drop(st.orig_dst);
 	} else if (skb_protocol(skb, true) =3D=3D htons(ETH_P_IPV6)) {
-		struct sch_frag_state st =3D { };
 		struct dst_entry *dst =3D &st.u.rt6.dst;
=20
 		sch_frag_prepare_frag(skb, &st, xmit);


you get down to 336 bytes (don't ask me why) plus you have now one
memset() at the top instead one in each inner-if (so two in total) which
makes the code a tiny bit more compact.
Together with re-order it is 328 bytes stack usage which is +24 compared
to before the patch.
=20
Sebastian
