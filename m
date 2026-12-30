Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649281;
	b=urmbmhTTQpCYbZuZLL3mS0qfjVGox/4NMjBEZebSnN8obOq7HJt+phTUXVVbBGNKLbAm
	 zhSU/VZeofocWicW2CIp6wTjmOBajvUIYgxbdWJ9ZSrgCpzWFIm/ufPHNjahbcIDWEHd/
	 oTdOjAChvILlXFvsqHsMrGxBX7umTsG932MBC1C4DBu/X4bhn39c2LiobNc4DHPFu21dp
	 CthFy14EpnGzZJM+D5udtcVNAY0yOSl6Co9OZRFOaR77AxeBtwnBG6Vs8XGtlX5413W87
	 JWn4rVdGxjK8xMotm6KsxH0GlUXLXM1Ak6jWfq8qMAoZVn2URyJdtwbp1Py8tWNo6/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UTmzx4s+pN4cpcs+A8qGAPnxnSOCNTqZPBCTenOFsTM=;
	b=w7aypIIRtlil1/Um8t65u2rM1paka4U7QVbxJ4WZVEoOKLNtvt1FIj7FEFtmUBlwNCf9
	 KeNk654QkzITWvsB2TFrSj+ehmkfLYYDTh3ALz40UovDUL6dc6p3MaK/ZxRDBODOZk6pH
	 zX61Q1qoNTx5AA9A/RNmCL6IkZEg9woi6YauHqSKMYoLKULEAc0RNPmEcFfeGx6vN4jV7
	 E9eXyhsU5eedP0G5HF37+Q1uHBSSwAWaWNzSoepzbVq4QrXtsk6bNcsFvHuTk11dsrPE3
	 ONkYKN8cXMdpi5l5x+NBnQX2bTlUbLsP/P/0NqN/f3Aptb9DBeTw0iu3+egvd02YmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h261/v2h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199B3606A31F;
	Wed, 30 Dec 2026 16:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h261/v2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A1721F000C2;
	Wed, 30 Dec 2026 16:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649280;
	bh=UTmzx4s+pN4cpcs+A8qGAPnxnSOCNTqZPBCTenOFsTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h261/v2hUaIBugaz5RhFXUXZ5Egg9xdjJEbmLxGli82YqB9jJ7RCSNMkcVwtrzc6d
	 VdGyzwPGq4IuNvYfOTcz0RMCKVfMXiNIls7+AC3PGr2u/GfBg6DhHty6Ph/cKXLzbU
	 z4N17axU86moROt/Yt0/k2/vBTD+AIAX0loyVzc/L4Vi5FxDgmspkaZFIEBAiEtX+5
	 MeyfIob6NGLOQ9gZPR1dkvL0gG97XrI41fcxq4Q1kb6yZi6ucMJmDhPxKGEv+gTOG+
	 ggBqe9rT6/GJA1TmVoRFl/nkw7luZwcQ6C2Toiy9ZLGpV3uRIuZKKg5uiWD2yaFn96
	 tsJjF8H7CkDxg==
Date: Wed, 30 Dec 2026 17:47:51 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH 2/2] erofs: reject fragment mappings on the packed inode
Message-ID: <azU1t3tbV9KIFWO-@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229055945.677287-1-cui.tao@linux.dev>
 <20261229055945.677287-3-cui.tao@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229055945.677287-3-cui.tao@linux.dev>

On Tue, Dec 29, 2026 at 01:59:44PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> The packed inode stores fragments of other files and can itself
> be compressed.
> 
> If a corrupted image maps the packed inode's own data through
> fragments, z_erofs_read_fragment() can read from the packed inode's
> own page cache while filling a folio of that inode.  This can
> result in a recursive folio lock and leave the task blocked
> indefinitely.
> 
> Reject fragment mappings on the packed inode in z_erofs_fill_inode()
> before marking the inode as initialized.  Both whole-file fragments
> and tail fragments are represented by Z_EROFS_ADVISE_FRAGMENT_PCLUSTER
> at this point.
> 
> Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang
