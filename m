Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947565;
	b=nRKOzLy8H7IXcGIJncfAN3HpeLxITURrfrFaV8dJRafyctkw4kvN82lO3oDE2+XDvzeX
	 1Qq8Gf/7HrEPNlSeKRxtgk2I5yByShx88sy0XnVY8UttEVeB3MEpdsnH6BWwsSazX+F3s
	 9+injlYy6m6uCBlsKAAYQHiEsFV05P6ZeKfqY4FdlksKIAHsoQinPI+2krn6i+ZPeY9BR
	 RZi41KjcZSKDH0Th5I1gR7vBLsg0PCnpJ0ga3JSz0oIZlxVEha598ZXKcM1WctDj/dYcp
	 45KpLc5UCgwmSdxgPf8gyl+sF+TfE47jauyZbW/UlFwwQZbNg3pI37JqCUWAmVuNUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
	b=FlgbhwuLmnfHHxfiOjyeE7CIK3upN3H5rj8LRq9DGC58LdNcaHVx78xF1IrpLNiNWWDO
	 2vzvmSoJKDRa6kV5cGdbf0hMyKoNpHiEL7mnKzbvkOSqWDYHVY4TBo/gCpIYajbbihhl5
	 BXpJf1GOS1oGTk1xmZJjHKVcO+N+wZJ3NZ2uwNhhPGzm0W+pk2oOJNyIGIrOyUXtAhPgG
	 q+VFnximYebxkkKGJdASt4C0MevvVQjYgCEB5ulWw9xjlrR5DezbK/L3/fLac1yrWKM1D
	 w5SyacEWRxVM+Uele/uYMaUP46QcDsP9AgE69sbW/3UOQqyGN+RAJIqQu8siyHDSdCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HzXjRLjs;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E4A606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 00:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HzXjRLjs
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso283860a12.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796947562; x=1797552362; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
        b=HzXjRLjspvlgZ511sx+l1bfjsnF3WOtC1PjiOxC6HXQu9jUgEseuQZENofnqSMvwS5
         sOSb0gExNH4IP9g8QS3yntjsTwqk+bXscLMM2zzBtCcBFEZc9+kY6pSygZpghJdPM3c8
         QIXKvghjkOe8LMRDE/4ujwTjDj3x48425wDpU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796947562; x=1797552362;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uIDHwiIc1WUILcIDMHc88UOdIbi9UbkPKoLiOEVQMdA=;
        b=nJC6tUDXiG/EX5YhQMdZ0jVq4lNUjVFbPxFVcmljj2f4muc/QeIabrXQ58611ieWJP
         GEDiA9Uh6YGv/yg7gZQx4rqGgHl2D7Qug/R6zQNA3RuSE36Tq1A8IhnMvWA6rcCx+iWj
         mQ5VBPm5YhKChKp6zkVIZt3nocu9B+Q/ZttSpbAVoPuaBttLOgj5YFYoqjffLltWePnk
         /O94jRaV5ASuHRzoeWxpYZr5VpqBpqTj3OGHYIr/QF3pombxTok+9L7ci27Asp1tB2+8
         oP9dSRNmnz9uRRnsOZVNZ/4Ic4vRC2/BWgQ3hqhoBJLjpRRDV5irNyoq5ChxtG8FIxU4
         FMDA==
X-Forwarded-Encrypted: i=1; AL+hErFIQfQ0rnlNgf8US1SrcNb3Y6ZKcer1Q6SP4lfwIpS0RJHDvBUIc+hjxOu0RsNFnGYUI622GXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfednU+f6RtiGg+iDtfmJs99Z0HF9I8Rn92BScNGbh8xxkbPi7
	CdbcQYGvqmTpz8J9Qrt+yIirgQ8BiDC2Chq5gkRLSrabldZF/zz6Aa6YjihI2tes7PwrXUe75Yp
	X3WVpGbI=
