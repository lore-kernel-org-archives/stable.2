Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509120;
	b=zqpqGGIszXjTQP+nZJRZ2NtsNvlWLUFgTLSz9JW6clEf6SJfnWX6+Gq3VWLBpx/01fbh
	 zJch+ZZz9c7W0gbtBp/fMIVPCidxBN+eNdqOC72GCek/O0E0kL4tLaQ5xl7BxniFOzrxd
	 CygOMItlWjPJ4tgl4l4Fwks0N+OL9MQ61xvNpyZo6n3cTNypJ5LEs0j64Op5YtBuGw673
	 eyFZ1BBjWFLRWfLkPxq3vyCwLATqCCutPIlWzK+HNswwHa70FK1GJWHB2CSM+O26kdpVx
	 +SV3s2U9kA7AHkE1BGj46P8RxhN7GvcfywYCiPU6cmD6yGLrX5tBhF7ccft6hTbpxxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
	b=xkdar22NmKXAyIIVUZOPD4Uh4hqrOY5jJJ5DvRmUwSrrGcCX18qPwIaOCNZktj2A0fdL
	 915BVMF/kyL/21KxvenZnOMxVwtNOIO8+E3h8PAE8kzcwppGDMQrFZf6SR48ty1l/ZJgd
	 +LNr9bUCxeU4JuzQCZqjMinZnGPQ1VHidccrVS7HPcvTs1P1X6c9blbKlWwc6R+ulSd8o
	 d0LTZIu/uu+gQb6BnUIX9789w854gokqJLZFnWT0qdwUaaq2XexDPREYHz/1dxU25d4J6
	 DgzNkuR5iOQZ0bMRAgUbFLMNWXB12E5ek/cIFiyjg5Wl8xUaIHga+EKEN0tnsUr7shA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfsPu3O8;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE08606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE08606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UfsPu3O8
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2272407a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509119; x=1799113919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
        b=UfsPu3O8lRHghV2OgzqAL1ySP4pZEs/+ERfsaROHwfkxCGq5A3VkAmoKypz9gzuYFw
         eRHPpN/TSZyQGnxbTeMD4SB/mJitmFQrbhYhb81iBNpsobOGSkvVOE7c+g+dp1osmO++
         SCC1XuDj/yffDtiSBCFIJd5YELuvuMPToYuqq2IboGqHcLHLxep0pziGyuFEfzjTtDZg
         ucy/Jtai68qLAFV7XOzg+0a6/iI3xpAvJWEnIJtxm8r0SDFrxqW8hGUMVkxi8Er/exrd
         RIhSXGgkn9von3FBb83kpBNCj8sNCnhAu+vP4YA6Gl+SFfH24Cqp+nZ/xSjwxdc/E5SM
         nd1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509119; x=1799113919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFdcTKcCeNwvLMDj3DAnuppA1lD1Uubdbt/i4f+G3Jc=;
        b=szeQzGSJ9yF+PIlloRIk25dv8GeKtvhikGWuf8FyKIWGpjWVs0zRDv0/skUbwDdo0P
         DUyF8KUJEak4+M2otImooAvI4xy233NNKeGo5oeDBckQ8xK67GSaLLt+uBy79xoin1hs
         XIAwn5StJdRAJHWrCDjrwms2fBkhZLL4CktukyMciMDGD4F8UkRz6bpdpTobqZ6BxI34
         i0Q0O6mL1rkXMtH0Fqoky3FkOTEoTpho3zhzYtpko57GV41oIHEIdv1eqpv9hmkoEtwl
         axieVh6jjLZsiAeCurf0joFuDIAlRFj+ZoiO1aruyefXyKC/dy13RXhTepP6534DG7vy
         kDTQ==
X-Forwarded-Encrypted: i=1; AL+hErGwvZBYPzsP5Rg/YdednzXL6b1WPHPAfSCKeONrVGALdqpHuSkl+6KMtAbu79s7n4aav3z0rWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXcLRhD186brymMuFtFH3hXGdJNM02M8RmxOURdpHCn0j75X/n
	6RHoL7kZXlIZ18d3WYtabvCGrn7UjJfBOnfmu9kp8595DEF18zO3kGMi
X-Gm-Gg: AZFdTZfjxG7FCdordKhN7+h93T/L1CQbDQ095NO/UoOxsGQhB0OK0bE5BG37UH5mdtt
	qYQSgqMY+5Husm1REQC7dC7DhaD+YTW5yD8dIDoDPY1kufdYKoUEId/flJcvChrdVzHzRVcoriq
	x8MTRHb9zUeqMx9jHvQ/HqEMQ0JOyzGb3WEyu0vXdJZM/GslgYv+WRF3TEx4PXp2Y4++WPIZH+a
	sg8hckzH9N824/2FCTT9kMiQ+LOldyJlrdN6rXDWepMOc39QtuiIGVePGeeG9bcK1IJn6iQP1wd
	WiKt2AdFoiiBTtV74sVM2BSJ+hax+zx8L6SgQSXM6VtsOQ7wZT69yaE1K/GZ/l3VjqrxDtcFW+7
	pEahm6++yodtesUwnmePwOOlkHVf+dDwFOiAMFpW/CKh04YrEFz/KOKU7bTk6c8JfVW/SPiSpzJ
	zOuayVNsS+XNYphjh9/mI2HDnntajwbXDK8T+o3LcOrsWIYZ2FnkZ2a/62xI7iw0/pCFNsh8IxB
	IUOhHTwi0aJz+bsFXr6N33njujREiTKrTcAKVEXMi2tyi72N8D1yNbZrAK3JJAJ5FqpQ/auuCjF
	qfd6u8eGqQkxPZRpmJk6EF4IYn2K+V0gLitJv4aseJMr4zRYeyuosb/ozBrrLB02
X-Received: by 2002:a17:90b:35c8:b0:3bb:ce1e:62cd with SMTP id 98e67ed59e1d1-3bbce1e63e7mr15930735a91.67.1798509119456;
        Mon, 28 Dec 2026 17:51:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm30327164a91.2.2026.12.28.17.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:51:59 -0800 (PST)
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
Subject: [PATCH net 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Tue, 29 Dec 2026 10:51:45 +0900
Message-ID: <20261229015145.221-3-sbfmt06@gmail.com>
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

ip_do_fragment() and ip6_fragment() have a fast path for skbs with a
frag_list. Each fragment gets the socket of the head and sock_wfree() as
its destructor. This is only right if the truesize of the whole skb is
charged to the socket. With netem it is not, because skb_orphan_partial()
replaces the charge with a reference to the socket and sock_efree().

A vrf with a netem qdisc passes such skbs to ip_do_fragment(). If the user
has closed the socket by then, the first fragment drops the last reference
and the others use the socket after it was freed:

  BUG: KASAN: slab-use-after-free in sock_wfree+0x70/0x580
  Read of size 8 at addr ff110000069f4aa0 by task swapper/0/0
   sock_wfree+0x70/0x580
   skb_release_head_state+0x72/0x2a0
   sk_skb_reason_drop+0xcc/0x430
   ip_rcv_core+0x64b/0xd20

An unprivileged user can do this in a user and network namespace, with one
large UDP packet.

Take the slow path for these skbs. It charges each fragment to the socket.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. There, is_skb_wmem() is still in net/core/sock_destructor.h.

Fixes: f6ba8d33cfbb ("netem: fix skb_orphan_partial()")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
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

