Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.157.23.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120167;
	b=3+8knhlN7NJmt8gKBBjMGO6L/w2hzQNBjo3ZK0pw36xTgGwKtUaHYn9h/Xrh5+RhXBZc
	 GQXcmqyRvgqgdjRWoXktHqbJomffBDqaDsTwB84Ko0A/T+ymOpQ39dDLpIRskDsEpvvgG
	 ygxIArMSVMIDB+UpyUS+EFC8N5TD8HloSLa1aG08idX1uvRi6dg5G0WUqackB5TgZ11iO
	 cyBV9RRPA2wAamIJcO+UU6m9+bkW09NGknrFHtslckrqTgkkJzlvJj/XvIPs6RYQq6jPV
	 MCaga6nq6W2uT5gGf7qe2bqOp6udTPM0Yolb0v30o32bWBFNtkQJ7+bvdxftc+hXEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120167;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy;
	bh=6x844CbYO2FiMmWOccrpTCdbjhHv/BXLoSKbUTJ8PH4=;
	b=JW//IdZBOSz9caUxQrbsi1/2L3UUYxCg6ZPT+jRQ8gB5zibiDQjHWpomfvkvsOrSOiLY
	 Cxa5E7n4ALAryHwU6wESNUAAdVce8EDMLE6JAgxzBgzvwYtonPps83WwjZ+nw7Oa9qdoG
	 ljn23BGSMV97pIIlv7Ak5X0jL1kyrYasxBt6xfC9+3iV8rNsqGaSvKcPZ8xItENQaNz0W
	 HUisrFjnTg9Qou978tzqJ3JpQidijBaI3l4b+YXd7mTqvivIDkQwnajlOOPKkmQaED7KZ
	 4DbkSvd/V9WhYGt1oEAeqnJDaSuM5MN/SysEssHPNNZsRej4NdIkbtznaJ1/K6WUvbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paragon-software.com;
	spf=pass smtp.mailfrom=paragon-software.com;
	dkim=pass header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=m6+MatrY;
	arc=none smtp.remote-ip=35.157.23.187
Received: from relayaws-01.paragon-software.com (relayaws-01.paragon-software.com [35.157.23.187])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A289606A31A;
	Thu, 24 Dec 2026 13:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A289606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paragon-software.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=paragon-software.com header.i=@paragon-software.com header.a=rsa-sha256 header.s=mail header.b=m6+MatrY
Received: from relayfre-01.paragon-software.com (relayfre-01.paragon-software.com [176.12.100.13])
	by relayaws-01.paragon-software.com (Postfix) with ESMTPS id F078F1D06;
	Thu, 24 Dec 2026 13:50:00 +0000 (UTC)
Authentication-Results: relayaws-01.paragon-software.com;
	dkim=pass (1024-bit key; unprotected) header.d=paragon-software.com header.i=@paragon-software.com header.b=m6+MatrY;
	dkim-atps=neutral
Received: from dlg2.mail.paragon-software.com (vdlg-exch-02.paragon-software.com [172.30.1.105])
	by relayfre-01.paragon-software.com (Postfix) with ESMTPS id 927AF2182;
	Thu, 24 Dec 2026 13:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=paragon-software.com; s=mail; t=1798120164;
	bh=6x844CbYO2FiMmWOccrpTCdbjhHv/BXLoSKbUTJ8PH4=;
	h=Date:Subject:To:CC:References:From:In-Reply-To;
	b=m6+MatrY3aj2aGC4bx+Ag9PT8+tODEgzqgbKl90cRTOwQAqqho3p2SzqahnJC2Qrz
	 +9YuS2kc6fls7ezCNpk6OlXEVVeNtLxPAWbLQU+8oUBJQYnC9gCStMTDvY/AZCWv0b
	 LerHZpT4JUdfPtIs4mzCWwmpJ94kBjslkqk0fJxc=
Received: from [192.168.80.128] (172.30.20.168) by
 vdlg-exch-02.paragon-software.com (172.30.1.105) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2375.7; Thu, 24 Dec 2026 16:49:23 +0300
