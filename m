Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795890523;
	b=BRPMGWL7uTbWZqz2uOaV6YHPIVMHgBM4LOy6URhZbE74701LNA5VK6+jhKVGSEELsi4L
	 k4ZTzKIHo6xqwrsDYgqDeO7M1aTuwFr20ZIbhQMoCwkFDp4u8ZHRTEU8Q+rR8D4a5NAs9
	 dzFnM9c1/dmytOmqVbub/5suqmn54ia6d4fOZITjG0qqxmYy3xURRpw+ViO5HdnZeEgjs
	 8zaHmjtxMisCF6sr9jObzIwnVAWwd3+ry+o3JdXc/CrTlXvdgMGNtGpp3rlhf2mp04qRN
	 Gume8X4sRMB2M3clzgiwbiycjjCs+9QKtIOraQ2Jbo/LP3GFXzfzPHi+o5N1Nu7pGmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
	b=DDJFb1Io1CYpvhBdIgxNLZV0UmnGoAt4KBSilfU3/SolHe9pKRbmwVGUa8ZcQEIFk61b
	 gjKM52VW+csrBCO9xFrnuRYMa+4lDOcRJLp/0jNb9iNbgLfk4xEcLMocB93u5D3UjFNoA
	 7TZccGvsji5KzCwEfOAdkRjFczulEAssmICgGwBQ9cwGR8pMTY8aR5CqZ9LfCwsZ33mGH
	 0hjkHOwFd3x0DB8NjnKmCTnld5oz0KJZRN+w7LACOVcZb8U5USh8TWCHCV/pNtu11gbSY
	 waOZfah84Sy2bnCF2w5JXvjWgJL8P9GlhXDMrhGuX0bxWENPBggaJKy6uJe2nrm+l7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.tenstorrent.com;
	spf=pass smtp.mailfrom=tenstorrent.com;
	dkim=pass header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9852606A321
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 18:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9852606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oss.tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tenstorrent.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=QGSQe0st
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da69e7c31so10047175d50.3
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 10:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795890522; cv=none;
        d=google.com; s=arc-20260327;
        b=ceWs2sD8eU6JuqhkF25TxIyAkv/M72Wy8xCnuSCVy0g9+0zT7gnQRPE7VYVOUK2Y5E
         PK1xmGzCtZOqi+io6XwaEh7B4IcasVY2T/PkvzDEKifGJPgo9F4EAoYKm6iKAQsksyPN
         qx0exvhycs4BAzBJoElfnVgm0SyChG3IAFQcVvqerhGqWeLgVdBv9tm/hRzEKE2KQtGJ
         JqTkkugQ1l3iu4CcxVZhG0JEwp0+0uWMwBV8pc5clZ9NuINOn63ygLFLre1T6Xu9+gkV
         CJrbWifEZQc+azrigTDBFSukT3S/rR20E03OhHeJJDa66ut3MsxuzkmvcSy8e7uxJfk4
         YTZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        fh=aD4PqyGMBbs2mdQR0ZCePNlo7yXXCC95jhpLgoCp734=;
        b=CZ4WGEBentmlfPQfiRxxzz8gNG3+2siokA+74hpG80/rJs4GM2fJHXcBj4ePRJx/XV
         JFDGoSTIfAvXb3bvyMLDaA0cG36TV7ppJT4b8JKt/jOiKBu7Kgy4yARPhb/NrWTx2r3s
         i81Dk2YdwrpfAKInC2lMvN4HXBSzpSufxWe3E4iKIj/yZx2t5srcs5cngNNVofikClAN
         GxRkX6mzHiq7gS3o1/QpGLXz3o/vDBVFIl2Q9//u1XB6c2RNxa0zMCyEAkR8URedmHYY
         SrcHAPmkOFNsTKplWU/VrC5EOHC0ezLToqeF6MnvaKpomNsV3KjzLquOSdyMrEuLo5ok
         FtCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tenstorrent.com; s=google; t=1795890522; x=1796495322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=QGSQe0stvKDF81xmNZprrubBauOHFkvGuED7xREr3io27eVMW6FPMr5wDqVegg6Dd7
         FmTFp130tXSKGMZ5kRYtrzQIYjdmW1tqR1mr9RISxJjWoL/tHPoz4dqiFd+fghLizpOr
         5qFaYsw28/ZeU5qBleAfVtF+mF4XjnZGTco0F2WkdIwUJFa/+iUM1Dgd1RmaNqzOhHRg
         a9qnhnGGD7qhro2/TrYB0og96UYap3ETnsD029MzpSa+YxMRRkmPnTCCgPGmGpnYRift
         djUnoWoa38uFrPXk3iAUKKWbmbhBuBdq6U2RfYMa8lrPYJ/4NZWDWBcrBDbYOR+9igvG
         gGug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890522; x=1796495322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H5KDlshZO6k8zli7g0nQDjEZH6UyTaQrsaLykwKCups=;
        b=xIblNBCBjf+379XQNTBvrOrpB66RiiBhQ4XAVvJVFq/4ovC3jD/6j5YZ6taKCeFDYT
         sdJq64J3oKf2pGK7vVDeD8GiRLWk2ovmxgj0U+hyL6dAiyS+6xrEqtUZ/Rwl6gRE5oqJ
         6XcOEBaKeMWqFBtHs0E3h7MAZ+S64MrZUAfyGLPQlYmgT2p2gCNSQwIzIfqtD+4EQion
         OyUC1EbwHo3YAzTwGvyAuZ8b3RxkI3cFlS0mfxsGE2YmNQUwYQlaLQKJVRGjHZ3Yed9y
         tsR5mhwJ9EoxpBd8UUn5xx0Vbk2KMnO0cR6xFttP6R3wzSV3UV2yOTqrfaJs3aydimEB
         CGsw==
