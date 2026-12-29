Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509117;
	b=jG7Mj/p3GXpeSrFFnlnlgJXpCTQ+ENEIfxrCt1qDN+y77cLt+HElVMpcIB63ps72q4qw
	 AOJS4K79dCtcJZ0Xv5Hi79mC2zkmWw4otWMEeOjJPbg1lAExOqEXorhChlgLD/iC6m8EO
	 4aABNld4JgBHLeDPcxCWdpOWLcbC5rGzS0CxkRonkgWEXMWcULFRJzbfQWcYPIeqYW7Ya
	 PwUYGqv8hJ4STbndE82UUSORPRehXpKmLJMlgfPlrW3mVx7tbaRXkN/kYbdifocRDMSiq
	 MOaWYDuw6SkmJuK0jXL9+t2UrxrHLEYP5GaTl/GWe6C4aUwypgCaiY4rKsepYhVEf0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
	b=0ByLyMf8Ay+a2qf+TLVYcXvqn0Bj5yaePWag+vYT2pzR2bUzd9wUW9jTtOuRMLMgpriU
	 /STxUn4YfcSjM51scW2eJMXB9+F5pP9orPA9HDMumctzuYxXHIL7lSMxe6gyGePq9qY/G
	 eTduRqDTSXL8ZM6B1CbMNH9LgDAprPYYZ1cBK0LVb3lvQ3TqzSPBFti414afloK5zoMo4
	 6JRorpGXjKLMBnSp7/d0X3h7FqRnruFBoaBKixuFYz6+fbSwO7UO43KJfWnVNouoeJlG7
	 fiShYZhul1xn5x6REvgWpYROKHkH7CvcaCyKrTKnnrzy+cvWVYCh3VOPUR6aDRst3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho4pgZWg;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A2B606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A2B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho4pgZWg
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so2734236a91.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509116; x=1799113916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
        b=Ho4pgZWgReKlSIUjwt3niWbo416cmq1+CpL7Nt4J813mXlXB8fFHzXlVA3W+DkcfsE
         ZIIfYlLB5WFqsgmK96gsCXqU1v7p6j5SUOBBW6UyXq8T2yFVjSup+9A0sHhejfEpdm2D
         bV0MQLaBXsQiL76HdYsmUxKRXStXzDXOehMYQ0Vds56+Nb3arYDvpSXpsKRYmdeNvfjj
         ZW3TzkhCIr+ODTw9UjDZ+7dsfKm+I+kfmIFRdztG5WXVD/IYD9BvIXLJ2GQJOobmfppc
         r+BBCUDH2FFn0aIyQqAigxAOwwtgGmNkLZJ09R2u67nDxzpyJpYKetXhe0TsFIq6V43G
         S/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509116; x=1799113916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uymdeipPdqXuKn7vekl3G10LpUIRkwtAmrJcWW44rho=;
        b=Qn9LFUKBA6SAF6ae46SmfAb9iDZl9xV+YaqZtqu7OSCxyxO9g9kgzbiPcqLUarHwQ4
         x5UVYfD6IWF9JWfHrvfS3blTwiocsSoVugl2SQwh0XbXpoVo0WPFxlKGp2dE5eGu4s8V
         +KA/3AQlTWmg0yyS7tlbcn24SIs8OJqrPV/qK0/SfTJrBVY3qmUbz2axa4gGyz2uNxeL
         pQB26awGY8XIjrz7q8UxoTY8be54qf0PpicxUSFzPkRbix6BmHqSEfjFj9nTPEkKiQH5
         cnYvryDnMKbZP7EXBGbDc6r3pa0cjrFj+JtvCg47+qOGWTjmUgBy5hF7fjYlflcTF3fd
         iRjA==
X-Forwarded-Encrypted: i=1; AL+hErG3s8IxPkyxOAu4YVBH6QRXuTLIbmLW5BMtv2AqkeVdx3jANm2kDLf9NeIxsNelzZ2UzRBUZyk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF/5aSLk6YcpiQKiLQH3+fSRV0JTr5M+em0rXd5ignx9Ya9YIM
	/FqIovqpyKvTri4hnMRMtN1Ng5BltcjGxNlfvRx1XvIy2e1F6dpWWAxE5qSKMw==
