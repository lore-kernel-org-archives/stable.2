Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434073;
	b=ODzl9V+l7EsM1omgRAzP1Bn/ZwKcxHDRcWnISWH5gH427Pi9B7ew7AYJY50S8CaioeUx
	 +GVv8Z/yAooubYmyWUv8fvyrsIF34PBWsNnbS3EFMnYd0AHT+rHhcp9L1JIzNk7qQrjtu
	 yX68QSzkIuBKrovCUt0d4WUHDsz7Y159l4yJH8fm4Ioy+gYnytvWfF81T10Fw504QXzcH
	 ug5ufZYXEuJCz2g5STPErP9T6a5yE5fuMjGtfPJ2JmyWew3cGI6ZkF0HM2z3pctTKrazJ
	 H2kv6Watn+U2b7RhUeKPgg4/mF5S6mYYX8eKPFnbfMgkrbULvaWuQ6yPtzn48WfjMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I9sbn8OHTjzft4xqgg4gS2/YudGoAj5rBra0Nnpcyoo=;
	b=mkUCy/1Gfi3dPMe3sZ5ccrpFzeqwhi8zd7BEXLxSMqo43RetcX1WDIGd09uHxEmngd/O
	 RFN87TC9crfeuO94qMXbXZZ8BQZ05/fPLn1t913Obe9HilmgZQQqzTYmcWIBQ+YgQvvfw
	 HmS3ZnVLTQ9PK4jFGZkg8/3hSm+x0maKY2Y4vooyzkud06vujdNxepb2zXxsG9KqZaWL+
	 76Od1bR0g+LoMMMoZ7KwWqkz0FSQriGdTQUt1tgOuxD099I5FiUTQw+S6peh40eMUAASF
	 k3HLQ1xpRiqQ8QENTHO8dZI+PMSuX5Q5M5gITWrtImGu2cRAXPjK+hSp4bQgztSG2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aJ5wTr/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C991606A31D;
	Wed, 16 Dec 2026 15:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJ5wTr/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19EC41F01565;
	Wed, 16 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434073;
	bh=I9sbn8OHTjzft4xqgg4gS2/YudGoAj5rBra0Nnpcyoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aJ5wTr/46j15kKJnUI4gGIgNuAtNxRaj/jj5Cq5vVPryT81E18DdYClBeYocuoiPR
	 12a8tFdp7nDBwsGvEXCe74iWJlzUAlnU60uW+lQSuUMM59I6KvxAs7YJ6Ef+KYXRnO
	 ZbTc8iAH9vb78THBGN56FejV2ak6IhJ6g8aWwdVgFz0sKunFcIaVD09zNY5LgSqLQa
	 EF0s1QHH39rExw7r1K5I7zYhkHOT0CK4sqayonS7iMgdHNf5zk2vfaWa2QQMyNK9LD
	 xC45+zBt0eSrZpnHOnFVUTruslZr17eSMwWh0Om4qx3Z+vDO86n3NxvZoli+m72xbD
	 Ar8cS8WhWYSRQ==
Date: Wed, 16 Dec 2026 15:14:26 +0000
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
Message-ID: <ayKqwb6grRyYb9O2@gremlin>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin>
 <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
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
In-Reply-To: <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>

On Wed, Dec 16, 2026 at 12:53:39PM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
> > Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
> > want some more time in -next, can send as hotfixes in 7.5-rc1!
>
> No need to rush, this all has time for 7.5-rc1.

Ack, no problem!

--
Cheers, Lorenzo