X-Gm-Gg: AZFdTZcJLfdVdh5tQ8pP6nlSV+e7TxuWa2G8ynmaHNOoY8VBzFueLScwGGCw7Oe+/44
	I9Hs2uSctU3wp/ZA8x+SOLLnxiLjBxC+jwET6jsL5/bVdqzWX3Kw/tJKd/Ta7NdZ2Gn7z728Uan
	pawVbMxdnWfOGCpIWrf1SNx4XCb88rmRZjOCReRzrytr0qHHBuAgwpNYWCwLlf8wg3lfO59dL4J
	5e6KfZA2EkhNs/wmZSGsDJrZR+Y/GWu5JN+pqe4Acxp3HubGWlP3LLdqIzx1P7Aal7UssCpX7ew
	DynjpgaEL8sdWcQGsTzakjLFg/LKhhTCFxeW5RPXsgSUjYuJg9+IXLxEsunDwEOZN2Kwt8TTOvK
	f5UwEUCM/auCVzsyQbiH5lozqI31w3N4BbPxoyx7B2rWcddcOr/zyhl5bWOmJVwIyVfkgH+gPL8
	zKt/ExkTDsMgb+uU9D6JlxA9F3LXWrlBrlTBKTONjtKYDA68m83yLMTpa0T8eFhWKffPWYBrzH0
	rGpdoYtLAGCNARetkZ0c4bB5wVMVgsdF04PzfoNngNQ6LA1kvSypyU0MfjExETCqgGYX6BSiVNV
	HjPZqSRVKxTu2wYgD8bvXQ6WgqtsKVUIrlI0owoPw/HN+XIjBZaHpjgLYoncgZ4aB2RCXbaUr/n
	TdzA=
X-Received: by 2002:a05:6402:1f14:b0:6ba:c8f5:180d with SMTP id 4fb4d7f45d1cf-6c16bc11e70mr574860a12.19.1796947562428;
        Thu, 10 Dec 2026 16:06:02 -0800 (PST)
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com. [209.85.208.54])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160943728sm259478a12.22.2026.12.10.16.06.01
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:06:01 -0800 (PST)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso283850a12.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:06:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGgog93LOcTPivrtNYEO+RfZ406laO9vGtqzV+I8sTaCWdTNVMf0HDrI38HE/9kpamkFlHOLGQ=@vger.kernel.org
X-Received: by 2002:a05:6402:c4e2:10b0:6ba:85c8:9fd3 with SMTP id
 4fb4d7f45d1cf-6c16c9b0a1bmr401363a12.31.1796947561719; Thu, 10 Dec 2026
 16:06:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-work-readdir-kbuf-eofpos-v1-0-966b75e45e57@kernel.org>
 <CAHk-=wg=snO3LG+f_9gum-maPGJ8SMXugjoN37Z5-epzGwOyTw@mail.gmail.com> <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
In-Reply-To: <20261211-gezweifelt-sohlen-verzogen-44326bb1c0e7@brauner>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 16:05:45 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
X-Gm-Features: Aa3M54rSX_S2_jEz3zZM5v33uxxujtVt_zZTUhzFEn21CcbHCMXQom3iHVHApUw
Message-ID: <CAHk-=wg17qzmUOgMRpB=3ophGJ78eus6zENSib6351bLfJ0VJg@mail.gmail.com>
Subject: Re: [PATCH 00/32] readdir: copy directory entries from a kernel buffer
To: Christian Brauner <brauner@kernel.org>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 15:53, Christian Brauner <brauner@kernel.org> wrote:
>
> FUSE sucks with 4k though. There's a fix I sent a while ago that makes
> FUSE less braindead in this case and massively bumps readdir perf:

Could fuse just be taught that we will call it in a loop?

IOW, maybe we could extend the context that iterate_shared takes, and
let fuse know that we'll call it for up to X bytes in a loop, even if
the *current* context buffer size is only 4k?

Maybe that's what you man with FOP_DIR_ROUNDTRIP.

           Linus
