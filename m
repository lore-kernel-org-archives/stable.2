Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714759;
	b=D9VXWiHwP76KUVJVQp9WmvTQjF1Mx510mbpChi90RoBr9l7Ul3bxVCwbRKS6pbVltvx/
	 v9ZKDaxqNUfNdGwZYOJPJ6CD6igYVBWmRCkjuqHc08Jv0Sreo9GjPefh9j5U2SxlV6JTm
	 GlTPDu8eIPwXq0H910Xn+tHO55C2h8rv+kqgn1WM7AvQVks5Uph61yswPf5OREMqcWuu/
	 5lZBAo/u6tawcwhVCaPRE8AEeGmXJWrheWVErff/hYj+1L+OHRd/jBhtsBx2e1ZS3WrbM
	 bSgbejKJcKJG4Bjuir+c2oo/OUjG/rJxoBzPeyE26AdpZTz5/GEq4uKPREKth/vughw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XfCyGfbWlHFLiokm9ZjO6NDxOfu/tp4KzFUGX0QjNeA=;
	b=zhagXjZDv4+vwO3CponEHc4AnYhHNMusDMSRKWwLP/CgsXOzwXWc1hgQmZBSTGd9MA7p
	 jKhhAmhlmKVdCWEwyyqcqBw1Rzo7lLzSrbSgy0KRGz38eC5oTWabGV/SMLaPGmh+BQKga
	 am0TpTifhBPmXCIOW2lLOyIp5qM5wY9ke4j/hULb/rAbT8KEFT3jcXRCCk4c9IfmuCMzc
	 XBgPxHDLOr2bdaONwwZdn6sJooztRb2aXlzuSQcJkkBkYmAn5GiGZL6UNA1FysOjcOPYF
	 qXoGD//a6WnT4mBVOqtmrjIuHpOfV9uH7OJCuNErQUz30SI5I6BEOEvNa5TyyxhXGRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbDY85cO;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C78606A68B
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C78606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbDY85cO
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f72cbf9d45so53796695ad.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714758; x=1799319558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfCyGfbWlHFLiokm9ZjO6NDxOfu/tp4KzFUGX0QjNeA=;
        b=kbDY85cOEm7aoJeGVCWZZV442M91lZedqozfYEwrmYoO4lKfcbtTbuNrXI/UdVt1h3
         oAWmWVgLsc/8PDlwkt9ZD9yDoLAvcSgjzxBMlrTE/SMX2ifCt6ZHJ0D/Emxh0m9sqX3N
         fjuzySmKAb3Fkib/MSFZwkLiMJt5ov59RMn6UNmWfoWgGtpuqbbIFFfiNcMnOF3JS43y
         0iIXxBSRBcFRAuiva7/2z10w3FXgShU9bHHHqQ4lBJywGEkIGBAbqIFhAbAReYWYQJRR
         KghI8aujROtdKVtk20H+FFCUfaKo4UTDtAqwhlgBa1aP894WErFd32Jnz772RZ7OcSJ8
         bAkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714758; x=1799319558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfCyGfbWlHFLiokm9ZjO6NDxOfu/tp4KzFUGX0QjNeA=;
        b=OLsbyqV0CWU9Yr+HVjrA2XPaIZX2wHFFYyGd7hwFEqFHX0Ydfqhf3/IKwyMS3Ro7JJ
         NRgenJgOnY+ykDv/b0qHIezVGH0yh4PEE9duvT5maw1A2qzrn58gYgvUzQECMQQuNq5g
         AI9NijTh/lhts5L/FJU2/iBaEA/GnFRNWCqCnXYpJFryqTqNnOixNRXx6W2qbLpvkWds
         fcSB7KX9K/yORp4bSc8v50fQUxip6YTrfxwXEFaotFRpScw5YsldBTVt/Jizl/miMXcU
         XZP72iCHVDoH9ljzIIEUuieqRH/PI76hp4DfgNAdNcQ9OmXdJhRTO2kdf6M8K/+Z1cV0
         nX6Q==
X-Forwarded-Encrypted: i=1; AL+hErEg7yhMlpchYJL2jtgGc3I2zUa41GV+faJ55i6zHtG20n86LsJvbuRz8Nx44oJui1xqnhSNnAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXVBDl64k4Qy05HTjGaJzAC7Y+4gSX2Up8rnUgbGgUco8Ax21w
	a66e8TFPQyawH6UyyTUUWsIe6zBstYqPZN/X06N+2yRjhA4HV2zb9cMC
