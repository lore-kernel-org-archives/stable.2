Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100328;
	b=pehlRgJJy1g0LJC4SUnAWHxJ2bwPX744SVi5IwSMfhUBNxQfQxunGU8YjusW9L4G4WkD
	 a2k5PmDkULWXCpm1oWFsmYFmKwopYZyqhlRkAxDWsn4jI0m1WLi4bR8Qwvv9kNk0sROCO
	 0l+AIoXLvtv6ZPLTQVMKfB127sAoj694OljFa20Uq5wOlVeALQ2gZx6R7Krwm2lYgUgYB
	 rx9aby317AC1ATsJ4tveJvIft1/b0+EcECCaZy9VlvZT7tluv6iOLU8yw3U22xQGlksLk
	 bo8h5/mlixOkiS7mCL9hJMVKUuJgoMANZPYs0qAqI+kLx/pXHXLtCtm6k3eoVYHSSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
	b=HkXOm+0DsWsnnen2DjYljh5yV4P1bKqSaAuRFT9akOOf3BLIXcPxiT69xJkfSeW2RN5t
	 2KYT/SiHKAyyFNNS2KbqWc/0CYv+PE9KzTOVV5iqjK5KVc69M4mnnb5DNAAs9IkX5KfaT
	 812WFUh28EFzS+J2zumR399BVUZefezNVaWREszR4Q9lzXcSn/na1BIzW9rBUK0nvxw0D
	 FIJuUGnFrqnv2PwCtrKu/b8LxdcUvP9RxImKY1HQpfK8k2GGkqnolll/rMUUMJhta/1pR
	 QlugT+46+9GDPmkTEfklRJNcqw/uk34xoPfa0KuQ3IBXnRdpwl9/Ye5Pe3O0JGaAaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ER1iXZpK;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C08606A329
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 04:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ER1iXZpK
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so7117070a12.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100328; x=1796705128; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=ER1iXZpKwZZy7thEWzB+Sroyay3jiB0jZINAyhR+si9FvKWy1rk1Y3HOwxvYaii8q1
         D9EtDjcKcQNyHnKgYIjrBNAxVJEAs3p8qBNjCt/sYrYcxgSASz03zvsIcgvlPZaZMpx7
         29hMa80ZZYD77o9Th8CJSWjdsb0eGIspoEf0lu6jJNwYEjLOQysy5kX5taOMM7jxtuz+
         gNfKuGKISMGLKkDwfoPq0fzcVh8R5fMlBMih8dBwx8quL1EBLA5DSu89bsEkXEWrksPy
         rGmjZQMdZ5HKkqBRbaOKPO/ZJYoXM8ci7JDAc6nmx/HRa1iEgORMrH+YrNF4wMOVAiLX
         cvWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100328; x=1796705128;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVfVkpl5nGJi+I6TTFRbH4RjN3gawujLgNgI6EUCm0g=;
        b=TXRBbSNFpb8bLM+Cl1vQaHi+Fvr6i/daJOHUefQswVh7qWTUnKC1thG+9PK0ks4IRh
         6drbhSH1LKkZVG+abU/UMeHqn7i0xkVXRBPs+6qclFNnYlKUHjJGhVMReOYCod4Os7Lc
         H3xBmfPlagOjhYMpEClb6NFFDBIpKI5lwBdX3K3Q8ye+NFQ01SHCdrhf5256ua7Hy7mc
         IoatmEi4VBv/r1bCPeQCzY1JD1zImJXQ7sufShj0sYDpfyltyermT2AhgfvzmlP1zIjp
         0coETSaqIg8sl0oSgvJbjLzk/P31U1Bf8cj50jq8jHoI5AF5RzXf9NyioMPvW2OEyT0Y
         ebDQ==
X-Forwarded-Encrypted: i=1; AL+hErGbVFQfAY/oYHez7oQtiUJRNdocFhCvWds3Ex9Ff0nSejCazGsOf42VpWf7sydkKqKD0lPNNZg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/qdWoF30VskCjbXrVMZySCw0CnYfCn8fLmnGXPlj+c1/PPZvC
	yeULBdQYoUWFWvo4hMUnSNrZDVrJ5iJhud1q4Jp4q1ax69LFb36ZwT7w
