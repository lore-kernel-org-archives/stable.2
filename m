Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305950;
	b=wETW6/fIIe2YifIJplqZoFiv1HYVxQ2RSGzc5NyX2AldVT4dR3iemi1SRxUpF8dGVHff
	 U96TBUzr4xAqQeEH768tDWHXDPnJoc4OgpT9VDWX/JGCxaOwFFCVrG1Snsa/uUJDeFhrc
	 2XOxk0sIwn7VjXj7eBslPQ5+QoTbZdQfhvtEujxfZLHsu+H5QfPRxuLm9rvu0dcl2ZErs
	 lfwMHgM4iqTRPGbI6UZkZdVp/oE45X3RedzTkGc0QD4g3Z7xmgfjJB5t1T9uaCIxS/i5D
	 YQe5yv+6rLIytFy0tyW1TMKOxc1g3sn4gFnu6IeeWd/8q1DfZCXBKir4OWG56XDD94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305950;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EBg+AWosbiwcjvNYod9+jzy8bkYCzCofDhsz319+vNE=;
	b=ELQzf4CWOiOsjg3eB6S/GjsfQ6gcnp6aIgDdLgj6ILCWUlQFVZxc4/aTdezRv4Z6KfFr
	 VPTpx7mN1E2SObsxQDtXoWIFK+biq7O3UNxxhgipy7i1rJww2MDbmExVKrLb+EFGHhKyV
	 YI1KieQGWAS3JO4xSlFPi2+fdb86BLJRvfcOrmhcc3zUw9djPJR60zaVqfif5sX/CM1EN
	 FFzZTB/wLWml8SUHDKLZjUvDh9QkbILtmxWdScvI9pGwc6J7nk1fRTX6ZTlcQO/0F2TDo
	 lq3H7Tt/VCpRRpFxaEUSNsak1S6/ZXa0do085tqZuLvtVg8jW7Mms3BsjjhsW8kQG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=q98yLxq5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="j/JMRviD";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419DA606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=q98yLxq5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=j/JMRviD
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7B17F7A0145
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:52:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Thu, 03 Dec 2026 08:52:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796305947; x=
	1796392347; bh=EBg+AWosbiwcjvNYod9+jzy8bkYCzCofDhsz319+vNE=; b=q
	98yLxq5c5kW1rhnHrvRJr+X/PdKjAvvIc8ni4EXxiH6D5Ek1akeHE1zjxsmAARKd
	t6iHNcPUrmvOKoxDjU236qw5YUef8Yp7tEmJk1Hm7QX25OnyX4EeYv+OdVqbw7Dl
	l8sXVq2hupDdztVdz3fD3mP6TcJh41JJTzsSJk1StxtJsrkG8dk6pCS4IGA+UbQV
	WmDsZ7+9PM1yEz7oOa0llaftToZBbxs06hmd5j93Uzj5W3C1sQW0REqUYYAxGSHP
	AbmzJyBAYn73l3Gp6H5CfEPwZdnCP6vGZaBlIMX8O+FzgMTpbMg+YIlbZmg97r7C
	ckXp/pGEeKeoR3sWfptYg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796305947; x=1796392347; bh=E
	Bg+AWosbiwcjvNYod9+jzy8bkYCzCofDhsz319+vNE=; b=j/JMRviDh+QhmS7Hw
	SfvcTkDohVHef4oN3fzOBlVqVMWXzFf3TF5rqLyhHMcDQBCC8N3BvibM2XEeUya2
	DzFveGrrwopC0K0I4J8Uu+bzW6FIuoIy5PLlkJZRoCRO3nugJs2GmITX0IyCccn0
	QKW4CGRvalZVxKstl6XXMlO/BagWNqB7OqD+KtTYtuN0L3nLS4CDBVTfOUxihkAD
	g1PkHOgPevJraY1BR7b5bDV6gE+ob+7oTHqDG2SPYLxrQeb65SHYenV7J+IH39Zd
	93Cml1ciVs5evQMxm0UehzC0aBmWAa5PjMT0ZGBTgLwtxBZXiP0hPMr9PslIUX+9
	iQdoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796305947; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TMcd+OVHBNI3GkgfY3LTP29QfsRjqb/UGXjRV0W6HNCRNlS
	H6TKENCyD66ynY7ad302capX8qlFyKh4FcWY5b6zs3fPFtTzMFWSvyDljMQ20hVw
	YmGmqff2yxX3YCbRurKzRfqqCUJXwU7qPZlYmFUQE8Gb9Oka74bqz6+woOKwzCIX
	XFfoW6qmdsTxZsIDiwnGT0VrJqIiVFaKUzwzNpcEIBsb0tHHjqFSPm6WsL/Pb9h6
	0C12OKIZ4HKBxpI4wmMHFv5Wq1UIjWnCqJlDxooNJ7E853TVIWDlFJr8ZrBqFuOU
	fN/BlV4eBZ5jY0BjBxK7CvP6LzkPt4227VbFO1A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SPeo20mNvsfYEq62s5YhbZClSaRJSG/QXm3KermI1d0=:EBg+AWosbiwcjvNYod9+jzy8bkYCzCofDhsz319+vNE=;
