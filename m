Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811491;
	b=m4Z3Tpngzc4D+XMvBONAPjf+Xc1Ry1YcvzO4V15hG1nnPvaVTkk9wExDr0aFQjVsJbsE
	 GiG7H8Cspxd7FUaZ4HQKHALVkh3DaqWx6XduViUf+joGgZBJyHVm6GiKJE/ExyMVefYh2
	 ld8DRXfvmqdtZx8JdHKPkLgRKjSqoWZQdhGsck5nhc6hephO/ujOJuxvZ6GC0aR9qUSlg
	 oMnPRp3qhwSvl6pQMYmEtCTtOMoRuGf4TOiK/3JedDyIkOQ9Y0avstvRekT57uUr4ZxOg
	 P3omzyxyAFU/F/5kz7tet8vdbps0fTkP5wMqZcUxRtINqrQDxnz6f0jdONKZmMLCNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
	b=p+kNKSJ3HBxAySB0NTo3pUMe8EU4CFhcsLZAS9VjRwr1x+JDWl7qyaPnJr26SH5LhnFM
	 gbuqulIBi8bxv7HhznyK0RlK6lblpJvSucCGdD3RDPYEa4kDL7cB0VDnibU4Ei1/6+89D
	 /6fYIuKO1DrvY7ri7ICKNH/01QDVCuKnaT+Rn3JY8PTnDbCe1bUntlSvOKzzY9nKBSvqA
	 W038bcjcTsG92higJj0URyTaMzGZiFIqJdxvZKgF/N4kcfjLHtz+XmOHoL9l+CcUiOblT
	 OiG4Tum2c/T7hh6WmPN6cgSwJx7WfE2LAxs196iI79jqJgKJZcyHcRINiWUyiqUDGtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3B5606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VpmSsZjZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so62698635e9.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811489; x=1799416289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=VpmSsZjZAtIuYwHHSmTSCP6UliE1nmH6IwPg/Jqy3WjVogqcNp/BjDdWxb1ZvILLME
         hPxN1iay+bhGgKgmFEe0QgTd4LecOenGChui31NckMS6icmCl9sIExSnD49wk5HDqfUs
         NlDTuvFomU+I1+b/14jhjaKzbhMQopUpse1T4/6nbWIFI6vFSMesB+fWNy8RxU3vQ45z
         YMWiZy4a+VK+1ezPc4PGQkznwBPjN2FFMrcLf/heSmqKKflP1eNARByHU+9g6qyAiww6
         /0BNkim+zHEPbDSHGD6hP3vGCtLEt6is/Y9wU7n0UQZ4sNmXmVK/EByzceF3VcVtuIE6
         Pufg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811489; x=1799416289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YpplBNsu/MmqrQLoV0WowJJbOS6s/kV+RgE+J5nfDTA=;
        b=xjYkTpG3QlyP46EwepuQvjKnJgiRkJGNkpkt9psUXyQTxgzPclJnkWw+1dmLaDE9sF
         Ee5aeGyWZ0UGDeB2cGi9tlyP5k11LcFDqPNLAFCDHcHEYOsT8UsP09rStXN59dPsL2d4
         MbDeaYyeqLgzuoShkF/xDCI75sTClLfR/G7VpDW1RGi145GKGF4stNw4ggU9/vFzXXT2
         8rU7FdqAczuM1UGSYg6iI+qIFoY4OEWc7IfzsnWaP14PUBlHYLZJOotSnplwBS7lVlmo
         ASDSrO5Nfm0jprzwtqcM1QlOQ2iad62jrV6iqONigTNnnMZjIQ8dzteX8/f+rKrj22nO
         ZAdg==
X-Gm-Message-State: AB4q+uGgW8rogGJwq+qPE3teCwMsfampw+WuOWO/2Ub0tOMaRhREQlvf
	+DV9TZWfpJKoxR7RH+rtFy9P8/DOInieqRQfWJL2dY5l9fKEthCzfS1S
X-Gm-Gg: AZFdTZeQzLWDxwT5B0IKVoGFlCzYS+o7uCIjczbdNw5+8xCX3NCRUtTtBjd9tr2bMnB
	Fgsn8Qvfxn1LWj/0B4/VcpcLk5m+n2yvGvhipB3CH8RhRSDriGMotdXqfaONG3gXkvctNcVRbXy
	NorFhCEd/6LKQl/T0a7Vp2lgOyBgLOgEi6/DiOJI/L8ME3+cGe5nBdL3BRZqBme47RZYg8nDyQp
	SQFOnhkCZxuJe3xpTle1Nj1+Bi7CQAFrCihIclxpsx4E2RA3aJfIGx6E4WejfXrHI8DHJQFV9MO
	jXuPnBcNuEteDvfcQu1i536OGN9RyAQDOFsNAlvXHHvIGp93b4TYnY17b1XDVEZhhA4owlFs1vR
	+4zZjvct5D+0lQ+b0EBHLBNYwxW7xVeDkMY7qpnZm1dilZ8j0wK7/rdHP7rvxnupSFhWqI10/gE
	jJd1tlpuLJ5odtyiKPFsEfnGS7oYgDLeh2R4NHLiQU/twVoAAGtI9tltGXRwOWWrdjP+h8UGnwt
	aKc4aX+iQjCvCz5cEIt5lZVxEh7dy4j3w3pbBLfrx1VfaGf1T2lrkE//vB/dRz8hhfJ0fZbZFu9
	PhyEfPt7wi7c3yKlnsXaRgRbh3UK7p1O28BbYD2Uj/2jhKWk/w==
X-Received: by 2002:a05:600c:4690:b0:4bd:bae4:b9cc with SMTP id 5b1f17b1804b1-4bdcf8ab6c0mr536107255e9.13.1798811489418;
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:29 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: stable@vger.kernel.org,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 1/2] veth: clear stale skb metadata after native XDP
Date: Fri,  1 Jan 2027 16:44:21 +0300
Message-ID: <20270101135056.525311-2-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101135056.525311-1-omermetekaya0@gmail.com>
References: <20270101135056.525311-1-omermetekaya0@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

veth_xdp_rcv_skb() only calls skb_metadata_set() when the XDP program
leaves metadata behind. An skb that already carries metadata, for example
one redirected from another veth by tc, keeps the old meta_len even when
this program moved xdp->data or dropped the metadata.

skb->data_meta then points in front of the metadata area. tc programs read
unrelated headroom, and GRO compares it.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN: tc
redirect of an skb with 200 bytes of metadata into a veth whose XDP
program moves the head. data - data_meta seen by tc was 200 before and is
0 after the change.

Fixes: 948d4f214fde ("veth: Add driver XDP")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 drivers/net/veth.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 482100bce..62017adf8 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -838,8 +838,8 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 	struct bpf_prog *xdp_prog;
 	struct veth_xdp_buff vxbuf;
 	struct xdp_buff *xdp = &vxbuf.xdp;
-	u32 act, metalen;
 	int off;
+	u32 act;
 
 	skb_prepare_for_gro(skb);
 
@@ -928,9 +928,7 @@ static struct sk_buff *veth_xdp_rcv_skb(struct veth_rq *rq,
 
 	skb->protocol = eth_type_trans(skb, rq->dev);
 
-	metalen = xdp->data - xdp->data_meta;
-	if (metalen)
-		skb_metadata_set(skb, metalen);
+	skb_metadata_set(skb, xdp->data - xdp->data_meta);
 out:
 	return skb;
 drop:
-- 
2.43.0

