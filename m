Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497066;
	b=EMZQLEMiTE658RSJVz05K7cdX7yY1m9EqEIAj1PkMf2MDe+Xh24EYhs8SgZl6pNg7Y8H
	 0O6axyBUA2Q33jwgipppJjbWCAtuBLrPjSDPJLjGUSMkg6Xb82cxaowXJOOihiDlCy3ij
	 PnQgp9dtRu2vhUjnCO+2xAklUwjgTuWYgfVAZu7bCntgBVQ4DRhS+IbmkyH5prJlUCasb
	 TnuKpmuX6JTV6n064NsQ8wN0JfTY887+vz/oehWfeJSdrqFvW+MHrI3HL+VgoqstfwHiI
	 8gVtFBisPpVFIBLOMyaROwXU/fuKzNZ0kVbO85Dn3GGyFO2DoP7hkH8K7VZqlj93j9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate:
	 X-purgate-type:X-purgate-ID;
	bh=YM40kUPq0DZUTBi7Gn7d52YlTmsaOFQ31JaRcqM/Yy0=;
	b=O2FM59nRZoV4n0RIQg1UDDbeSS24ikClkx2D74dDsDEexw5MqfU4dqX8kSzpUVDltFvd
	 IxLQPro910PihjnccjOmOVIk18os3Q1TaL0lANYa8ZN+xN2sNneeY132qnZdEqMi0lT44
	 OZc1+ixT2QCwrGju86oyR0I5PQH4f8UTVc3MQ+/rjGVTl589T4e6Af2QnKDbHaoKRSfiF
	 YUJjwDOjQRBk9KqTaXjYG8KgMa1icT9jOn87MomQu3V1+H0KqUK1k5Uta5bm84swbMDeM
	 xi7rftEfCEcBH3pf6vu+N7wqf1BmJgF2QHqmvI3m6p22Q9cC93b8RkKEWs3+hlqx1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=mSQ0Oi1R;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AD5606A693;
	Thu, 17 Dec 2026 08:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AD5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=mSQ0Oi1R
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe767-0000000DCJj-1dwu;
	Thu, 17 Dec 2026 09:44:23 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe766-0000000Bmfn-3H7D;
	Thu, 17 Dec 2026 09:44:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797497062;
	bh=YM40kUPq0DZUTBi7Gn7d52YlTmsaOFQ31JaRcqM/Yy0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=mSQ0Oi1RsEFvkYGi8xlZNiOK8aC+B8Wp6XUbdu0T66oh6yCAJWWKqqqv8ws9NT0wl
	 ESs/hxhkW13Z/LTM131hYx5nFaTsnm7XQAXLmUeN16M5GZnpDtUcDjMgvJ9GaMuhON
	 pUBPjn2rVgqxmsyBfAf0o+r+eAqOjaLnV4D1XDutqfP6iKW7xreUD6BeSBNb3qaZsW
	 5AVtBe1JGBAl21tHAShffhxPNe1mm/LtfF2Xkhp6orpkxI11sfHly/KvBpv7kC041g
	 B51BlgSJ8v0Ssf824Vu+zkfEB/LwaRruXV9ccApNWOG5m0QX8FI8q/jGYbAF9xxo4b
	 dGo0HTw0/A1ig==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 11B5F240042;
	Thu, 17 Dec 2026 09:44:22 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id E872E240040;
	Thu, 17 Dec 2026 09:44:21 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id BA05629482;
	Thu, 17 Dec 2026 09:44:21 +0100 (CET)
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
Date: Thu, 17 Dec 2026 09:44:21 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Vivien Didelot <vivien.didelot@gmail.com>,
	John Crispin <john@phrozen.org>, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 0/2] net: dsa: two fixes for the fastest ageing time
Organization: TDT AG
In-Reply-To: <7e0726c0-2c5c-496e-b399-68905ebeab57@lunn.ch>
References: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>
 <7e0726c0-2c5c-496e-b399-68905ebeab57@lunn.ch>
Message-ID: <0ec1ca5d1ad01c9a7e0a549c4a13272f@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1797497063-53D1CFCD-511D4DB0/0/0

On Thu, Dec 17, 2026 at 08:08:38AM +0100, Andrew Lunn wrote:
> Please search the archive. There have been patches posted which i
> think are fixing these issues.

You are right, thanks. Oleksij's series "net: dsa: make a shorter
bridge ageing time take effect" fixes both problems and has been in
net-next since 20 November (merge 6e0542a18a75). I had only checked
net. With the dsa_loop test from my patches, his two DSA core patches
give the same results as mine, so please drop this series.

Sorry for the noise.

Martin
