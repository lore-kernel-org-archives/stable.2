Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811494;
	b=ncFXg6T/1c5NvkwU0Lwp08opgY7oKekGtknmafweHubtjQzUq34CEFfge8mrhR/JtNTd
	 FOs7/sOMsRhl2nQiBt6bOAQb58OaY1meJpkgxBR0QIg7rK0QI7ooSCalq0dbQqn6KKgBO
	 +ItaKhN7ZmvDXiTu0epI0BK7sjCFJhcTHaPGXy+AYN3rjNpPeVXeu6psVdiIXgRopLnry
	 mm887ZYk5gc+a5lioxDuGj5vOpCzhJ0Ohq95dB0m+TDPhCk54Y3rYXx0900hHJ2SOLw7J
	 Rj2nGBGsBi08APOucUiuoN9E7l+Tp/Ou89KzWcN4Tq487VYfiOubDTY4s1yYKnbVKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
	b=PGurIptlvBvm1XBqNp0uC4lWXEFdbq2eNFct1pktd1pEg+DOZMRd8CIXc7We7LhglRcg
	 tYqXQy/6hphf9GKAFSVgCNpD9CzNeSk+Um+CHlniVTBm6qklKRZgfDuDiKo3A7m9Hvw1L
	 vSbONKNMkl1Jt9hTAIzysF/RxeODmUfw2gVnL/oP9864iFrTNM/NSOak34aToX/u1P7QY
	 2AyJizzghNkiwYnWY2uBH4favaQhjeZjol0NSsyKNdNngwLg33io+Y3+MYgWa+ILcc9Cy
	 R6s0HP9kmJkFQuSbIQGEWpBEEXytedAPMmY90j18I1CMliCBxPI9g0MCtPWTwXam4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3E606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A3E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCsMO76B
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so79440385e9.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 05:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811493; x=1799416293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=HCsMO76BuW0BskAJzVGOAT7KJPYFM6bRFpChjKi9YrDAcXRxrqeDdjoy4/PzGvJHXX
         1KqiL75ahj3DsPgyfUMT8UUwboUM//J8wKKSGI2VNeyav63pR7TGZPEqqMp1JewizW4D
         kdmnrGDpbvcS4AFRmEw8tUSrN8Xcmbns6oR0wymHNgiZNzu7TkiOiEMuHvVyEEvp695h
         ZqNqDDPrww6z83qb9u/+dfxevtXioTjsp9pZbgodyH10xiT2FmmwTklSmOqYvx8t3vIS
         Cz8Vt5RhpQlTTjZ7kNpt05f9NC/2gy6PfFdUcAtgMSbDVlCYxSSXH268tlqZGwo477iH
         TR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811493; x=1799416293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gjHLGtIo2IFLralsI2KQ+vp8yCB2WPDuIaeNaSNlD0=;
        b=ZR+zBj2QXJ1JtyBCBHBJ9HwaGD/HNiMeC9pPI1ubcUukNRTDDDe64zBNbixWCEkFZU
         hzkNwTQkKiCX4jb0PVdgMTA5/vl0PqVCT7uSOxKipWN8GOo/mnao12F7tUvJydoReJmH
         aw5RsHvtv/KTvx6UW0veKARoDnZsSyUIgRcgNGQ0mRrf9FZ5m4FTnRHgRckZCFp2c9aC
         yCt0gfviL/i3yA0cJzyEMxg9isZLsScG9EpUgsQ/tLIQMW78epcTJwxrB4HNHB5kB1Dk
         eI9zr/Jj3CZZhjE3k9LC0bUCxRnRGqTAucPOrtHwoW9rH1nmxhO/sYly1B7WOFRsjSJ5
         S76g==
X-Gm-Message-State: AB4q+uEufiiKxuqwwQoUpaUVQ90ZdVr4Xi3tcteelbIRTRpkJ4HaBZxj
	88NNPQ0ck+6YwQgeRt/lkEZeLWUUTK0S6eaM1JxtCll5+L3btlB/J2K3
X-Gm-Gg: AZFdTZcwY7YhX6nncESmzKnZvp2yZ4HpPa4A1E/jJcQ6yjrzHMoIAzKEPQCf6/UN9H/
	LHYbZVLWSMd/NWnqwyxBo87fLkHw3xFkZqO0zTYPps5lxEqAthiCxVOeawxBtpJ8rFX8cm8y+KB
	ROAEKXdMzhbK6o6m1cKTHcN3raz6SVohd2/zYvRGee2tGjfJUcx03lrgV/wx3UnGEb2p18TZ/v2
	vO9voOlJ3w6Aj2UUmA1AqjzsFWVSX/wxMZ0RE5wLjvaiYMQJwCn1/Vo5q4XA36GY0WdG4omoiRy
	qmS+G2iCz22B62zct7YxeTX8oVhnZCaCxaLb6nmYALo0vvsOtOyQc2oXu1xB2fR6s1WIED7NAtG
	M6Pi5d5hZGq6kSht0NRGlaR5dJEJFpGpSDv9/CFOz05/6xlQUEJ7u5C3zzPm+I3KEV5VC93RZq7
	CqsSw7/Mnd3wiSG6uT5Qpjsm4pNm6IX2gO5LgWHcLtbFNlee4OXWM1Dj1ROco+cDyzQ09DQB2OX
	8H5OfvnzYcYGyuV6Z03aTAZtFVfx6dzl5hZ8ie/Mmr9ZsrIB3ytHMLPwxUjHtPVaaMOt+2y/wa1
	WOtwgTAD2/W1CsNyYpPHYWe0uVtAMQq5lYKZpHdK1spy7fl6ng==
X-Received: by 2002:a05:600c:4e08:b0:4bd:8168:edab with SMTP id 5b1f17b1804b1-4bdcf891506mr498118695e9.6.1798811492738;
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:32 -0800 (PST)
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
Subject: [PATCH net 2/2] net: clear stale skb metadata after generic XDP
Date: Fri,  1 Jan 2027 16:44:22 +0300
Message-ID: <20270101135056.525311-3-omermetekaya0@gmail.com>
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

bpf_prog_run_generic_xdp() only calls skb_metadata_set() when the program
leaves metadata behind. An skb that already carries metadata, for example
from native XDP on the lower device, keeps the old meta_len on XDP_PASS
even when this program moved xdp->data or dropped the metadata.

skb->data_meta then covers unrelated headroom for tc programs and GRO.

Set the length unconditionally.

Found by Sashiko. Tested in QEMU with KASAN:
native XDP on veth adds 200 bytes of metadata and generic XDP on a macvlan
above it moves the head. data - data_meta seen by tc on the macvlan was
200 before and is 0 after the change.

Fixes: de8f3a83b0a0 ("bpf: add meta pointer for direct access")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
 net/core/dev.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e41..0f741e3fd 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5714,8 +5714,8 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 	u32 mac_len, frame_sz;
 	__be16 orig_eth_type;
 	struct ethhdr *eth;
-	u32 metalen, act;
 	int off;
+	u32 act;
 
 	/* The XDP program wants to see the packet starting at the MAC
 	 * header.
@@ -5802,9 +5802,7 @@ u32 bpf_prog_run_generic_xdp(struct sk_buff *skb, struct xdp_buff *xdp,
 		__skb_push(skb, mac_len);
 		break;
 	case XDP_PASS:
-		metalen = xdp->data - xdp->data_meta;
-		if (metalen)
-			skb_metadata_set(skb, metalen);
+		skb_metadata_set(skb, xdp->data - xdp->data_meta);
 		break;
 	}
 
-- 
2.43.0

