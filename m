Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032185;
	b=L/rILJsVEHUFXI46UPIm7um2JOPNl6xKhdRSLnjnPbSumSwmhNGV57QeVKHXhkbq79eZ
	 Yc72ALqy1ByjVd0NLtb1DVSU/Bny4zgcUOlLYmZkYwABT7K6fQFwmT5AZxkWLlvKzOCnD
	 2XurkFaQjgmFP7/toeiMZbVrxZiAwlNW7A7o0X6DTOIRp8rUV34vrLTCOIPG8Q+twHv97
	 835Gd1uShI3VYwsaUnwwH1OpHHcc5txSyXyRJqb1Gddqk92rvqODJbZ7ct7iatUTkwMRY
	 l0Lo5OT7Lmyz8zHl8t9SGdPfRk4ZOFpSWT2SPGkgd78EfPhJMPcHnJcujTGNSAE6y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
	b=NnFsEmJ0Dkx5ItFLqnIG1kqoZwiiXRmDktOtjRkuolgMf8a21PqLmro9J8FF2E2nYKQh
	 DCvdbpplVdT90MazXKug6DxY5oznsBoeMLPCMTStk2RwIOD0ffmseElPmORkarfZWBkc1
	 REUKhmxAKRi8D3IQrRRdkoB1UdzkIfiwLsGLx5I0g/FfKBAui5NmJH8jSeBQzIOzoopyL
	 0BBXGJYv4jP3Xyr3gswLnMneTK4ZA2yAZz/QMSWQ92JOJe1UecpIxRRl0/joYDu8v4i1r
	 ryjMSZC0T+hkVAa1HM08+LlRoR8vGFCd9KUHGKsLmXRJ+5xhxHwhQdCahlDHFFg2zlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GAoByAnv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40F2606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F40F2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GAoByAnv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so84925335e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1796032183; x=1796636983; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
        b=GAoByAnv4u28/XbH4AazMojptyBNdBrpJAm+wrrHY78Ywc/U2nrphf6+PXOYafunGn
         7OH5TxmU7QAqwdBBoNfN/t2GQX6kghgPl998N1el+DiDp1buhWaEwmCEp/jqxwo5VBY2
         9EqKcykF+kiBADbbTYl49OIRx4oEBGBsW1Q4gK6KxFe2e8MHKpJY9ZsCKY8hVsOoMXSN
         K4jU4YcQDwOuyIQccb30SDGCbdoybwsKjyLLltCH8jhdvV78uiRmA1KKIVvbQNXhtAkj
         cl3rU02P0PJo2umqFCbAuqUQZmhe7dgm48n3+4SlRm3L6CBXShjsQQUDVXzGhn2QWGDN
         DjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032183; x=1796636983;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gUZKm0UUYT68rh5NzSe6hvpKZ6rwg3KOgfN57Mpqpvc=;
        b=hodgTOpI98Pw+yWu1e62PIAuG2u0gm+mk5ByvaYMAXsL1y2r71MqYkUMDIZQvJz8VC
         AjBAGgfnvlY68nhQEbmkmUr+IRgt57rEUbUiPrdwxU2IQ+BWs0+407kmfyr4YuFWJYn5
         PeSriXtO/cR78IMLa0DRn3+E4yEhGcSTgn8IryFWVE1robFxYHc+gbAcTN1RourIQhA3
         cnQZL8JakNE9LuTJdfEamEyT27Pi3+GbgtJMedzjbB4PkabRLQyyhrRnaetVowha7aO9
         kSlujdzs/ZLqx0v09Xzn1b9k+b8EzRVTadnQ1rVbA/DFWYviy6cMyYFzEOpYyCgjNxpx
         fuFA==
X-Forwarded-Encrypted: i=1; AL+hErHZ0hs4KLkfnWssyad/uijZch0PwglGGPFKRSKhHwuseGH958l+qohH50Xb9sp8/I5/aichGME=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a505XrEjxRh91lsfdrwYWi6GRbV6cJcGyXG9TsElRKbK28Qx3
	XjZh8u1NMf2tx3bf80ra/Nx3grsbIoJr31k0Bluk7/QRv8D1LEPjlxdK8HuE/pZntqA=
X-Gm-Gg: AZFdTZfTaiWDzAU2v6dMnnm7v2m0FP6VxI+s0vLfGdy7puJ3nmPTWjUfqZWwJuNmF2z
	WvRPioUaALKNe3ctjLqKH7prXdlzU1GzxuWx8cYM664KapMtkfycY/fW2vVwC3+Yho/XOK08TSk
	ZA6z250AjmJetep0ShRi6hok4uTg9qLGsyXbGGtgi5CxLhG5jnx1aVqGKo3JHgVtaWfTVwk9USL
	ZSunnAKlw25LDl9Igr36gXYVKcXGQelGZCQAFhf5AhipT+Yj7WR8lN/d4A3D/hD+g5ib4tvv/jw
	hfzb2lRrJfd/5uCVDAhOEJfcGiaotEy8V5cw4/jNZjFsNXof+qdxV+rTo3qQ79zA2I52qKQDPKy
	WrXuIi/PEgKc2gopoXTopdwbVGhOM+uQnkYdLupPl2r/pTnoVdaEt0nQmunEw6CG5kZKH148Ahg
	YDSuUUcRl7YwsWmHBiM0jn8VAlVUdMfZPB2ez+GECqs+FF+kb14PntCAUEGFVRDp9gAuNk3wiKB
	mhyc05a3Kp+OdxEwYA4f+bFQwDJshj+oUBemucumam3PTHtq/aTy+Dx7LPmGPYyi4MC9nu0+kUd
	CF7aoHNdVNWdsgsCcg9cZk02l7rLrWoxkzWru/asp8mTq0A=
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr649627135e9.25.1796032183102;
        Mon, 30 Nov 2026 01:49:43 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm864184305e9.6.2026.11.30.01.49.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:49:42 -0800 (PST)
Date: Mon, 30 Nov 2026 10:49:40 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: retry inline data conversion on -EAGAIN
Message-ID: <202611309478-aw1GHNeQ47dlEybq-petr.vanek@e2b.dev>
References: <20261130094048.1869586-1-petr.vanek@e2b.dev>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130094048.1869586-1-petr.vanek@e2b.dev>

On Mon, Nov 30, 2026 at 10:40:48AM +0100, Petr Vaněk wrote:
> Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
> during allocating blocks") made ext4_block_write_begin() return -EAGAIN
> when it cannot extend the handle, and taught its callers in inode.c to
> retry.  ext4_convert_inline_data_to_extent() was missed and passes the
> error to write(2).  It always needs the extension, because its handle is
> sized before the inode has an extent tree, so with nodelalloc a write
> that converts inline data fails with EAGAIN when a commit starts.
> 
> Retry on -EAGAIN like the other callers.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
> Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
> Cc: stable@vger.kernel.org

I forgot to append my

Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
