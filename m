Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746587;
	b=QpKJgQ0uo3HSIx7gkEnmxgKW4fev6JPxKKVL9LyOqNsLJNOdOMUp/ZpMQFeD2BE0vi0S
	 63OJdhAAuE5GUgBjHj+o6emJqWJWWZK/0WAPHVFR02xRBMEl0Sw1odqnJQBzChwZUXI/g
	 TTDHF11MGMjyTbWGHJzH6uthYZ7ZftbBKKpDWhvFd/RB3fSQuP3neoCKPp0UReFucZ1fP
	 L98FDea/UMlsUfUtRV/tPrAlAPuS1A53QeVPrtGH/5NnXMIqMlgURWpvpXcVR/65gQFVT
	 F4SFJ3HiPESNOsP73LEe2/KCWc2kZbAqfduIjGhweNsMuLMVBIf47viWCgnAF0sf9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746587;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K7mpAoTbB+oYzLCgRfmkhkZQhikNfk3cRqu6k+N15Og=;
	b=qwf3WdE/+U0zgw57nfDRlMkunGR1p+c41gLQnTPrmKfYbeWPVUzTeeQnA0qJp2vTv/tg
	 mQevmUqF0ypgcot6GqhozUdr1r9n2AG2gSjc5fy7/OG8dMA8fgOEYHk7ArfFZClFB3zSX
	 ioUHMErUFD3Y7DqiidIuxnLbUq4qObOiZthd2sqOsZoSvG/zpgm3SeNRsUdpaua/684Hq
	 TwgTl6LVCxKSBSuxd2lXCdlI0RLGWxr1MM09D8bIc+WQUvhg1/pu2nTG+s2mBew4bRARc
	 FKmrbMYdijpxmLOsJiExJILuC8rYVjsMbzrnDhNakMuf5JrYevTLG34CsRuvx+6AU4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=is+gEPNP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9567E606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=is+gEPNP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4311F000C4;
	Thu, 31 Dec 2026 19:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746587;
	bh=K7mpAoTbB+oYzLCgRfmkhkZQhikNfk3cRqu6k+N15Og=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=is+gEPNPOxyNPB8RnwO8GXKz4KkfqiEuYSyEXk0JU3Lm04m/a0xgWmUs0mWyEUIBB
	 bMJThKagW5mtGX0gvZp22k0slivG8MaEprs4JAdQ+vUSrwFs6dYO5l3x5XDiuZV6fm
	 Icz2aWfgeDrRM2dGf8LHK1i7OuCPjfIpUXSZSj1HGOIRSVUv7Q6kR5yJ7P9oBl1OiO
	 Xq0FJ5pQXLa+S0TvRaYck/iricdyfykO+qgWKfiNXonIsgnn22/VO6QvNIAzCWeQ5K
	 Cwt2OdAO04HSsZPp5YBWEQmo5L1jErN6uvKVQPJf3S1eWSm+ctnkQmlLzfZYiNqxYD
	 tHqUouis9MhwQ==
Date: Thu, 31 Dec 2026 19:49:46 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Forest Huang <foresthhys@163.com>
Cc: Chao Yu <chao@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/2] f2fs: remove file privileges during move range
Message-ID: <20261231194843.6bd9eccce2a0@kernel.org>
References: <20261229085254.3232230-1-foresthhys@163.com>
 <20261229085254.3232230-2-foresthhys@163.com>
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
In-Reply-To: <20261229085254.3232230-2-foresthhys@163.com>

On 12/29, Forest Huang wrote:
> ...
> diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
> ...
>  	if (ret)
>  		goto out_unlock;
> @@ -3355,12 +3365,6 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
>  	if (ret)
>  		goto out_unlock;
>  
> -	inode_set_mtime_to_ts(src, inode_set_ctime_current(src));
> -	f2fs_mark_inode_dirty_sync(src, false);
> -	if (src != dst) {
> -		inode_set_mtime_to_ts(dst, inode_set_ctime_current(dst));
> -		f2fs_mark_inode_dirty_sync(dst, false);
> -	}

It seems it'd be safe to keep this.
https://lore.kernel.org/linux-f2fs-devel/20261225095436.240008-1-vineet789thakran%40gmail.com/
