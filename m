Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671256;
	b=fxgatdm00qzYWUv0GkQyIeRfneaD2GFpsw6bNoSMeZ1xOIZt1B2OndtD0JpCs7VQYtiR
	 o4UlIhKRBYWbJNwTFFK02/pIRGRp1QCbMSmyelJb4mWgwicnoJCTSBY3GvgZQpaoZbglj
	 DLxKeIxnw3qbYvcgTuof5quu+OA2FN2zv3JzNJdbzhd/u7dT/GDarpyyo7vteRNMXFyhW
	 UF2kUpgovrn7hBjj0q9eQrMkg/PJvHaZ2G4UVdzE1Y2qPtwm9r9IVUK4TA3DbYE+Vlk/3
	 YoF6jJJY36EVv/FYvx/fZJkhpmJkrrRvZvpNu2IvLmz/DIUrKcvITeRybzGD047SJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
	b=XIw5H1zzd50ht7SBDUoC3zDxGaIpVZcNtAEq/o/AUwVn30jZ4JUFpYRwyhcrkoHSwtUu
	 LqHEtG+PoS1UKWkUHPa0P/xIJ9UsyV4587APl62b43Ji/W1+MDmCqVv/TH43MxUswPe7x
	 lB5p/GTNcnUoNPi09VNnaa8iyOTgFdajDuYlllirQ+XEYeD6IoefGm3GmndHHsMt4JGBG
	 rPA1cH0LyzdDCO0ABvrzunjvK1GA90jc1iPeeLrvbdafXjrtGRsDsfTTLCECZBkseb+mK
	 aWoTaQqWESMC1IgeAo44pPtJiNke9iq3xZg3RCd9X/KzZKAzk5jJ8cN0bs4ZsxB59Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1bMdL4t;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D47606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1bMdL4t
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so29187995e9.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671254; x=1797276054; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
        b=D1bMdL4t4uoy7lJ8gC+5yAwiVUpwktMFa6G7cJMfdUGJVaQ+3ObU7EqIHapLSF8E/9
         1DyTHj6Fx6M8CJXnTtqpEJuyCwXti1IXVRTbU6rdZUH4uSUdTNkKUbqhcvKlC31hKW8Q
         5Z0SbXzKnOasI4OdZKLN1EUMN1O4kR/IzEqtqHDBF6DBqglf+ZHjNaB8nx1ac7dB+IAU
         b5cwCTDt4s129VOU1p9zMW8asF/fG28KoR649UOIEbWoJutPe9A+GuwEvcmNUUxQzjsj
         BEQmsD99eRgbZdRBDVoCLbzgCsU0BLrk6KwDHc/9Ta1RACu2ToKSJ1WTj9KPMKPLbhaP
         mH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671254; x=1797276054;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fCyGNwIi6hfoo48anNDCrfojCcck3vCNFTR6z37QoEY=;
        b=NFGvogxFyLL82kwaAvOZcvjz2FGcVTxyHawD31yQHusKqvYtYVG2v31unsXEYAxQ4A
         DjpxtwzzEK6KbRmY7LGzfUAR66zbmLJlC/MSaGVziVW3KSKFO1HEJlYjs4DOI4Li+phu
         L0JqNbQCGolVWZHgK9NmWKtWkzyptbYA7thus7OAaiW7g0/PnEdrEvpmfv8U/bAsl+n8
         X8Tl20nVxQHJWJHIjygIE2i8xLQwOSxrr89BdaZFN+l2M/EXJnAPmFYzkcq8PHI801UR
         /3hQA1bu8nwSvuZuuIBhNjwQlF7yT8hlXLPIMyUnjY0MX9T2wqAVEOjthzetSmdsl3bg
         +GCQ==
X-Forwarded-Encrypted: i=1; AL+hErFbhZ1olYL+Kr8gvQhvfteX8BRafRO87Wa0rUir6GqIwLTCqOlBet8FGmI1oQIGCEXkAb2MGoI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6Znqj648R1xh2SfjvAHXPWSFVlMmmB9M9hh0ow6fqSIqaL2aa
	Ris3MNc+jPBa8K3W4VZV8sYf5CZgsZgfhpsriHgCNZ35HUMI2Jx9QL/a
