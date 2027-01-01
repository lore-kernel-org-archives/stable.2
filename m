Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801837;
	b=REX5HTu895yYLypqwGcYWTTWL8GJuirtew6fsyIHxo+W7x3bq15Im8ZIz2mXO0ZxB9Ag
	 Dqk0IxCxnd1X1KT7kM3nVVgYFle1zwkEImbk6gcqEmBshP0TcAjFaMcoj1knbDFNERIBU
	 77wIYF/1nikfN3nVAdr3XitXgwx+fbQJft+nfbYF/brU/b4VdHeHgGAl8eXvdZuj/ebwq
	 ctDFhO+cG9fhnB3/Y3wTcYMugJUitDOLsp4Scda6mTySXDp8zJ+/qRRRR9Ps4zxyTWJg1
	 Om7/F4EClCLI1bDY0cV7mK3hd6kFi+ChOSOQkyUbcCIcbwxGkU2VNhP9ca0n1fdjkXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
	b=UsbNlVyZRUxFoibH6CUKXBwp8GJy8+Rcw8eiY/fQiK/fiDFpNz7n3u+iu9uctZX8Rnqx
	 b/EKtlypH2ikVdHm8yZIZzegQjD/P9wxki95cSAEwcB0s6qv9kmNOR4/b85Lo0PrGqB9r
	 0lEvKbAp37ZGotziQo+V8bScBJXKQmDd27BnSarDVBPZjjmcvF+3+FhnaTMwyIPkY8brs
	 3ZmmPLScTc2JVyILHjOtVmbqwY1o6xc1pW8fG34rhTFumlTS8coBm0dx2HPSs+HsjDyy5
	 FQ1NGJRg+Zzznl285rzD0WVxWkHwr6ApZ9NDKNvwrXyZPdC5VOjVwHjdmIOtG0G0YjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D9C606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 11:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D9C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so59869525e9.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 03:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798801826; x=1799406626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
        b=CKuzJG31q0lSOfhs0wb4zFq5IRu0JH2eQy/bP6E0wGtidgAIe51707E4ZBkMSajjZ1
         cPNZcSaclYl6UJRK9HWttn0i8J8WhHBhoufEN1tzgiXgZpn5WjPZ7ddvF7noVDSz1Ts5
         8Z3zEUg3EQUbzqA/s2Vh1dU1B9DD+A1yEiZBTup992G9fQ31HOo4TVZWzz7Yc8HCTzVw
         Z8sVmFcddPGPF2D658LEY7qVzPyLJzKuTF3A/YQSjaKTnQYTSFAIKljSUwxVhPXXltaI
         Ovg8ShIfpBWYpLOsVba3zTTnJ/HysU7P7tEWa1kepxd7Kfs2UrlddKP04J1oFgaz0REi
         Xs/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801826; x=1799406626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
        b=XIXn9PGYnpx/ARaCYFlVfLayhkVR3VksiDgrJFAKLVNv5FdlWQNvcxXQep0WV/zJjb
         8c++MnsikB3C7xprSdQ3fcKksBH5C5h/pAyO9EvGQMJzreJ16MQLBnhFemQWoOgR/PXx
         xgcSU8GBnsqA+vanb3oxHJiQmBNOf8DiwT3Tzt1I8k00izvvVxwwOobdlWXf9F1cM7ve
         G8a6EQq8xzg8/k8qC8IyoXzHAjktDsJELNI/VWVvdUVUFvMsKwXiWbQWooRaX1MFA2AW
         PT4FlNg3xLRNuD4Qokn35qbM1Uzaulzt9sW7M3/DX9NarFixuTMaCdS+8fhxp39zVFYn
         TCWQ==
X-Forwarded-Encrypted: i=1; AL+hErHqBff4iv5cvrhNDPQyp5Zwl6/I/ysIbhsWB/vvdwWJMZMCJSF9iWHTPVhmyT8ZEVgaWRNyJa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjqz1omNHRio4zjHktPOVQZCAh5ACcS5ohVoTzsZuBah+/+CtJ
	ReGlacLibffy6JXTWXSZq30uTwggubxY/Ui0Jjh69knEHoOcD68imDkQJqVNyj5NaQo=
