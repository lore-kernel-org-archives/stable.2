Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650927;
	b=Hm7/TRt1TCNuVGwePpwHYeSYxjaDpKidD8zvDazir/ZpR+5yAqk5F+kpGA9yLaeJwDHW
	 Y7otJe4sgCWx/egjgRa1bLn+n+g532T/hLgxG/rlcECANR748ny1YrJznVksouux00v4T
	 wxtPtVPHenKmHRQuWNaIopU0UHe8DYzavO97SyzbvhuG42UhmgbeYoNtYNX/xuXwr4SLj
	 ITmQUtY6hShNI5NNTcsZylTKmawSY8JK6DSU9oRvXMdp/eCXn7ZFBLWI/p+bFF0Ns4Zhr
	 gHU+aplfcq2zH6hGuAGamWlejdQty7Upf7ZN6szF9qD8VE5lD2VRYRYZpekFq6yGZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650927;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=abVnnc8x0R33L8i9T4GQnPfM28H00Rk7wD7/AB++dwQ=;
	b=30OBiINJU98vmvbntcZkJhwOEiH5Llp3E1FX8jLb0x/ZVSaLbVlm12EpPCJ3wsBKuhBe
	 r3bzw5dkVeWCh6nN7u6tIYkE7EHzmzOo5uiG0GJquUN9oVtJLee5JS9xFRtMKdb4WH8TV
	 L29NfBWUWmjerE79wpvl/hX39Hbx7hjro94hanMkertgSanngvlZnX5mYs6WRAYuZwwbD
	 yO/9FGQ1YkjdFl94mUfCkeDzSI8MFOxeT9tnu9heelOzrAJ5uCtVTVWyHFTdv62JdnydZ
	 6HhK7OSUebYPxvlwoN1tjLDBiGb7iuWrDEipFth7Z54wRcnyvwJ6AcnZ8RXbupGh7Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpIVWN5l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F0606A33F;
	Mon,  7 Dec 2026 13:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WpIVWN5l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259901F00A07;
	Mon,  7 Dec 2026 13:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650926;
	bh=abVnnc8x0R33L8i9T4GQnPfM28H00Rk7wD7/AB++dwQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WpIVWN5lBmaxgHuSwjGDck2gikqQJ8X19MkqigF3533trAz8DEndIHMxF8C2DH2QR
	 VY2MaCezSqChxFTm0HNBQUEmUuRjmTCtKsUZYVfXxsXRJW6TWRpc7MGmPLAhOngrUN
	 Rg5iD+8vdl2SqboHSDBi7iTTSjYIIcD5+Xg5oixyuY0ZH35EQp3qqonNQvEblIbKYX
	 7WU5++XVK11brStJfViGXb0QtiJKHcfAy3GiLJTNFSzeIsONRoPcnhoW8/EwGhn1nI
	 +dFP+12Mq2/364Pjn2YqOFMz4Z96PFX8nJtpsJEYNYJbNyxSLW5K1YUw2J4PKcdppf
	 dMnQWs/HEU02w==
Date: Mon, 7 Dec 2026 13:41:59 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, David Hildenbrand <david@kernel.org>, 
	Jann Horn <jannh@google.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kairui Song <kasong@tencent.com>, 
	Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif <usama.arif@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/mincore: check each page's own swap slot in a large
 shmem entry
Message-ID: <axa3WDXLyaHJEngw@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
 <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
 <axa2X6pE4bNgAqWk@gremlin>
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
In-Reply-To: <axa2X6pE4bNgAqWk@gremlin>

On Mon, Dec 07, 2026 at 01:37:24PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Sun, Dec 06, 2026 at 08:21:47PM -0800, Andrew Morton wrote:
> > Your fix lgtm, thanks.  I prepared and tested a 4-patch series:
> >
> > 1: add selftesting for 2
> > 2: add selftesting for 4
> > 3: your fix
> > 4: fix MADV_WILLNEED
> >
> > I like the selftest to precede the fix to make the fix more easily
> > demonstrable.  This does create a tiny bisection hole but nobody will
> > care.
> >
> > The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
> > order-0 folios, which is current behavior.  A later optimization could
> > make MADV_WILLNEED use larger folios.
> >
> > I'll send those out now - please review.
>
> I don't see anything? :P I guess got delayed?

Actually could you hold off on that.

The submitter has flooded the mailing list across multiple subsystems, and I
don't want somebody who does that doing backports for something I (it turns out
:P) maintain.

I'll take over the fix.

--
Cheers, Lorenzo
