Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648854;
	b=dXS/22704BYBauOPKvc6yElId9by3SriYg15uhgJ/oy1Pj9jqf3Ip8RKia1afTaHfBFc
	 wWikECcoSONU+kVvVf3PtmWOkjJ0KIhuXYC1Vy0X9vg9xGXxu2sWcZAY9WE6VYeW6Uj9v
	 Tb17RrGcf3LVcBuSThqwwrreUlfCvcwpN2i6Zb+x+zXUxd/mGdGffBCuoxCShav1FT+gK
	 YWERPK8wnI7BjX4sm96wcGMAXSWF+7nfZn84kVRE8Qa25WWUufpin4O/uX02/9whxpVeM
	 zoDEVAZocB8tzMrd2qyx+BcnqflX91ZKNu+vRE4FUpqRd6kXEcfwFHNcN5NfgFsErbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tNtt+jQOqqjCwbF+xrH/89ZbTNy0dfOnT2qCKBxnAWo=;
	b=dnlTZVwnAWq8Tst0L/kDxVPX6JC9KEuCiz/qgEhe5KxMCJo5JhfV8H1G8AGZeUgpI0ix
	 OhDCcVgXAI3PQSj4caPl+J9iGcvoHNEhGs+/blTsYQoXDXRTlRC2hAvRwX4nq6Rnq5pzq
	 INb/VoYW5lJE/fKF8HWTIlMX4IdC4rhYuxVy7Fvo0lB4TFBtE75lLKPzpVhkIAoZok6xN
	 5jfsW+ITLBFxErlz4TFpgvxLhBZH+/VuNzUTHUpVwh0z1/7rh3ayrHrQoMzFZf2FsEiYL
	 w4x5LdsLkVwuSCenTahGcZDy9iORIpuzM5SEOpp94FU4CaLJZC6TZAPpVMCiN4D/Qug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HTG/apJa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BAC606A31F;
	Wed, 30 Dec 2026 16:40:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTG/apJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996F71F000D9;
	Wed, 30 Dec 2026 16:40:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648854;
	bh=tNtt+jQOqqjCwbF+xrH/89ZbTNy0dfOnT2qCKBxnAWo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HTG/apJaWyVP0r2p37dGtZkpGbe5vj4KgfbA/VOH+uRt2+eeXnCXDDTPkVNhJ473q
	 32MFj5wOJSQ6sowphwGtqT2qx8fKvCFzHQxdhAEltJ3zJUnePGFwHjOoXM7U4fw2E6
	 DzYcGiorOQM62YamobU+TvN+YQ1idJ8cHK5kmQqN7X8dMCia/AG3AZfnPH8o/Sar3Q
	 iK8rRUzAMw2uhe1rMnJhdlo2EBMjGklTlD/10hKewoy+p98FThfAUj8p/Xu3Wj08BS
	 dtX1ypwvg/Hi5/GSSLzt8jGnkhvv9o+2sNqOZ8ieTeg+2UzuGW42EN2vYfKfqmG+1U
	 gFLTIrSZAnUWA==
Date: Wed, 30 Dec 2026 17:40:48 +0100
From: Gao Xiang <xiang@kernel.org>
To: Tao Cui <cui.tao@linux.dev>
Cc: linux-erofs@lists.ozlabs.org, linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
Subject: Re: [PATCH 1/2] erofs: reject invalid physical addresses in 4-byte
 extent records
Message-ID: <azU0ELLC4_uG_r2s@MacBookPro.fritz.box>
Mail-Followup-To: Tao Cui <cui.tao@linux.dev>, linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>, Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>, Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>, Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261229055945.677287-1-cui.tao@linux.dev>
 <20261229055945.677287-2-cui.tao@linux.dev>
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
In-Reply-To: <20261229055945.677287-2-cui.tao@linux.dev>

Hi Tao,

On Tue, Dec 29, 2026 at 01:59:43PM +0800, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> For 4-byte extent records, the physical address is derived from
> a shared 8-byte base address and the physical lengths of preceding
> extents.  Only the encoded length is stored in each record.
> 
> However, z_erofs_map_blocks_ext() uses EROFS_NULL_ADDR to distinguish
> these records from 8-byte records that store a physical address in
> pstart_lo.
> 
> If a corrupted image supplies a base address of EROFS_NULL_ADDR,
> z_erofs_map_blocks_ext() reads pstart_lo past the end of the
> 4-byte record.  When the record ends at a page boundary, this
> results in a four-byte out-of-bounds read.  The resulting physical
> address can be reported to userspace through FIEMAP.
> 
> Reject EROFS_NULL_ADDR when reading the shared base address.
> Also check that the record contains pstart_lo before accessing it,
> since accumulating physical lengths can also cause the running
> physical address to reach EROFS_NULL_ADDR.
> 
> Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---
> Tested on x86_64 QEMU with next-20261221.
> 
> Before this patch, FIEMAP reports fe_physical=1 for a malformed
> image with 4-byte extent records and a shared base physical address
> of EROFS_NULL_ADDR.  Reading the file also returns data from an
> incorrect physical offset.
> 
> With this patch, z_erofs_map_blocks_ext() rejects the invalid
> base address with -EFSCORRUPTED and FIEMAP fails as expected.

It seems
https://lore.kernel.org/linux-erofs/20261230083850.696126-1-noiroao@gmail.com/

describes the same issue, and I think that fix looks better.

I will add you as Reported-by: instead, thank you for your report.

Thanks,
Gao Xiang

