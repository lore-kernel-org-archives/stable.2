Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365259;
	b=3UUGS+s9aBJ9qOnReQN+Ynj+SrThV6mBLYDwnTdtlCCccOrys+XoxyLImLhJ4R/ck133
	 nd2wR+qV36qT4s5C6K+tWLm5VQKzHOIbVPzCHgGFhG1f9MJnR4rzq+rVB2Po/NS+SaFU2
	 Jul4V0gzk0+PGTlEPBCS+vUxhzGStcHgw4ejwUIZziJVhh6OrcqmqDe/C0d2M+WF6w3Os
	 2Ejtkb8pm3ftGosCaEy249M8bucrsrPKDQLwFsedNXuPJScI5Y2YhRx+6Lqc3bfJbnK12
	 qgPUYK37CgXLeBXZvgRN6hXyfWouNxR4ly83AYawOUv6shwIUDwhIJWcR0wlY3rlIOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=024sSFKIT8P7A+sSl4LaE4KGvJ4iCAoi3WUNvBreZUg=;
	b=BwaC9ApHmyXzbmFQFeFx59szZQBxNuRDEzvabkcudeBY1tRYl1zpSEbaUeyyMfPwkzc5
	 lYfA9BKxFGymMmSpHU9VVoOg8qmo57nXD6c2ZjVgWsoryHUidcTQ9nmbOS25lkKd9iUbT
	 sGbe2waGPTOjtn3a3TXDHdtMzdIEklN+vNW3wD+R3i+ZAnzYKQ2eEN0RgunaMcUpr8yNd
	 mCW3UT0XMpL+Ef61vSxUrEjq7xXnGIe0tXFKCekB0ft3TwIjOdmWMQ0LLq/4Hs6SIgigZ
	 oogbqkYdLYA7jZNB1zyNzFnZ06ygEru7Byl4fDtwb9KiqRkTur34VedOG216Q+8SMuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3RbQKvD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF95606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EF95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j3RbQKvD
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c50f9f5082so82171e87.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:07:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797365258; cv=none;
        d=google.com; s=arc-20260327;
        b=BCssRr6v+Kc9ScA8qDeCxabKWGp5RaD0NtYJykXkyVIro3BjQimJ0lw9oX96f8Wmwj
         q3fnAPU1hYXOc4U9o6cap1mxJLzfIf6xcSEiDGHNm7Qg8U3HJyBfEEesHBiZJvFU0QGK
         kBmjWBzWCSk7oR/Me5/WQliTpWwb+6JPWmdwWXHuZjlWbvbkIj8JPzAgQK8UdTTBl/RC
         iNFkDCmKRn2Beg62dumUH2U0xeYoyzLfQfBRZDlNz99qmwAI3VXu045p5SCYvx5if9zY
         aWoYZDNXlzoU5QqZ2frAOrYoHVSoZJeqVUoDJHFki504IectbUJT+ZOe8ERjLqub1Y5D
         eduA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=024sSFKIT8P7A+sSl4LaE4KGvJ4iCAoi3WUNvBreZUg=;
        fh=7SL3bgbJ4va34KPSZu7k+RWSux++89Ii8L8jy86skAE=;
        b=R2+Rjf3anguMcjWu8sj8KzLiVmMHWR7l4tEBtZY4kfyB4wrYZMB+YVpWC3ajIEADV5
         QeCAY5eKylLsuxLbJGfd776oN7L67ixsUydN+43VxqYGPt7jPAnDj0pO9h14MLc/KK7A
         u+lwpO7e4BXEqcy0qH7ycvI+kX/VuvTI8neJK7mWcpI0A2P1FF7fC4dcAImUHHFObXi4
         qeY4Tr1peAoUkvIYIKDZVMHEi7vX/WSoOygwr+7ptzqD11bps3AP4uF1UtXdNGcXOk+T
         1wwwgSNd7EojcpVtw8KlHqrtKWnvbHLpyuswLSUXiQrYvdVMgYci5/6b51qUkHM4zajG
         aUPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365258; x=1797970058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=024sSFKIT8P7A+sSl4LaE4KGvJ4iCAoi3WUNvBreZUg=;
        b=j3RbQKvDhtKu3UbFPQpsSp7SkX5xY+EVrewkeIHMWdvzgLIwi3/Tj6C/j6nEMkkA96
         5A1rsp8DXd9PiXG06Tu3sdNV4e6qOG7eJl3RNF6rIbz+uO8VZUwVpl2x5f7MQ3xN7bV+
         EdNFh8ElGrYbQFsyPH98sQSTLD4D64NsPmqu3fo6ZbCRpBgFA3LWNgmeTuJlOH9o3Y2B
         lPtMChUykm7d+U29OL193s8ozehqm7c8LZoEKqDC9lQNV8mhqmEgEHvz1BOTISMhXN54
         xCgVTIoVIz0eYN/gc4A1GEI71orC91YAawjloYbiue8K2w3WwuVwFRQDToqYM674kl6i
         xZAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365258; x=1797970058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=024sSFKIT8P7A+sSl4LaE4KGvJ4iCAoi3WUNvBreZUg=;
        b=HGv8NaYRoadbILSg5Dlj+5xBryb3xixrxrPKQUZso1pwtZ9vIwdaiuDIDXLDNcXX/G
         uuANqfTB6mbnVgF/kUKOQW10QPqh9ja1VtErmzrwCjy6Ju3CcsH6gMLOwz0xuzLTcEwb
         N4mt9HyN4oSuXDjlszrA4Nk7w4AU55QplS7VW+IEX6VSOTQ5y8SjqP3hBHeIuYi4ZmcC
         FNIJ50QLunvLjfxRx1O+27xTjofZ1tqg9q8rGcxQ6mVP9kvsDqQT+cq/xpdibpt+y6oj
         NbpCbnQtxX5C27dOivwVxXtOFMk1Vu/5CsHsaE2+jS8dI9gYvybMLgqbmb6MplMnnOcy
         xw+A==
