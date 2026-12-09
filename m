Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813426;
	b=K9gAg6MxEfPQzsF177FsOZf9O470NGqwXgbZHluQ/K2gRd9xz6TwyTeJMzyKJBS7DmAG
	 ippypYuGd79IJEvQrvY3vWsROGttXqFO4GmX3EIXcIngjKGJwRKEc0Q0PgfGmoK6t1WCj
	 TALVIcblCFW3jSNZ/oGrMx1pgtSZ7EFa/gf/ZT5+fwHShxDYp8Oyt4N2F1O7u48cniHeu
	 BxHmE0GOeto6r4VgB7kef1V+97+ybemrkiCPIZb8ffdfclW30rdbmfF6+EbRdXTvOQ0ls
	 BLiKtYCyE3YpAHpzlMbYKNVCUgL0nwDhbFAaTOeSxsPbKWTLd4JCQvn1DJontlQQLyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
	b=QdjwDeYpWoJ9fe/No65G/yqn8kJO9NrrG9apWy19aZrJjv1EM7f6wHPBDic+vXEFWi8R
	 T/YaH1H0nz74K+Iq7vSArPQufNNEVAAOxtda1KDB8uyZWwBl2WRBdoo6Vnew8OW5YINNm
	 tlJK+HA62iZK07+FK/q9KtCLVX+Mg4HjWf4mUekGMyWIRGjNMd7IJ/6v9sTUc4Gvj+pN1
	 XZwvlREP+wm2CDzqc7i0vF7gPIinlTYd5x/5MWx4ZtEBbUhTvhYxoEFepKTy3ynB4T4cO
	 ru+t/wdxrP47k0knbt6gd+PlakemnSVhgPhFQMXV6iz0BCJ2ETgljDu/wfJgcBv8psA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAD0606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAD0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLj0Lxd7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1104224a12.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796813425; x=1797418225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=dLj0Lxd7veRzn0n+ipFo6Mi4y5gHXJX7TNqGz9BmRZQ6l9IDfwfpGdJahBXHoFx/dx
         Q0h2dwz63riZwz1CtN1/aHiAVt5EM9/VYzLLI6H4Pm62YrYzP4upByskoEEA4lOT7Ha9
         SqpB0sN4R1eXAc6bGIikXsG6HkEdu9HEAAJPG+xGWuOMEuL0c5DVV7RxXMi2OfRFZzLa
         F/5n+OIOUb+sDnPIyJX6cUhrKUKXNei08xG/I+BGTSSo3hd4eMeolay1+3CVNzcoXY1F
         WFyYNFGIFgWgDYBRyMTDFtjoHHJsH8WDmaTkQl7muSRn9GnIOXSeZ5GcEAkHrXJCGwd0
         QjyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813425; x=1797418225;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sIJ4B/LNU8++g+oRJevpKm2X0FfhtYkC4zmz+fcFDKc=;
        b=Q5AODIFrPLHXJuqLL7XRDtxH/kkEnMRK5HiqvukFw1RFmZtKHUhCUihcvNgZi+SrKX
         B4Ago4Py9bmwwWajqUsBH7TtcQcJhgmPDsk6R7s+jHrU24slFaQiZrjTBWPoyp9dOjKj
         mFGgs5BuWArWadGzOQHlMERFEbB86BsV0kBj5JNEnKlnZ7zp/e6+mVbrE4oe6ol7eT/Z
         Z0839xnDElp51KVV9z3fbLYK9QwbZOOT63uSLH/jnwGclb2wgAZojI8tJnXlUkipbwyE
         ZBTqfiut1I8kjiOOEob7C9NPRxkU1V2NLC7fs0CIfHOvXVOUJrjCH4AUyM4F0l7pqpWV
         aeeA==
X-Forwarded-Encrypted: i=1; AL+hErEX0jiStRu2UZ2iKzo+UsekOuFDp7R6guNGkXeY9YZBAjJC62GMVI4wtB6FHEMKa/Eq6K/H3RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA+qdwZ/yt8mtrMPbsw+s9Wh3/SIIKyIwPou1UAn4NyYrSioNN
	LtjKURiaA38L46tHSwcGmafD+QK1UZl1FQMVJj7jolXNV0VWKDvY/NjU
X-Gm-Gg: AZFdTZdjO/AWu3YPcxFzg58QoR3PstlSPNreN5sUs1ZkEI/8jsMT2Ju3SS9GAYfYjvK
	U0IRdiuRSn8MPCccYOVmwq19uMJ0UEWvSC8XyC+qwwCMCB6wJlX2v1R3/H4iqmslVM2gVqhbOjD
	wk0jKSD9b8Nn/aolmL0Vy2AZOt3svqAwMw2YFTYi7qEwMuSglCHQZUxODzB9O+Scl1FcNjrl/Uk
	bJUA7DJnbpcmW+xsDC5oC3DNQKorSPR23alrZwBX9Qe0Q5AFZ9hjq8mVukIBUvRfDhWOfrsSnr8
	bDJ5sDBhj0LwstbVLl1dR9N6GflsanpgNCSi2sv+ErrhjUSqZ3R83y+6GKbrCPHF5uazYxsWsrm
	tY4P6lm2Rkd4/I0flzo6+vN8+p+vXjP1JO5q/Aar9j0gq7P5fvuDJGNG+2JamIW+8rEpie4NblC
	C/XTUxcA+6px9AorVO6P6OG8Vubb5R6Qj2kK21M4n9aEVjhltukvz6fb8jlX3V+hh3GXhiDAOt6
	24uKDJ6H7/llrfugz3mfP2sdID5uWSp6rbrRq0TgjCF6OCzoABnqBT6fPxk++jVurk8bbgOekNg
	taN2kYX+Nic=
X-Received: by 2002:a05:6402:c4da:10b0:6b8:a236:2eaf with SMTP id 4fb4d7f45d1cf-6be5d693dc6mr940694a12.1.1796813424622;
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ec2esm626644a12.8.2026.12.09.02.50.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:50:24 -0800 (PST)
Message-ID: <6b193270.af959874.153afe.7563@mx.google.com>
Date: Wed, 09 Dec 2026 02:50:24 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Jianping Li <jianping.li@oss.qualcomm.com>, Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] misc: fastrpc: claim a reusable remote heap before
 assigning it to the DSP
In-Reply-To: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
References: <6b192743.b3d8fc89.1ab502.b187@mx.google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Konrad pointed out on v1 that Jianping's series already fixes this in
linux-next (c5e78d1c30a5 for sm8250, plus kodiak, glymur, sm8750, talos
and agatti). I missed it. Please drop this patch.

Thanks,
Vladislav