X-Gm-Gg: AZFdTZf6t4/A3o3nanAd4+mYNhFaDs6Nr4cRCt03PDazi6hfYrCrTpwizOJIJGkEvWY
	fAChyMFst7dqtMBqR2J2h/gXCMGvRtQhDsL72andzjqOUz8u91UvXfXUKhM+hinjPJsIaprs2ql
	KH3KMFua+WXK4CnWjnUZ+DShKwwy54aVVDsHcdrvy0qSrhjIQydMCg/uD/V/g1+e+THxMCA0DTf
	Z+1c216jykmI03quCzcqGOZkC9BNuoqtcurGuuUqP7rEF2/UzPsaiVAKbMa3ES61QgJxsUqzNZd
	7H4M9tvC3NTnGiVeAYOlyvgjT3V82WsW+xb3dm5kzc9+FGx6tsxwgWo4wtl8AFdtikS4Fw0lcql
	HRScwHu7CYRGVlTSQm6giWOn0ASS2jPmgMja5714sPBKBUNYXxBXluvpVuE1IOGA6O48hGCFtPy
	ohfl+WGxbmcX08LXS8kmRbHbjH1+YjtkctfcJF1O5B/6VcGRKgcuyqRiCKGBOl/LwPzodZvp+ln
	zt89zmLRUxWVJOR4/+95ohiJPk0I+28FLJa3qVfJHWtqBmlLC/C7PY4xCLPo3MTmmYyv976UjzQ
	rfTwED+uoMoMIiFlwRSW2wc40MpECQLqN8up5nHOyXaUNC+37PX3BYI=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr510749085e9.24.1798801825655;
        Fri, 01 Jan 2027 03:10:25 -0800 (PST)
Received: from fedora (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm80060941f8f.50.2027.01.01.03.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:10:25 -0800 (PST)
Date: Fri, 1 Jan 2027 12:10:21 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	Lingxing Guo <lingxing.guo@linux.dev>, linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <202711104330-azeDUmBbwYv3oVI4-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-4-petr.vanek@e2b.dev>
 <5tegzfynstvpreh7zg55ejzhvqb4pijlar5x7ais4ijq5pc5ca@qftb6pmq73fs>
 <iwgz57mteyqy75xe24wa2musacr4n2k7bjrj3n7t6b6u6g7qxc@36ihw43ffvmy>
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
In-Reply-To: <iwgz57mteyqy75xe24wa2musacr4n2k7bjrj3n7t6b6u6g7qxc@36ihw43ffvmy>

On Tue, Dec 22, 2026 at 12:21:57PM +0100, Jan Kara wrote:
> Hrm, but I can see Sashiko found a race with ext4_page_mkwrite(). I think
> we need to properly synchronize ext4_convert_inline_data() against an
> already running conversion in ext4_convert_inline_data_to_extent() so that
> it rechecks & returns only once that is finished. Maybe we'll need a new
> inode state for that so that we don't have to grab xattr_sem on each
> ext4_page_mkwrite() call.

Right. The race is there today too, since ext4_convert_inline_data_nolock()
also restores the inline data on failure.

For v4 I'll add a small patch before this one with a new inode state, as you
suggest. It is set while the inline data may still be restored, and
ext4_convert_inline_data() then takes xattr_sem to wait for the outcome.
Otherwise ext4_page_mkwrite() only tests one more bit.

This doesn't cover a small buffered write racing with page_mkwrite, which
checks EXT4_STATE_MAY_INLINE_DATA directly. Arbab's series [1] fixes that one,
and I'd leave it to him.

[1] https://lore.kernel.org/linux-ext4/20261126070748.272109-2-arbabhaider649@gmail.com/

Thanks,
Petr
