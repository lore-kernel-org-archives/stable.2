Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896484;
	b=ak4btsBxj5F6/y2nEdH6KRWAgouepefOA4kSY6jX6Gq1aDAypKGcWR7ihU8klDXMQ4oJ
	 mk/3fONdAQQhbrvmenYt35CTrCI5NF+fl3HtYa0aRssjEJnziPCzav0c44wgledWuelDQ
	 WWSIFyiHmo2slqTKnO5NWUdoEQ7i4/HrX3JkHz2apeFHMX4iuwnA8EoV5FYiZYST1fmmJ
	 6qlkMxK9qvDFFMShHnBzizOXjOlcXmn4khq9bwe8FtMUeLTL1aFv2QjG8NQi4rRY4rHTU
	 QabnybNDdbwYN3bmVlmlyyr+GftWCMqe3zGVGRuLmyDOtwCh/GRG0itnIBAPFrSF3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896484;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ci85z28mxZweIDVZlV2fFVt/aR+92RAy4P0ZfKf6t3M=;
	b=bADVihBLvqgdliDdXRjrI4B8EcuJiI9VGOC1f/L0Z+FRKgge4XsZgTuES8K1HynsEkP/
	 aj/3WcHET3ZOsS2yW9q10ikt6WOEChE+3dlH/2WwGfSE7eJ3VnPp27A44mAXQWs6Ehd+j
	 +Kg340ADATPyrnPFijBpESCXy6YuW5aQNf0WGqU3ikPDE7517D+ZM1BnGcg7BEhHl43Iq
	 wru5Q6gs+qMRQSgjxfWQJ47vRXWhyvsqk3IxQQoU1QR2KvQy8WMnszq9XSsIE52Qp9P9a
	 QijiebnjN0sJ1sNHGlA61r2XGlDZJ2xbuMrOalakcjEtWnpo7H+bWu6wBtvoXoBeDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pncp3GyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C0B606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pncp3GyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 138BD1F0092B;
	Thu, 10 Dec 2026 09:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896484;
	bh=Ci85z28mxZweIDVZlV2fFVt/aR+92RAy4P0ZfKf6t3M=;
	h=Subject:To:Cc:From:Date;
	b=Pncp3GyOJvanMA5Lw2jqOMAi3/PEBlTGODzGUlBFqR7rqS8oUaSAyOBDHZbeYMWwi
	 owOSMT/I+Ydvb0DxkNxD9BNMTSKc5GUo4/heM0AQV9mC8/YgHBoLtjMAkBjawBuDIt
	 l8BdTjtamnOu+3FZIAUdduwWE+Avd/Vz/szgvuxU=
Subject: FAILED: patch "[PATCH] xfrm: ipcomp: account full fragment pages in truesize" failed to apply to 6.1-stable tree
To: zhilinz@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:54:34 +0100
Message-ID: <2026121034-congenial-obituary-eb49@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 66a8ea84d849423c832910f3be3cabe1f2dd0d56
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121034-congenial-obituary-eb49@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

