Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242878;
	b=dI2u0uqiYkvyFs2/k8LmhaVj1lvUCAzGy8e4YaKPleN1dFivYLPDLNh2+ZnzDBj3FaF9
	 09uDzlcjyvoxh3LP0siAAjcGiZrF5fqxdkmqE3qMqUspfgNHm/DgJhOuwPOgWi668MIQx
	 zcqn2Oox1TuoNYCsYHcE871w87INji9sUjI2bBn3Yrr0IpO0AXwE/BkRqk+2ox5GsPeBc
	 qUYSg8RvVqeBGiIXN9y0eXXCUamOIOyvWTKWdbY6D7i2lH9HctReOspv4fxBCSG4iPeK4
	 lBZc6QTLe7Df/7dxDZFwXTZfgMjQoIUKmb2LovRZFr23YqGAPmhscXJi8gmzwRPi3iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242878;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DwyCknZDYRWcB3ErCufWrW+5a4yXJilUBvGXJT6ewFQ=;
	b=poTEOQLYQ8ULIIIcugkDngqrDuhSMRU9IVDecOiICFqfQ3Y0CcW5f0N5YghagDhJlHum
	 l8HMsZa5m6hiJd4KVIt0BZbnNdprldDPryIhOguYQCFkuE4KLgAYYmuLGyeKbXpaX8aqj
	 lOvPAKcHEcrxfDshcjFo8nOypGDFtXkcMbkFSWTLTb1LkCTKRsBVxpxw2FEi0fR2A4AEW
	 s/V2mdvmUS8cRMcl6xyhrvZD95SEfUuwx1FOMY+8T9t6l+gl+O7mUMRO/sqN9p1pox+PM
	 VpSpmA3xIW25Uo5LYnp6KbqtWfHbTH6EIhcOv1Vi6IkXQvTVLBz06uepmIQVtAyHytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5yduMqd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76820606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J5yduMqd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96C11F01564;
	Mon, 14 Dec 2026 10:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242877;
	bh=DwyCknZDYRWcB3ErCufWrW+5a4yXJilUBvGXJT6ewFQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J5yduMqdZVYxjx1uU47gsF4y0n1Qjr8UrUTdw2VJOKVS/C+MbNA3SzykTuEz5x2p5
	 oebbgHHhTKxoXQQmtjmKKnrS73LS0ACDK1fbwH/EFMOigk7+Tora4YKr6aDb3Z+ymV
	 /7AYjtmKH7dSP5z5fINinmElU6Zxn3vfrRoSleFPolT2fklCNw2/+6/gKAIlhPewoL
	 hnYcK4G1Jl1ovQO0WyE+A/nbHk1/Xq/ACxPWXttF1J7kNn1616wXk7qxG7gBzYFxEh
	 2nsV7Bz4cyavvibPYHU5W583Lu7D+XLdVSBT31HXz8WuwaGHbBKimtZDjY9y96g4+F
	 x8VNMELrkhxMw==
Date: Mon, 14 Dec 2026 10:07:52 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-mm@kvack.org, Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
	Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: Re: [PATCH 6.12.y] mm/mmap: fix VMA iterator range after a failed
 retry merge in __mmap_region()
Message-ID: <ax-_7zmBJ_1A0u_p@gremlin>
References: <20261213-m1-mmap-retry-v1-1-9ed164569106@gmail.com>
 <2026-12-13-1-daily-reply-0015@kernel.org>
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
In-Reply-To: <2026-12-13-1-daily-reply-0015@kernel.org>

On Sun, Dec 13, 2026 at 12:25:57PM -0500, Sasha Levin wrote:
> > This is a stable-only fix. The retry merge in __mmap_region() was
> > reworked upstream after v6.12 and mainline no longer has it there;
>
> Lorenzo, Liam, could one of you take a look at this one? It's a
> stable-only change to core mm, so I'd like a review or an ack from one
> of you before I queue it for 6.12.

Sure, I'll take a look!

>
> --
> Thanks,
> Sasha

--
Cheers, Lorenzo
