Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796983445;
	b=G/QDt8kT1oss8xu5c38HkxC6Jcnn+8fg3Do+QdeD6WntgXlGH/SZFJa81e3helqjgC/H
	 wbo+QO65h6eJQCtYSTLAAxqzN80sgIhlDxh1644J3I2zO5xqzQE4ZP8p/KjK36ZJdF6LU
	 Yd/dwfKEtI7ttIKsaaDT2mng5TDtGTy0j+4URdDHuAh+C8cV/xsGhnk3ok7Lh5TRgLjYO
	 LToMp8Aaxsa47XVT9rGRE6Iazd7KnRR8QD5uZaoNRALQd4OCYCegMA5CrFPd7pyjItINP
	 3G6Et4jMWtCAqvbGuKiLQceFNsbiiUwAE2ygxTP8oUp+9zakJKU6kxIe24gAO88d2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796983445;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=XkbL5KtnAKehL5JbdYyuxPoOePb4A0M9GzuPc6BH5Ls=;
	b=TWs5+qln/ytj0u06TWc6u557Z9TqDtqt9zf3UoBjGhvdW2Jh5SexfI+fVqzI6SpYfyJZ
	 kBf5nYVOqIdH4BccX4mcp+0FLnyM0DtyizqgtOg4eGkGcUbeZlbEdjAqiIjTI8Hhq81TK
	 5O8X6ynxWwWx8dT1qbt1EMrAllpWLiQwZWwdVhBqLVICvR6ROwiXk+vhECDN1FJFIUbQ9
	 JPIixuMH89NgyZMG2YIo4jdw9cv/wOuW0GF5DytS+ozNjhdnI+qVGMkrYhikiF1O27av6
	 8VjIXS/zap7K2uvy92/p4kifjdruKVGeyY0HXje5SsgKndO+DBharZUbw/vVOlQhPgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MlJRgK/p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9026606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MlJRgK/p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CE11F00A10
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796983445;
	bh=XkbL5KtnAKehL5JbdYyuxPoOePb4A0M9GzuPc6BH5Ls=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=MlJRgK/pM1Z0web7uhsWIl1lul4gac/S0Mi8WHLmbbxyhIhH4r0bMlmpdBNiOqdJk
	 DekhbIa6SuxZ1rXFrCZr34HCv0MG8DlTCu5gQ3ftsjrDU9NUt0mzUbhRyb2lGHYcst
	 lrqE3AZV6hnzUOcGeaj93vBj4UqOrTUAwz6oEMzX0xZATqfdaMNajiH5geff3qa121
	 mHIkob2xJGicN0nkIsCUfF7nFgAgFAPNWnR1AbFjopCDQe9KITWKjZc3n97Uj87BDx
	 xjCCR/L9VkyWcYVZVu4vQuwzsSVSqVOaHFJA/Ws7HxNzhseJhQrCbz4vS00UUQE+qN
	 j2GiUDQkq5bnQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 166E2198003A;
	Fri, 11 Dec 2026 05:04:03 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 05:04:03 -0500
X-ME-Sender: <xms:kcoba5t4Tpadd7duBRkr7LLCJAaiDK6UYjawRAjgHu7EnpTqJ9ealg>
    <xme:kcoba9RvN_QLXd3gOG9qqOQQphDkiRPHOFgur8Ag6A8lfVUsM8NWX7BhEH-Rz2NzX
    Lm_B3OXzxrLsHjcSh40IcICudZSf8V6LsnICdqmNXM9lYqe0KGKMa_B>
