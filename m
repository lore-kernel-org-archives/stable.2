Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990532;
	b=e35RmcE3U0n2dPevTX3nAnYLRHgfMMk0dBm1tvq26PwCnTZk7qQ73EGUJ/waYb+IUJfv
	 1nF/Ps8JsMt1lqyE6C4ZwwfmfmwmJi3S7TPGmZTRfcOb+CmCmSASuW168TXC12elnv5CP
	 vg7S9V+OFQY4/FIFJI07obiYyRzpEwg8N8m3NRDMTlsdhTKCh7/9jhhgQq6PSkYPUVBfF
	 ynMFAxRwKzsvMMwD3ImjVrRdRrkVeDF3OwbT61UksTPOAI4VkvlMnqh5HYGkCEmsbPlmG
	 m61fFWprZTEHjXGleuTZW/b2z0b8BgC8qBWOHaFYyrgvPasdRcYzj0rdn6aDnFla7Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990532;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=iMBBR9Mu0rHP3e9afIXR2Y3gN53GA8alH58oGme/owU=;
	b=brJuwdB0Kn/1mn5GGiL53cN504T1yxy0TQAM/Xlglt8X2RuF6swSmVrCqblSEqpIpUrV
	 J2x7yHB1GNIl9EZurX5HIGcQKGcNdoaKVOfgDzR50lhhFWHcId7WH4mCfPdHf6y5IhZpX
	 Gu+dephuUf+Doxt/Oy6R5Z0K+b0nijSz4wD/c5sGE+QB1hjOppFZYuH5N4RJOMt8CTH67
	 5tiTLkwzMws6uKyFBin7yMJ3lqJwSffhNakFaRBsC4i1uWjlFJG5+ZOHkKBVM1yfGLmV2
	 2/14KdLN32le0VIG8IUvKdYOU+vHp/7UA+Kds2U5s3hsb1UR+o5sOTNgzXUgQvHWdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E6+5ufTu;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 428AC606A333;
	Wed, 23 Dec 2026 01:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 428AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E6+5ufTu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797990523; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=iMBBR9Mu0rHP3e9afIXR2Y3gN53GA8alH58oGme/owU=;
	b=E6+5ufTuiLhAXKdHbce8upu0F+w89P5N1rOTJxXqYIa1WckL+grFkfcA0wfbxXv/vtPSpWHS/nTPYldURAPY0VLTGBlZ5lnPSqCu63HVvtHf6PPCo6GqruwWManrwsrQZeKUPs9qQB5VMtvU4+3/qnmhkKUoPHEaGIyPMPZjTYc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R561e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XIBoDdf_1797990521;
Received: from 30.221.145.119(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XIBoDdf_1797990521 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 09:48:42 +0800
Message-ID: <b941d0ca-5351-4273-a0e8-9e1093a4d0ef@linux.alibaba.com>
Date: Wed, 23 Dec 2026 09:48:41 +0800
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
Subject: Re: [PATCH] ocfs2: bound namelen in dlm_master_requery_handler
To: Xiang Mei <xmei5@asu.edu>, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org, co+a87f9952fe94a8d8@bugs.sh,
 stable@vger.kernel.org
References: <20261223005851.2879646-1-xmei5@asu.edu>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261223005851.2879646-1-xmei5@asu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/23/26 8:58 AM, Xiang Mei wrote:
> dlm_master_requery_handler() reads req->namelen, a u8 that comes straight
> off the wire, and uses it as a length over req->name[], which is
> O2NM_MAX_NAME_LEN (64) bytes:
> 
> 	hash = dlm_lockid_hash(req->name, req->namelen);
> 	res = __dlm_lookup_lockres(dlm, req->name, req->namelen, hash);
> 
> Nothing bounds it first, so a node in the domain can set namelen to 255 and
> make the receiver read 191 bytes past the end of the array.  req->name sits
> at offset 32 of the o2net receive page, a whole alloc_page(), so the read
> stays inside the allocation and trips neither a fault nor KASAN.
> 
> The protocol maximum is DLM_LOCKID_NAME_MAX, and dlm_do_master_requery()
> only ever sends res->lockname.len, which cannot exceed it, so conforming
> requery traffic is unaffected.  Reject an oversized name, as the other
> o2dlm receive handlers already do; this one is the exception.
> 
> Return DLM_LOCK_RES_OWNER_UNKNOWN rather than an error: it is the reply
> the handler already gives for a name it does not know, and
> dlm_do_master_requery() does BUG_ON(status < 0) on anything other than
> -ENOMEM, so returning an error would panic the sender.
> 
> Cc: stable@vger.kernel.org
> Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Reported-by: co+a87f9952fe94a8d8@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  fs/ocfs2/dlm/dlmrecovery.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
> index 7d519e31fcf1..62537172206c 100644
> --- a/fs/ocfs2/dlm/dlmrecovery.c
> +++ b/fs/ocfs2/dlm/dlmrecovery.c
> @@ -1718,6 +1718,13 @@ int dlm_master_requery_handler(struct o2net_msg *msg, u32 len, void *data,
>  		return master;
>  	}
>  
> +	if (req->namelen > DLM_LOCKID_NAME_MAX) {
> +		mlog(ML_ERROR, "%s: invalid name length %u in master requery\n",
> +		     dlm->name, req->namelen);
> +		dlm_put(dlm);
> +		return master;
> +	}
> +
>  	hash = dlm_lockid_hash(req->name, req->namelen);
>  
>  	spin_lock(&dlm->spinlock);