X-Forwarded-Encrypted: i=1; AL+hErGpcaGvsp25EapZOaXevxU1ocbwc4pGR8Ny2J0Qu+Fdy/x7QVZplz0OohWH2vHUa0l/yxNUuXo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9TELFxAX4vk5aMGOi6efBbat6VUPC5o5g9ID/ZrrHXXmlmnjMu
	BbqZ4TJBevNdTyGGDuG1bInDzJ7r8NrjbdPI3nQVhOjaY7s6yR6svOiAq/UB9cURKmGsDNpxHB1
	BfXyDBVLJNc+w+BhKWOUqTNoU0Iba3MRF/vJygm0wlrPvkHC5TNbzjSoHlA==
X-Gm-Gg: AZFdTZd61U8Zdz4Wqzvjx1g3VghSvetTk9ByTI7MHs91IA8AX2e3hP30NZgbfPmV0Fy
	sENd1WzJqk5K8xeVtYnvPlvzNKkG423GfyIz0QwxQGRxGaj/zP6s4dXfbkg5YduMwCJ3KA4Tlqr
	X5o7VdMzZQYkNocFql4KTTQen+mchuizA4Ziq6xQ1MTg1DB3ukFbWbENGwPpOCxhMdQiPTMqT0/
	95UK+t8iB+j8AjtftDFYlwNPRHAH2IyH6KReIkTDhRqrj95wj4TnV3bJ17n6wVx9ZkQUA0KoFJ5
	uunFw7b3VpM1LdS7GRSUj2RNRllDLbClVppo8tnA9UY9wLUSGNdyOqbH4LK2aTL6omgqPCcw2LA
	j9hzGa9LJ/xMHQC6ac9SLwkMO4naAMA0czcdPG4NeE8NoQ+dPO1+EbxuXpxfQTXqnHBW1wUFqDj
	i/KrB6T5nfimXc+QQWuOmykaUjAQ==
X-Received: by 2002:a05:690e:4891:10b0:67d:be3c:9582 with SMTP id
 956f58d0204a3-67df449824cmr9371427d50.74.1795890522147; Sat, 28 Nov 2026
 10:28:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127132958.2714501-1-lee@kernel.org>
In-Reply-To: <20261127132958.2714501-1-lee@kernel.org>
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sat, 28 Nov 2026 12:28:31 -0600
X-Gm-Features: Aa3M54oQdM03MJf4PgL0Ruo6EP2JNZQRLh_LJ7oypx9cVxd1wyP_7u-WnMa9NlU
Message-ID: <CAEev2e9aYuRtYg=W=+PNi+bfhxUv8JHn=yJBzgZTDdT8Cy3STg@mail.gmail.com>
Subject: Re: [PATCH v2] clk: tenstorrent: Use prepare/unprepare ops for
 Atlantis PLL
To: Lee Jones <lee@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Joel Stanley <jms@oss.tenstorrent.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-riscv@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Fri, Nov 27, 2026 at 7:30=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> The Common Clock Framework invokes .enable callbacks in atomic context
> with interrupts disabled and enable_lock held.  In atlantis_clk_pll_ops,
> atlantis_clk_pll_enable() is registered as the .enable callback yet
> waits for PLL lock using regmap_read_poll_timeout() with a 500 us sleep
> interval, triggering a sleep-in-atomic bug via usleep_range().
>
> Convert atlantis_clk_pll_ops to use .prepare, .unprepare, and
> .is_prepared instead of .enable, .disable, and .is_enabled so that the
> PLL lock wait executes under the sleeping prepare_lock rather than
> atomic enable_lock.
>
> Fixes: 23c8ebc95284 ("clk: tenstorrent: Add Atlantis clock controller dri=
ver")
> Closes: https://sashiko.dev/#/bug/linux-980395a6-f282-478a-bf18-b5695a725=
735
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> v1 =3D> v2:
>  - Switch from .enable/.disable/.is_enabled to .prepare/.unprepare/.is_pr=
epared so PLL lock polling runs under the sleeping prepare_lock instead of =
enable_lock, per Brian Masney's review.
>  - Keep regmap_read_poll_timeout() rather than switching to the atomic va=
riant.
>  - Drop Anirudh Srinivasan's v1 Reviewed-by tag due to the implementation=
 change.
>  - Drop the other patches from v1 that were already applied or superseded=
.
>
>  drivers/clk/tenstorrent/atlantis-prcm.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)

This patch fixes the follow error reported by enabling
CONFIG_DEBUG_ATOMIC_SLEEP.

[    0.295960] BUG: sleeping function called from invalid context at
drivers/clk/tenstorrent/atlantis-prcm.c:329
[    0.296056] in_atomic(): 1, irqs_disabled(): 1, non_block: 0, pid:
1, name: swapper/0
[    0.296089] preempt_count: 1, expected: 0
[    0.296484] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted
7.2.0-00071-g9a0518d4d70d #2 PREEMPTLAZY
[    0.296651] Hardware name: Tenstorrent Atlantis RISC-V Machine (DT)

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
