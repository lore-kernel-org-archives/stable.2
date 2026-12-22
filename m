Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945846;
	b=bUz3rBE6Yt4f756H6UhO6F3K+4OUtdW3wmnA8anwTe2Tp2K3Xl3KnnAkjWbHx6EDqdE+
	 2Z4KUsClrfIQcqJL4X+azaWKKbe2Flu3/YNgiqMlRrUQWHhg2hzj4hu3Hc3CYy88S+ECj
	 JaKNj5Y5l2GIn9lT1FwA4nmOgxrCCUWt239hXUYYJuFSbhfhTBk7pwAyofEuzCNEI1IsN
	 S+rmttjajOkCKV5PCuDedwDRedVGlhfUtbqT67bD5FsxLX1+cgj9wG4f1gjWpSycBw4wS
	 STHnnOgqTguRIX2dCQCb2WDaA0bkFhI6NDTYqOv9P45gMDyYKa5AbTNBPUme/PibO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945846;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QoJ1j4E6cf8SAChMDqHd+e5BX+1bZ+87XjDBhysaTP4=;
	b=WtK/msuzs+mKfCLABzgZAkAwU2VUx59n2fkmw3EqZr8sstzEOdz+pWbCcJcksGESdoE6
	 UTWpueGp/yQElOPAP6jRCr61ndNccB55Y+MjSv0+KpHf91/Gyn5FbQD3aqRPR7HA6zZVX
	 YVkePfkEBqG/WkvrfHwaCH3DW9YL4bHN5vkYH3An3UzOeVALMdHHvHoKUXlrBayhUPaCP
	 1F1ELCzJjR3ozmJ8haxPlIFc+XSLR15cCAYiVTOeCXc7B2lUcgSKVRZxYLFf90nmwU5y9
	 oD4BYrfJ94/rCyyV8OC8vnWQyP4ih8c8Tux38Pt12LOcKcj96+mwT8ps7vGutksyN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.de;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KytkL2M5;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6A7606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA6A7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.de header.i=@amazon.de header.a=rsa-sha256 header.s=amazoncorp2 header.b=KytkL2M5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.de; i=@amazon.de; q=dns/txt; s=amazoncorp2;
  t=1797945845; x=1829481845;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QoJ1j4E6cf8SAChMDqHd+e5BX+1bZ+87XjDBhysaTP4=;
  b=KytkL2M5EhY3K3IGc69xXLILO3TxqU6TWaG7fXg+wdVFq0goNmb0omjm
   eHo37t7SFXrAChOzjjqeaZz8ONdlg4hcveF6ZBPl2evjyVeDCYPOEZH/D
   mx+G5Mow2wIaApVW7OuwxwrZBIpHD2h9duv3RdwZKvoAsqUdrBhPpQRJ/
   Z7pC4083I4lrBkSkrp6v1CBYwg4vBiBKSisuQjo9cMeIjSvOb/VRYnJHy
   45WM940rpuvaAEN1J2/CcZIchSjEHjQYWz7RIBIbSU+gx5HpNc8CgVNSm
   zgLWAT5jNDkZQLGbklkAovYFuxidrxZeKQqEdEwSuFb00CqK/Rj4n8Z4x
   w==;
X-CSE-ConnectionGUID: uluvQ95/SwO7alUO+hUcaQ==
X-CSE-MsgGUID: EtuyAeprSl2p7si+Jv2ePg==
X-IronPort-AV: E=Sophos;i="6.29,119,1794873600"; 
   d="scan'208";a="37598689"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 13:24:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:3317]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 048f66e4-4bc5-41d3-a5c8-a51b2cd1cdf5; Tue, 22 Dec 2026 13:24:03 +0000 (UTC)
