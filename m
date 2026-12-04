Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378958;
	b=dHoiveg9nZk5bXQS5VnVIxiIKovUteqmQkTbdZ8BcNrCBi4/yQqTeWTMGzLjRKvo0Xqr
	 ykRFowwcdtKm8o05UqiyLHP8FFTslaCaeEefGdiHre5lc9KkGBR5G6Re2y2Rd/N58XUZN
	 s2YIUg+Bo9+zi+kyFcJ596PDzysfV887GTVlxG3+9E19d0ST+o18GD1PI2lj2KjL494z4
	 bq9BidBn/eI0O5dQazQ9v7QVFNJFoIfyJqY+/W4ekCXPQqtBAr158QRXYHDfgUblxL4cE
	 ZAUMsnE+oaiNLK4zLJfSDU5sjaFZNd1CVNrgfeankl8bBjNIWRqSCPb5eUnclyzAd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378958;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pSNuXXrJ6wVg32xViu6R3as5J2g9NOAe67fBu9Gt36E=;
	b=W8NicxjgCZ/5cD8cHIrDrw7vGe7DlSKJ+l+sd6oFHMqJov7atiAXWnckY3DERyeWoyTH
	 oiEFZtZSG7DOgGJ/ySBjEL+LibLq/sa00NjVKuI1fY2oxOjJDLrPawCbhJqGAHYCmoZR4
	 kLTvAVaXEAO9rtT1JxyLIqGdNhMNP41Mg0mXD3N3GUgQJWUfeMi6EelTp3aBwi1SJy7+I
	 02M58R/PkcQkt3Wm1XFcPJXvudXj2n/gwRWvPL3ru55q0Aaj7mVRoetb1FsobS2tgQQ0Y
	 nHdqSZ/vKKfjn2Fw7UPHDZqupcqCagDYXTGSmKrJydh0aOkcaEJtVJb1TxgVN/vS8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="B3YSsud/";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D13606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:09:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08D13606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B3YSsud/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=pSNuXXrJ6wVg32xViu6R3as5J2g9NOAe67fBu9Gt36E=;
	b=B3YSsud/l6Xltdgac3o5lVAKYVCRKD5rydQWXygL2EYYOtNcfJSFzvKTMa/AYw
	tYE6/AVaEHo8532yGudASbasQaWD5248iMg8tWj0mTX3yXPh4Q//LXWadgaPAYT3
	NKMAsVOIxulYZIhmf9XPvfaIXP6VQV5GxOpcyHjhBXyQ4=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P4U7kRJraKqEJw--.7450S2;
	Fri, 04 Dec 2026 18:09:00 +0800 (CST)
Message-ID: <40e8067d-402f-481b-ae42-daa003424c0a@163.com>
Date: Fri, 4 Dec 2026 18:08:59 +0800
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
Subject: Re: [PATCH 3/4] ntfs: zero hole-filled pages above initialized_size
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
 <20261204055442.3619912-3-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261204055442.3619912-3-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P4U7kRJraKqEJw--.7450S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF4kJFyxGrW5urWxuFW5GFg_yoW8Gw4Dpr
	W3uFykCr1Igw1UtanrKrsIyFyIvr95Ka1UWFyrZryxJF93JFn2gFyUKrs5WrW8trZYva97
	ZF4qqFWDJF4FqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2oGLUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hzSnWsSkTymNAAA3-



在 2026/12/4 13:54, Hyunchul Lee 写道:
> The sparse, hole-filled full-page path is the only page completion path
> that never calls handle_bounds_compressed_page().
> 
> The omission is exposed when cb_size < PAGE_SIZE: an earlier compression
> block in the same page can fill bytes above initialized_size, and a
> following sparse block then completes the page and marks it Uptodate.
> With initialized_size < i_size, those bytes surface as live data instead
> of zeros when the page is read back.
> 
> Call handle_bounds_compressed_page() on the sparse path as well, so
> that bytes above initialized_size are zeroed before the completed page
> is marked Uptodate.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/compress.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index eb2538b4c713..b3fb72761c6b 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -709,6 +709,8 @@ int ntfs_read_compressed_block(struct folio *folio)
>   			page = pages[cur_page];
>   			if (page) {
>   				memzero_page(page, cur_ofs, PAGE_SIZE - cur_ofs);
> +				handle_bounds_compressed_page(page, i_size,
> +							      initialized_size);
>   				SetPageUptodate(page);
>   				unlock_page(page);
>   				if (cur_page == xpage)

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

