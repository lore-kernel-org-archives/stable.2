Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253773;
	b=0F/gKVwrFCrI70/08L2xSgNYHF9d1S71vXTPdZz+v7sTV9GxEVTFoV9dt89VPtHzuHoj
	 b9AnQJHMQzFEpjCv7HkQwKnWz2qm+r6ngLDnJbL3eEA9kx26MNHMH7byWkOwkxrNLUG5c
	 fXxu3W/MUC3mkD1HNUgvgsrBvGfK0u0ZhSIsGqZSoJ1EEBJlFaqG5gWD1tvzxIA35bYBb
	 y9WytgXtTZmFa53p0wPvHI0B/Yd+FFiGJnu1w4c6meG7PLRme1LKMCqSvhEjuCxroKyBE
	 2twZ67yimyWkK2tueUxWRapxn7vR8gta80mQF0vrUZVf2s+lgDHf+CrwK4s1H6ea0gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/eQeccekeRTZt7LoEHjA8eO6T1Dxk378GERQYWRmMyY=;
	b=BLJU8WwdqxYpBe1pe2A1FVTz6hoGLfp/eODPU2729zRhk4gflUq+kwbybJPtCg0MBgv/
	 fvQCIfjzAS1UccgBpr0P6vsZFOtfidAtsy/gx52Q2kR+bDNP+R8jnF4hu3KWfBtsgVZva
	 BXhSUqIvN0LK7yz3QrPsNDx/5nyeUkxK+3x1ydxTWErJrzoos78LsUEPdyH+R2Wmh16og
	 Jbk3fSNcnd1tv5bnAu4cIpQ+76QzYI7jakwZWJJH2xbTGwq+QeVyzR5JjHk7WhyPnaEcM
	 qeyvi1goKGEbA6DRDgRMrocPKokrQSLL/o4kthDaS6es65rYfNAyMVw3TQ+dtbaDSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OL1yR8EO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A5B3606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OL1yR8EO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 534291F01563;
	Mon, 14 Dec 2026 13:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797253773;
	bh=/eQeccekeRTZt7LoEHjA8eO6T1Dxk378GERQYWRmMyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OL1yR8EOH6+zSW0bXqoZb8SOaSJ5ts8mFOFMeshjyNr2oam4mQtXnEYo6L4xYytiE
	 GjzlRUBy1IyAxGb4sf4pOR/9DAZQMycKfbnaF0eCJ1p5eN4pOHvP3aLenNi9u7Jd/l
	 K0VxgV61P3InLfA0514QiIkBK9AFVW/LoEUetWvU=
Date: Mon, 14 Dec 2026 14:09:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Ran Hongyun <ranhongyun1@huawei.com>
Cc: cve@kernel.org, Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	stable@vger.kernel.org, yangerkun@huawei.com,
	chengzhihao1@huawei.com, chengzhihao@huaweicloud.com,
	wozizhi@huawei.com
Subject: Re: [CVE-2026-98980] Request to reject: fix reverted in mainline
Message-ID: <2026121449-blip-donation-8174@gregkh>
References: <20261214115505.3446374-1-ranhongyun1@huawei.com>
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
In-Reply-To: <20261214115505.3446374-1-ranhongyun1@huawei.com>

On Mon, Dec 14, 2026 at 07:55:05PM +0800, Ran Hongyun wrote:
> Hi Linux kernel CVE team,
> 
> CVE-2026-98980 points to this fix:
> 
>   8189ab688f5a "namei: don't reveal overmounted entries in refwalk"
>   Fixes: 8ed936b5671b ("vfs: Lazily remove mounts on unlinked files and directories.")
> 
> The fix has since been reverted in mainline:
> 
>   214897acc8c2 Revert "namei: don't reveal overmounted entries in refwalk"
> 
> with the rationale:
> 
>   "This bug class is bigger than can be fixed with this simple patch.
>    Back out of it and give us some time to fix this properly."
> 
> Both are in v7.3, so the fix was only ever in v7.3-rc7 and never active in any
> released supported tree; the CVE's fix reference is therefore stale. Please
> move CVE-2026-98980 to REJECTED via the CNA remediation process, or, if the
> issue is still a valid security bug, tell us so it can be re-pointed to the
> eventual proper fix.

Yes, you are right, it needs to be dropped, thanks.  There's a number of
other cves that also need to be rejected as their commits were also
reverted, I'll go run the script on the tree again, it's been a few
months since I last did so.

greg k-h
