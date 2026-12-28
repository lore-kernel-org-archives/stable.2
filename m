Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468854;
	b=QJJRHmbjgIj6LCTgZYkdwQ1H8CiZH5Qf5W4SNZsIfkZa1VYfJpbRffXfkg1Yl90MivVj
	 a50V/vMEV/hzD+HWoLIxXuQUQ4TDw6rxEYdTIclwkw3Wve/aYieYRKBZbS4l9DZLT9Id4
	 v2AUm60srcUuEE04hk9gh7I+GI1bdvsuBtMAhdq91gCQAeP43DhXnC+5zFlaOwsNh1juZ
	 62tOCeUBK0JL2SStt6yrvHR0BXt9LanJpXKnhgw4/tIKuoQiaAp+wLK1f8lLBOs0o8a3F
	 sgiunFeav+HTls03tNenEsTTavjYGj1aPExz3YVt/bbXg1enw4fX0QYC0m35BxBoClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
	b=zHm23gy6D3RZUpFMHJHCLRbApkMAJkVLpISqijWSyNxYjvYJu3rEVnZLYbYghnAL0V9e
	 HNnc9+hpQKFVPk5Z+QFGxmZ2Gfyh284LaH871Xw9V5+00pObq3IV40Q5VSjW1137NShtO
	 kCmrjyt6EssBvG5nMcl3/NLRJxgqw/wExoUxK79uhunM30WEZo+yUSgQkX5yRFNDqRbWk
	 fxz2L3Pp58w7vh/8bMpBvNqlQNscVrxU6pB+uGzjuhdESXn4BM+kHNCIEVcmB99GRIv8d
	 0rzBQ1WZ02s/j7Sbh3V6I7tIgx6agLzIIHu34cOH7mvNX25LjopVeNa7Mf6fuuOPvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfosGGjC;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C68E8606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68E8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfosGGjC
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-73d0b393271so2990099eaf.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468852; x=1799073652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
        b=NfosGGjCWHnIKVJHi1JBxEZ+tcysrQfjHO25VBEWw4VT6o2tnrso6pLXbE88TVGEhZ
         D0ZujyqaS3VcelJYbut7TqSArRrnmTuWpHVEU46iKXkNEq96prCZ7dWkxurMhCtf0bJK
         lzMTwXDSWu091XxpN3Y+uKiXWxaJBfBw6Q5VUofY3dDR6Dv1oaGTHqojBSO2OQyOSnET
         +IENfYcwkcV3Aasm4C1DwRRztW8gsFY1YrLO/OAX/0Lmsz0m7J4A6hTBkOr+aRaT+2LL
         aIvZn1aOE6nlWESVRFPa6vMKouDFSbGc+axCRBzcJyCKPyYi/W1KM3loVfOw9cm+54Dz
         intA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468852; x=1799073652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
        b=NzrEgSi9sPkaL7ezO9OjMSEY2Fdj9MuD8Q6BVVwLX0oQ1T9Gf0x6Gu3844RBm48OHs
         VPAG3bvj3m+tMpq3m2RILXMg7l9ijj1MbNM7SBTXpr+1zZVZMUJtVuI4978r9XYS2Apm
         ZFqXmNN6nojkfUqU5TnmBBNaC2XZlqweldwIEeoigJlYw/vn9ZOaiYcYKG0y6yDRwbZz
         H/xVts4hdCDYui//jXCinGuG61ReC3fpSQJP0+aE+n4KwnbI73gtMWzzlimTHLQtcSdK
         GH7Tdj52PoB9wYNoQTw5dlCdys/Ubi4zLeFxNFFOBaB2yXiEOGEKuaGEKP00vSqJUeN4
         iAQw==
X-Gm-Message-State: AB4q+uFNrWZcdMxKtM/wwjLpio33BobndXCBdy/HyGcTccsN0hK0SUac
	yWFeoOwpkpELJLFC14ErcdmgmuT3bqd/0CMhDQE/wPIA1iDR/AncZavlMhb+86Efpfhavg==
X-Gm-Gg: AZFdTZdDDSXWD8ZRQNjIkGEPGZx6Vt+wcm7s938UAEdGbU6XS1XB4PqMsQwc6dGlYwb
	1oSAu61ldWzCCXzdX2Sx72nQrhKKr6oJGxRZnW8gq6TD+jhNOA7xIu//BRsF2TpvvCLwHhd+ms8
	dIZT4SxGDUVvcJee9KQv1vFHpYDNymshlM2W6xwRCo9/Hc1j9VOX2bDxXN0KxZsejmieQ7i061s
	5B03jj2fFnDmKzCcuAWd1S8daYjlylTVgCy7PPwmGl5hqWwG2GO+FHXatIjGFXOcAArcm4ioyNl
	fAVkJq17vtd6rv8goy/RJrsxcHYZXZncABvDGXRq6iUd4LfihVVYD2IGQQjz/DjkKT5usOAEjId
	U8zKjrVdFSZ/czAlyjdUHDW1Aa1emjHkzKhaqAblsvQjT7h3pq+jl+W+kYM3cHpGsIFLcTK0Yb9
	w64NxPQXkCYiutzQWYLkhGVw9j2QQMX6u7BcByXeF3bWNyWVaZwOwzT5THVz8EWu1PJgYRU3Hqf
	hkp89VvFK2iHrP3BfHhe4zo/OB8SjiB6ZaIcECvdzQuIrGY9SDgCslGVivu85gSJHyqPe/2iQhG
	ptgSRuffYymh+Ce0sTypvSbOnculkYB+d3wpH9M1lm1y+l+bWmSV6HyFJwffPPfXsJWrdR3Pqfo
	UNtphhpKHbFzFMiTh62tkSjVGl2P6m4eSfUx/cwTy6afVeNMH8OoqLt+DKBuFOgLVu7AMyQ8Gg/
	yFdgSl9aRR4eAA9Fw=
X-Received: by 2002:a05:6820:351b:20b0:71b:e2fe:5af5 with SMTP id 006d021491bc7-73ac75e0d33mr9776377eaf.70.1798468852695;
        Mon, 28 Dec 2026 06:40:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6ba05220sm22970698eaf.14.2026.12.28.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:40:52 -0800 (PST)
Date: Mon, 28 Dec 2026 22:40:42 +0800
From: Ming Lei <tom.leiming@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH 6.12.y 00/15] ublk: backport fixes for 6.12.y
Message-ID: <azJ06l2GyDrmyx8G@fedora-laptop>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
 <2026122840-undusted-starved-bbfc@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2026122840-undusted-starved-bbfc@gregkh>

On Mon, Dec 28, 2026 at 03:00:22PM +0100, Greg Kroah-Hartman wrote:
> On Mon, Dec 28, 2026 at 09:53:08PM +0800, Ming Lei wrote:
> > Hello,
> > 
> > This series backports 15 ublk fixes from mainline to 6.12.y. It is based
> > on 6.12.123.
> 
> But why?  And what about newer kernels, you can't skip them.
> 
> Please always do newer stable kernels first, before older ones, so that
> you do not have a regression when you move to a newer kernel release.

I won't skip them, and the cover letter mentioned the plan for 7.3.y and
6.18.y, :-)

But you are right, I should have worked on newer kernel, thanks for
pointing that out.

Thanks,
Ming
