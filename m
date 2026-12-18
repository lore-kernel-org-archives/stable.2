Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603059;
	b=1a6Oirgl78mNlrBBWdTgo3pstN96iV9ur4vayMW3+nfB8irLfSIss+Ku6Oa+snQyFxO1
	 lGqLhvgXQoCTwTiyTggGUxGUGjQ4dQo+O0Wyi12347KY81E+df8aNcXpKHkmldsmjaFkz
	 D6XCblB3a65uUGPFziZwar0dkj7N/DWfIKnOuSXOiAAbBQDRCTE2lNsQqRPDdNz0zAG5O
	 twQ85eG8HDtfGUm3xFV7QuRYGAHGS1WfD7PU/6egTbNeh3t0QY/vcIGEm3w73DnAkYOZv
	 C326IaMDO5IRSl3YI41nw9Nr2o7o+v9bFi2T+7pErjaJLkQa9dSZMj2id8TDUwxcduA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
	b=JXFznB0Vzy/HqaIAWcU+snFi1UulemC8gN5tyo7gbHwX611ji6RAiGJLbAbv3nPueRtO
	 G3UViKruXrI5v6r0PEHhdHN0EZLDNUkBFhJ+QXMJliTO5zWkISWbdB3sC/cr2zIvada3O
	 XjUDbkEks8syW5Cf2cpZqYE7lMH7oLUjUyaxqCk77EvFpCY8lYpECoLrwDzYegeJHWsrW
	 ri4XUB3424E1pTJxSxHhADyn3mvFmlJf7xbWWfV31tnDwtPGHMSVXZtWvMSVGKoYxLvHg
	 ar+lIoG5gXcW68/aFSKVDbL3QVqiZUofX/iV4s5Tz3WBfC0aWU3Zhttq3wanVaZ/hQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=OHKUKNeg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D92606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D92606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=OHKUKNeg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1488477f8f.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797603057; x=1798207857; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
        b=OHKUKNegOtOPkP8FC0VQqQofqcZd9iZycHQvMY8eLZQ2R3FqtKJHnEqSH7+Tdxpcqi
         AJmI8O/5UQilNBV/VQ5mEKXkOfrGypd43UznQoraIw68JgKa9dDyLPPZ9sXiUh334XIx
         /tAAnLKYBCQyygliRPeqSd9kRG7D/f+gM+o5tmWLI/zKP6QISH9Cbk7nkWorjzeMhISF
         5zTjZ+Atu43lEnR+YoUsfxy+iwaHQPKZcgeAWa/EYioe+t65tNHmFRuOLcytYB5S0UsC
         d+8DxtMqkOoZGmJuSReOfA7uFdsuJ4unGBQtTCWZb44/JilEdcbwnyUY06OFy5quKXmF
         Y5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603057; x=1798207857;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i8MW4SDRes4cuWPJoHFapW+bZyAgWEm/lSQ7VQhya+s=;
        b=jL0cG8nEz9lciBQFzsdoTIes7KRe7CJrr27wozRpO9hXMf+XAErZC7u9sfXX/mzOIc
         pZ9gz2TsMGxxVrvS5Vv6mZp3ZuCACMCcDfGFQE1oL/YPUU2itDE+dKj+WyC8PPdBk7e9
         +/785K8JUQMLMe3rz9CsI0HvX+UOTKAXY4Ls+Z4GbtYqCqGXW+kN47wqgxfXEVLtYFiH
         JnkuuEvrK5rJiDeZALXHNnjsUfMB2ary/g3nYi4a3jgBQO4ucVdNu7QtTqgcyFG4xeLC
         D/pZLcHGIj/Kc0K2CUGFI3+7YHbXBcbbHViuJtVuCVE1ro/7GXq8SB0SpBDyI7OKb20C
         9eHg==
X-Forwarded-Encrypted: i=1; AL+hErFp4kOfatIn+2in3T2VnTEX78Jp1EXCQvN9cFG8iSdHn5kVYDwlkKdaDUoTeR4h2tNaFvlOtW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXTUyCObSy08XtpGHkSw//UqfIBX1h1WjWfrmuc2eM2KLxBGNE
	iY4L0CkDQO6SA66wFKhx/nje/sH41itTGmTcwWt5Fle6po46cKRK2N9LuP5Sn6gZS7+X9VHuPIz
	yReujvGc=
X-Gm-Gg: AZFdTZee19Gs8cASXE2dashxUHrswsNWlXrD7dyJz5OiNp/6yWSuYMJ6VgBYaq6mP63
	c+gsn2v3u9oYaobIxzveWRmmKKj+fw7bcxu9/FIIHTqSUHfHZjxraQdibvOPc2+FFynQvXENTjk
	EHJXqwn7Rzw8Lq8pEK0ldSvnisb7fuCDdGS9pEGBxx5sHD8xX60ohXvcOyLK8ExhCQQlqqsOzNL
	yApEtXhxA9MPFoiMwSXlLeBg36412yMX7QK4qkB2pmruc9CoWkWqEL5v6f/SVqUVvAJBpAFiAp1
	GwxZIbb6xlNbfx8dyBoEPi7JRpxkNJGT9zfwKQWu7bwkCxAjdhxn+J3wADY7CzlacqH9pVBIuTG
	cLtA3miQR+9tT3FIuXwH7uRG+AmjVRorJLkkWj+RzBd9z4BGxkTLVjGhAs0vDX4M3KY+0Ol8EyJ
	/uCT5vTcC3LbYOc/XSdv29FsrujSYAkhX/mioweLFD51oFZHJTzbr90rZ8yBuMwGJMjVp/E5jSl
	ZOQkqnPiDtbMTdINddIkGfHoqqHLcjY58v465l8eLslk3ElAYqZgd0sxZu/xtitTzITAsjbpaIo
	4OGrpLba2AU4nkp2025fFgixvtVcrMSYCacjjxVfFIzFWA==
X-Received: by 2002:a05:6000:2012:b0:4ee:39ea:758c with SMTP id ffacd0b85a97d-4ee39ea76c9mr640518f8f.19.1797603056757;
        Fri, 18 Dec 2026 06:10:56 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm18689937f8f.13.2026.12.18.06.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:10:56 -0800 (PST)
Date: Fri, 18 Dec 2026 15:10:53 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v2 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <2026121814659-ayU-A3Z0f6cdqd5T-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-4-petr.vanek@e2b.dev>
 <luya2yvdrutop57j7zhfwocdat3kospqgwj6i6gpf6s2lkv7nu@hr4sru63apli>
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
In-Reply-To: <luya2yvdrutop57j7zhfwocdat3kospqgwj6i6gpf6s2lkv7nu@hr4sru63apli>

On Thu, Dec 17, 2026 at 03:21:55PM +0100, Jan Kara wrote:
> On Mon 14-12-26 14:05:21, Petr Vaněk wrote:
> ...
> 
> > @@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
> >  			goto out;
> >  	}
> >  
> > +	buf = kmalloc(to, GFP_NOFS);
> > +	if (!buf) {
> > +		ret = -ENOMEM;
> > +		goto out;
> > +	}
> 
> Why do you allocated and fill a separate buffer when you have the data in
> the folio? You can just restore the data from the folio...

No good reason. I used AI to help me write this, following
ext4_convert_inline_data_nolock(), and I missed that we could just use
the folio.

Thanks for pointing that out, I'll change it in v3.

Petr
