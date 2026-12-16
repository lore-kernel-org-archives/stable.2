Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440344;
	b=xwXC4G241lzdJUmP9+ZJvOPKlYhK22NG5EuQ5UtN4D89Gu6rnqyoml29LuV9GS9/AvTH
	 yV4bEdB71GhigXawdoQKsyCyBgt8j2GrOBxg9hgwVWkSzoO/u3/AjE8MDxS4tZICWu7AB
	 wOcLm0gThtTAdJU9u3qyPXUNuWiemCL9lVw2Jy6mPlTVYws94X2ntNNoX5hSIpp0NG77s
	 UYzRz9Pt2Kww8wL3jD4vyOMMWdGtD8WenrKIaC0vMUPBmRdnhAAvHeI8p71oLW30pLlbb
	 uyRzh5ArmPuTYg+Qk2AkS226SbyndWLtTuOtt081ELb6QmZ0y18gg0hLg+4JWQmkzcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440344;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oxp3JXPQTV9GonnGJvTsadeFitThb0Z3lBD4HmiJtg8=;
	b=gmb5G+cFAVxuAvCtnM1ZU13eOjNT6gNZ44yfsKXa4sOaE2Ec9RXjPufYnqkyyBWdoR5H
	 L3cGosWiLMmJvZP+49LViTMwd/Iv7frzv0iapKvuRjbEfSXo/96sflDt4qDTR0BicuCyJ
	 8AQJJAwwqXvW6hP7MoAaG19W1mj6Sjhf5DVsYa/cpuC753W26oPPwqaxF9feieMi4eYng
	 VbbgMbV5cqEIb4eTgRZLmzyHEnrdckO8H+oNOmMV+NWZJA5HegN7vfn+uXhWnEarZDm+I
	 fbp4xsu/zFwXz7fjKtP81lY3JBIO+P72p9jYagtdJWYjD6zV80lJT1r/fjJMjE9ajAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmtGUmHs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1354606A32D;
	Wed, 16 Dec 2026 16:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmtGUmHs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B1F1F00936;
	Wed, 16 Dec 2026 16:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440344;
	bh=oxp3JXPQTV9GonnGJvTsadeFitThb0Z3lBD4HmiJtg8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fmtGUmHsD1FmpiJP9MXiAo2yVmPN4hwsz9rSI7VZ/LkIkuFnjaD4PW4smLZyvcxx8
	 Gy4J57E/V+EuC/sV6Cq03G0z5zeAlp3twUPT8Y1jHacc4fpv5F7jR53kDVsVQGNNRH
	 1mmCjFWQ7ADRurAtMAt5AvrCklRth+43Xsk5fXA0ezgLfCL+j3/IWzaAYnro1KLNP1
	 lk2VFye3Gdke5RJb8mioDdZcTpIMOsdCuN+qw8veFOlFZehylZRnb133lrT2fD4lid
	 juF1h8jgB1omlUhkVrPngTkuR3ySBk4FmJMbV/HdLQnrVT3E6OWZaxxxPyJq0fOd8t
	 9GZt4V+o54gHw==
Date: Wed, 16 Dec 2026 16:58:55 +0000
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
Message-ID: <ayLDEevvqDxODwgw@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin>
 <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
 <ayK77pNp1yj5vukG@gremlin>
 <5eea7de9-9765-415b-b0c1-27476aa85b9b@kernel.org>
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
In-Reply-To: <5eea7de9-9765-415b-b0c1-27476aa85b9b@kernel.org>

On Wed, Dec 16, 2026 at 05:55:36PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 17:28, Lorenzo Stoakes (ARM) wrote:
> > On Wed, Dec 16, 2026 at 05:22:25PM +0100, David Hildenbrand (Arm) wrote:
> >> On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
> >>>
> >>> Ack, no problem!
> >>
> >> Essentially: not trying to make Linus angry by sneaking stuff with unstable
> >> commit ids in before the PR on Sunday :)
> >
> > The only Linus I care about has fur! :P
> >
> > In fact, I seem to remember you asking human-Linus to pay his respects to
> > furry-Linus yourself?
>
> You mean we should let furry-Linus send the PR ? :D

Yes, are you questioning furry-Linus's intellect?? Because I can tell you,
he managed to jump on the table after only 3 attempts earlier today!

--
Cheers, Lorenzo
