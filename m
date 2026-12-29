Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516234;
	b=OpWgDL5ybtxwefpyaSiOBXgLUKvW9kkXuN3XdCD77n9XfZwzbyhsVlvM69LW45C8g9CI
	 4t2xFggf+E/Aot9yht2nWlaOfWLSjHEnMaAvgRLd5g+mFLUZ/tXZHnH6xqnGItF/PwVrT
	 h4LIAxwvAkK2AbIsjLiG35EMf+oA1dLj+IY/RaMeEyE0oPJNeyuSh3FZ6hoZGJbqDjxQx
	 DIWZR5P9PxY0uBn1TCRy+NXs6jQD1df800w/WIj//77TszUW3uxzB/MmZSdzQNNfBoiIM
	 d8K9xE7YSI/3JKk/XQwhghZ4lG0EY8M0fvqvjATc71Uy2/Ux3r4XOjZfKIsv++/vJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZfcYSFQmHxWpSmKzLmeI9Iy3YUg0YSjP8e9C1EVy/Hw=;
	b=Yjy3TrvzrgG5yv+4W/YcBfQ0MbC35e/ZzHXuruq0ZIjL4L0EbhNBUIHP+WjH1IzFrSza
	 trKZslx54cLiX634pxz0HPLPQ9OgRdwC8N8OTTgPLrxPu4AomihG9ltUdCAlFmWymX6T9
	 HSxaxL4nAA3RlSKHMbUjH+e8gV2SxGlZ2yAoBquqydfOXvn8CToeOvTJ7OMjcOmnNsUg9
	 RTwIJYjXTkvzulroXBLM6C7v7bfXjrQUGuAgYNWGK+Ok78fgZN4gZfsy7aGPidSISiv35
	 k3ltrjVyKQ1+m7uqYDRKizvZ57CsQ1ixloTkFBrq3gGJ90N42R5O6S18Fxuh69ZIzqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVXXmsGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB368606A31F;
	Tue, 29 Dec 2026 03:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVXXmsGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76B331F000DA;
	Tue, 29 Dec 2026 03:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798516234;
	bh=ZfcYSFQmHxWpSmKzLmeI9Iy3YUg0YSjP8e9C1EVy/Hw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MVXXmsGqnfAmDcnjc51Bqg76SuGNg1pwsfxIjXSy9xPnYsoYvXOa2Vf8/xEGjhHb/
	 4LSVOLEdqEGgSc33SID5luCgjnT/77eGH+k1pnX0/0Cp8xkJLfbdrSVyYcMdTLYA6h
	 SXEqC4iiO50O+bvaxYfdh6FI3dFSRdylOcAbzBMGnceCR7ZyHlJOhKR7OHvZWkO96d
	 lZ4tPv8ZveAgxq7DwaIZuEDrH/x9Hb9/dts6WrVvoUuntM5H3zDEd6J8t0IF8lbHAB
	 1LDdVOqcgKDZvIgPMt3iEVTDz84xyKtkxkPrTkr4f7U9zUz48wvu8NA+oK0NalXvPB
	 JSeThBf4J+62Q==
Date: Tue, 29 Dec 2026 03:50:34 +0000
From: Jaegeuk Kim <jaegeuk@kernel.org>
To: Chao Yu <chao@kernel.org>
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Hengyu Liang <hengyul@cs.unc.edu>
Subject: Re: [PATCH] f2fs: fix to drop stale dentries when dirsync checkpoint
 fails
Message-ID: <20261229034947.a340107698b1@kernel.org>
References: <20261217113318.3637829-2-chao@kernel.org>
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
In-Reply-To: <20261217113318.3637829-2-chao@kernel.org>

On 12/17, Chao Yu wrote:
> ...
> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
> ...
> @@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
> ...
> + * The VFS takes the error to mean that nothing happened and skips d_move(),
> + * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
> + * match the directory and let the next lookup rebuild them from it.
> + */
> +static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
> +{
> +	struct inode *inode = d_inode(dentry);
> +
> +	/* don't allow new entries in a removed directory, as VFS does */
> +	if (removed && inode && S_ISDIR(inode->i_mode))
> +		inode->i_flags |= S_DEAD;
> +	d_drop(dentry);

Per Sashiko review, do we need to use d_invalidate()?
