Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916454;
	b=45jr59zmQLAAn6wWq+5WgHnv7GghHtNWhqE2QLTm+tok/SQ5J64qpiP74j7ZPrmynMkH
	 H3yaHLCLDTNQ7WMOupbgM/JT7w0hpC5AtTaH7YERcnz4ewpyZzseEV7+34S6kJSjkFJba
	 Yq1EVCpCJnb+p9dVudTC3fxSC0V05Ksb1WB5VqkyGA5NKDlAH7lgRcTow8pW+s6TSaTUC
	 zy4uwE5uH1VBBkPo8+GEr9P/GL0j8CZS+/RzzrRcD+z7EJ8hEnV+Q82EMvxzgavS8cjdA
	 meNQHNNINzcZzYz+UcJQ3y5fr0EhQX19fqP7HvsXPVgXmAjU0rNDJrIp6plJuYaFjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CicBCQ8dFIBl2/JMnf2utljorfiEVOytyNoJrCZSAro=;
	b=DLZHhacnxEvgqvrRs+uiu2MuYCN+1L4dK7HOeuGKHuXpl8fHUsFV/RSDQCIYIN0dUVyo
	 pzFKXX9aFg1MvlcMOMjemHaPvH+jSK4Cxp1pX6eAlbj/nbw7Ana448ikXJFdRqglQGZmG
	 qBh3P80JGaWuI8pB/Iq30bZw663xkiq3sBFBQd9M3syX3SSPpip0/W1prjBhkk6gfOseo
	 QUzD5c+YmzaXdkjWQhHZ9pn4E9lIXOW+uZrVn3xl9dlT9/PtPRBzSEgdwwSnWE1NkTnW/
	 d8Ola2+AFyKI56b6ss+gd5PuAGros4CLMYxYVSFBdExErrP73EEfP/zqu1aCy2ajNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HakT/xfk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775C9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HakT/xfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 629891F0092B;
	Thu, 10 Dec 2026 15:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916454;
	bh=CicBCQ8dFIBl2/JMnf2utljorfiEVOytyNoJrCZSAro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HakT/xfk33YEOdzZIpV3NanX1SUGZK7YFB9fo0iO1pdhWgbEnD3NIoV0iwuFSx47h
	 Xxnrl42iHzNMPFVALQFwcvfHXHyQwAKcklJwUcK7Mnd4M5W66I3P830pr9Us+3bxqT
	 vhZWMV4z+RWEv65tGpy7LnY1VOnfaP6S8gqmrHU3BjabajPAko8AzMwVzLmhzrwQWf
	 GphOxQwl/gN4c76CI+1zOPkwGM/empvsp/mFxlD36zI4oES2hTYQkjyrTq11oTiQzi
	 uigNW81hNPJPnI4KQsRlMAjeUer9eFzH1WaWNJt+hDxZxwGkSaZmd/4N2Q63kQhDvn
	 T1kLSDUP/BmOA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiling Zou <zhilinz@nebusec.ai>,
	Vega <vega@nebusec.ai>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] xfrm: ipcomp: account full fragment pages in truesize
Date: Thu, 10 Dec 2026 10:27:32 -0500
Message-ID: <20261210152710.3401384-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121033-upheaval-judiciary-9c5a@gregkh>
References: <2026121033-upheaval-judiciary-9c5a@gregkh>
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
[ sashal: Replaced total fragment length rounding in ipcomp_post_acomp() with a PAGE_SIZE charge per allocated page in ipcomp_decompress(). ]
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

