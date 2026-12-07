Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650672;
	b=h1b+is1W5qb2Mvt5RSRmkj33ME1uSZC+TehGffjYGlawX080ClnItMs5BfRtITHXS95Q
	 dlh1wBqgifE8NTG1AjsskFoI2G/fafshkdY5H5brpm+hwIUXwonbJV9FD4Drjm3uuLopJ
	 GRZ3o052VmX9+EJB8R3pjkdT+dADVYIEJtF7jNfEPEd1etVvOSNIw8OEZ3n6cavmUExh2
	 QZIVhMtTMi8EkjqoRVBdUmYesIiBKXGfhWIYoWX5EizZC/+1duzVqNPu7+dBh3+86owTi
	 X/eNyP9rIYN3Sbv82FU13A+JisgTtiB/PK739HNYAf2wSwqeC9vHGh8KhV07xBEodcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650672;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=94WYwKpKr/MWcRBdxNw61kr7nwIp5IM0V9kf6wqUNd8=;
	b=b1XdNCI+bvOSG22iEqaAbkGY9V0hGzRj49EeTAwFGeDbrEz2IsAYdRTS0hBMr5gQO4Sl
	 9Cvpw6uen28fLFNFneL1lUahTcWvBBRn6P83udtKhqTnQhp83jPPSiz2iw3nf50rpZedk
	 J5WVPJk9Et5Qhmz0cQTTb4wtGc+Z6doFzWMJMwTyl4Q0bJXEHVhmIv4Cf3IKODaTO2sDv
	 sXxAx4HVS7esuHqEHj2JrrEvIR012tGXQqjuD8uSWEqQgq92kO+bWnLnJo0VGEJPUsVWC
	 5xkRdzzIxCMbzdPsDpJA4bV8iIEpdmkFfWWwQB9vIfSEvvKwPgY/iYYC/k8fXPTrXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfAKOr+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C73606A31D;
	Mon,  7 Dec 2026 13:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfAKOr+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9201F00A07;
	Mon,  7 Dec 2026 13:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650672;
	bh=94WYwKpKr/MWcRBdxNw61kr7nwIp5IM0V9kf6wqUNd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dfAKOr+XMpGMJzKnQNKmAv8Lk25a9h7KnwhA06XBFrTVvJjNwWTEhIyjqdt2oy3Ea
	 SQAB6glFXTSvWke7Z/VaR1wgn1jZZvEWgDuonCvyCBLosattRTa2yHBfmaXnslw90I
	 bovL6j80+vY75byqOb21FCEH1/N1oA8XqGUAqC7VJfk90d4uzZFzcbm/qG+ez5cfMD
	 cnyCSL+5yN9IMn13mUvAuLy6YTEPlpdqCIAvfbGCD/PEuEE6GHh/mtN9uX4QSzPLZi
	 WeERFB9S6h06xdIV03/vhHHOGaAEQr7dkPkontZ33xbALMdO/rtHM7kk9HrA2VIgJF
	 dgWqpUhRivOLw==
Date: Mon, 7 Dec 2026 13:37:24 +0000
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
Message-ID: <axa2X6pE4bNgAqWk@gremlin>
References: <20261206042154.2023282-1-hang.zhengyang1010@gmail.com>
 <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>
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
In-Reply-To: <20261206202147.45452ba4fe03ab0cd5464718@linux-foundation.org>

On Sun, Dec 06, 2026 at 08:21:47PM -0800, Andrew Morton wrote:
> Your fix lgtm, thanks.  I prepared and tested a 4-patch series:
>
> 1: add selftesting for 2
> 2: add selftesting for 4
> 3: your fix
> 4: fix MADV_WILLNEED
>
> I like the selftest to precede the fix to make the fix more easily
> demonstrable.  This does create a tiny bisection hole but nobody will
> care.
>
> The MADV_WILLNEED fix is somewhat partial - it brings in the memory as
> order-0 folios, which is current behavior.  A later optimization could
> make MADV_WILLNEED use larger folios.
>
> I'll send those out now - please review.

I don't see anything? :P I guess got delayed?

--
Cheers, Lorenzo