X-Gm-Gg: AZFdTZcjdZoiZvi//cGbw5b+xB4JNHiI+psenYETSyS6pw0myxUTkkx8fKzOt5Dw0Yu
	3CRO9DsMOXJlJ7zeyMwv58o5WPLSadFEDSM4sHKKyrI9JjTVRlqZQlvInoSKwo/8TWgx2OVM4Rz
	Pk3EdR23F/pzkMnWCiHH/HB1+4XdyfcqvNcEvgQ+p/01795A/XRKseZQp9FCxy4w5LsSci6GJwt
	Mw3ZOC9/JVGLs30OEFxtMRCLf3+yvyeyqgUYkwi7ZuimLrlXatjhMMvJZGELEL8oRn81tvhw/8S
	4l5iSEzoyLASWUUa3ovjh6PAlLuPT2/rSsfy/S48n1Geiqhednbz0lSrOBdZEYr/atoKqBb5lXb
	NbdvyhLK6TLRFU0v9vu8Wr5PhvASeVSAqkalruMJnv5zCguIM0NQBCKLqM6FSvwDoIcv7Rg6/te
	PkHikqXNq3g0VGvmYPudahxgRkAH3UzA5ENaZbY63oHtE8JXPjOYtxAUyf0XZwNxw74+siTwrHe
	h5OjyIka5jmexeForiLXDgSQriZpzulXEeFppw1ZaRNiz7wwzhkMEddN1Ipj0bSi8XaCkecNcTw
	39yZbvOPjzDytFA3a8jI7YWIjkK734ufcpmZc3F9E8IkQjO7wLQbHFxPlJLD0F+IFQ==
X-Received: by 2002:a17:903:284:b0:2f7:22bf:39a with SMTP id d9443c01a7336-2f77210f139mr224282555ad.12.1798714758051;
        Thu, 31 Dec 2026 02:59:18 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm248742355ad.60.2026.12.31.02.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:59:17 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Thu, 31 Dec 2026 19:59:03 +0900
Message-ID: <20261231105903.1151-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261231105903.1151-1-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com>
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

ip_do_fragment() and ip6_fragment() have a fast path for skbs with a
frag_list. Each fragment gets the socket of the head and sock_wfree() as
its destructor. This is only right if the truesize of the whole skb is
charged to the socket. With netem it is not, because skb_orphan_partial()
replaces the charge with a reference to the socket and sock_efree().

A vrf with a netem qdisc passes such skbs to ip_do_fragment(). If the user
has closed the socket by then, the first fragment drops the last reference
and the others use the socket after it was freed:

  BUG: KASAN: slab-use-after-free in sock_wfree (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 include/net/sock.h:1067 net/core/sock.c:2720)
  Read of size 8 at addr ff11000000fa4aa0 by task swapper/0/0
   sock_wfree (include/linux/instrumented.h:82 include/asm-generic/bitops/instrumented-non-atomic.h:141 include/net/sock.h:1067 net/core/sock.c:2720)
   skb_release_head_state (net/core/skbuff.c:1188)
   sk_skb_reason_drop (net/core/skbuff.c:1208 net/core/skbuff.c:1224 net/core/skbuff.c:1263)
   ip_rcv_core (include/linux/skbuff.h:1352 net/ipv4/ip_input.c:606)
   ip_rcv (net/ipv4/ip_input.c:619)

An unprivileged user can do this in a user and network namespace, with one
large UDP packet.

Take the slow path for these skbs. It charges each fragment to the socket.

With CONFIG_IPV6=m, 6.18 and older need commit f0de88303d5e ("net: make
is_skb_wmem() available to modules") first.

Fixes: f6ba8d33cfbb ("netem: fix skb_orphan_partial()")
Cc: stable@vger.kernel.org # f0de88303d5e: net: make is_skb_wmem() available to modules
Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, on mainline and 6.18.71.

 net/ipv4/ip_output.c  | 4 ++++
 net/ipv6/ip6_output.c | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800..89fca30fd58 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -826,6 +826,10 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 		struct sk_buff *frag, *frag2;
 		unsigned int first_len = skb_pagelen(skb);
 
+		/* sock_wfree() below needs a truesize that is charged to sk */
+		if (skb->sk && !is_skb_wmem(skb))
+			goto slow_path;
+
 		if (first_len - hlen > mtu ||
 		    ((first_len - hlen) & 7) ||
 		    ip_is_fragment(iph) ||
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9efc336e3a0..b79d4921e45 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -965,6 +965,10 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 		struct ip6_fraglist_iter iter;
 		struct sk_buff *frag2;
 
+		/* sock_wfree() below needs a truesize that is charged to sk */
+		if (skb->sk && !is_skb_wmem(skb))
+			goto slow_path;
+
 		if (first_len - hlen > mtu ||
 		    ((first_len - hlen) & 7) ||
 		    skb_cloned(skb) ||
-- 
2.43.0

