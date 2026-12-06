Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796591197;
	b=vFj/Do5RThJER/uyf5qItFOUU9EnC7zpzOeqD3HLxH2h4VHzxu6r1YjEx/tc5l+XLfer
	 cYJNLUiSuATID46CIHzpW8TZsv39OW7GqycxDAI+sIspJI5BEz83DkE/OTeDil9bJider
	 ZuJKCrZPHuR3L6ToUAU9MICA604Bnm48SIdqatoHTOZh7aI7gj4chSCy3NMV1fx6dOp4t
	 Z105NEuje3LXKPPDXCamSKqhL35t0kJb8U0Up9LKRVVfRgh5A8eg6Gez011teXmi14JnZ
	 cbBQZiY/a9p73y5HrbFMMtu71iNHmpAOI2t3a/kxjUUCK4IelDgKHmg6lmortAQeI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796591197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ef3Gmtg9cWCxmxLM2EYwN4lAhqliP0NN9zDOMW86Awk=;
	b=YvdgVlqI17LtSSjj1Xf6gYa87dHmqqKTRSgqv5E1L0jbWdHmYwIVJAYNsPGOgplJ2hC2
	 6BkBmkKqpOrim+lBrdGfVXcTwKS6IQ6gbYVyg7LCH06F9hDjN9tD395xoBUos1TiUUtfd
	 gaoh1wovJQhvAe706gVMDOMiKi8hIHV3JJ9NXMHOu/S/ZWSA6XaddAhZY5SJqYF0T6B/8
	 wcy8UPqTXVh6mdiyWu998oaeUTjsyAd9azmU8nQrBhtXMoMsIfFj+wXcy2nOSKoX5SzRA
	 44T1BiziGmV67WY4azTJb/Oy2XsoDpTxYW/vfZmIvB7D7iBcvInyjHvFUfkgo5FkYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=19cfg1CP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4380606A31F;
	Sun,  6 Dec 2026 21:06:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=19cfg1CP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9031F0093B;
	Sun,  6 Dec 2026 21:06:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796591197;
	bh=Ef3Gmtg9cWCxmxLM2EYwN4lAhqliP0NN9zDOMW86Awk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=19cfg1CPTJZI6QMJq1RyvgWhKajjOuovS5ZCDs7IDB/R51Pwh9BSbLRSBjaDUAJS0
	 KstlvlENGce08pcxccXxlBxkWrNoyTsbF9md1gLevkkb16Zzuby1urgcZaNFgb0/tI
	 C6QEB/jVVlPkzamB2CKcHLd4Jr9q8HlgbCwzbgcQ=
Date: Mon, 7 Dec 2026 06:06:32 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: =?utf-8?B?44G+44Gg5pil44KS5b6F44Gk?= <1691565877@qq.com>
Cc: stable <stable@vger.kernel.org>,
	"almaz.alexandrovich" <almaz.alexandrovich@paragon-software.com>,
	ntfs3 <ntfs3@lists.linux.dev>,
	linux-kernel <linux-kernel@vger.kernel.org>
Subject: Re: [BACKPORT 6.18.y] ntfs3: fix OOB write in attr_wof_frame_info()
Message-ID: <2026120713-goldsmith-series-5b7f@gregkh>
References: <tencent_67C566122EF5FC0064BEA77899BB87B04908@qq.com>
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
In-Reply-To: <tencent_67C566122EF5FC0064BEA77899BB87B04908@qq.com>

On Sun, Dec 06, 2026 at 05:35:26PM +0800, まだ春を待つ wrote:
> The upstream fix 859d777646b5 ("ntfs3: fix OOB write in
> attr_wof_frame_info()") is present in 7.1+ but not in 6.18.66/6.12.120.
> 
> A crafted NTFS image with WofCompressedData.nres.data_size=0xfff and a
> file large enough to request frame 1024 (offset 0x400000) makes
> attr_wof_frame_info() compute from=0x1000, to=0xfff.  The unsigned
> (to - from) wraps to 0xffffffffffffffff and ntfs_read_write_run()
> overflows the single-page offs_folio.
> 
> Reproduced on 6.18.66 with KASAN:
> 
>   BUG: KASAN: slab-use-after-free in ntfs_read_write_run+0x346/0x490
>   Write of size 4096 at addr ffff888006a0c000 by task wof_read/976
>   ...
>   attr_wof_frame_info+0x65b/0x9b0
>   ni_read_frame+0x4ea/0xcd0
>   ksys_pread64+0x111/0x150
> 
> The same image on 7.3.7 returns -EIO and logs
> "ntfs3(loop0): ino=40, \"trigger\" attr_wof_frame_info", with no KASAN.
> 
> Please consider backporting 859d777646b5 to 6.18.y and 6.12.y.
> Reproducer image and static pread helper are available on request.

Please provide a working backport and we will be glad to consider it.

thanks,

greg k-h