Message-ID: <9eefc6d5-86d9-4b98-b593-e6b0b1dbadc8@paragon-software.com>
Date: Thu, 24 Dec 2026 14:49:21 +0100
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
Subject: Re: [PATCH] ntfs3: check split point bounds before copying the split
 entry
To: Andrey Misiurov <andrey.misyrov@gmail.com>
CC: <ntfs3@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
References: <20261006131029.2503576-1-andrey.misyrov@gmail.com>
Content-Language: en-US
From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
In-Reply-To: <20261006131029.2503576-1-andrey.misyrov@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: vdlg-exch-02.paragon-software.com (172.30.1.105) To
 vdlg-exch-02.paragon-software.com (172.30.1.105)

On 10/6/26 15:10, Andrey Misiurov wrote:

> indx_insert_into_buffer() copies the split entry before checking that
> its on-disk size fits in the index buffer. A crafted image makes the
> copy read past the end of the buffer:
>
>    BUG: KASAN: slab-out-of-bounds in indx_insert_into_buffer+0x49c/0x1310 [ntfs3]
>    Read of size 4352 at addr ffff888172fcc760 by task touch/970
>    CPU: 0 UID: 0 PID: 970 Comm: touch Not tainted 6.12.88+deb13-amd64 #1
>    Call Trace:
>     <TASK>
>     dump_stack_lvl+0x110/0x1a0
>     print_report+0x237/0x77f
>     kasan_report+0xdc/0x140
>     kasan_check_range+0x30f/0x350
>     __asan_memcpy+0x33/0xb0
>     indx_insert_into_buffer+0x49c/0x1310 [ntfs3]
>     indx_insert_entry+0x14b/0x480 [ntfs3]
>     ntfs_create_inode+0x2016/0x4b20 [ntfs3]
>     </TASK>
>
>    Allocated by task 970:
>     __kmalloc_noprof+0x349/0x6c0
>     indx_read+0x75c/0xc20 [ntfs3]
>
>    The buggy address belongs to the cache kmalloc-4k of size 4096
>    The buggy address is located 1888 bytes inside of that object
>
> Do the check before the allocation and the copy.
>
> Fixes: 82cae269cfa9 ("fs/ntfs3: Add initialization of super block")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <andrey.misyrov@gmail.com>
> ---
>   fs/ntfs3/index.c | 20 ++++++++++----------
>   1 file changed, 10 insertions(+), 10 deletions(-)
>
> diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
> --- a/fs/ntfs3/index.c
> +++ b/fs/ntfs3/index.c
> @@ -1899,12 +1899,6 @@
>                  return -EINVAL;
>
>          sp_size = le16_to_cpu(sp->size);
> -       up_e = kmalloc(sp_size + sizeof(u64), GFP_NOFS);
> -       if (!up_e)
> -               return -ENOMEM;
> -       memcpy(up_e, sp, sp_size);
> -
> -       /* Make a copy for undo. */
>          used1 = le32_to_cpu(hdr1->used);
>
>          /*
> @@ -1913,13 +1907,19 @@
>           * that (PtrOffset(hdr1, sp) + sp_size) exceeds used1. Without this
>           * guard the u32 'used = used1 - to_copy - sp_size' underflows and
>           * the subsequent memmove count becomes a near-4-GiB value,
> -        * triggering an out-of-bounds kernel write.
> +        * triggering an out-of-bounds kernel write. The memcpy below also
> +        * reads sp_size bytes starting at sp, so the check has to happen
> +        * before it.
>           */
> -       if (PtrOffset(hdr1, sp) + sp_size > used1) {
> -               err = -EINVAL;
> -               goto out;
> -       }
> +       if (PtrOffset(hdr1, sp) + sp_size > used1)
> +               return -EINVAL;
>
> +       up_e = kmalloc(sp_size + sizeof(u64), GFP_NOFS);
> +       if (!up_e)
> +               return -ENOMEM;
> +       memcpy(up_e, sp, sp_size);
> +
> +       /* Make a copy for undo. */
>          hdr1_saved = kmemdup(hdr1, used1, GFP_NOFS);
>          if (!hdr1_saved) {
>                  err = -ENOMEM;

Hello,

Your patch is applied, thanks.

Regards,
Konstantin