X-Farcaster-Flow-ID: 048f66e4-4bc5-41d3-a5c8-a51b2cd1cdf5
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:24:02 +0000
Received: from dev-dsk-doebel-1a-7b355d76.us-east-1.amazon.com (10.169.119.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 22 Dec 2026 13:24:01 +0000
From: Bjoern Doebel <doebel@amazon.de>
To: <stable@vger.kernel.org>
CC: David Hildenbrand <david@kernel.org>, Andrew Morton
	<akpm@linux-foundation.org>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Chris Mason <mason@kernel.org>, Willem de Bruijn
	<willemb@google.com>, Christoph Hellwig <hch@lst.de>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>, Bjoern Doebel
	<doebel@amazon.de>
Subject: [PATCH 6.1.y 7/7] tcp: fall back to a copy at the folio refcount limit
Date: Tue, 22 Dec 2026 13:22:25 +0000
Message-ID: <20261222132225.1175764-8-doebel@amazon.de>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222132225.1175764-1-doebel@amazon.de>
References: <20261222132225.1175764-1-doebel@amazon.de>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

From: Chris Mason <mason@kernel.org>

commit 165445225ae26ecacad0f43845006d4ac35f57ab upstream.

nvme-tcp corrupts data on disk when writing a page that has reached the
folio refcount limit.

TCP can't take a reference on such a page, so sendmsg(MSG_SPLICE_PAGES)
fails with -EFAULT, even though a copy would work. nvme-tcp then gives
up in the middle of a PDU, and the target takes the next PDUs for the
rest of the data. Other senders, such as iscsi_tcp and libceph, drop the
connection.

skb_splice_from_iter() has no socket to allocate from or wait on, so the
fix used here is to switch to TCP's existing copy path. Zerocopy TLS
offload still gets the error, which it needs to limit its own page
references.

nvme-tcp mishandles other send errors the same way, and that needs a
separate fix.

Found by LLM code inspection, and confirmed with LLM generated
reproducers on an unmodified kernel. Fixed by LLM, and tested with
the reproducers and existing kernel selftests.

Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
Signed-off-by: Chris Mason <mason@kernel.org>
Acked-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261211172730.32051-1-mason@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ Backport to 6.1.y: 6.1's tcp_sendmsg_locked() does not implement
  MSG_SPLICE_PAGES (the flag exists and udp, tcp_bpf, espintcp and
  siw set it, but those callers copy on this tree), so the refusal
  surfaces as -EFAULT from tcp_build_frag() through
  do_tcp_sendpages() in tcp_sendpage_locked(); fall back to the copy
  path there via sock_no_sendpage_locked(), the same fallback this
  function already uses when the device lacks scatter-gather.
  do_tcp_sendpages() returns the error only when nothing was sent, so
  the fallback resends the whole page. TLS never routes through
  tcp_sendpage_locked() on 6.1 (tls_push_sg() calls
  do_tcp_sendpages() directly), so the MSG_SENDPAGE_DECRYPTED check
  is defensive only, kept to match upstream. ]
Signed-off-by: Bjoern Doebel <doebel@amazon.de>
---
 net/ipv4/tcp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 5f7d8c6f3b1ec..0262056d32505 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1149,12 +1149,19 @@ EXPORT_SYMBOL_GPL(do_tcp_sendpages);
 int tcp_sendpage_locked(struct sock *sk, struct page *page, int offset,
 			size_t size, int flags)
 {
+	int ret;
+
 	if (!(sk->sk_route_caps & NETIF_F_SG))
 		return sock_no_sendpage_locked(sk, page, offset, size, flags);
 
 	tcp_rate_check_app_limited(sk);  /* is sending application-limited? */
 
-	return do_tcp_sendpages(sk, page, offset, size, flags);
+	ret = do_tcp_sendpages(sk, page, offset, size, flags);
+	/* TLS offload needs the error to limit its own page references. */
+	if (ret == -EFAULT && !(flags & MSG_SENDPAGE_DECRYPTED))
+		return sock_no_sendpage_locked(sk, page, offset, size, flags);
+
+	return ret;
 }
 EXPORT_SYMBOL_GPL(tcp_sendpage_locked);
 
-- 
2.50.1

