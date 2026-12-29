Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547283;
	b=DAXTtc/LjUw+JrfJrjaWTc7C+zTt+ZzfPZ4H3rHpKeouBKPePHORbVs4qTtUpGAZV0gJ
	 HYaRuMTbMa7vwdqN5DKYkU8WpaMuqUAOTay9jRJgfjJvcEaOZ+UCspNSwBMdQNix8MRKx
	 8cotUx5fqHuTgX4j2PqLbiKlQR4JuqtajNBDvL0MFPk3d+8wSvlDgG8yNo+fymE89gI82
	 gizRih07ci290/8WFkH/VOHt/k66wjsLG3cRK1ka1dJHrV6AmFUL1/9hKnS2vbqOo7Cjy
	 bwlKc6SUNMyre8EheKNTO2O7uAi9ToFm6h6wLKhyjq0d6BCQwPivWFwNuNGCSoDJrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547283;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TwIe4+5nY0yGgLLGwNPhBr07IbFEjueEENb2EanopOI=;
	b=16osQc9HIbiUjqujfZ19xumjQviY3XH24T5DQR6JMaYkoHfEP0/C7SI+byVGREgKBjZU
	 7q3GasV5DHxFc2MeqT3oQ0+IsoHXIpkW75OXrbpTnGN0plBqzJPJMKx+pbvXmouPZTqiG
	 UYxksfRaP/p11LH9ObKzl+k5WAxeZGzLQc7TowVEGX16p7cPW8p9NrSv9FCZAMb5KHpWt
	 J3dud6cMH8lyyQ3XHJ0xZEBspPxdgYyedL0LmYl+rudHKnUQZUk60AsVYePTX/8Q/jJ3V
	 1OxhHDNxXpUyc6usxakRA3Peq+qgBpMjiXtEbO9Awhyvh1YY1IprWbmhTmJkBZ7Otyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ8fB3zL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F64606A31F;
	Tue, 29 Dec 2026 12:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQ8fB3zL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38ADB1F000D9;
	Tue, 29 Dec 2026 12:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547282;
	bh=TwIe4+5nY0yGgLLGwNPhBr07IbFEjueEENb2EanopOI=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=oQ8fB3zLPsXuNQfiVB6DAnVVLbMfY9iom1K4W1Jx7sa89GM28WMmXL9+3kozUyrd4
	 aNWX4v4CNx+TD+xxhEid/ge+H3DSLO/QuHUe8wMYzpBvloztJxVVdmyDtm1HShSofc
	 Vr2+tWALQq2QPC9wYJh5g63R7NP8c67Yl7wtiWtBxSBFC64n56H5BA5fH6Pt4Gb+ye
	 LGmWkEX9iDN1DVHJUl7Aa2JAbZEj1njBFSJQpZHBKytlpwSQdPOjsE6Lej8Uu1Bspk
	 Ck9FiERr8vkfE+AGn7Qb3U1ID3oNFwnFd+g7E+NxZAtrWTr4gz2KMYi4DxYCavBvYS
	 Ij1kxCQqtZyeg==
Message-ID: <a73ae0f0-4e67-4ed1-92ee-df751ad5bf35@kernel.org>
Date: Tue, 29 Dec 2026 20:27:58 +0800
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
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Hengyu Liang <hengyul@cs.unc.edu>
Subject: Re: [PATCH] f2fs: fix to drop stale dentries when dirsync checkpoint
 fails
To: Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261217113318.3637829-2-chao@kernel.org>
 <20261229034947.a340107698b1@kernel.org>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261229034947.a340107698b1@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 11:50, Jaegeuk Kim wrote:
> On 12/17, Chao Yu wrote:
>> ...
>> diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
>> ...
>> @@ -624,6 +624,22 @@ static int __do_unlink(struct inode *dir, struct inode *inode,
>> ...
>> + * The VFS takes the error to mean that nothing happened and skips d_move(),
>> + * d_exchange(), d_delete() and S_DEAD, so unhash the dentries that no longer
>> + * match the directory and let the next lookup rebuild them from it.
>> + */
>> +static void f2fs_drop_stale_dentry(struct dentry *dentry, bool removed)
>> +{
>> +	struct inode *inode = d_inode(dentry);
>> +
>> +	/* don't allow new entries in a removed directory, as VFS does */
>> +	if (removed && inode && S_ISDIR(inode->i_mode))
>> +		inode->i_flags |= S_DEAD;
>> +	d_drop(dentry);
> 
> Per Sashiko review, do we need to use d_invalidate()?

Agreed, fixed in v2.

Thanks,