X-Gm-Message-State: AB4q+uHKG9ciIFzVgUEO44WE3ZXRiNnUKlkHrJv71iAlU624MlDczQci
	+JJeQwWDfIvsjjoa4OHo1mybEAnAz/gVveFIRPdv+qKxbgAieqW1rozYVfxd8/lKT8sZ+tVNmOf
	TqwzFMYKzZp79IqWiJjZjAUxubV2yO7iKRjme
X-Gm-Gg: AZFdTZeO7RjQ5beP9GSEWrw6yV1nLXclzqCvHfKJEOTHdnVAE6FGO/mOFKvHV68WjLj
	kb0SljoM0YP3pg/ONN79zjH3sgqGgGax/nKQcFF13PnKtHQc8GGnX+mbeUoZY7rNugwZuzEdsJh
	VyjUTmLTrn0/sM5mr4iw0m8ZuXeZY8MK26TKE4iEWDNbUdST/o+1zakyX8Anz2cI97g9qe3969o
	O9O867XDTDct03yRusZjinPn4R6X/BLgkkh3GvlAvZQgjtp3Ug5mG+XtndD582+BbeKdrNYoQax
	dCEaEmjPG5dsxPXWH6meYErHNDRbLbR2pArYXSrXyB21iu/wjfuv6PGChbJgGrss/aTM/bY/jgn
	nVzygO7GIOs+TCwe7VEDw0wzJZGT5/fnWMKSIlPtoPOQ3CyP6jQjM9tSawLanWdHveFxheOK/rk
	P4+FZ4NBUTSSpaAJVy+tVP0lyjARGRR4FVHazfi70siXPoQZftpT3YbuuJL3z1kYbrf9kF8wej/
	InosjfZcRZ+bV31icqfZqNnmAsNDzsqkGGK8eQhpDtYdaCcfXfmFqLQG4uky14u7yDZSla2
X-Received: by 2002:a05:6512:3416:b0:5c1:4e17:1ed6 with SMTP id
 2adb3069b0e04-5c54c03edbcmr68796e87.6.1797365257649; Tue, 15 Dec 2026
 12:07:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121511-washcloth-caterer-9076@gregkh> <20261215173412.995764-1-sashal@kernel.org>
In-Reply-To: <20261215173412.995764-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 15 Dec 2026 21:07:26 +0100
X-Gm-Features: Aa3M54qQxL2kSvsnc4bMMmEG1iWwLLQ5r3gN5E5e4vP1-1bPWSAUstUk1BcVB2A
Message-ID: <CANiq72=UCd-T9n6q1Nwm=Hayb_GCg6OpccKe-QKD9jmavcya9A@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] x86/rust: avoid duplication of RETPOLINE_RUSTFLAGS
 in recursive kbuild
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
	Miguel Ojeda <ojeda@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 6:34=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
>
> [ Upstream commit b21a7b379e7c9cfc9b8683f35f146ef52d580611 ]
>
> Currently the initial modification of RETPOLINE_RUSTFLAGS is an append.
> There is no initial (re)set of the value.
>
> When kbuild is invoked recursively, for example through a top-level
> `make pacman-pkg` invocation, then the inner instance of kbuild will
> inherit the value from the outer one and append the same values again.
>
> Switching between recursive and non-recursive invocations of kbuild in
> the same build tree changes the Rust compilation command line and Rust
> code is rebuilt. While this is harmless, it is slow and unnecessary.
>
> [ Since commit 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix`
>   for RETPOLINE builds"), this is not harmless anymore: for Rust < 1.91.0=
,
>   the duplicated flag is `-Zllvm_module_flag`, which breaks recursive
>   builds with `CONFIG_RUST_INLINE_HELPERS=3Dy`.
>
>   For reference, the error looks like:
>
>     module flag identifiers must be unique (or of 'require' type)
>     !"indirect_branch_cs_prefix"
>     llvm-link: error: linked module is broken!
>     make[2]: *** [rust/Makefile:806: rust/kernel.o] Error 1
>
>       - Miguel ]
>
> Replace the initial append operation with a regular assignment. This
> avoids the duplicated values in a recursive kbuild invocation and
> therefore also the spurious rebuilds.
>
> RETPOLINE_CFLAGS is not affected as it is always reset to a fixed value
> further up in the Makefile.
>
> Fixes: d7868550d573 ("x86/rust: support MITIGATION_RETHUNK")
> Fixes: 1eaa31fa4112 ("x86/rust: use `-Zindirect-branch-cs-prefix` for RET=
POLINE builds")
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> Cc: stable@vger.kernel.org
> Link: https://patch.msgid.link/20261201-rust-x86-rethunk-rebuilds-v2-1-ea=
701ba5400f@weissschuh.net
> [ Reworded for typos. - Miguel ]
> Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
> [ sashal: Targeted the sole RETPOLINE_RUSTFLAGS assignment because indire=
ct-branch prefix support is absent. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Acked-by: Miguel Ojeda <ojeda@kernel.org>

Cheers,
Miguel
