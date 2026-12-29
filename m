Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528826;
	b=sUSmg5F2+w8SomFiCryc6iHHyTGitjLiCS+vgztNDkOWVPdgqVKW0p/SKqzI3EZ7opLL
	 NwFm+bycMqX+pdFkb4IqimG7h+aBtMaMQkl9X1kw4QEowyeqqWo785qmVQUFq8IM7ulx0
	 Bzu54Lnt38iipvFQ2DX/10mFfQWEtb66y1l33x2ymJM7V33SoM4K5wQcvVaM8QLzkNzxK
	 TqCz0/VzmAlzG1v/cMPfOLXJjFKqltXTUmzxyYN++H9dOAvuAdRrQNLxI33OAalt5j/00
	 1zjD+nwIFHiCJ/kUEJdNRRACar+uvnSzjSjeKC89sQRzrkH5uwCDb1SijCugotCnXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
	b=rgnog9csl9kwiSxVIxN/nkf1ZUjtKPjGqjjqttR3jkPahlKJ34tfBUdJOvPfiSi2fB2H
	 rP6Eq5ywS1f30iPTeRyBqYsJyfsbpcR8sZyqy214B2drUR8t2tpnCeZVsp6bq1u9EkNZq
	 TE9S6VpyBCgvdII6T6s2sYlOwtJW3LdW+wwUJpqgx4yOCP6P+QzYW3xmq6olR0XFRB2bS
	 2W4pk1GtD5yaaFoUmrtJVRHtIzkCtOsIAjPGb0Y9zlGUOhcmby9R8djdgSzB3fTgq/b+B
	 RdS/etXzXwYQhQdjShrw4NG4DaDm61QDSEgdegotinrL3AZESdpdJ4jATqECd1/J8zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh84w7Je;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EF8606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EF8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh84w7Je
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so1069629a91.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528824; x=1799133624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=Gh84w7Jey/NnD/N9ZI6Kl7bI9mq7PSFwJKeSe5z+hY8o9b513l4Pf9aG3k9Sz3VvRc
         L+7rsMoqLdekb1zMVu6u8sMC/Xwlef9K+jl5RGw3ERRr5ttlEcvJckXdgJ9yHaPeT0tD
         /OXUSuRzNfsWq85nNB2WtEpkOqJ07rw8o1TJwkAeWZAcGBhQ8TU3zenFpg6AHVjVoXU1
         DTqchZAxESCkfHJQ4zesZDvnA0+ikloAm0NokhJyesC07fFTk9uGFydc1O9Tb6dGWUjH
         K21GGYZ3mNlhhOqGmcV38AZp/EL4jNQHBWB4OqFYz0XXw1spAaeSExJazTnhBCBTusmn
         4vjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528824; x=1799133624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ImyuW7nbfmS62Vw3KX9LfqKZAJyQPXNAuD5xiyvFKqc=;
        b=KIdd5ijf6/rDJQDl7ZR+oit2QzwjPu5MESgoguMxjXqfAUpxDUgI0YROrNdOYeUmsk
         qlUZfWUyBe7XZxC+7HQ/NnbXTutr28Ye3vixr1fkCMhoiniRlk70FG/C3NQbkWnd5MX+
         +yXwZsvrgZpew8Z2w8JH40i0KuV01tJGKzD7S6WtfWbUBa1lg8yni1E74yW1FsSCEQqP
         TD+K0LqE/7wOqElF3DJRE2YxX86G8sSJS1jaSNI7qgDoTIAvI4RpsFlV6yV1z4qnNEqL
         KwNo9evzvzoMd/WpvNOsE9rcc/ACDD4msAKmlsI6Fgp2z66OJYQFWZcbjKlVvPQn39KQ
         Z0cg==
X-Forwarded-Encrypted: i=1; AL+hErFgZkgyVdMAJkzYpnhCViVHRC73pUL9teVPjQSEFu+JTHkdzekoAKYtegKL/g7qrK4fi8OKKBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3SvtMUZ1u+HaCdwvjb/+qAX627fZhN6esrJ47XFRkT2PYYkBp
	40gMRcGU3TH4+2lfe8Ni3N2xY0NH10xXG6w7rq/CR2hAvqWwVfS14kNI
