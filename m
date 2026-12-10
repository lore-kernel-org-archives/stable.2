Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916689;
	b=HJ26evTgpYA4RgcL/m6DDJh+fyvK7j2Y5F2ixmout5M7CZMKpaQk8HJMPAvovMK5mshl
	 WtksuVxurQqFANU9tC8k27aPMNJBUX1CZnUERvqfcHL1HeGv3XxyFAwdQVtZYM48atmGp
	 29cjl3abflOZmPo2dnVh9Q0ai86VtQsmm5X8w2rNhLkPEgJrDZQvC7Uz3QYeSNilarzSw
	 n6uq1i/cMQYp09P6SfMfZ0pnOAwDf0As6mFSD6B2Ir/5BStYauXpdWiCFMwaOFhHyLyTd
	 P2uc6FUKDT5em1hYaPth//0q3WBdZ9bDQkVlaiJ/s7EE/ScanqfK6ezTTbiS+CaEs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nxv9iliwfFY/doa0AyoHSF97T9C/q8phRY3DEWZ5z/4=;
	b=nPamHRPBsnJssbA4DmKLCsMMeYrUNS7msEc307Fbxt5Bxcbj3+Rtzt0qIzZFrKqkDw97
	 Mq/HoH01gg9+Z45iYRh71eU9mrn0ymghadxM/Vxjr7tHLfWBjpLRkXfpsuq9DubomO+Wp
	 g08V3N2VP7POgoyxKVxOT4ttPtXzVDPUde0149Ru7mU3drGdqk+0s9D5324zaP0ONfyhm
	 olAMo1qTwlQEfc30+2l2xuzc1ZOOig6RiJdQYyxwROdCtfYEvF9AAB1xevNgQNmapX8hN
	 hZwORNbuSXrZ0GPoK0Cz9TI1zPEGsPzbz//RRf7TTux/U4ZcClKU0DdrIWzd8m0OYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YidlNx1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB47606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YidlNx1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDBF81F00936;
	Thu, 10 Dec 2026 15:31:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916689;
	bh=Nxv9iliwfFY/doa0AyoHSF97T9C/q8phRY3DEWZ5z/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YidlNx1+ZA9HvR5VtiKy0YONYc6cpfIYoYJaSPv9YjkC/kTU9lJeynSUiDN4fOn7Y
	 TEt1b6u+QJkQEs3KpSxnlK18KgeD4bCTOGLgVGcJFSzgloyvIy3RnKda6zRtZ074DS
	 zQwuVa/J16RVcT92M5TuqPUKVnxkqTFlBbD80uxMDaSqMXPEBGZZYdCgixcO++4P4a
	 tnDB4hMSRy0mKaomv8/QXBxBBPDAffB5eukZE0joou6wM6rIpjXciAww8gp5ykGaHF
	 w3voNhHSk6zVh14I77p+Vq6RSHVA1euHWNS9wOZaVSLGm+jnA5zbplkjK8CaVDaBMP
	 l5QsqHtpl5YUg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiling Zou <zhilinz@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] xfrm: ipcomp: account full fragment pages in truesize
Date: Thu, 10 Dec 2026 10:31:27 -0500
Message-ID: <20261210153103.3420474-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121034-snowsuit-nautical-3d05@gregkh>
References: <2026121034-snowsuit-nautical-3d05@gregkh>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

[ Upstream commit 66a8ea84d849423c832910f3be3cabe1f2dd0d56 ]

ipcomp_post_acomp() allocates order-0 pages for decompressed skb
fragments, but on input charges truesize by the decompressed byte count.
When the output ends partway through a page, the unused tail of its final
page is not accounted to the receiving socket. Repeated IPComp packets
can therefore retain more memory than the socket receive-memory limits
charge.

Round the decompressed length up to page size when charging input skb
truesize, matching the pages attached to the skb. Leave output accounting
unchanged.

Fixes: 7d7e5a60c62e ("ipsec: ipcomp - Decompress into frags if necessary")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Link: https://bugtracker.nebusec.ai/f/13830
Assisted-by: LLM
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
[ sashal: Replaced the single PAGE_ALIGN(dlen) charge in ipcomp_post_acomp() with a per-fragment PAGE_SIZE charge in ipcomp_decompress(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_ipcomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index f2e70e918f114..edeaf91a660cf 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -81,7 +81,7 @@ static int ipcomp_decompress(struct xfrm_state *x, struct sk_buff *skb)
 		skb_frag_fill_page_desc(frag, page, 0, len);
 		memcpy(skb_frag_address(frag), scratch, len);
 
-		skb->truesize += len;
+		skb->truesize += PAGE_SIZE;
 		skb->data_len += len;
 		skb->len += len;
 
-- 
2.53.0

