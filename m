Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310086;
	b=NBHlp9KR0TOQ0WpvWtS0UVAs5aa9Hedp5tQgPaQ9JQtYtuFtvO2C2XArFkQ64MTpvR9E
	 4+eKR1XbEp4BkK1aGWfha/aetZXQ19SCgV7u2eiYGgVsW5upvzTaLOh/xeqqRgRq7APXS
	 9/+chxcWdefCOZZjpxSF9cAG+l7Emmbje61vNhkWz9/xZ29ABb9I1dNlB3y8lsm8JUsPk
	 scdZqnw4cEt22mgW6mmZcGOtA1YF9XEQTp60wkT99bXl+i0rm9+0fZlSFzUGyfnp2oeen
	 mWsptLK+vLpQEuPUdNCLyu25VXOnzzMaenMdHUUAHrxIH3GwZvaMorKaM6pYymu3PDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310086;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SOd5FNmmaPXJmV393eDvunfZNkubpYjbpB/aWVCRopI=;
	b=xh/r6r12ekZFAe05vtrYutkB0wzb5BFmufjKJA+HzRLdqUzyOdOyoNSZumPeh6O4Qkl9
	 NkUvumlEbtf1WbOKxcjXtadFegkCYM9+l7EPI8mAyfNZHsia/L50VCmHBHsrQwpP3D+xz
	 dkZLMrXmDnVlB3qRziq/B7OmCK4/1/VzBue6WfBRDXcykuPh6l0d+v+IxJxMDtt9ky7l5
	 FPN6TPnEM74pdjMtnW2Gw6lzrq8KHiFVfMiuP8eqszjivyE2gk0tsjD6zk2WJ1t7WuT87
	 r2gFAOHy1dD1VPyGQBKTyJDGwJoaPO7Ew2cz5w0PaODe1DI1Nh0KMfbsfS/OT4lsaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gW/+FJfh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4529606A31D;
	Tue, 15 Dec 2026 04:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gW/+FJfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A8DD1F00936;
	Tue, 15 Dec 2026 04:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310086;
	bh=SOd5FNmmaPXJmV393eDvunfZNkubpYjbpB/aWVCRopI=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=gW/+FJfhR5VJsbfKT/+2HOjf8gnPt4GRB3RVQutk2hCUIGRCyYR//oeKEzayAJHF9
	 /7POM/CKRHDSyUiqae+BvdJPwhgBDnL8cQhNdnNTlPVFvPaP2T+l/QEdMHApMsHRD7
	 +zJjziecqVumisl6XnlT71+9XrkQlIzKvEmCDGlX2L+js/kpd2A7yGIQE2Xocq44nO
	 15vksx+At5qYI29ozeQ0j1XNbnC7hB8euqd///S45u8AS4ht6rJJp68ZnqIJUrNBkB
	 2MnicDG2Zd4olY+XNvaY2HyuI5CYVaXwyrUMeVQbPB7ieAS3c/RJJ3OtL5Q0aF+UI7
	 BYmbKRFkxDbEA==
Message-ID: <fa5535fb-5596-49f6-83f1-8cb32d192efe@kernel.org>
Date: Tue, 15 Dec 2026 12:48:03 +0800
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
 linux-kernel@vger.kernel.org, zhanxusheng@xiaomi.com,
 Guikun Yang <yangguikun19@qq.com>, stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: don't WARN on a dentry of a missing inode in
 roll-forward recovery
To: Zhan Xusheng <zhanxusheng1024@gmail.com>, jaegeuk@kernel.org
References: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 10:09, Zhan Xusheng wrote:
> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
> 
> When roll-forward recovery puts back the name of an fsynced inode,
> recover_dentry() looks the name up in the parent directory and, if
> another inode has it, loads that inode to unlink it.  If that inode
> fails to load, for example because its NAT entry is missing on a
> corrupted image, the WARN_ON(1) fires at mount, which panics a machine
> booted with panic_on_warn.  The error is already returned and recovery
> fails.
> 
> To reproduce, create a file, sync, remove it, create and fsync another
> file with the same name, crash, and clear the block address of the old
> inode in the NAT journal of the checkpoint pack.  The next mount gives:
> 
>   WARNING: fs/f2fs/recovery.c:231 at f2fs_recover_fsync_data
> 
> Print a warning instead.
> 
> Reported-by: Guikun Yang <yangguikun19@qq.com>
> Closes: https://lore.kernel.org/all/tencent_BB8EEFED1178A776D3B5A8151FED28F55407@qq.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
