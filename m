Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116369;
	b=l1XAa28+TNV3mL1ujig6tfuPeEbm+QXjY45F0NofKzCDIx3R/yoC6hhfTdGsIIRLHjG1
	 2VJt+p2ZOZdgBhNj8+BA7243sFYbQJv6KkbnXrU/K4p9SnBouSQ+eCKUAhOwto2PL2AFP
	 EpK7MfbtAuHNVrtloSNZKRqCJ2CyIcXBSOA512CRwX1iY0vyL7nlSTL2fwbQOTe/WN2Co
	 YLUkxOF2rz7qVM4uea4qrq4EOMhEYh1LdwyYRhLE1FwoyBSsyhFLu873RSbH+W5jX6mKl
	 y/WQohncdDkQcXxNdNjffKBZa8vVp+D9QQkf49dj4PACmmwX3lFtnswavycKHktud8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
	b=tcjzwAKUCVEg9YT7EHPTskKGs2elIKg4M/eB3pFn+uCw8hA6GoBkGHWsFVclw+/rPZ/h
	 uEewHL+A3FvsZkhCkoEbW6NWgVlLCNqxpwWD/v92y7t4Oa3smAs92GQiITRgebZYsyyEh
	 Dgqx0diD3A5dlmbjwAf3ws459k0G7b5pm1mnynJqLGIp7fdqXI9diPTwK6qwr9/LsFPWf
	 0pA70yUz68+mf9mbC1AYAc2pt4yinfTB/4jtOf3t/f1U7FgdWpx4yP0G4gYp/Ybbl0+GT
	 4X4oK/wgkzQfmEmrqmEDg45A7rYXvKvGuy7SphwKZsxaiQG+jIPbCcxLwU/meG1DuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9DVJZQn;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBBE5606A32A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBBE5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=e9DVJZQn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so55142695e9.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796116367; x=1796721167; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=e9DVJZQnA49D6T3gy7MV405w65BnHPq/2K7HZYHxvMTf3t1PYPpvOEQmfkFDsb/uSm
         QmdxuCXVWumWu/1i58sjjVoW69/nlcX2KaTcrQKdk2BkMLSH0AF/8aZH7nm96Vm7/CdZ
         0KU7UzAN4K0Gz1FUaNS5KqhF5DBzrSreL0ND3b6nlkw9Xu7RZ13Ug8K90ZEzdb1XTxlc
         yQaGNSzkaRnYlBRaXW29ac22EXbgzzhGczBu/pWbxiEIq1lfh9SUVPO9Rbsk5/PCKyyW
         VqdE5/tNbyWMATPLMdbPUkaKFEw52i3jFRsCAKk2DsgMIZwkYq+OyZnGQcEY3Kx6Gs2w
         J9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116367; x=1796721167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=p9SytVlzO+Gbz5+UxYT8+FmSILcxDQhprwKh9JiAp/0bst5QUuu2/kmM2svJMureGW
         nNUgDDB4O9LFcc3wXu3vM87WTrl5ISH3D/QON7T6ttRfi1pUQRMEmAvDPn5nMVKCwy3p
         RqOKphHpWraam/MSQAqndBW6f9sMbKz7/1HHMC2ZMbaERR0DYrJxy3kaQbN2TPPHq/P6
         sbLsSNPrRz9qyeaye5RU7dFDwr2hBOpsmdapyU/uSWlq7WvepDjX7ssTq3hTmSRB/Oz7
         n+PKhzNdf3mFwJ1bOJ8lnTBq43oSiXDLEKa0oXMrCuS0apTCyEReIXC1wc/A4yrpbeIT
         uPEg==
X-Forwarded-Encrypted: i=1; AL+hErEliubReCNHx2olQgGkd5/hJAJpS0KoW4U5XCga4iihf7GeXPMxDN804OMD7KDPYGoXR2XYzlg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9GxurWNM6VAv1YdZBBaPKmnMEVRzSB8K3ApRz6V01QYEwEosn
	9QQC0zep0QZ2Bu9mPFut8Xis3eieYQ02KUxYOjwWGjmzxKt+XOD4HAewgB14ZfU166A=
X-Gm-Gg: AZFdTZeTH8guDXVshr1nuh/IIm6k0LyphyKWKCGI85khy9INNjcPw1xVhG3oQowO0Nw
	uEa4UAOF27css51TB0Cn5/Pp4P9wj0GzsUiSwPyoZD4KdD6HqR1xWkDPUsTI9jTTQDYcC5bof/V
	+1BZZHrSEZqvaRFvfdHX0y37DvxkofvSrlcZ7HBFoEUoKHMcy8xumV6tHej5JZ+9lFKHif+ZwmN
	Jk6XwkC7/tITxvaT/LIpuZjpAPvY/8EikYTOi+OBpinJnFDQ4nx8RAqTzYsFwG9Qu6K3ivrZ457
	liN8/3o9fnNR9XKSmpaRkDoXEcOVRYkNZA33Zq/5IuqMUHFzr6XN0mL9WZVgG2/DMPdUVDRwNE4
	x6DFH+uogoILFGTC4032Drgt4PtfAqPDaTYooRhdVxGY/VS78eC9+Hl45alAC2hAO5QFszJEEDq
	JEzT5uc+UNrCX+H8Pd7ALhd+V6GutDOmIZANxbPPxK43gYMNBjV2a82xYTpP2aLuBfquxTHXesi
	/nAnOrnZTuLd/JyAfOE+Z1zLwP1PYtWXBAia2qQlYn1b30Zp8cIi3Bs83Aw4o61jelYG/4o4tst
	jHHeC/BU6+JRC+qyqWQpqh9VtGhnHjjD5RgcQcgL/ROp6RZh3VinLdNQ0yiy
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr620838955e9.5.1796116367106;
        Tue, 01 Dec 2026 01:12:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1110186025e9.3.2026.12.01.01.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:46 -0800 (PST)
Date: Tue, 1 Dec 2026 10:12:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Qi Zheng <qi.zheng@linux.dev>
Cc: muchun.song@linux.dev, osalvador@suse.de, david@kernel.org,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6PjVj1Z78xpqnF@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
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
In-Reply-To: <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>

On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> From: Qi Zheng <zhengqi.arch@bytedance.com>
> 
> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> unpinnable, causing unnecessary migration or pinning failures.
> 
> These folios already own their CMA bitmap ranges, and memory blocks
> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> HPG_cma to be pinned directly, including in ZONE_MOVABLE.

Sorry to chime in this late but I just learned about this change
recently. I have to say I am quite surprised that long term pins
failed on their own cmas. Is there any actual usecase to require those
to work out there?

I have no objections to the patch but I want to learn about why nobody
cared until just now.
-- 
Michal Hocko
SUSE Labs
