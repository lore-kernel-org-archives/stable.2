Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102283;
	b=mWERYDu+2sPu3uVuCsgETjntXoglyLnbTd21+Uj4Ykx6cYyg46Wd+bX/mcPSrqhb9kTz
	 I1q2TIPWsTjX7wgSEhVt7g5q4i/o75FXIfeYxWqcXl9V7Opm8EOCaCPW+zCJ6cIUkFY9J
	 OEQ+LAiKkwj0JaF0psE2wnJz7Jv2Wi5XF+aBx0rCOHUZWvmemVCouSLtGicPHpE0qp3Lu
	 jFEoKGpwgPw3Ngl3pd8fndu6enDl9ISIUXdaKuGQ22qBtBBnUUOQViAMgR7qk48oIj7u9
	 PuI+QVGjzkxnIGJs3Lz+WASRzQ5D7BD6O+MTQDtPbvVmWQcfzHFhJsP/INtKQ3ZKjkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102283;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8DV6hI13dBSG0NrzKs/luKEk2QprRV93BWX8a1CnA6c=;
	b=bk+FGxIteBJYPGQ/lOqsxuDYMRHhGvuQwTUpD+/QLUPu7G2lJa9boxmDLrqP3N4cF89E
	 57nAai1Xb3WAkTJxXRGF5To+oiyhq3BGG06nVM7XHpM4IHpePLK3jODRQOCD8FE0HcSJs
	 PYX7pYK1X5RIhO/WL74LeBQUIHoj/AR/R3IagyrzCl17v0ANohWeOAlwKVK0cewo2gFUw
	 X7ykuNBBIETu6GCLtiyAAehpzqYd3X2Ds8ALCOx2dwb1rOOks6L2ScWm/1CRhKdTI42Rr
	 4+ppFYacigC7R3+tAtrryEA0+C2uM3oZLBcfRwMRUsUJBGr59RCrogFrjrPryRv305Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqabxVG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9FA606A31A;
	Thu, 24 Dec 2026 08:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KqabxVG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C557B1F000D9;
	Thu, 24 Dec 2026 08:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798102283;
	bh=8DV6hI13dBSG0NrzKs/luKEk2QprRV93BWX8a1CnA6c=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=KqabxVG4Rlw55H1sUvaket92iPSclzpLY5EHCf78c7GG8tWDLYf0lzbrWxwI2Wn4p
	 l1eUZvKDVIQqOIb2Hdm+UsfYvke0M6A6rXeqonNwPcXAtksjO9YbHqI+HWVw7dxHi0
	 SH5PPwybQUAiDCUdwOsIA9tqKomoSGKtDIbNxjO5dDxMf951PSqPp+i3pJPECF6VVm
	 m+t9GK6mDee3Q6lOOOeoBDN8B1QdHkCIsdZrlKlGIVS1dICrCxLeIAkLkQEorveTN1
	 2I2o2cqDfixUwUppWy4RYK0azWxNyocRLjsfNBueQ3Z0fVvCwGRUuqtSxbw3odky+o
	 Qlk/0TKNI3Qkw==
Message-ID: <3bedeec2-b102-4bfd-8fd9-ec4bc8a54cb9@kernel.org>
Date: Thu, 24 Dec 2026 16:51:19 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, Wenjie Qi <qiwenjie@xiaomi.com>,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 pdaejun@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: cache: rotate busy entries in the shrinker
To: daejun7.park@samsung.com, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261223-f2fs-shrink-rotate-v1-1-10d349fe96d3@samsung.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 19:31, Daejun Park via B4 Relay wrote:
> From: Daejun Park <daejun7.park@samsung.com>
> 
> f2fs_do_shrink_cache() leaves dirty, writeback, locked and in-use entries
> at the head of the LRU list, but counts them as scanned. A call usually
> scans 128 entries. Once 128 busy entries are at the head, every call
> looks at the same ones and frees nothing.
> 
> Inode blocks of regular files are normally written only by fsync or a
> checkpoint. In a guest with 1.5 GiB of memory and no swap, 1000 new files
> were enough. Repeated reads of a file with 280,000 direct node blocks
> then grew the node cache to 1.1 GiB. A program that needed 700 MiB was
> OOM-killed.
> 
> Move busy entries to the tail, as is already done for referenced entries.
> The same program then completes.
> 
> Fixes: fe1c66b4a6e1 ("f2fs: cache: introduce shrinker")
> Cc: stable@vger.kernel.org
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
