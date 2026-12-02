Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221196;
	b=Ynu7kz57FMpWAHYc08xGWkFhsYVCeIzX9SE8vNaO5zFvEqBRKb3y0ef9RVVIFuXDCWNY
	 n70UwCSp5wqyZAuG5sCidll77eenX2K20i+0ndc0ezYyANH2BWt/q0WNSOpTw+/N0tB2A
	 t8c8oEVGQSKVGUroqoUeKROTFfUaMFSLBc1P2MGqqE9N1mZtaItJysvayrwqLDeTPPGoZ
	 NiPN5r/WB62U7akaGx2ffWX4bkU/+uh3p9vFP2nm5PBZcxawPx7xlxA+R5DBhSpP4mzAV
	 NC96oC7+z9v9vGFBvCtvKU9lvDrrIrunuMaBrdrBw9dMvdqh2wqqYtNZ9P5CCIFLZGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221196;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pGl6F88u1XmttgXcoVZOrYdA9kHodmIou8XSvt2SF+Y=;
	b=nj8M/vGocioUiVO+HzdR/hviZlHyiEi6wt/OXKmXDO8xt18kZH66fVdVnFUAk3Dh+9H8
	 4TMNKNORBRzonPrsRif/j9wF01N7LQKR/pMEFbTGefGIE10NcdjWW8XoCEcjjTxWgqdP5
	 KwFcS5LOlIJcwF7b9SMK9DI9Yud/N9q47ix4V8dKM8HAW32hG1QOM7Rzk7bpKzywL0Pps
	 igbBH7LyfAVRMz2PX3Hg7xv24mFxFqkwZRvp5glJ/trmDYfKmsdc2sOuEHf04bSHRCuGQ
	 hD0TamdrEUPcY2tgu0Hxya7840EojL7OBhZQhxFESKLQoAuXFibAtTkml64Sys8/vVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDETHxV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF449606A338
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDETHxV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360FB1F00897;
	Wed,  2 Dec 2026 14:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221196;
	bh=pGl6F88u1XmttgXcoVZOrYdA9kHodmIou8XSvt2SF+Y=;
	h=Subject:To:Cc:From:Date;
	b=nDETHxV5PKBeXF3jef02GdxHqAssu4Vg5jqr99EZf1UK/XE498ew5Qak/0DvtSxPG
	 SJd5OPlwXB3sXpfuisEBRli49YpmeSOoUcxyqILWFRqAb8WjPB1wLiplakYBNfUoqY
	 pxquHreHR/Mgmj7TqzqjRv6d6VcaFiS0CvZuR2cw=
Subject: FAILED: patch "[PATCH] ipvs: skip cport 0 connections in ip_vs_conn_out_get()" failed to apply to 6.12-stable tree
To: axel.mierczuk@1password.com,ja@ssi.bg,pablo@netfilter.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:14:22 +0100
Message-ID: <2026120222-onstage-thinness-4a55@gregkh>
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
git cherry-pick -x 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120222-onstage-thinness-4a55@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9 Mon Sep 17 00:00:00 2001
From: Axel Mierczuk <axel.mierczuk@1password.com>
Date: Tue, 3 Nov 2026 11:57:46 -0500
Subject: [PATCH] ipvs: skip cport 0 connections in ip_vs_conn_out_get()

ip_vs_conn_out_get() does not filter templates. A template with
cport 0 is matched by a packet sent to client port 0 that traverses
the out hook, and handle_response() then runs ip_vs_set_state() and
the timeout update on a connection that must never see packets. A
backup server receives such templates over the unauthenticated sync
protocol. An ordinary connection scheduled for a client that uses
source port 0 has cport 0 as well and is matched the same way.

Apply the rule used by __ip_vs_conn_in_get(): a lookup for client
port 0 matches only connections flagged IP_VS_CONN_F_NO_CPORT, which
still wait for their cport, and a lookup for a nonzero client port
matches only connections without this flag. Test p->vport, which was
already compared with cp->cport, instead of reading cp->cport again.

ip_vs_ftp_out() relies on the first case: it looks up the data
connection with client port 0 to find the IP_VS_CONN_F_NO_CPORT entry
created for an earlier PASV or EPSV reply. That lookup keeps working.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 66fcdc00ef37..83d8a9153a34 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -590,6 +590,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
 				    ip_vs_addr_equal(p->af, p->vaddr,
 						     &cp->caddr) &&
 				    ip_vs_addr_equal(p->af, p->caddr, saddr) &&
+				    (!p->vport ^
+				     (!(cp->flags & IP_VS_CONN_F_NO_CPORT))) &&
 				    p->protocol == cp->protocol) {
 					if (__ip_vs_conn_get(cp))
 						goto out;

