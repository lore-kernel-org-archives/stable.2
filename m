Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228137;
	b=deN37Ycw2+z5UP+KjcDHrkXaxy+TfzkmpGApgX8/QCYf0vyU9icv9lVX/XAE3KnwVJ9G
	 /e/hGawgUeQ1lbWRD28kVgq27/rx1fsxcS3dIIwAi9C+Tcm/w6QP2C+oeEKMvbMc3GjCv
	 p6DCiGVS/s/acd4/AKp+nYn8H/koiCL/7WzxplgObHR7O1T5n3FQ8K59l3zFlsn3xY7bv
	 ZWyrivIxBLVRfd3fBjdsKYYKqoWIhkQBp6LhUfgx404Jazw5LjgR3joYIIje+FyXr8GwE
	 TWnBcAjxCJJy2Q2/f29RoYv4ook+EZiyG/0WvhBCUQRCCjKlzGZXZjNvQSlWk0wAmNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228137;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B0j3vuIPseV1bnHHwbUWZP9DFOPtcbtU8ouc3yTmqpU=;
	b=a0ykwWXeZh5CNjEqEh4y+ADg9dlEYRdudvA9EtFDt5LkxF/h6RRQuUg9sJlYFROxyinw
	 Zz6gbkJ+Slo5tMl/L3vwzW/dkJIzcCsFkHFrJJazxIEZfOK5IKkJbOPLF+BKwUSiq5tjq
	 9QLBYKF5fUGpN4iDpoaML/DACv6XrmskuJfcZpEzgxareEjfUEPxe+wjqposuZ2E6hNKz
	 qpkF7YmQEBGtYH8wQwTgtZ6nO/G0Muz4LX3ly7MC6vL7M3L4XObNtKOyLO+3coEcT23OA
	 IYpqPwoEEzyCjxsuOxvE1dMDQscVMZOpdHlHYaeZXaKfJzvykhaQDGvlxSC0lRE3CRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoPbpzE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE20C606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JoPbpzE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FCF61F00896;
	Wed,  2 Dec 2026 16:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796228136;
	bh=B0j3vuIPseV1bnHHwbUWZP9DFOPtcbtU8ouc3yTmqpU=;
	h=Subject:To:Cc:From:Date;
	b=JoPbpzE8bNEyVqwGwYBA28b5ILmzQVhIsTMSjlwZUJ430SrJ7rehYoMTCYwy63YAZ
	 xj2N+V5HvNh42lFo9qiIyvubP89cZGo/gDP4QpcRF/Ssi+t2aQHfDe6moqWVOrtRkZ
	 OQY+UFNcvk0VXrpkva8TYpjLQAcuSsSwZ2aXjUbs=
Subject: FAILED: patch "[PATCH] sctp: use skb_set_transport_header_careful() in sctp_v6_err()" failed to apply to 6.1-stable tree
To: edumazet@kernel.org,justin.iurman@gmail.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 16:08:56 +0100
Message-ID: <2026120256-lure-chivalry-adad@gregkh>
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
git cherry-pick -x 13391f1a8c584e7c1addaea3fd47105d92cc724c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120256-lure-chivalry-adad@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 13391f1a8c584e7c1addaea3fd47105d92cc724c Mon Sep 17 00:00:00 2001
From: Eric Dumazet <edumazet@kernel.org>
Date: Fri, 13 Nov 2026 13:46:24 +0100
Subject: [PATCH] sctp: use skb_set_transport_header_careful() in sctp_v6_err()

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

sctp_v6_err() stores @offset, computed by icmpv6_notify() from the
extension headers of the packet embedded in an ICMPv6 error. Should
the value be truncated, sctp_err_lookup() would read the SCTP header
at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain, since @offset is relative to
the IPv6 header embedded in the ICMPv6 error. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and ignore the ICMPv6 error if
the offset can not be stored. Do this before changing the network
header, so that nothing has to be restored on failure.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261113124625.4010206-5-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/sctp/ipv6.c b/net/sctp/ipv6.c
index 97390569c4bd..ad5c951efdf0 100644
--- a/net/sctp/ipv6.c
+++ b/net/sctp/ipv6.c
@@ -170,8 +170,11 @@ static int sctp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	/* Fix up skb to look at the embedded net header. */
 	saveip	 = skb->network_header;
 	savesctp = skb->transport_header;
+	if (unlikely(!skb_set_transport_header_careful(skb, offset))) {
+		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev), ICMP6_MIB_INERRORS);
+		return -EINVAL;
+	}
 	skb_reset_network_header(skb);
-	skb_set_transport_header(skb, offset);
 	sk = sctp_err_lookup(net, AF_INET6, skb, sctp_hdr(skb), &asoc, &transport);
 	/* Put back, the original pointers. */
 	skb->network_header   = saveip;

