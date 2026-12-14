Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263466;
	b=NBhL8zpo8fOXSE3llskPBDA4OwC5Gedc4ZVTK7uGQxr8ndFwrr5wFneRgr4YqMFgz6vf
	 HKqh4KZ6958dpH7yWvh5oDonHfEhqBPnA/VOce3xB4k3VCveU2eEbK6tEHhARVcROwRXp
	 AvvP4n8FPj/I5bgMSmH87XsqeMEK0bxVtjc3rCbUsq+KzNTC2f55wy6+ezcKFZ60vzpHq
	 bhFAYoZKhDBlzowEKAy8sXdgBrpsobhDYY75qTJaTdq4oz4H54g1/aujI8KSoYaHBi6Mg
	 W1JovdQdfkHuvEjpZ5iWFELbBnxwRUxfuk2iS/qv9N1tMX7mYpWR9EYcFew2ZAKi+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263466;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VR3c3s7uFW3zy1xBd8oNxy0VbJqJMkIBXUKpgrvxNKY=;
	b=W5YKzMZcmwZ4izf57+SGiTRN5B4y/uuiLBIqiVKuJvyacvUBQwZ+fCu7a3tbgZni7YX5
	 NNzyEmhXsV3UyDsz1T4mh6qX328S+EoKRxw+y7zNWZUIAM/SJu/hD96VEUGFnXxNKSYIj
	 VqgkE47eLFUmGDxvztPRC8OvYYq4R50jwX/+u7P2BNssFjiarCDbozGxGv6BB81axo8dC
	 prQ19JlAbnHsnjXi85WgiRfPEHfbeHof3LbmC14OM1GxjVFpznLcGxHKFdMx+OC8j/1XN
	 pccyAtRRmqRp9au0T9Lf3lJXa6hT6GRHDSKM+ZIE4MYDobUR3/0bhPg8c47sLsye/4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqKPuGUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99067606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqKPuGUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7B31F00936;
	Mon, 14 Dec 2026 15:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263466;
	bh=VR3c3s7uFW3zy1xBd8oNxy0VbJqJMkIBXUKpgrvxNKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqKPuGUkabSKOXZY8WR/fFQVaOFuoIOodpAmQXtqDJTPFIsTt2ae2Fe49J5Pg2t7x
	 7V+9zqUvf30EAZlwX05+UY4mJHZjmG7zHBeNjlYg4LiaqASB5PUPfaPtitfuC4Uebm
	 lwwDyqsRCNbkDXMB9R2FzWaaA0/KwYE5cNO0wmYdYg6S5JI8F0PkMtj3pxG+tIkCCw
	 VXuYaNu9YeDpegiHPNrWdhimIOaYnKlRzKoW7PVpQxDFzGmGYQxaHHiUkmV4sOs9qr
	 23Q4jD/iRWCbL7VEcyH7FqXBU7S2U2UyRlvKOoeV+V4Z9o0iyk1AWHSf6IAx4ShrPd
	 aAF/5iZ4tkWfQ==
Date: Mon, 14 Dec 2026 17:51:02 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <ayAQZp8EDf1S1dne@kernel.org>
References: <20261120174919.3789837-1-gyokhan@amazon.de>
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
In-Reply-To: <20261120174919.3789837-1-gyokhan@amazon.de>

On Fri, Nov 20, 2026 at 05:49:17PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 6.18.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 
> base-commit: fd7cfd39c88596fec816639ad83cbf3e9d316372
> -- 
> 2.50.1
> 

-- 
Sincerely yours,
Mike.