X-Gm-Gg: AZFdTZctoNNfiEqR6nrFmL2f0vO8TFoNcxytcCi8nqEmt0C1Xpq0QS7CU52dEZFaaWe
	RlFHMnBbqTcWFkz4KYjaxJ76HIFfCclWD0yG/gcLtWDSQUf6AfmDtdnjcn9VJKDq3HQRL4kjl34
	Mpx1A9vgBfwXHm1QqEr0G5m5lnWF+F108CLR9VPoBcDjONKvOAj4oZiQW0r/9Y0ZRfcDLjvQ3Zh
	kcHudK4uBQ1OkEnexLexBctUl6lFsh4CWGNGDrkFz42bRULG+ZtBRGy8b19tDwrSQC/KJoe9wTX
	nG70nHatRsRAFd0sL3IOlKkLPIImhatK/t2L6OxgmcwN6dxZoP/2MHJt/A/9v7UiAGRGccTZD32
	RP2bos3jhausOqMoC7c7raG2DHCtoOu0Dcokxd/HeuDsiaiwBq/uU7xRSbWrQ7xBnDnv6TMk6AO
	Ciw8fuckRHRsBQCHJW0RBf/fDLF0pKW3UNE8f8gvd/wYpjsK1p3w7P1Qt5HCGgavrAqEiZEC16b
	X7jpvOd/OctQxm9MbLHJMb5k4NWQ9/fXtcbI6/Jhg75uZkMMuUbif2fQlsrxmbNCVNcRlWwaOvS
	VUgDIikklM11Sm8TWR4=
X-Received: by 2002:a17:90b:4e83:b0:3a8:32f2:f4a5 with SMTP id 98e67ed59e1d1-3b41c956a0cmr35901695a91.53.1796100327731;
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cff4c1asm19029157a12.15.2026.11.30.20.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:45:27 -0800 (PST)
Date: Tue, 1 Dec 2026 13:45:24 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Hongling Zeng <zenghongling@kylinos.cn>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/6] ntfs: roll back the size update when the
 attribute lookup fails
Message-ID: <aw5Q5Mpd5xWCYmqM@hyunchul-PC02>
References: <20261130030708.59798-1-zenghongling@kylinos.cn>
 <20261130030708.59798-3-zenghongling@kylinos.cn>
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
In-Reply-To: <20261130030708.59798-3-zenghongling@kylinos.cn>

>  		if (ret) {
> -			ntfs_error(sb, "Failed to look up attr %#x", ni->type);
> +			int rollback_err;
> +
> +			/*
> +			 * The truncation already happened, so undo it
> +			 * before returning the error.  A resident resize
> +			 * shrinks the value in place, and the conversion
> +			 * to non-resident uses FGP_NOWAIT, so it never
> +			 * sleeps on a folio under mrec_lock.
> +			 */

Could you trim down comments in this series?

> +static void ntfs_inode_rollback_enlarge(struct inode *vi,
> +		struct ntfs_inode *mrec_ni, s64 new_data_size,
> +		s64 old_data_size)
> +{
> +	struct ntfs_inode *ni = NTFS_I(vi);
> +	bool stream = ntfs_inode_is_named_stream(ni);
> +	unsigned long flags;
> +	s64 current_data_size;
> +	int rollback_err = 0;
> +
> +	if (!stream)
> +		filemap_invalidate_lock(vi->i_mapping);
> +
> +	truncate_setsize(vi, old_data_size);
> +
> +	mutex_lock(&mrec_ni->mrec_lock);
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	current_data_size = ni->data_size;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	if (current_data_size == new_data_size)
> +		rollback_err = __ntfs_attr_truncate_vfs(ni, old_data_size,
> +				old_data_size);
> +	mutex_unlock(&mrec_ni->mrec_lock);
> +	if (rollback_err) {
> +		/*
> +		 * The sizes may be inconsistent now.
> +		 * Mark the volume and sync i_size with
> +		 * data_size.
> +		 */
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		current_data_size = ni->data_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);
> +		i_size_write(vi, current_data_size);
> +		NVolSetErrors(ni->vol);
> +		ntfs_error(vi->i_sb, "Failed to roll back the size update: %d",
> +				rollback_err);
> +	} else if (current_data_size != new_data_size) {
> +		/* A concurrent write took over the extension. */
> +		i_size_write(vi, current_data_size);
> +	}
> +
> +	if (!stream)
> +		filemap_invalidate_unlock(vi->i_mapping);
> +}

Could you reuse rollback functions which were introduced by the patch [1]?

[1]: https://lore.kernel.org/ntfs/aw4WTiSNWO7JYxww@hyunchul-PC02/T/#t

-- 
Thanks,
Hyunchul