X-Gm-Gg: AZFdTZdRfdfpdIhlbkQJX2rFAIoD9h3TdigWG6AX5nE6gh+X/dIIYv+YnmcChr1NkKF
	bE2apRiX7AVYtSYFTfFhypvPVKkoQhd2/xS8fVbu4moOcHNCNEmIPPRTu351w8wb6MFx/k/OY7n
	kCGphrTCfHOQXDTByUR1xTOc87XSjhmhoBi5r5UoHejrFeg73RcvWWDYHr7JGWwS85mrsyehdg6
	Dsrc46grM14FUXdis6sVm2o24H1T4oUja5pLCbc1aYcH5yhjDsQWahPI99AKx2E+8ofC0fakF94
	1QJQ2cWC/6JVfUqflwOUxPV8RdoKAUJx79Wl7LgESan7GHcAwjUsOQ2MR7jlNaWwoajuJqGtuzu
	Msb01VA8OGKpt+m/bSjRi0gCOPn1fKO7+BDyEi1rjFXGBi4vSlJLKwiL9kPRCSgeY2lrb9R/D7q
	SvrcBEdm62WhIjPT3AmRz3egBQxBR3oIbTnptBUpg0+DaYKpAO2W0Em+LBlCWVZSGmaFf5O1cBt
	7vk1z0DrSIJS4PPOcOYA9eSRS4jVjB8Esj9ln9Fp62ys+cXqiVXVBfEiioiDsTWNs3h+Y1w1m9d
	xhxZTJfkDiYd2z4N+TeBbEWoihI45KSoN0RrgMz8wIh9eI9dhDLjGQnIZxmuVtQU
X-Received: by 2002:a17:90b:28c6:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3bbbb6be043mr10661531a91.29.1798509115553;
        Mon, 28 Dec 2026 17:51:55 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30327164a91.2.2026.12.28.17.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:55 -0800 (PST)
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
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Tue, 29 Dec 2026 10:51:44 +0900
Message-ID: <20261229015145.221-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229015145.221-1-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com>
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

Since commit 18685451fc4e ("inet: inet_defrag: prevent sk release while
still in use") the fragment that completes a packet keeps its socket. This
only handles the destructors that is_skb_wmem() knows. When act_ct,
openvswitch or netfilter reassemble a packet that comes from another
device, there can be others:

- xsk_destruct_skb(), from AF_XDP copy mode through veth. If the first
  fragment arrives last, it becomes the head and keeps its socket. The
  destructor uncharges head->truesize, which now includes the other
  fragments, but these were not charged. The socket is freed too early:

  BUG: KASAN: slab-use-after-free in xsk_destruct_skb+0x71f/0x970
  Read of size 8 at addr ff11000008ad6568 by task ip/68
   xsk_destruct_skb+0x71f/0x970
   skb_release_head_state+0x72/0x2a0
   sk_skb_reason_drop+0xcc/0x430
   __rtnl_unlock+0x8a/0xe0

- sock_efree(), from netem, see skb_orphan_partial(). If another fragment
  arrives last, skb_morph() drops the reference to the socket, but a vrf
  has already passed the socket to the output functions:

  BUG: KASAN: slab-use-after-free in __ip_finish_output.part.0+0x505/0x5c0
  Read of size 1 at addr ff110000082ea012 by task swapper/0/0
   __ip_finish_output.part.0+0x505/0x5c0
   ip_output+0x2a8/0x620
   vrf_xmit+0xdcb/0x1690

An unprivileged user can do both in a user and network namespace. The
first also reaches the host from a container that only has CAP_NET_RAW,
if the host sends the packets of the container through the ct action of
openvswitch.

Charge skbs with sock_efree() to their socket again, so that they are
handled like the others. Orphan the rest, as ip_defrag() did before the
commit above. xsk_destruct_skb() can't move to another head because it
needs the shared info of its skb. AF_XDP sockets are freed after an RCU
grace period, so callers that still use the socket are safe.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 18685451fc4e ("inet: inet_defrag: prevent sk release while still in use")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/ipv4/inet_fragment.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f7..afe71b940ea 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -571,6 +571,16 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 	struct sock *sk = skb->sk;
 	int delta;
 
+	if (sk && skb->destructor == sock_efree) {
+		/* skb_orphan_partial() left a reference without a charge.
+		 * Charge skb again, so that the code below keeps sk alive and
+		 * ip_do_fragment() can use sock_wfree() for the fragments.
+		 */
+		refcount_add(skb->truesize, &sk->sk_wmem_alloc);
+		skb->destructor = sock_wfree;
+		sock_put(sk);
+	}
+
 	if (sk && is_skb_wmem(skb)) {
 		/* skb->truesize is already charged to sk, and is part of
 		 * q->truesize. inet_frag_reasm_finish() settles the charge.
@@ -584,6 +594,11 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		 */
 		orig_truesize = skb->truesize;
 		destructor = skb->destructor;
+	} else {
+		/* xsk_destruct_skb() uncharges skb->truesize too, but it also
+		 * needs the shared info of skb, so it has to run now.
+		 */
+		skb_orphan(skb);
 	}
 
 	if (head != skb) {
-- 
2.43.0

