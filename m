Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917029;
	b=o/JdRn1uPO1CGQZwKhtfeQgdJmybgBsRCw3w0uWnuuS4LXimo/FOTDyJWM9MelsVOCWA
	 3Vh3BWMjpeWm1uB3/vvARD1Ms11/Q8Cwn8oBzT3wbB/PePxp+cAZFywAdEy99tzNVeXW0
	 xXoRRs4X8hvM4vKgFGQK82Ph6gLSyAVJD64cPOAp2pU8NWbT2CEz4r3BGk6N587UV/ucS
	 0lDJFIxeqEfMoW5sCco4g/dRrKHjW0819zjBEBp8t2z+AkUAUC3YEKN6kghUUIVatzERL
	 QFxx2Bz270BQ4TFH8nxJxA9ZZkg9mS/r+YZ0pWC8bfEE77vidAUGivn8JmvlDMZKJuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AwsN5bpfW6uoT2A91lo0JN2uOfhh7vyDPRXN9klK4zw=;
	b=m6/tqqELHdz4gpfkjPHYBCd0FT6EWblx/cR7u9AdD3FTUiGrcqbSXnJ3E75dCc4UNltA
	 nXfgO8XerOINMr6PKUN23sw4MBMI+fsi6JlXY+EnsbG/WnG60tFNUkrvpbpJYcw6tG5sH
	 IFZFPyd4oxt3QXCvg12tpD1fCSxBHd1omKHMRMUK4VBZDmVwuxp6Pd3FyVb7L3AEAAvvl
	 fGlEoH4Ar1xA/rFdzfKawGGV0D+2V4I7tDY5YeECOK99Ux5Zh6Apnbb/zwuMJwlSR9OC4
	 TTrPYEaM5USmoMnskFHbMaZWxzKhKCNcmS1dAeSNGptEPdqTwm2C6IqOSbWwVb/JuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcdQqULl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09254606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcdQqULl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377C51F00A07;
	Thu, 10 Dec 2026 15:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917028;
	bh=AwsN5bpfW6uoT2A91lo0JN2uOfhh7vyDPRXN9klK4zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dcdQqULlItFdwgTLBFVmPcGU8jA3HCL8JZI7ZyZbXDaYVNumX94Jfm2RRjXEpyhK1
	 yv3kS1AXnBTnBviRPt+5ObL1P+t511EI2LSFllOhQ6aoT03RjWbquglLUggte/ghhX
	 LA9/ftJR1c11gbuGJ+xlwyKnulK66mfCHr3RTRc7hVIy/zFSw0J1vSYlb6Y/EvHlBp
	 Oj8YSPr5IsUYM2f2BWkaexHypxhnFIUjOzjC+/WYBqG0S+zrcET+Apf9Zs+jEnnebz
	 3bAgGXMKBXiWD0Y5Z9txGXB7vcju0x3zHwyKHzYTvuLJ57yt2zvTBDEadWUmTw5JKO
	 cC+V2L3YWbq9w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiling Zou <zhilinz@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] xfrm: ipcomp: account full fragment pages in truesize
Date: Thu, 10 Dec 2026 10:37:07 -0500
Message-ID: <20261210153644.3479426-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121034-congenial-obituary-eb49@gregkh>
References: <2026121034-congenial-obituary-eb49@gregkh>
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
[ sashal: Replaced the single PAGE_ALIGN(dlen) charge in ipcomp_post_acomp() with a PAGE_SIZE charge per fragment in ipcomp_decompress(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_ipcomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index 7471f22a08ad2..2e09674cd0e6f 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -84,7 +84,7 @@ static int ipcomp_decompress(struct xfrm_state *x, struct sk_buff *skb)
 		skb_frag_size_set(frag, len);
 		memcpy(skb_frag_address(frag), scratch, len);
 
-		skb->truesize += len;
+		skb->truesize += PAGE_SIZE;
 		skb->data_len += len;
 		skb->len += len;
 
-- 
2.53.0

