Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170216;
	b=jBv9mF0j/Knb4RsL/raVEGAZclqkC7ZYtYJKI5RuuC9BMWFMqfXyun45qdwPC/SYU4Lt
	 GlA7qhOb3sy9AV/pQBLyOWcQtfxdBCcljyUnrbcE7EnSbPwLCTiz9OXO8IGKNADpDp8Ae
	 jtKbFc/NqSdOSGyDJQJ14Etpd/DowoavPIfEOfK+tfX91/7vSRu30YP6i08zNHb4T0IqY
	 m+mPlyo7gdlBEbFIThSXwaUEMlHPQxYDxC4tZXono7ma/NMi61kL9QyZiel7IMdPkrZQY
	 N3/sewEPLDEh9KgzwrxGnNQKFrgjYGRv9s3ODKfOUM3fzUZ0TFD56+eJbCTKUIF4B4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
	b=vX9ep/W7kwqau4vS1VIST+G0BusZmErWtVA6oWnk4hG7IES2mXg+Wsu6vz09fbNgA42D
	 EcSuYSzv8uKf3fDVYF/jA825/3WAY9MpLtL5F0Q5ZUoXiQPF9huc/gHKiAv/xsrFjemkQ
	 PWEvoSFaSIpLEdZDRTcEEplx3rrhvvc+5CRRU+JCaaxE30nlu9F9BV+b5hUGAMpA2CW4g
	 Vcg7a2KSSQu08o1U1qu2wPi+P1z7xXnnAckl4Lm4Xftyk77VmRxZSf1f3+YtzenEYXjY7
	 2xQUwosfMXM7KkA12v/kRD6OWW6tpdiJpBoq8J//MPfJNB1pVZdnlCq+/If9jFOQc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXEkGhZN;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58BC606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 00:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXEkGhZN
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso8658814a91.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 16:10:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170215; x=1796775015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=sXEkGhZNjoVoAC3IA9F1atUqv9zwxElGT1x9BoTxSOrOaIsnlswkYkd4DDwAuGnbWL
         +A78/rYwQU90XTDBIoAVST26tJ7f56xOQyUE/+JKWa26r5Jb44NO0u3WsRRu3opeumXf
         nh89Y1YCaVSQDAAHYW7IIrtVtxsL0qt8MjWk76ggG1DjZ44zEx9id/0XnFSXlRHBy6nB
         0eVVNtVAXuSpjb83s3dF4mQyxIUlA920C6yom7ViTs3MdvJTYoEze4a5GAViF+bSiZQh
         bHGVK7z1UyN9//z/9KdKKB9DCQtop/93Onn1gD3AJsNAIqTSur10xss2xPx7p+fl2F1T
         4EZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170215; x=1796775015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VKu5zzZhdcw3Tv8rTURaD3NnoaxPTIGwX383ipZZWEA=;
        b=XGzPuHr/gBrW2vKkDKn+a1VEdoL26nG0gL137DjYNOrNwiNl19DWzaabtOH1XYUoOd
         M8NGUoF4GRdzsisTKGy+WKqS0OwEBqtiD/AzBjDsrn3izuGJFTi4mEfQTsAP+XUCpfAs
         va/XCsyJISQFI3up+V3tIo7nCzRdOLzZwBkiEf6q0SO/dBMW0PR6lCJJDLaFu06JzxqG
         uohMabY9vO92p5ssQJ5WGrNb7+5XG4IhzUSYhBLZXyfnnXsti3pAspk7FefbRVz2KPqJ
         p9keqfMwNGl9DfR7cRArKD0MFjK9Bru+ZLRAMmf1FQhDVBQdXS6Oh7rmvjp0kR3Mdts0
         sPJg==
X-Forwarded-Encrypted: i=1; AL+hErHaV3iIdHn3wp0sHKY8mzkRHKzGs+FLjelpXp9aT3Q+bEukK7uzO58OHPgnTfdaDvcqNZ0PQU8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QM0qwILqP6/3/vj9H+cPIorDRNmTkQCITkNwIdLOIY3199LyV
	/j8RhgiWkgZ68mirYhpy9PQAUX4JrPNAPx/TaXSEMkZSmSQ2pOSJVZ10
X-Gm-Gg: AZFdTZeOiKXFdAyCrZ+3yX0fvkwlYxpz9xSGjJyGcuMQO405dnNXP14483wN7PLYBRA
	tkvrrjfIOlz8u67XP0jvBja1pRV3c/RxxiTbi94FaQN51bRypou6eOnYQswr42QhUlkvA39h8h/
	7OsjW/PNmZdK/ubxWg73TUdtkvAAFdnmzdJ30D7gINSBmCTacTRRxC+zgx9GgSL8asTARc2B+xd
	8UPqk9c4YzAI9pTaLRO0/qTv7oc+xAdC775iAtXzi0HHno4+s2/gOvKuMSGeUoGpLXtZ8YgMsDw
	9o30KHJ4GgNhlRG7VJXz4tX8ZGxd6fozD25L+hIEgUYfUZpoRULNUpcfPr04htN02y2h+ZChb5m
	X0iNI2NdobYarL+uas3Q86FiIr6adFnFrXv4mtTLDTah/uk3E+MZGU1A922tVSx7k33taiG200b
	aY1itGA09g/euBzXpRBmbePFJbsrmhazaUT+k+ehLwRlltJz0fs5xS5yCi15Wu8XnLqMRJfnI5p
	xKCKE84I3024J0gkO/jpHa9cpd3FL/Spt006RzWspTwQb15JX1nz+78CIbAI/Bz9ux9+1STQGjY
	Fi4ZarNp8tKha0v22Q==
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr23934679a91.17.1796170214702;
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm44234600a91.5.2026.12.01.16.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:10:14 -0800 (PST)
Date: Wed, 2 Dec 2026 09:10:11 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v5 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw9h4xSFE9uxTUyR@hyunchul-PC02>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
 <20261201111321.747420-3-zenghongling@kylinos.cn>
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
In-Reply-To: <20261201111321.747420-3-zenghongling@kylinos.cn>

> +/* Undo the deferred size update like ntfs_write_rollback() does. */
> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size, s64 old_alloc_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (stream)
> +		truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size) {
> +		/* Free only what the write allocated. */
> +		s64 keep = max(old_data_size, old_alloc_size);
> +
> +		if (ni->allocated_size > keep)
> +			rollback_err = __ntfs_attr_truncate_vfs(ni, keep,
> +					keep);
> +		if (!rollback_err && ni->data_size != old_data_size)
> +			rollback_err = ntfs_attr_set_data_size(ni,
> +					old_data_size);

I think this part can be extracted into a helper so that both this 
rollback path and ntfs_write_rollback() can share it.

Other than that, this series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

-- 
Thanks,
Hyunchul
