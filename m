Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035245;
	b=iqD8Tt7c0kv22B/5pEDSI3uPrVOQTch9FpKw0UAULJZhY9syMVXNxRJX+FPLI3PubTN6
	 kTi/TPeLTwW/xjXlYq/0zx1cc3JUtOQ8rXRNSBpWx+0nC7C0Kv/ZNwfj+cza6mDiTRx1s
	 oMMzSlUayn0bMKcOnVF2aoKCMkMWwfbZZg+1IE2P/QkuYX6OmLfrTvwFGyma0IbHmKuxp
	 PG1sJpd9/M01oVRxoI/Nq6bhbIGwqwmd/l6GdkXDc3ny8flp8zgNNp3aFD4ZoLt40/qvh
	 wjLCJ5SLHngg5ewM974XGesNFsLPWGaSw+FgPYiZuOIjK2Ic82L4mNHsjbLOkk52V3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035245;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	b=AS3wYkfUfpzqZjFjW16W37jPRT7CO0ra5wpFqAqyOR5ivp3tlf66OlijQOHchrDxxf42
	 C1w8gZhU8AWr1zEtKT/1MdhkJ0FJir6XiTpf2RhAFjOXsvxbhNdIZM28l4qjDujFecAZX
	 w0h5qdkeAlM9jxRc+v1qdckwg1C4v7+6WPUWqD/Zxl9F1cX7GQ2v7zOupTsjv5rbIkea3
	 mc4XhsDC12VRrmv0KNfaiaSTus+tZQt2KBG9bdmXgiOq68OOUR8x6m/VBnzC4mSXGR64T
	 JQS9aBYC7/3vK3UF5MHrp0nO/Y+joey2PVu3wrmCXlf8+LmB1dwWBRWDwNowvRmElOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B1D606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5DCC1F00897
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035244;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bq8t2Z8ByNNjU68qaf3NPjFydYqy6tGmRTVBhdM/bM9hRMiJXtjL5ARcmMdOxg+r3
	 omPEKBpQlhIgj+cjJffAslNBLaQklURmh6y6mShQ+LcnjfGjzT5qE1U2eoKJRPRJYm
	 4ok+Xd9IEvLUMEDscZ0Q4oy+GHL+PXwfKchmbLgchFf4nGLhxMqCNXBRUFPLUWPBsr
	 xbIlT3uhePe3REr7jSZRVXEZ9VMyVx7gxXNzlgSyNAtu2gzSvMCPZT2QJ7ScTWs1UB
	 DFYLPlYoSvfXZ7+LQKrBCzEg2+h5bbYpx+v4pdk26h+cw6c7EUfD1lmNgdIJgT4iGl
	 58z9aogJSRi9w==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so12023444a12.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:40:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFi13Vvti/wAfRyxq4A9PWh6Ia0ifuaUXJJC6u+Rm7qjyBa4UaUea3rX2AttVPPECrCVgiQfk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oatl7y0AXhK9wG1FTZajlCVzoKDY+FSbH0zJl3jm+EUAlpAb6
	ur0Meze/GyQlLJWzLuOHM6wLIlT/FqJ3G7RPc7GrE8N1HbM7XfWpHLdzO8JRz5LFCuwb2PXrf9d
	Uh5mYDpZH7Kp+V2odw1chNL2uhsBHCLc=
X-Received: by 2002:a17:907:e00b:20b0:c4d:22e2:1a2b with SMTP id
 a640c23a62f3a-c513a47e2ffmr1760124466b.1.1796035243355; Mon, 30 Nov 2026
 02:40:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130065620.2178115-1-shawnq1@163.com>
In-Reply-To: <20261130065620.2178115-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 19:40:30 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
X-Gm-Features: Aa3M54oyUh9Dl2Qm0y0BuFf9coEB95fOCWLZJ2ghFd24sGQFbvaopT4uVJgyRoA
Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
Subject: Re: [PATCH] exfat: skip FAT walk for out-of-range readdir offsets
To: Shawn Shao <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -90,6 +90,10 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
>         max_dentries = (unsigned int)min_t(u64, MAX_EXFAT_DENTRIES,
>                         exfat_cluster_to_dentries(sbi, sbi->num_clusters));
sbi->num_clusters includes the two reserved clusters. Please use
EXFAT_DATA_CLUSTER_COUNT(sbi).

>
> +       /* Don't walk the FAT beyond the maximum dentry count. */
> +       if (dentry >= max_dentries)
> +               goto out;
exfat_bytes_to_dentries() has already narrowed the position to u32
here, so an out-of-range offset can appear to be a valid index.
Please compare *cpos against exfat_dentries_to_bytes(max_dentries)
before converting it to an index.

Thanks.
