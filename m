Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438505;
	b=LhWL8GkEGGMQCiF4m6Kn75QOIC33vIZVnf4AveeWXAmqUglHFlMisUZvFVT3jpdXHChL
	 irMkur79A3ZbeDu+DUQS6FsQn+NVATg/jpiwCeRI3cPp8kxlBCd08qebsX8jFZpA5U8Y+
	 ufaoJZIAlPIfpT9MAQI4ZWoEsnbTu+M4OPwQD8Pcliuk4EdabDoubx4dbxelFfrPc2c4P
	 +hRn0W1CWC9SGVUGaSn4BMUOxETFx3kIL3GDr+9x/pi/1n+kbbtWLaXqes0YIZjU5gin5
	 O3w7jFQLrP1ZRRuoBCaX8SHNUOz3b1n/0rppg6u2pFiPADuSl2H3ZVQTw/U3Gy7xELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438505;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+L85WfzDheSuGn38/Ob31FMjPmG9HWNZJ6h5Wh3XM4s=;
	b=t9BpoYAEbt05lgsfhbK8mEX/DGUzylZXBnvATLLBNn82nbKOenqS3o8wEBsumS0hUF0i
	 85K69bGypyPCv6IhNj3v06FSHyHQTUVDZ6OpA3Vf5oKFngrNw/lbenQBWxt1KwT028QOC
	 krcMoUmkK3PKrjYzEg+KtbFrKs+pIAJAv8WEml9Top6E5sT6W6bmIgR1msmnvG1FlRjtR
	 PMPLVQoRQGW+ww4J78ltgxvK/nv4NaOhNnE2mAI9k0NOrCmVI0ubNtETUdRZko8t2C505
	 6eKDmwnG2KlfsydmQnxhM720nE+NWYom4s16hOHZ+9Ugf3dBp3s0w9JJRq3QaphUX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHVrsqcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7777606A322;
	Wed, 16 Dec 2026 16:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHVrsqcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44F91F01562;
	Wed, 16 Dec 2026 16:28:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438505;
	bh=+L85WfzDheSuGn38/Ob31FMjPmG9HWNZJ6h5Wh3XM4s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YHVrsqcWXyTVH6CTRR1U01tQ8Q80HFziSeaj5SQEuh2OssnSeRUsSfNdjB8Qa5dLN
	 RxjXbNDwbU27Yop6fvyo2uRAJB4IpCVAM8iAMcNMiMowLZJ4qt/uE4JK9K2cORX/+j
	 zn30fm1fgwV0HkgeLOkpshlIdXzpIEAPPNMgvRb6ro4vSplcgM4+wQcju6AlxIIFAq
	 hwWKP7Pb9yvUpn439wdjfkE3RyznPMKTdSa5Qs6aAY9oPDt6Kzr5+U0frQwVXfgYBm
	 qcCGZaFRGhMZ+84udIsJEXi85eH5RvU27El+tOZ5qxrf1SZeyuHfVWSv0gHuSn2AfG
	 tYT46De9BoRfQ==
Date: Wed, 16 Dec 2026 16:28:17 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, 
	linux-doc@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
Message-ID: <ayK77pNp1yj5vukG@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin>
 <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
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
In-Reply-To: <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>

On Wed, Dec 16, 2026 at 05:22:25PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 12:53:39PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
> >>> Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
> >>> want some more time in -next, can send as hotfixes in 7.5-rc1!
> >>
> >> No need to rush, this all has time for 7.5-rc1.
> >
> > Ack, no problem!
>
> Essentially: not trying to make Linus angry by sneaking stuff with unstable
> commit ids in before the PR on Sunday :)

The only Linus I care about has fur! :P

In fact, I seem to remember you asking human-Linus to pay his respects to
furry-Linus yourself?

--
Cheers, Lorenzo
