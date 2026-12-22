Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934431;
	b=B2b2zIoQwiXwQTYASQaJmvNInFXfiMQmbluVUIQ7yiH6s4W25P7+IJHM9usvvNzslloQ
	 JLDIw2QPifp2Pk9PZVJw4FO6x+ah5WgpnASvDntdhz7ggeDsgWxtod9b383MGsF5/yiI2
	 Nz7BTyZAPpqydVpiDhACcuuS6OjoTbYEFIQZwc+AfmUiTximRJY/ugW2Tfs8NmPe9pw3/
	 rQE3Qac1l8n4v3rFpW+KCG0BuQzQWZu0vEkCE7apCBk/H4pKmT5EMc4vuZKExjx0xTyLJ
	 KLV5WFYgrAz6uNppSO9VUPfH6+5WGCgT+MMy1KBXq1ePDDNVieFXi5to5TIJKbNpj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934431;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YkO7IV5BAnlIKvT+2EX3lsqKIQ7n2Bo9m3mCXm5YT+g=;
	b=ALc+ulSOa75BoKBlyXuFRFdfsYXJ07KHogfJHGjx86oZxlSBK0kniA0PFvba9bRP5Zaj
	 hkGp4RaIaoN+a7JQuIHlgsv7qPwlJ2I4BCr3p65njeh3pHVh0dxF2zYooAsMFdzTD17nS
	 VL921TpOa5PW7q6lSMY1KPmz1y96vdr7LJPOIctih/SM4+yGWOnZEvsP1OQJnhU9gPmGl
	 kr4NZwIx0UxBvbD4Huyfui9iX7F4nBekQT6bohv+V9iJhgigkIdyImFeDcIdRmHr/Hxu1
	 iDbK1wmfaK6HgzrIpZ3kqgi73Fza6AieixeUKL/iyk7IAxbKBSSxJbKBnAbchfzaaNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b54ZfdWH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05017606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b54ZfdWH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE891F000D9;
	Tue, 22 Dec 2026 10:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797934430;
	bh=YkO7IV5BAnlIKvT+2EX3lsqKIQ7n2Bo9m3mCXm5YT+g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b54ZfdWHcOzum6IH9Pef2QnH5vxl46nSdWAbjmBAhBaFWslA/1USlbVRePq66jq69
	 gAJj7vCEVR8jL/QeOkXve7vE+TG3acJqotrem9NYUHJNTKBwFueo3sTWaUV/Dsa29g
	 D/41Q7SptkGJCQ4ZuuQOQy9aTxp09/bqre7JdLM8=
Date: Tue, 22 Dec 2026 11:14:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Kalesh Singh <kaleshsingh@google.com>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>, Sasha Levin <sashal@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	android-mm@google.com, android-kernel-team@google.com,
	Willy Huang <willyhuang@google.com>,
	Martin Liu <liumartin@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>,
	Quentin Perret <qperret@google.com>,
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale
 free pointer
Message-ID: <2026122213-energy-unlovable-adf6@gregkh>
References: <20261222083919.1847464-1-kaleshsingh@google.com>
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
In-Reply-To: <20261222083919.1847464-1-kaleshsingh@google.com>

On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
>   usage from allocation paths") removed this code in v7.0 and cannot be
>   backported on its own. ]

Why can't the whole series be backported?  Why this one-off?  It will
cause problems in the future for other fixes and backports as well, so
we almost never want to do this.

And if you do want to do this, we need buy-in and review from the mm
maintainers that this is ok.  Please get that.

thanks,

greg k-h
