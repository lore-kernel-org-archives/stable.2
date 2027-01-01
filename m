Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797411;
	b=JGEjF3tUqRdxBYkj4nlLDP0qhOrAIhqj3LYHT/ln1w1/o+H0cptHQlFazq+rmSDOX2sk
	 llh8p4ev9FIK4Ba63dqaswRifvu+PkPxFVxbx+VOI2EPFzzwO1BeMvfargHvRO+bOYIWk
	 0qwP3jWgPQ4Y5d5LT2yiA9myz1eiatnx6HvuVOAfAc4vs+vC1gC6ISqt5F1PixfCe+hBw
	 AEva5E4PYyneKHOY+oZN5nrUV4efWV4J9zimq6rrZcOYJe1LlitFR5XzFXw0j5Kg2TwmS
	 DL+fbT81vJhVdNn0VmXFYCd90POJCe7PjW0aURJp1D5kIz0L2g6yGKKPkYeNLTD+h3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797411;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=TT8pP3ENiJvAHv9NEJ698Rq5Ndb74g4lrSXziicG7c0=;
	b=1pDibVwfM4mrUYkR5qyXJRy4loGoG0EWgp1HkS9UlD9b4X8JJICmGq0QyTP2PpnrQktc
	 aq1t9VyCXRo3rk7TWMtpTLSjLTH5cnOEQSaMPzchSRH9X6JkmAVzz6Tn+VIBBA4c5Yzkf
	 8nbvXmbval7Do9SA+cJ9rz8OPSs1q1TUs1weKglmUr7QDALzBA5fx6NilJ2MUNKNH0VGF
	 SKu0R6CdxGHCFn1VkhxBP4N0hlFFOo8EGdzgtDl89aclwL5BB/8pTkg6P+cb899Gf0w0s
	 WFQNh+9frAW4NDJUlzN0Vf+stDWihxAy2Vjtnm4c0xXMWo9FUsxO9wJfVFL+dy57/lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WI+Dz51W;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12070606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 09:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12070606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WI+Dz51W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=TT8pP3ENiJvAHv9NEJ698Rq5Ndb74g4lrSXziicG7c0=;
	b=WI+Dz51WHDPQYQHzLAx23/ccuvZKaUeFIlmdrdRNYa+ZUBxPlAurAym+3FJBtI
	tCIVnnY1ulsH86BSpYg8AbwxxCL30z8xzaKYZeG04gbmuopdIyNpIj+aOkbBpene
	UJp03JbLOCvWU02Sb3A210VOTTLLVpFKRF8ThKdxPuXZY=
Received: from [IPV6:2409:8900:1fd7:d05e:a482:c103:eba6:e327] (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAHz847eDdrenIYSg--.61507S2;
	Fri, 01 Jan 2027 17:56:11 +0800 (CST)
Message-ID: <d4037e62-4933-4d55-b348-5670059de2e9@163.com>
Date: Fri, 1 Jan 2027 17:56:11 +0800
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
Subject: Re: [PATCH v9 02/16] ntfs: do not consume delalloc reservations for
 compressed writes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org,
 Baolin Liu <liubaolin@kylinos.cn>
References: <20261231-b4-ntfs-compress-fix-v9-0-42fb848c3f49@proton.me>
 <20261231-b4-ntfs-compress-fix-v9-2-42fb848c3f49@proton.me>
Content-Language: en-US
From: liubaolin <liubaolin12138@163.com>
In-Reply-To: <20261231-b4-ntfs-compress-fix-v9-2-42fb848c3f49@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wAHz847eDdrenIYSg--.61507S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cw4UAw43AF45Zr1rAFW3Awb_yoW8tw4Upr
	ZrKw1fXan7Xr17Jw4qyF42934fWa1rGr4UG340qr4xuFn8XFsagas8trnY9r40krW5Gw4D
	ArWDC347uwn0vFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2iiDUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6RvUn2s3eDvs2QAA3T



在 2027/1/1 01:11, Ernest Borowski via B4 Relay 写道:
> From: Ernest Borowski <ernest.borowski.git@proton.me>
> 
> ntfs_write_cb() passes true for is_dealloc to ntfs_cluster_alloc()
> as if the compressed write were writeback converting a delalloc run.
> Writes to a compressed file never reserve delayed allocation. They
> go to disk right away in ntfs_write_cb(). So the allocation skips
> the check of the free clusters against vol->dirty_clusters, may take
> clusters that are promised to the dirty data of other files, and then
> subtracts what it allocated from vol->dirty_clusters, dropping those
> files' reservations. Writeback of their data later fails with -ENOSPC
> and the data is lost.
> 
> Reproducer: on a 64 MiB volume, a buffered write without sync takes all
> but 16 free clusters. Then 512 KiB of incompressible data is written
> into a compressed file. The write succeeds, and after sync and a remount
> 448 KiB of the buffered data is lost with 4 KiB clusters (504 KiB with
> 512-byte clusters).
> 
> Pass false for is_dealloc, as other allocations without a reservation
> do. The compressed write now fails with -ENOSPC when too few free
> clusters are left outside the reservations.
> 
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
> Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
> ---
>   fs/ntfs/compress.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 688d13239a8..0decbf93517 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c
> @@ -1431,8 +1431,12 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
>   
>   	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
>   
> +	/*
> +	 * Compressed data is written right away and never reserved delayed
> +	 * allocation: the clusters reserved for other files are not free.
> +	 */
>   	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
> -			false, true, true);
> +			false, true, false);
>   	if (IS_ERR(rlc)) {
>   		err = PTR_ERR(rlc);
>   		goto out;
> 

Looks good to me, thanks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>

