Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379572;
	b=xUUMiQLnfqa5N+rTJzU1tzVufSpV26cUlKjrQ1rzA3NjRhKs4/kFZVDURoQCY+2+IAEv
	 +zlzSRuhIDOHJzOYl52DvEv3mi2R5SShT9wybp1mkS6CVVtartZ29/61AlYqDXCW6EZ4g
	 DIUP6VKeOim0A6KLQYXBmB/gml120bCujVLYTy3iWV2WucVopaxDFMb2RNNd9289QSPRG
	 225q+HQSbR05b4CBhL+8kWLoXSGIogTAdTbfzU5vm+4/knRibIUOlwiYaBsYnJNhcfydz
	 bp73oZXdbVNT+XGRsRwCeKIgENSMqYBumPUqX6myC0oqM37Ort9Lddqiu4K60AaekdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379572;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=qEDEGXstGc5MRVVhGAoI2WIin/LQwB5saFxH4WwSzw0=;
	b=uIgs5ljcmf2X64XegF85pATlJ2QY4F7jg0XugR25odRTUv35caA4Fz2nPa2hXi1vBCpY
	 T0UqZcPU0F1FiMeqhAK/6G/9ihzUpePJkI/5Nhi/eFMc6j9pAK3ZK+sUlxZMVab1k8UNF
	 f3WD30hWo+saCkhypU1793W3/mqPZK2alJHUvKcYEIj8/G7wq0vDR8dd1m6G8xTpMMBaz
	 z4ZoAeuSj8D74AgPYZ3OC5vLL2JJwsbkv38MRsR/T/lxCLELdyICMquyrWXZ7SJonqrSV
	 t2LGIk7ddFOWbVmd6uaTnh8D6IILd3Lz5qAuD7hBUYCfYHZX/utgcULVB/GOxevZAvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GsRQzCmB;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44487606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44487606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GsRQzCmB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=qEDEGXstGc5MRVVhGAoI2WIin/LQwB5saFxH4WwSzw0=;
	b=GsRQzCmBb1k9A8eeUd8UlN0cwgs17ezIBNjcC3KRNfmeG4mSUbthjbNZsiGm3f
	jDGFIecysGhVO4JG2bgC+0LW2Xa/DJNlmLrmUMO9j/IBOpwOLw2J45ZxDm1vGIhZ
	EOvswpw9oY4UkiIdRgPtNLnhYUKwuP7KTI6JMo6M40+N8=
Received: from [IPV6:2409:8900:1fc7:c434:7504:5cc7:aed1:e845] (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3n3edkxJr99gcMg--.26146S2;
	Fri, 04 Dec 2026 18:19:11 +0800 (CST)
Message-ID: <e8077012-5b61-46f9-a434-6ea9d5f4f24f@163.com>
Date: Fri, 4 Dec 2026 18:19:09 +0800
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
Subject: Re: [PATCH 4/4] ntfs: treat compression blocks beyond EOF as sparse
To: Hyunchul Lee <hyc.lee@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev,
 stable@vger.kernel.org
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
 <20261204055442.3619912-4-hyc.lee@gmail.com>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261204055442.3619912-4-hyc.lee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n3edkxJr99gcMg--.26146S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr1xtr1xXry5uFWxKF13XFb_yoW8WF47p3
	sIkFyrKrs5Xw1UWwsxKw4qga48G395JayUG348Xw12qFn8X3Z3KryUKwn7WrWxArZ7ZFZ2
	qF4DWFW7WF45A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRaNtfUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6QBsN2sSk6AVFwAA36



在 2026/12/4 13:54, Hyunchul Lee 写道:
> nr_cbs is derived from the page range and ignores i_size, while a
> compressed file is only allocated up to round_up(i_size, cb_size).
> 
> The runlist walk for such a block reaches the LCN_ENOENT terminator
> and the read fails with -EIO. Every compressed file whose
> round_up(i_size, cb_size) is not a multiple of PAGE_SIZE fails to read
> its last page whenever PAGE_SIZE > cb_size.
> 
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
> ---
>   fs/ntfs/compress.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index b3fb72761c6b..375c49949ce1 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -609,8 +609,15 @@ int ntfs_read_compressed_block(struct folio *folio)
>   	cb_end = cb + cb_size;
>   
>   	rl = NULL;
> -	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;
> -			vcn++) {
> +	vcn = start_vcn;
> +	start_vcn += cb_clusters;
> +	/*
> +	 * A cb starting at or after EOF may be unallocated, so treat it
> +	 * as sparse rather than failing the runlist lookup below.
> +	 */
> +	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
> +		goto sparse_cb;
> +	for (; vcn < start_vcn; vcn++) {
>   		bool is_retry = false;
>   
>   		if (!rl) {
> @@ -669,6 +676,7 @@ int ntfs_read_compressed_block(struct folio *folio)
>   		cb_pos += vol->cluster_size;
>   	}
>   
> +sparse_cb:
>   	/* Release the lock if we took it. */
>   	if (rl)
>   		up_read(&ni->runlist.lock);

Looks good to me.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