X-ME-Proxy-Cause: dmFkZTGqWCyfcipxEq/6a1u1GUiHQfi9+eZuEAKovPiHDK1wb83xVMwX25aJutrtlBa/0d
    MuV0HPmeeHfUJA/jJdeIzVfnjnLt5zlM5+K+aSHlRA4xY8lYIWvcY/S/Efh8Y3QhdhzAOq
    spRGrJ87v/3COXlhOhbQcrp/MVgxETZ1b9VQCmVBPoOzG82O5oZupjlC3aQvEu9oHydsT5
    EW7vTMiiBiTmU/z2IAEZkKQD8KupXl9Gctie04I53cdL/+lCq6uAmKgY4ELggxnwHAjPd8
    0XpGpJY5fiR9HClLtE/kXvEqgG5SKmELsrm5FAXwbH46OvwzNA67fEMFPCPwtgIcYVAkV7
    TyxJeCgNKAnq15phk6QVtTCN3CsoviQB5Vd1G3qBpQkPSzI1cs2nIwvShNcNKtUt/R0HJ8
    6v6HA4YL4P34fR9D7EAB2c9hdkQHqP6OEpPKE+ZjR+4l9U4eXtGCJP92gj0kuaDWviBuPP
    eNHVQIeULLQUwxsDnGgpwdUDbyiScgJoMeWAS9qz97TcRXFiehZFKnyBXm2UuYkuCuZOzA
    W9wgvyMnLpqlFz7pYcSSFN1OpYEb0tSlonE6FacryJmZl3C8zKox1aXIvBvOFAOwzPNROc
    iyLHCyp7y8W1GDuanaRBNWcsKxvNxPgRZ9KLl5LLgtMDkps2OH4P6rFs47fA
X-ME-Proxy: <xmx:k8oba7QHcV0O5xbvRQdvsaivNvTyaADtlYHPEvk88A_Bq2kzvL_LRw>
    <xmx:k8oba_ADyobw8ZCjHOzaf9QdSdYYtdpPu7qGwr5-LPhDNmqGKk-tNA>
    <xmx:k8obazEpEZAaPrY18rF6YZITYMC4CitilwJO1zU6fxdQninm-pTv_g>
    <xmx:k8obaxD-K8heeZ_uqQUFA3f8weLw-M4PNumhr3z3nXf2BwvS-UhHRQ>
    <xmx:k8obazVhch-KvTk2Gp6lImsQzijgyYlVL38sZk9BytPqUCDNnHTGCSzT>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 79CDBF80093; Fri, 11 Dec 2026 05:04:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:03:40 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Guo Zihao" <guozh23@xiaopeng.com>, "Liu Chao" <liuc63@xiaopeng.com>,
 stable@vger.kernel.org
Message-Id: <3b006bf6-103a-470d-be02-ecc84fdedb58@app.fastmail.com>
In-Reply-To: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
References: <20261211090611.1807226-1-zhugl3@xiaopeng.com>
Subject: Re: [PATCH] efi: memmap: refuse a memory map without a descriptor size
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Fri, 11 Dec 2026, at 10:06, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
>
> __efi_memmap_init() takes the size of the memory map and the size of one
> of its descriptors from the boot stub, from a DT parameter or from the
> setup data on x86, and computes the number of descriptors with them:
>
>     map.phys_map = data->phys_map;
>     map.nr_map = data->size / data->desc_size;
>     map.map_end = map.map + data->size;
>
> Nothing checks that a descriptor size was provided.  Dividing by a zero
> desc_size is undefined behaviour: x86 raises a division error, other
> architectures need not trap at all, and no architecture is required to
> produce a particular result.  This runs during early boot, before there
> is any way to report what happened.
>
> Refuse to map a memory map whose descriptor size is zero, so that the
> division is never reached.  Refusing the map is all this change does; it
> makes no claim about how the caller continues to boot afterwards.
>
> Fixes: 9479c7cebfb5 ("efi: Refactor efi_memmap_init_early() into 
> arch-neutral code")
> Cc: stable@vger.kernel.org
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
>
> ---
>  drivers/firmware/efi/memmap.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>

You forgot to explain why this is needed. Surely, if the memory map
is corrupted, EFI boot is going to be broken anyway?
