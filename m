Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632320;
	b=RW59a/lR2phx6wVaVhlfdj/7gLYCWvcB4fQHmkZWI129nGItt59aLNsvA9rCG/DuZPJl
	 VV3SaTILnbkHKd1KRyumQPFHEanGwRLYFi8dnjy38cpT0z06ms+peDQHv5TpFfhsXgivv
	 o11xWO1Li0twGvVB5TtuX9TqsnDI5t8pQVs3YgifmZY1bE2gWeEox8jaw53c0f2eXDYfP
	 4VGhTKdZejcOdYW882o5KdWeTT32u99jScwlc0+FaeUJZOs/jciLxJg1uCCT8u/1JfKGG
	 9rxJPU4u/QW2ylsxLOUMN7Eyd7QH5G/edoFMTfoMiov52LPBGFBTEGotUPGlN/6hVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632320;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=dh+1u4JObSmsccLwzsJ3MXgW7C0qkbhgh9rkYS+PXqw=;
	b=ZMyV+DeFgtnK90SudUAc0MNHTVamiv5QVS3l8KhkwkIE2SvCGM9NAphdspR24XRlt1ta
	 StcKMuRl6zO3XUdFoK4nMmQP0SDmFZzhUP5pc134swn24S3CTyWZDwZdCQ0bFE3OTSM7b
	 BVYT4StCm7oEez7fx9Ckx8Or2clXzjkmv1VC7+O/Hm3N4Ra4hzU7obhZmv053qmitiWoF
	 Xbfgt8qK5cAJwaIWWFRUhdxENLLE9Y4HUzVO4UZ7sCU2B3k9GZALFP9HX17iEOKWgpHuP
	 DbzGAQ5VQTS1MBjguBZFZjr/iA9L82h1zWeFwbFPl8HSgG+rKXTPo/favg6agJwq1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BJAPcDhQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C25606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BJAPcDhQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796632318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dh+1u4JObSmsccLwzsJ3MXgW7C0qkbhgh9rkYS+PXqw=;
	b=BJAPcDhQ19tyGUGoH8uIAvAV+QD26cxCyUwEupzyBF3XWstx5p6/+qpO4Fq0SAxkvl+/nc
	KktIG2oOUrMLfPctPFvwlU6tV+hxL6Ne5LnB54OcRmykRxRaPzIejNWL6cFTXJR9OUVmi3
	Q5nz2dEV+Zooj0lITc/mlUJ+DSKBryE=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-433-A9jlPPUjNfGdwt81nC4hOA-1; Mon,
 7 Dec 2026 08:31:55 +0000
X-MC-Unique: A9jlPPUjNfGdwt81nC4hOA-1
X-Mimecast-MFC-AGG-ID: A9jlPPUjNfGdwt81nC4hOA_1796632312
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0B9C41944B15;
	Mon,  7 Dec 2026 08:31:52 +0000 (UTC)
Received: from jbenc-thinkpadp1gen4i.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5A85B18011F3;
	Mon,  7 Dec 2026 08:31:46 +0000 (UTC)
Date: Mon, 7 Dec 2026 09:31:43 +0100
From: Jiri Benc <jbenc@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: ljp1205831794@gmail.com, aconole@redhat.com, almasrymina@google.com,
 davem@davemloft.net, dev@openvswitch.org, echaudro@redhat.com,
 edumazet@kernel.org, horms@kernel.org, i.maximets@ovn.org,
 jiayuan.chen@linux.dev, josef@toxicpanda.com, kuba@kernel.org,
 littleddfu@gmail.com, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, jiapenglin@tencent.com, stable@vger.kernel.org,
 corvus@tencent.com
Subject: Re: [PATCH net v2] net: mpls: clear stale inner state on pop
Message-ID: <20261207093143.426dd335@jbenc-thinkpadp1gen4i.rmtcz.csb>
In-Reply-To: <179645555620.3146.4545655418016880741@kernel.org>
References: <20261204070712.82311-1-ljp1205831794@gmail.com>
	<179645555620.3146.4545655418016880741@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Sat, 05 Dec 2026 07:25:56 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this fully close the excess-pop path into ovs_fragment()?
> 
> After an excess pop with an MPLS next_proto, skb->protocol stays MPLS. The
> bytes at the current network header are no longer an IP header. They start
> MPLS_HLEN or more bytes into the original IP header.
> 
> invalidate_flow_key() only touches key->mac_proto, so key->eth.type still
> says IPv4 or IPv6.

While all of this might be true (sounds like it but I haven't checked),
it seems to be a separate bug and not something to respin the proposed
fix for.

(And yes, the architecture behind this is unfortunate; just waiting for
more nasty stuff to appear.)

 Jiri

