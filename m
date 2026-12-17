Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524936;
	b=FmsSDVUsjIIgpKqYYJNHS5si8JPc2JInfMkzl3TpPZevZy7A1rI/bQhnpKXehSMSq6+U
	 pR/AFJwkIhefORpTLkq3LcRqSqLqpWxa0k46nOzPCPORqFmHqO0PDFVg339DAKms9K+Cy
	 6awVI1Y9CGj4d+XHE6Q5E6NyuIpZ49/lZIsk1uQhGtixlyc3/n2+6qQ+xpDEDdL8fpqBt
	 pY/gCJHo+8nOl+jybSxqiGUC2v+jpDhyyBLE2OSfyNZcx1yU6ZRSF5u/Z5I/AoZ5LjzM8
	 8xLA7dkquDzVppDb9KGCLmbmt4HRnWECnjMUHLI0e94P8oNdOA3A4fKm1cDNjtUyRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524936;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=VJwQCkSDi2QfAyB84Hvb/qVYZdgZuwnbgOUdh547JSg=;
	b=NbPoP/gUolhGW/yXAnc0YxALicJVx2KQ2OfIna1IlqJi554Kith+UitXaR0x1cdO3J7V
	 +7PyrhfOQUqyX1eSLSX9DAdGIuSpaHWCHNmqApA+gxG/uMdoMxx1Wg3Ia5KO4FCEW/KDg
	 d8g05fZwqSbUS4wcaQvomdCI9k5RQI91zTUlnwtQ0Cu/BGZgbZyscKclVNZ20J1DVTn5K
	 pI1RM8N7w7XPR+yJyn5Y234rhTl5VqJED4o9qBhhmU5DZfUWp8iVTi2sVHdeNfsrQ3mdF
	 OqfuajUwC9KPyngmCSBTiYYAZeqVrQv1/0MH97neMtaaLQS9XtPGmV5sitH4ZyZXE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="JV2UG/Gd";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1D2606A32E;
	Thu, 17 Dec 2026 16:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA1D2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JV2UG/Gd
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 4813C4E41A03;
	Thu, 17 Dec 2026 16:28:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1AD6260439;
	Thu, 17 Dec 2026 16:28:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C6A87103C1F4C;
	Thu, 17 Dec 2026 17:28:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524929; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VJwQCkSDi2QfAyB84Hvb/qVYZdgZuwnbgOUdh547JSg=;
	b=JV2UG/GdiQtbaWDTKb4ZIztPa8N+dkdz3ZIbFly8FO79vpIzDlPcH9pWz5WsQzSm3HVKhe
	PfteKarNW4rDxaw0BTmwJaoji4R0jLiFb50KCde5AOFEVL0mwwNuGe+cqGr3g3oPPJlTL8
	QeEuRfrBq9PXXX08vDizgnmes+WNSjyfj4ndRlWVQdsDecFLw/CXdjfn4vF5DBcUo6XxIj
	OCvoz2NQZyLNP/TtQ1AC+NThcvuQpSdQew9EQwLD70CcNaajyDpqBtsIm/CS2S1fRT/5il
	3ODxENFelhVkA0/Ke8OP+47uwY8brfJ06UaV6ZCvaWzjWHwMpo+BpomQangTLg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Yuqi Xu <xuyuqiabc@gmail.com>
Cc: netdev@vger.kernel.org,  linux-bluetooth@vger.kernel.org,
  linux-wpan@vger.kernel.org,  Alexander Aring <alex.aring@gmail.com>,
  "David S. Miller" <davem@davemloft.net>,  Eric Dumazet
 <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo Abeni
 <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon Horman
 <horms@kernel.org>,  Marcel Holtmann <marcel@holtmann.org>,  Luiz Augusto
 von Dentz <luiz.dentz@gmail.com>,  stable@vger.kernel.org,  Vega
 <vega@nebusec.ai>,  Ren Wei <weir@nebusec.ai>,  xuyq21@lenovo.com
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
In-Reply-To: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
	(Yuqi Xu's message of "Mon, 14 Dec 2026 11:44:34 +0800")
References: <cover.1797519720.git.xuyuqiabc@gmail.com>
	<702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:28:43 +0100
Message-ID: <87h5gbdg78.fsf@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3


> Validate the IPv6 header with pskb_may_pull() before it is parsed, and
> in lowpan_nhc_check_compression() require the transport header to be in
> the linear area.  Both checks are relative to the network header, not to
> skb->data: lowpan devices reserve hard_header_len bytes, so an AF_PACKET
> SOCK_RAW frame reaches compression with a non-zero network offset.  Drop
> that link header after validating the IPv6 header, so the pulls removing
> the IPv6 and transport headers start at the network header instead of
> removing the link header.  If the transport header is not linear, fall

May I also challenge this assumption? I believe this is not reachable
through regular Tx path.

Miqu=C3=A8l
