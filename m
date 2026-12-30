Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650140;
	b=H+YmOtH68pSP19z5z3kNDbO2FIag0dIoE5S2QhET1uI9A8PUKsbl3xURn/xLKDjxcMVK
	 NYIRwgqwykFENOUXqg+fKO4rL0mryiCMG+NMK/FNi/6aYYTa2OF9jNo4WLr+dRPxliW+l
	 ljXh1GCFpVkk9ISHEw8Cyv3UAYz5JPU6RIzEorJdVFqtmui+Qtc16k2F1D3SPweBv3/IS
	 q+euxTKOooZVFw7WMwo+oXRNUrWojpYxEoK7tz9BoiSXZxsYCOZVx2cT1DwuyRfy+JSKO
	 NBz1iOWljTpvzRRXYALOEDnJIU416TK3fgH3fdAhpVElGntVKAyuKJnP3j2gm5SP1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650140;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+iKC+IHnMYnx7dfJUMYILrym2IVK2J2Rj2JXZAl05qw=;
	b=L2Kq15vh611PRqtTQWI7AaFwAoJBXVrLNVskj6lfsl843FA5BxYTGxnJPaAP4RhSZidm
	 qxTVDA0kdTFoDWN08OH5CiQoWhZXcZcy79Ooi/YkjOxY82dDKK64GKgenwxvleEhNhrL6
	 Qp1TZmTXzlB2NQGoGLhnCuz8YMhoMCo8dGr3i9UfwOEP3w3dRlT0fPzKjXXYvwJakcYRX
	 OsG5XRYEtBAKwpUldufBDx0bPUyx7ocfkLIjz5Vgq5qUmlAK+N93dk965VWOy8ic+apCi
	 3yuinqf6w3U2HQtmuBTvmhJ8/JjszSafT1QpK8Ij0xxzQ7l/ZNPoktiQnVSRsuigW8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLlXDmFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2330606A31F;
	Wed, 30 Dec 2026 17:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLlXDmFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 570A51F000C2;
	Wed, 30 Dec 2026 17:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650139;
	bh=+iKC+IHnMYnx7dfJUMYILrym2IVK2J2Rj2JXZAl05qw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XLlXDmFQYNNHWw13JqesIvHiDPcycjuRjR6vziikApf77myAtnZ4pMBgysWPyAOrr
	 KtezZ6heYqYdvO1usdiC++G/tfcFJk2ILJ52d9sRxszJ+EKQc7ydo0MZAeHAQJIEcp
	 qFu4t4m+mCedMxiZ1STKzOcLPSasiNs4lJx51TKvuAwlDn3L2IF5/PBMpNiT8Xrp4o
	 7XL9BBXzAB7vUqWTxEyQt91LRDN+7L903g6pI35/NVnxLz/2+1tweE8Jm1q+S5S5vo
	 hmWJEblG65OHKCc7Cltq8aH0YxIBlffix4TGrd+iUwdbcGBFX2FOZXDNalhHFy9Ap6
	 iOTrfoG+nuIFw==
Date: Wed, 30 Dec 2026 18:02:11 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Binglei Wang <l3b2w1@gmail.com>, Sheng Yong <shengyong1@xiaomi.com>,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH] erofs: account for fsoffset when decompressing
 tailpacked data
Message-ID: <azU5E-kqnlTqsV9s@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Binglei Wang <l3b2w1@gmail.com>,
	Sheng Yong <shengyong1@xiaomi.com>, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229053924.674324-1-cui.tao@linux.dev>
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
In-Reply-To: <20261229053924.674324-1-cui.tao@linux.dev>

On Tue, Dec 29, 2026 at 01:39:24PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> For a tailpacked pcluster, z_erofs_pcluster_begin() calls
> erofs_bread() to get the page containing the compressed data.
> While erofs_bread() takes buf->off into account when looking
> up the page, z_erofs_pcluster_begin() computes the in-page
> input offset from map->m_pa alone.
> 
> On block device mounts with a filesystem block size smaller
> than PAGE_SIZE and a non-page-aligned fsoffset, this causes
> the decompressor to read from the wrong offset within the
> page, which can lead to read failures or incorrect file
> contents.
> 
> Include map->buf.off when computing pageofs_in, as erofs_bread()
> already does for mapped metadata.
> 
> Fixes: c36ec00d7f67 ("erofs: add 'fsoffset' mount option to specify filesystem offset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>

Reviewed-by: Gao Xiang <xiang@kernel.org>

Thanks,
Gao Xiang
