Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896487;
	b=xdvGob8DOhMDGMA4LrCiBjuEMVsbomixEh2M3L37dcgtlN4t9WiN76GjJprZeh0yaVJ8
	 ufUzkIMl8RP+95EtKrTKxfrAkoaqTHzrLQtD1Nj+P2lkuRwPXTF4p2mMTZQ9QzoRzPDY7
	 1kGe4wO2AaoTyVk7u+mmDQHF9jkY1mg9+J3Tcbqowb4m9vwMfqczTkr0SgvHUwO+eNAAI
	 VYPRDAjBL1QtnEtsR+xRO0JyhWyY+m7hCAfsjbYibQGSkAlmlGO5NpDSf5g5wJJHOkQwW
	 uClh9RQf32YOJVhglQMWE4ULSHARQTQJ1lG61djwuI2E+wKq7NoUkPyG71qrQr2kjxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896487;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8RNSJj9b3uAFO8bUY9iU3b/Sz24J6f7DpvHNJRZ8sxo=;
	b=J6AoP7LJP+C4qCnZVEc4unZkJMKjts1+8U7L+eyi1/+Y1+Vy24G2F4IWYHjXnIc2BbLz
	 slj3eF9o9FN9f95gxLcPLd2rK4bLx7ckKyPDWLw7M6UNSp1jdCSzur3ZfrCH8TDEQ/iq7
	 HEF3dfuWmm3H358f0zg8uTnUPklc2DXSagEyG3KW1u5wfs/Cf+ZtCSiNZ5qOFSO85PThM
	 wkNHILIHsVfuKg+qqVqpoOiu1tM2Zd63eCaFB9M1uWSLs2gtlZzhbdlmDGAqmEc24Iz5C
	 vcQyi/lPj5bvbGDNsZyAOHFRcGCAUbYrgjFWiCA5+LTxFLb0RFCQCIb6gqNhIlSLVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hYaL9Ix2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5FC606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hYaL9Ix2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF7441F0092B;
	Thu, 10 Dec 2026 09:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896487;
	bh=8RNSJj9b3uAFO8bUY9iU3b/Sz24J6f7DpvHNJRZ8sxo=;
	h=Subject:To:Cc:From:Date;
	b=hYaL9Ix2a9Uws9O7ZIYi9QgDBImBgEFoZl/NfzwaQ8s7L05AZBnHrF1/j1KtL7ewa
	 0rMW8tKX2qiFdiOpNR7qQGM62CHjMhgNHYO+1srgVnNNR5TByMilNxLF8nbvPdmyG0
	 3tcGQsEN+6ihgRxHKvUffaml8+evew13cdFPb78I=
Subject: FAILED: patch "[PATCH] xfrm: ipcomp: account full fragment pages in truesize" failed to apply to 6.6-stable tree
To: zhilinz@nebusec.ai,steffen.klassert@secunet.com,vega@nebusec.ai
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:54:34 +0100
Message-ID: <2026121034-snowsuit-nautical-3d05@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 66a8ea84d849423c832910f3be3cabe1f2dd0d56
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121034-snowsuit-nautical-3d05@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

