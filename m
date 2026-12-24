Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083699;
	b=dRLPX+vWvoIisGRLc5bCNw17PlaeW366xy0HRsAshvfPd2zT49q5H09uKKNifIoWz9GD
	 ImW/TYJ9l52dxpvzaJkqtOFOuZSYQWmaqU7/IjF2VUacZSxzUrMoOjypoudjc6nTs9Ycq
	 qWEhhUZQKtjhVezTIOfOpUY7m4fM5FzhiX+1I5yRaour7/BXt457wK8narGWaz7LGN7rb
	 9+J+Eg5mzzzWgv5XA3cj3lX3+e0/RyXjrR8hlQZdPlIBWtDbHKVmD8H0kg4WeCRTd5NQ4
	 ggUbO+9jHuAh33Z4YfjqL1u0rz8kM423XmJvPJgo76Z5AZrKSsOG6ca065kTchckd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IEXJZJqFQhPSthWgOzLLYYLRptKwnWfaZRWP+qMd58g=;
	b=Cn/SzGlhvhRcv4mkYR3vEBZbWDrJssLnO5qtBt0AHa6qNAIAeIijIuN4A6vAUj+n8jTi
	 a9MPGNU+GVX3aw43K06NM2YwTsYLGLIoZPdXIC/84qYNHgsqtunqbOtJp/7rIo4jBwGzl
	 DOqCTXDQYjwDIQV8V79svWRLieQ2g40p3TYPcSiFCOguw3PFRdDX59MxMiTX/hPzZa50V
	 e3gTLKJXb9yCk2PfnqOYVL1BDkjnlUxXdltkItIa2H01LyX24Ms160Fnhu8nuoyDp5XLl
	 gh23yE3dRNvissrK1nCNIs3Llv+M4Z2q+ZIB6KvsGx6QmcPK1iI38BHIj4oh+9NYxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dSx/Ypl9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F12606A339;
	Thu, 24 Dec 2026 03:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSx/Ypl9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742C01F000DB;
	Thu, 24 Dec 2026 03:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083698;
	bh=IEXJZJqFQhPSthWgOzLLYYLRptKwnWfaZRWP+qMd58g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSx/Ypl9swBR1iwQyKTDEGkGfEyvgl4M2ySc97ciHUEdopB5rxlbvDYV/1PuZyF1y
	 jKwAngN1dxfJa1YE4NwgazWHkqxm/rumVCQQYSWip1uy9NKKSmWAlTFYXdyGnAu60s
	 Fi5WBSOLWWEYWXDjOjdILX582A4sEaZCgZO+VGj2vMS4GBnf6wxVlZiZhNmaiF3CZf
	 mvdeK7w3rCHeP47qYWDXNp/cKpM5JsRFRqdORvZLN5zxvhk0Yy0/seO1p3oQqQmpO6
	 Lk+6oMAMMx5VagJtB0jPI5P3aDSunXq6vYfn6Zzd0TlJolAsoqFyyx+iMGD/A/Alz0
	 DvhqHN9eGtXJA==
From: Sasha Levin <sashal@kernel.org>
To: Bjoern Doebel <doebel@amazon.de>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-mm@kvack.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>
Subject: Re: [PATCH 6.6.y 0/6] Backport of the pagecache folio refcount limit series to 6.6.y
Date: Wed, 23 Dec 2026 22:41:26 -0500
Message-ID: <2026-12-23-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221115544.3245732-1-doebel@amazon.de>
References: <20261221115544.3245732-1-doebel@amazon.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 11:55:38AM +0000, Bjoern Doebel wrote:
> this backports the remaining pieces of the pagecache folio/page refcount
> limit series (David Hildenbrand) to linux-6.6.y, completing the series
> for this tree.

Queued all six for 6.6, thanks.

-- 
Thanks,
Sasha
