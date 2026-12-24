Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119757;
	b=Lz2CHqRb7cl7T3rH2BEyoPUhBZQo9IQ4PcCpRywtMLRf14sEFKHYH2VaK5hDAyZTTECO
	 fuzlGUshVEKoHTyg3Pq2fZgGiREhkXvYvaNUxWeXRBkwIGENB1D+rz4HTh0P00Wd3/xLf
	 CI9KyEVkBeQjJh8t2XFRzbc3T8YiPvkBDIwDMheORVXUGyZGkJA9w8SVbMe/7NmxkaViq
	 gRCdq1utpBDapZ1znYYvp0sWb6huedEn7ISoY+P0CXJ6CnX1fUiJZCYj/YaaOUUdwvmKy
	 RVEIKUGgXIEwFFEeOl7PhAFNJ9tWpZPBXIYgWp8JMkm2sEw2CHBCHzhy0TgBjLqYceg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119757;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=kK2VsTN6Ulh8Jqj2so74LVHNmO9lypf1YOp9+gnmQNw=;
	b=4bfi+uGdhAXSlUzx4FZVf3GNc8yxULaQeG0p68GQexV/ybo3JkQJ7uDmLaDTTAuQITIF
	 So8o4lPjtQpu+dxYmFUodubEQ0beKBYvDq6AA3E9YhqpBp9ncDiLAPKXMMXcQ4/9RpM2q
	 MnjgpqlIruEShVQSX7P7pkqSH7IyZetUeK1w4AeO3PKakCjE7KZR8QgLQ2hlwWXZG5vPL
	 1FP9iti+DJUgM+m7rnCcA3wzxeZv/SO+WfltYTaA2FaIoFhe7VzGIs0rA1XkjiWS5ngYH
	 GoZF7LPv6r56hGeLf52p3jZygfZhFfvWtBkcxe5wB3tgJ38sPyMFzIvrWqJrXWzxUzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MSwYtUTo;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D633606A31A;
	Thu, 24 Dec 2026 13:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D633606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=MSwYtUTo
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id 089B31D06;
	Thu, 24 Dec 2026 13:43:12 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=MSwYtUTo;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id A8E1A1CC;
	Thu, 24 Dec 2026 13:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798119755;
	bh=kK2VsTN6Ulh8Jqj2so74LVHNmO9lypf1YOp9+gnmQNw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=MSwYtUTon34YOcT6iEkMnX2gypWvcRENq+Q0kLy6Q6DO9m//Fnl6SwIaQCljguAfO
	 RPvkEfg5wumEi7la30QFc644HvVJzHgFf/6QSts4SAF0lRAqS91HNY1MEsoK0Jk0Tc
	 eXswLT3aOjSDOWNS62Sg4FS+oKNdYHiIIiivMZ4U=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:42:34 +0300
Message-ID: <206831a3-ab5e-4c4e-8182-3fdb6e22d555@paragon-software.com>
Date: Thu, 24 Dec 2026 14:42:32 +0100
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
Subject: Re: [PATCH] fs/ntfs3: fix cluster over-free on allocation failure
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>, Zhan Xusheng
	<zhanxusheng@xiaomi.com>, <stable@vger.kernel.org>
References: <20261023023424.4003943-1-zhanxusheng1024@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261023023424.4003943-1-zhanxusheng1024@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/23/26 04:34, Zhan Xusheng wrote:

> From: Zhan Xusheng <zhanxusheng@xiaomi.com>
>
> ntfs_look_for_free_space() returns in @flen how many clusters it marked
> used, which is fewer than the requested @len whenever wnd_find() falls
> back to the longest free run it could find.  That run is maximal, so the
> cluster just past it is in use.  The undo path after a failed
> run_add_entry() frees @len, releasing clusters that are still referenced,
> and a later allocation can hand them out again.
>
> run_add_entry() fails only when its kvmalloc() does.
>
> Commit 0e5b044cbf3a ("fs/ntfs3: Refactoring attr_set_size to restore
> after errors") replaced wnd_set_free(wnd, lcn, flen) here with
> mark_as_free_ex(sbi, lcn, len, false).  Use @flen again.
>
> Fixes: 0e5b044cbf3a ("fs/ntfs3: Refactoring attr_set_size to restore after errors")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   fs/ntfs3/attrib.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
> index b1c315206ffa..fefd201809a5 100644
> --- a/fs/ntfs3/attrib.c
> +++ b/fs/ntfs3/attrib.c
> @@ -199,7 +199,7 @@ int attr_allocate_clusters(struct ntfs_sb_info *sbi, struct runs_tree *run,
>   		if (!run_add_entry(run, vcn, lcn, flen, opt & ALLOCATE_MFT)) {
>   undo_alloc:
>   			/* Undo last 'ntfs_look_for_free_space' */
> -			mark_as_free_ex(sbi, lcn, len, false);
> +			mark_as_free_ex(sbi, lcn, flen, false);
>   			err = -ENOMEM;
>   			goto out;
>   		}
>
> base-commit: 3ac032ef6ca8e47bb06d1e189dfcf88fa0a09c75

Hello,

Your patch is applied, thanks.

Regards,
Konstantin