X-Gm-Gg: AZFdTZf7+voOFEGcidGRsW1R3vEpU1qLcvUzA6w32B1NHOjLO8LfNKC1k97KRdj8CaW
	HbHXcE5nsPbsMjGy8byJPYcYpTRZuMF2Xo0IX/7wa2uPzeARDavc+c3SDxu52I/w1OL7DkUtnxK
	YqYNcZ5XihQxtJlRdqZh7elZ4AhEC8U+4DnCunew0NO2ICUE2bTG9EIxd/B7fBMmpVvo/WEkLRJ
	NNt0WMjAhKdKy+LG6RB+OEUUq+YtngU7Uq/Fuvk8hv1pRK2jHdkWv/F/aXLSU7/oCigCUDJ0O02
	n/6De2DoCb+sSCPKhHj22rdb+ip/Osv7H4yq4xXi+QXrvxjodyZYXo0YTzmF4kDLXow6MoJvCQq
	z9UByyKZGkzvH1ioGLtM+MgWaZwfD2ZyHyM/FC8rVMLZKBmhVaQ1pOIF8ohF/5YBJWuGg1Zx5Qi
	j+ttJDgodX+WRKkBFcuwkLUwQgVjvKVU4mOewtaY9WWgNs91aDSwKDtPW1N0l2p2cKNl2cLyRjo
	7kU5eRCdCl30yfjTenG2mY5B8cggp4tTtY88uqplWNQd7JrKxQBLhw8/iwOEiwihdpMHDRHKOFN
	0FvC658MJWOagvO4mEMqalWVDq1dAcDyRKDYNS+8taXTa1iONcUCboeN3kuwktLWgQ==
X-Received: by 2002:a17:90b:4490:b0:3b8:b72f:440 with SMTP id 98e67ed59e1d1-3bbbb451434mr19067110a91.13.1798528824500;
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:24 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 1/5] xfrm: iptfs: drop the input device of queued packets
Date: Tue, 29 Dec 2026 16:20:09 +0900
Message-ID: <20261229072014.142-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

iptfs_output_collect() queues packets for the delay timer. skb->dev is
still the device that the packet came from, and nothing holds it. If the
device is deleted before the timer sends the packet, ip_output() passes the
freed net_device to the POSTROUTING hooks as the input device. NFQUEUE even
takes a reference to it:

  BUG: KASAN: use-after-free in nf_queue_entry_get_refs+0x1c2/0x540
  Write of size 4 at addr ff1100000783c5a8 by task swapper/1/0
   nf_queue_entry_get_refs+0x1c2/0x540
   nf_queue+0x673/0x17d0
   nf_hook_slow+0x134/0x1d0
   ip_output+0x1f6/0x280
   xfrm_output_resume+0x1d0d/0x5b40
   iptfs_delay_timer+0x11d7/0x29d0
   __hrtimer_run_queues+0x23e/0x540

With CONFIG_PCPU_DEV_REFCNT, this increments a per-CPU counter through a
pointer from the freed memory. An unprivileged user can do this in a user
and network namespace.

Clear skb->dev when the packet is queued. Data from packets of several
devices can end up in one IPTFS packet, so it has no meaningful input
device. IPTFS packets no longer match "iifname" in POSTROUTING.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/xfrm/xfrm_iptfs.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a182..58bcab8104a 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1929,6 +1929,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 			continue;
 		}
 
+		/* The device that the packet came from can go away while the
+		 * packet is queued. An IPTFS packet can have data from several
+		 * inner packets, so it does not have an input device.
+		 */
+		skb->dev = NULL;
+
 		/* Enqueue to send in tunnel */
 		ok = iptfs_enqueue(xtfs, skb);
 		if (!ok)
-- 
2.43.0

