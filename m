Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698392;
	b=KAHEXlnALW1zKZeX2QAxVvBfA6GIWjIDOD+65Grj5Fd+Pc13k3DsHFH2A+h1XYc6j8E6
	 IXk5ledvfgjvsZki8UOHQgK4RCYX+7uyc+JYUCtdN5gEsT2OkYeedg6dqOwWkFdNkgufR
	 Fx9CC6TsoJ+ZmuqAktvPjF6qA5RPCfSdVyaqwx3KVyRZz9nXNVbnz2TnL5mpEzmoks39O
	 /qEwuBK+FlCZ0SXeoNx0M7i0+yHJdgJ72Z6N7GaJxia4/VemICUvtJaELYTCShrFeTBwD
	 LlhSCzKSo8u7X4OxQaCgWgNbijAooMBuNYEteTzosxC2eDDaMfdeTPBS/UP0PtbmW5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698392;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZZV+mXQSV/jt2fgQrjNJtkzZvsU5TCBO4yWXuVxBiPk=;
	b=zhmHl2Jutl4rImQ3XXzwiCoAJHtKBy1RuGC02g6WCYxMzrKPDxiCmcefLH874feoF2A7
	 ZShhflxIyQC2e6zwNFp/WOC+nK8KQdgSswGFyO8THVRXZZsyMnqQu6T40ADlmO9TrXNg9
	 E7q+qtWEPjXFsrhCWWWi3SCGoZzga1LUmk1jeouzejDXmj4FMqXxvNptJ6X65I6uCwuCw
	 urwpIbhA+GNmK9hgQ5CkiOiNlG+Wi9I4qzBhQlaXVIQhbPtXSw2tWx7lJPbX9yxPl0AJ+
	 x520q4GPWviTtxtHNUETESeN8VSGHZcaeampUKPO8ZN2XLtN0jEbVf3r7KvByxwTQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qhHSleTQ;
	arc=none smtp.remote-ip=91.218.175.171
Received: from mta0.migadu.com (out-171.mta0.migadu.com [91.218.175.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3206606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 02:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3206606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qhHSleTQ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2YIVmf7iGYalsJ0Xe6b+gY6pn28d18DJqT7e+MPHhX0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796698390; v=1; x=1797303190;
 b=qhHSleTQyuSxTsAc1z8lK4nShY69sqCzinrO1HcQ/gZckuuecD1pMpHKpORW02OxjHmmCTmd
 djEhRjIhTWwrFjUm8ij0nzgwYkdy5J7Qcdnpu66Psx2Y+58InyFVnm0hiEs5o/xGX5TTM93tArb
 hWNYfm5smARoFRIqBHf1FMKY=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 12c4dc5e16468c75;
	Tue, 08 Dec 2026 02:53:09 +0000
X-Mizu-Trace-ID: 12c4dc5e16468c75
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 10:52:49 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sinfo@kernel.org, Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Tonghao Zhang <tonghao@bamaicloud.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Shuah Khan <shuah@kernel.org>,
	"jiangjiehua (A)" <jiangjiehua1@huawei.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] bonding: ignore updelay when no active links
 for broadcast mode
Message-ID: <axdxATpI7na-m9OK@fedora>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
 <179610688311.3305.7238715495391461982@kernel.org>
 <aw6HdPDBQjGODHAA@fedora>
 <willemb.92bc92f61f1@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <willemb.92bc92f61f1@google.com>

On Mon, Dec 07, 2026 at 07:58:12PM -0500, Willem de Bruijn wrote:
> Hangbin Liu wrote:
> > On Tue, Dec 01, 2026 at 06:34:43AM +0000, netdev-bot+sinfo@kernel.org wrote:
> > > Hi!
> > > 
> > > This is an automated message. This series looks like a fix, but its
> > > commit messages seem to be missing some information:
> > > 
> > >  - How the issue was discovered, e.g. hit in production, hit during
> > >    development, syzbot report, manual code inspection, LLM or static
> > >    analysis tool scan.
> > > 
> > > Please do not repost the series just to address the above. Instead,
> > > reply to this email with the missing information, so that reviewers
> > > can take it into account.
> > > 
> > > *IMPORTANT*: If you do repost (for other reasons) - please include
> > > the relevant info in the cover letter or commit messages.
> > > -- 
> > > The evaluation is done by an LLM so it may be wrong, if you think
> > > that is the case please reply and explain.
> > 
> > The issue is found when I review JiangJiehua's patch. I will add this
> > info (and Jiehua's test by) in cover-letter if there is a new version.
> 
> If this is a largely academic issue found by LLM review rather than in
> practive, then this should probably target net-next esp. this late in
> the cycle.

OK.

Thanks
Hangbin