X-ME-Sender: <xms:GnQRa_HLpNpDq4NDWDLvGWVWK3XVJFtWwWJ7op-RnPZXvdffu-Onfg>
    <xme:GnQRa9DJQLYdqIZJ54tt5CtBoKp8Qi09zuabeV-6cRqIVP0stV2XW1x9oGSe06m2k
    4oA1WRqi8emdQ2ULtjRzXAKizj2rZaYDUVceeGXJ1ppmizHhejP1CFH>
X-ME-Received: <xmr:GnQRa_WhW4JFeTfGy7__cEBFllQ-GP6O2Wq-0v1Gzg0K79Y8JyifpxKm-BOQ7l8v>
X-ME-Proxy-Cause: dmFkZTE8Py+MXvTOYfsT5kd5kfTLG5MQkn6BhWRmpAghIKkfXS1+DJhlLM2kJlWQ6+irep
    Hgtlgqf/C+LmtfAZSe6vpuyPYXkAiDxokF9dkv3O9fhSOEffw6ut5Mb7cvA4iYa3m8arNv
    cIeXsIPaqbxqr5yUI4uiRdyHpFPp7KrDcHRSI2INe7Hk0UW1fpVTUsvm1U0xUBoTTyJMwC
    RUNK+1NBIyH0IfVT4mjVs0ikH7ECobefifIwyEhdm22PXnXBv4qY9nH4FFDBP47Wlftj7D
    abWVlo85NCOzYg10ToyX7Pl4tWJ4EEa+wCblp6betttrsqI6chvUeM+T6OjOY2gpZTxZYI
    HRzJWf+Uy/UTBP0sD34ZVuUrCnV/LnvVPk25hMNGtZzR822gB7jeTlgaOfRyGs1jvWqSN1
    BHV3vBxrT9PBd2FQCwAS4IfEQn8E3UrQwxIuA6xBkYxNZNPbmqCYXFpXoruVhWH8vhimDV
    17p1dX5ngq3vwLmYvwjchcLiDgdG0VPAJp36U45C1RG4w15L4dErLMxtVnhE7b503H0OBs
    KwN5RGQ3Pl+fwPym/ELy9D8el4fhuvRcqN/Lv0BoDTaclMm945At/M6wcshliNVgBk5AzC
    BXUsGmcL6upKYw1ku9mhcmUJxM3i4pdqNmkeE2R5xC+QCPHV8bV0zreHEYYA
X-ME-Proxy: <xmx:GnQRaxpzr-oUHO73tdbOoy1a-XHPgx55fsPCHpQKfviCg2X7neb8oA>
    <xmx:GnQRa7S576lopc6nUz3wx85OrmrmrUUgoNUvNMBectVMLDYgKCx_8A>
    <xmx:GnQRa73EQpQCtnbW3K76fdLLHrrAR7f6sXE7n3e5N6tCuTy_-W91nw>
    <xmx:GnQRa3BQ-PQvlu29WsG5VaGsYLpgXM6eotbi1ijaqS4thqetOAXfkA>
    <xmx:G3QRa25rsfsqB9J7NjCUewTDOQ5lnzMfxO-RmahLcw4aE0z7l7uj_0BA>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 08:52:25 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: use wrap-safe durable handle deadlines
Date: Thu,  3 Dec 2026 07:52:17 -0600
Message-ID: <20261203135217.3513086-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203061636.3016138-1-icb@fastmail.org>
References: <20261203061636.3016138-1-icb@fastmail.org>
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

Sashiko found a race in this patch, and the finding is correct:

https://sashiko.dev/#/patchset/20261203061636.3016138-1-icb%40fastmail.org

I will send a v2 that checks the handle under global_ft.lock.
