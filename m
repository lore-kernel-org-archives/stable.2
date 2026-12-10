Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884003;
	b=yoS+8RzgXhZdvpwqzF0o2f2kM+RT9+N4zD0rdyxNFigCltPAcounc2elu8u5W4/kEBAg
	 WO5oPgApXHJ+QD/dZ7tt2MFRtvrnQb1HaztEQeTpcoTkgdqvWMdZOgPy70zY06VOlyNbF
	 Q+Et/FwAz6S+i1qkILNNtG4141gik3z0C4d7c+YDPz38bldZezT99Zre+k4GnbGazTxTU
	 tdBuZEZ+nzIkZA6XMl0qs0i5vyHFx1oJ9wgyjsGCYI4iCTuQEjW61SkKu2yfhJi8OAHlu
	 GSYw7BZGA/4LrG8xnStERU8FMtxRYisLNq4XWSX7tjFf6b9e7N//0leRmZr/Uzji+KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1vITGpjh3DLrRW+e4nCFfZXGzHHMYVq8Up/SDv9Oow=;
	b=ucKhwtMrHD9rGVeedxJltNJr+QpbGRk2Ria43WaviJhAQS6bYDGVZOPEZxBpM0Pv+gJc
	 lX6WQ/WrUKZRYqw8Or8xYMjYvZiP2qQBmgC4Zgdr4ezxYnKtQlMXPOGcPMV5r/UNj+3vg
	 9fgmvcSvj21wZL7cN8MVGn0YmJhL00VgQjmFAPdadR8FIqlHUgdY0psrEvbKBLYLocSwW
	 Hv568R3mlMU3V8IFzhm2TRROg4Hc92vWK21O/cfJqegq1/IwMHP5f+c0yC/zcYQ6Yw/FX
	 asRK0Sbm3GCbqDrE9wv1jXrKpzYshmepWKK3R+uMwU4tM7T1PSG0L8CFe5tws9Wi5yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gkIj7Kx4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2B5606A323;
	Thu, 10 Dec 2026 06:26:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=gkIj7Kx4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AAF71F0092B;
	Thu, 10 Dec 2026 06:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796884002;
	bh=r1vITGpjh3DLrRW+e4nCFfZXGzHHMYVq8Up/SDv9Oow=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=gkIj7Kx4uSrA3TdkovhLNCSBtG97iMcIZUSVurxnPp+cPu7CMdgY6XgXCVndWJvAI
	 ln+kRw3fpmLF3CVGgYwJWGKyHUBgVLlRNB9NAythwvkFDu/yTEvIJsZGm8hGFdBUmB
	 EiTT3o8TMoOOPb86GopgWpgUThMWtbOz+8F/yUpo=
Date: Wed, 9 Dec 2026 22:26:42 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Lance Yang <lance.yang@linux.dev>
Cc: Jia Zhu <zhujia.zj@bytedance.com>, Masami Hiramatsu
 <mhiramat@kernel.org>, Petr Mladek <pmladek@suse.com>, Sergey Senozhatsky
 <senozhatsky@chromium.org>, Aaron Tomlin <atomlin@atomlin.com>, Muchun Song
 <muchun.song@linux.dev>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Leon Hwang <leon.hwang@linux.dev>
Subject: Re: [PATCH] Partially revert
 "hung_task: dump blocker task if it is not hung"
Message-Id: <20261209222642.9ae664db5cbd51681ea2684c@linux-foundation.org>
In-Reply-To: <3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
References: <20261209115056.58598-1-zhujia.zj@bytedance.com>
	<3c9b9c74-22c0-4f97-81a2-c2d80896b6e1@linux.dev>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 9 Dec 2026 21:06:49 +0800 Lance Yang <lance.yang@linux.dev> wrote:

> > Since hung_task_warnings already bounds total output per stall, always
> > dump the blocker in debug_show_blocker() again, while keeping the
> > task_is_hung() helper now used by check_hung_uninterruptible_tasks().
> 
> Nit: only detailed non-panic reports are budgeted. We still print
> summary lines after budget exhaustion.
> 
> I'd say "Since non-panic per-task reports are already budgeted".

This?

Since non-panic per-task reports are already budgeted, always dump the
blocker in debug_show_blocker() again, while keeping the task_is_hung()
helper now used by check_hung_uninterruptible_tasks().