X-Gm-Gg: AZFdTZfwEuME6i16f1dvn/hIYiv9bwsG4ouzvMiw+QcnzYQa0WZH8fXCEu24/hF1VoT
	QVnybpVw4VORpE80mf+wIt0xDuBwevv29opVnQcyXwjPGvw7l5bKYzqp+uhPyZERi3qNF8ibwwz
	WXBBiIuwXlSsTONKe91Sk3vyjD6mGBGNNSfW6pxw6Vb/SnZ2TCH46FAoMkmZ1D5ivtxZ/EGq7Q0
	jCbJ9vP43TDUfRtacxD5iatF49U1YSRL8Vi/prFRKLr9ovdlcrsU57LbfIOsiJnMzMB05QGptND
	vRi9R7ifPqFjZZ9XLr1yW4dVP22Dtj9Xk0XLjHTeb75hh6uz1nUEWmxgI7TEncS7umUt+vrrDsP
	hdSZ/5Zshdm9xky3bWhf+VYGpBCQTzHxjr5Kxwf2Y83RhfwSZyDC7HFMHN3b8+cbAQUJ3TxnseE
	oVqI15g8qIJgtmcfOS2e5cbvcvES5VaA7scpabUl3BpBIq73vIfCqLFe0J6UgNb40WdcP8UrjTj
	OARW924bVDviYERbNe313oZ9+7LeL2eElI5jNZs4GyYdEAD8RhfysTwSFtNLBwGQsDw7NKYKuKn
	7smKCcLcYpg+p8b7YLkSXhXaIWKwcJZt3n8AqBwGFJesQiHfhqo=
X-Received: by 2002:a05:600c:8b67:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbeb8d3704mr247489445e9.22.1796671254331;
        Mon, 07 Dec 2026 11:20:54 -0800 (PST)
Received: from EVA.localdomain ([88.247.131.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc074551d8sm3203925e9.4.2026.12.07.11.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:20:53 -0800 (PST)
From: Sergey Pavlov <spavlov@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>, Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>, netfilter-devel@vger.kernel.org, coreteam@netfilter.org, stable@vger.kernel.org
Subject: [PATCH nf] netfilter: nf_conntrack: set IP6CB->nhoff after IPv6 reassembly
Date: Mon, 07 Dec 2026 22:20:49 +0300
Message-ID: <179666957685.1368136.9488083205276593049.nf-ctfrag6-nhoff-patch@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Since commit 951dbc8ac714b04c ("[IPV6]: Move nextheader offset to the
IP6CB") IPv6 local delivery takes the type of the next header from
skb_network_header(skb)[IP6CB(skb)->nhoff], and ip6_frag_reasm() stores
the offset of the byte it patches for a reassembled datagram.
nf_ct_frag6_reasm() was not updated: it removes the Fragment header and
leaves the offset at the nexthdr field of the IPv6 header.

Delivery then takes the header type from the first header of the
unfragmentable part while it parses from the place the Fragment header
occupied, so a reassembled datagram that carries an extension header
before its Fragment header is parsed with the wrong header type, and
conntrack and the netfilter hooks have looked at a different transport
header.  A legitimate [Destination Options][Fragment][UDP] datagram is
dropped by delivery instead of being delivered.

Use the offset conntrack recorded for the first fragment, as
ip6_frag_reasm() does.

Found by running fragmented datagrams that carry an extension header
before the Fragment header through a conntrack ruleset, and by comparing
nf_ct_frag6_reasm() with ip6_frag_reasm().  Tested in qemu/KVM guests on
v6.18.65 and on a 5.15.193-based tree, with and without this line: with
it such a datagram is delivered with the header chain that was sent.
The function is the same in mainline v7.4-rc6, where this line was not
built or run.

Fixes: 951dbc8ac714b04c ("[IPV6]: Move nextheader offset to the IP6CB")
Cc: stable@vger.kernel.org
Assisted-by: OpenCode:GLM-5.4
Signed-off-by: Sergey Pavlov <spavlov@gmail.com>

---
 net/ipv6/netfilter/nf_conntrack_reasm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/netfilter/nf_conntrack_reasm.c b/net/ipv6/netfilter/nf_conntrack_reasm.c
index f25ff2a..708dbec 100644
--- a/net/ipv6/netfilter/nf_conntrack_reasm.c
+++ b/net/ipv6/netfilter/nf_conntrack_reasm.c
@@ -363,6 +363,7 @@ static int nf_ct_frag6_reasm(struct frag_queue *fq, struct sk_buff *skb,
 	skb->dev = dev;
 	ipv6_hdr(skb)->payload_len = htons(payload_len);
 	ipv6_change_dsfield(ipv6_hdr(skb), 0xff, ecn);
+	IP6CB(skb)->nhoff = fq->nhoffset;
 	IP6CB(skb)->frag_max_size = sizeof(struct ipv6hdr) + fq->q.max_size;
 	IP6CB(skb)->flags |= IP6SKB_FRAGMENTED;
 
-- 
2.25.1

