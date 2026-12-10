Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896476;
	b=cAerVEpxPGYSz58E8ZEmti9YRYicomnskA/Fzh1ccIUG6B4mGBvMhOOfjIr3wh/5ukZe
	 UsUNoXl7fbS22r1Z260ajqBHMpgoOqsVWoR9ByCfnD4YT4yOlVkGCwSMHK0J5Evks1FiN
	 kDc2vNDRD7uG4FB/O+LTNGOcSCpv6daeSfWrMJBUKGjSPCxr6967IxMT0/CuUwBQwgqov
	 nJ48dS1+h5qD/SwulsFGRdosSeOb1kk5AU5DqY9Z+ap4YkmDNPL2+qI0Vch5TlS/Ixm/s
	 5a9RVsrS0ELGtoLAANSKCaoRoqxMoP17rbkPkpOfHLB8/wkPwvJ63scSKX+zixnArZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896476;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/53L0ZuMN8u5MXuXfqp+QhXIspbmkit5dC3204//aVc=;
	b=WrKXZYKe0asNpr7bsZ6qVU7YGuSyV6Y2+EOQVQRZ1ujjjNfGT1OYS3IT8+08HvnwQMOP
	 DYvLGR7Zy8PuCY2Yec97n2CLJ0xuthtCkUoRpUXVPIo0U9+b9hij3lshcoJYjs0IST13I
	 EFKNTIBj+jTnXVbGfdhamSQLoJ/kgzWkuX0u+2cBgPT5hpZoD4j6ynzytBpt1Djzmd6I6
	 DFiCLp6XWle6tr2leFeISnYjcH8lMg4jT6ZB9MgKtVPJ4A2nqRBDYJeCGWpq2up/pEhk8
	 vXdWMDQAJGFHp0XUcHBOv40vS8Fp/XVczdjdKjvdKfCwPLY+MHQNQCTEIngGFoq41gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qDVgWTWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC932606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qDVgWTWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5CDC1F00936;
	Thu, 10 Dec 2026 09:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896476;
	bh=/53L0ZuMN8u5MXuXfqp+QhXIspbmkit5dC3204//aVc=;
	h=Subject:To:Cc:From:Date;
	b=qDVgWTWSfBwVsCCIsluNNxDbt9fq6k9UCXw+xXVcI5b+IJRelYriHW3J4unh7wAl+
	 Z+Ka9w7pce35EYH42XCHWe0DgLN6JiFlTOsM2yfnlzRM51PFUpfNHs083/zGsgiWt2
	 lT5Sps9DmNyKTWvqMEqvjNsBMFko8vW/SHT3XRqw=
Subject: FAILED: patch "[PATCH] xfrm: ipcomp: account full fragment pages in truesize" failed to apply to 6.12-stable tree
To: zhilinz@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:54:33 +0100
Message-ID: <2026121033-upheaval-judiciary-9c5a@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 66a8ea84d849423c832910f3be3cabe1f2dd0d56
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121033-upheaval-judiciary-9c5a@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 66a8ea84d849423c832910f3be3cabe1f2dd0d56 Mon Sep 17 00:00:00 2001
From: Zhiling Zou <zhilinz@nebusec.ai>
Date: Fri, 23 Oct 2026 02:32:17 +0800
Subject: [PATCH] xfrm: ipcomp: account full fragment pages in truesize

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

diff --git a/net/xfrm/xfrm_ipcomp.c b/net/xfrm/xfrm_ipcomp.c
index 671d48f8c937..c2cc88c8c360 100644
--- a/net/xfrm/xfrm_ipcomp.c
+++ b/net/xfrm/xfrm_ipcomp.c
@@ -67,7 +67,7 @@ static int ipcomp_post_acomp(struct sk_buff *skb, int err, int hlen)
 
 	/* Only update truesize on input. */
 	if (!hlen)
-		skb->truesize += dlen;
+		skb->truesize += PAGE_ALIGN(dlen);
 	skb->data_len = dlen;
 	skb->len += dlen;
 

