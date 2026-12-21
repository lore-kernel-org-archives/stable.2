Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890247;
	b=b7IDDhJsVKl5VEut/veNQsiZNj/eVwRgiiUgA3nrYzTqnm+swMw8ggSts9Gx8km8sw1A
	 R+/0IGTw4izVW84RtuESHqXukB+LSpnP76t+wtYNCangerXo5XAN5ycLQ7D+UkwP+F2eR
	 p64TWQVTW8qPgFuuIuNvljr0TLQEz6XULjRnoNcQ+x5SU5ueUYs7ug9nS5+VCtmUDlwpS
	 SWJ6eVU44Wk/bTuCNaI+WVO3FHNYwEN45gZ6gAWO6r59g+CY4Sr3NNkSwzAjKEBU57wFD
	 yGtWGPnss1z7/jwfIkQ6b44SJU2eTh51LFnIE1359e/BWdT4Z6aXVkvI0sGhGR5cVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890247;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	b=Dt7Dxw1MJGpBeIophEBOxaeFtjM+QMpQRrlJbncL+lzn2Nmz6PvAHMczYvcaQtmblIcr
	 /dA3PdUpgtDGFNRxd53bEubDhrxTZFKXfTut70u+j5toIHMYz1Z/DdIQYNM4JAsp3zgPy
	 tI3/iHavk1Uc66KzI9br4De2JccPSX5OGhHon+L4N6617vX1Uh5NvH8a7RooNjWw/z7YI
	 T5YqAygnlwMqKaG0Px7Ll41RizmE/RChYkzjqdiWXxyDxTFjEycPBDtKyxUeOue8U/i19
	 yNYmDcSD30IzDH/31v5Ak2jnwQwqPMx1xkQ7Xh/DnyJWqo1586b4X4Oc2I7gkVfqAxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQqiiI3W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228F3606A330
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQqiiI3W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4E7C1F000E8
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 21:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890246;
	bh=kqbJRv8x4XQltEL/SQJNoJPDBbw1RL9rbCOoCD/Bl+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TQqiiI3WCEX/IG0INli/lc2R6AoHICe3WYNrelnkYniazoiQJ5ZtsEXGMMcQ/q2Ua
	 QkL27Cnl9XE1UeEne+CcCkF03PRskkOQ6U7SQyoIS0Kf26bArrbwg9paLGbnyRSYoD
	 UyxiKWNQ+fC5MYcNck+lxuZ19xorQC0UuQmHTaMNuDWWAV3HreBkyWxx1g3zi+DKN/
	 Z5pgDtlCoODWzkOLpJGq8h+ld1Yvu2EnKpAGZx3Ul64uD2ssUq1yPnGQUcS/qy3/wu
	 1nNI+OmIPf1iCkYS120aDEmBzjK+CDj3FRGnNTMUGAXMGsZ45XVe455rvRbnOppNTW
	 QfRKvvtDkUwIQ==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94b0361b7cfso8989485a.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:57:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMXHIoIuxFMkjJ0SLuZZLah2kn8RwBr7dfzIISoavOhDm1dG2AKi4l8LvR03uE8Fn3ZbuiTuU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtwBNcXmd4Zsa+6VsbLVNotZjnCoCmUd04PN7Bc9QFIyGH+OJK
	q+55LWAmmfvQYa5A4MqASCIli8C5euTFK50CrlZf/0AZ5JoBFdY5ZrtN9BfVYrV2zYiWYgLgCd6
	ZmUmgsBKYQLt4J+T4W02h+o1/o1otvrk=
X-Received: by 2002:a05:620a:6301:20b0:93c:6534:d04d with SMTP id
 af79cd13be357-951ddbabed6mr1088626885a.35.1797890246151; Mon, 21 Dec 2026
 13:57:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220142710.2727-1-lianux.mm@gmail.com>
In-Reply-To: <20261220142710.2727-1-lianux.mm@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 22 Dec 2026 05:57:15 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
X-Gm-Features: Aa3M54rWFNxCj_m7OB2rZ9E3y3-3N7kTg3D4xA7ZhwQks7_lB5Ad5Ql2RH-wkaU
Message-ID: <CAGsJ_4y5=ZM4FjVWKY+yhJ0J4EiEVOMsewhr0oPUBGvr7a+1Qw@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap
 is full
To: Lian Wang <lianux.mm@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	Kunwu Chan <kunwu.chan@linux.dev>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:27=E2=80=AFPM Lian Wang <lianux.mm@gmail.com> wr=
ote:
>
> If try_to_unuse() fails before freeing any slots on a full swap
> device, swapoff calls reinsert_swap_info() while the device is
> still full.
>
> add_to_avail_list() clears SWAP_USAGE_OFFLIST_BIT with
> atomic_long_fetch_and_relaxed(), which returns the old value with
> the bit still set. Comparing that value directly with si->pages
> puts the full device back on the available list, so subsequent
> allocations can keep trying a device with no free slots.
>
> Mask the state bit when comparing the page count. Keep the existing
> cmpxchg so that a concurrent free can still make the device available.
>
> Fixes: b228386cf237 ("mm, swap: clean up plist removal and adding")
> Link: https://lore.kernel.org/all/f53b388e1bcf6840457fe5041e989a3c0d0cc4d=
f@linux.dev/
> Cc: stable@vger.kernel.org
> Acked-by: Chris Li <chrisl@kernel.org>
> Signed-off-by: Lian Wang <lianux.mm@gmail.com>
> ---
> This was patch 10/19 in the v5 swap queue series [1]. I'm sending it
> separately because it also fixes the current plist allocator. The
> one-line change is the same. The commit message now describes the
> swapoff error path.
>
> The xswap v8 series also includes this fix [2].
>
> [1] https://lore.kernel.org/all/0d61898075921b05c626accfa34a60e16472b556.=
1795439990.git.lianux.mm@gmail.com/
> [2] https://lore.kernel.org/all/20261203164336.864691-3-baoquan.he@linux.=
dev/
>

Reviewed-by: Barry Song <baohua@kernel.org>
