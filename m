Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593277;
	b=jZ6tqUdRGpz+IZPPzdJ79b1lqRfnUojoVRsRB9Mka29I2YfXOULqNMtRMgGvxqHWdVf2
	 kvUDqUy2JJThC5NTE/ljrqSJLQxeL7h8OBZqzX7meCFd7dTenJnl9mcuAaJHLeaitI4Qg
	 KLEoEfNxg0UHADVh/aHIqvrkpPVvTBL+ThVKo2COVtU8N57JHQ2hKwHf71WkcWixS1y2M
	 7kHpW3vs1K3LHuY72iOjyHWmGUmxxzuS82kjCnRCTZQJ+9SXmmYKMosKbGCK+q2WbFYv7
	 AtdlF+IvWyAdRiNXbD2ia2Vrk7F9YrGHIhveYWkJgdCee6f4ivA8I/rn/1fjaQScIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9+RYDRVkh7jg8QWAAKgbccig4mmJmCjS4OT+zXBjVg=;
	b=YbL9R7RuGy9s0I3SwmiFlTL+7yk7nPyQmJ4jmEsmaW1PFF5JpfbxmO3x7he93IOs2mc3
	 qYOyCG5q1yNdQc89BHaamTXzy1p0O63ukXkuLYrhr9eICcGe/bpCvER5K0QVnW0t94dtD
	 9oYnJDFupuznVhgqdXdaWY3vqNb+vDz2kawRKjaVnroa4tUw84XpurBjBHI4VNYi2Ihyl
	 G4lUAtW3CV8Bln3mG4nI8k/Xb+7+pYHAjOA1zYo2mWSQ0q1XQCBJGZNBVkSnj5UDGrM68
	 uGT/NP7ePz/UR/D2xgDRuyyJCNpDMKd6JbbQTAiHYfDgRUKThxGIrdOgY5xVXI80Q3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UHPQ+nY8;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAA7606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 21:41:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CAA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UHPQ+nY8
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so207540866b.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 13:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796593275; x=1797198075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9+RYDRVkh7jg8QWAAKgbccig4mmJmCjS4OT+zXBjVg=;
        b=UHPQ+nY82INM5A4gN7Bxm+pJCDMpq/EoHqcAulTbQkFGCSLyA8rOg8Qy9nZr5HEl/Z
         uEFSxvkeLyOFOvkNvE/RqEaozenMVnIKshOpdZAd8TCx+DKtF3IBBDP606aT8qvwAJyE
         tO/k1iJtHIFC6/hnCsjB/SrVz7a3jYGR8wRRpglBqCFhK74SFgulh2gkzeLCKT78ANLw
         T+NUTFmY9D+o6/Dy1lNMmeDsx26S3rT0oqrbXmNZgUe/Ok9i5TPu2nkDCsCh96sCh/lV
         oe/6kKT/6lBMTFSYd+UDIo5j6cdVKHWAhVZeZGE9E9G4M7G3xCd7Zb+R4pTeZ0G4fNlJ
         L7lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796593275; x=1797198075;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H9+RYDRVkh7jg8QWAAKgbccig4mmJmCjS4OT+zXBjVg=;
        b=Kgc8GX/IBipZcxaohVXBWzhWOOg20i6Bt+OOZxGHS2lFSk5zMtAh1Uoi1LcpCYLQ1p
         /XpOBKYKgPXMptigw5WGCd28cj8Bzo4Oeb+2yZIdMmLqOjbcTHnjq5t0faqL6GQTgzfa
         GnaSSONYRiSvHZjPFc0OzeQl8vpSHLvnuaWtdSKmSiDmn6pC9XsPYC+YpeP6p3atAtCK
         Ga64o1jWdyp7cvFOpE9x8RGnMrcXjAk627CiAyInt3jkd6W0GHmxH1hhbGTa1EvdSshk
         8Hn+EWzU5Pz9y86/aGAxey9EdfwaZNGnaD0V1XvsmSdFDyqMTxWJ3vPKreLYtrjMeLj9
         cwPw==
X-Forwarded-Encrypted: i=1; AL+hErF5lX0ssF0hjHHHcM8eZ7gRynLSGpRzNsQx569z3JFLBfbBEntjkbf+P8idGsn6Z6ZCdIi5D28=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A2KZVczMu0pUk2alfwqwv9Ibd7frW1fAZkiyNzqMjAg47uoNO
	mt9B0nPuFNSuQqLKRdSaXl628YAVUk1GaGHBtJInqwNg9wgWP6SDr+LLNTY+c63xvuzktYo+m5a
	Wn9IRlVA=
X-Gm-Gg: AZFdTZe/elNke66QYRzAbqdU8z9r1GPKobnQsiO73DajR5t05UTZtWcEDb7eKXIaa28
	CijBuobLQSiucJboslGZHKEClg7Ia3ancttoFh1ASFZOZEF+EJG00/HJ83HK8/z8CLKsom8wPjo
	xARk5a7tG48FRMQSl35QuxsA+OUF34gBzk+B/ifEFDEitGacdJXogVUFdzjma5hXtraJuSV/vmE
	SkiDMQZEjb0Nv2sr9alZlk669XUDZwCzz6Kw+c/ulmwGgm9ixBfTHFowHl1LB9rD8BPgOR8hbBD
	MKgX/9DhQOxO7cBlg0Tq8JEKTXs0VFUiQhls4BPqRnJmDb8ldI0fxyCg5qP+wBvJpEEy6NAKnMN
	7VWfVezees6CHhQpsWSMZaRH6SbRLxwzo+VZ0nq60cr5XwZrfe0/CS0MfoAteh5Ygb1IbLDgq/i
	6N4AwEUmEN7YMR0br7T0hF1AsoKTzv4rGuUDSBffTmBtcZ4Fp4bcvMVucJe/I/JqXQ1Mz1XcUhf
	XZNDbXDcxplY4SQibKNRr6rAQl/86ToZAFpI9+38X0y/NDhlQawZXSR+17KI+lG8EBIiWKI4U+5
	f17H/ZtvLhCaj0O351X+
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr364191466b.30.1796593274692;
        Sun, 06 Dec 2026 13:41:14 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm13402092a91.14.2026.12.06.13.41.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 13:41:13 -0800 (PST)
Message-ID: <c8977978-218c-4b76-af55-c0116e22bd9d@suse.com>
Date: Mon, 7 Dec 2026 08:11:08 +1030
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/3] btrfs: fix two nbytes over-counts, do not split
 COW direct writes
To: ernest.borowski.git@proton.me, linux-btrfs@vger.kernel.org
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Filipe Manana <fdmanana@suse.com>, stable@vger.kernel.org
References: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <20261206-btrfs-cow-dio-extent-split-v3-0-cb9e447989c9@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/7 04:44, Ernest Borowski via B4 Relay 写道:
> v3 adds two nbytes over-count fixes before the direct IO patch of v1
> and v2. Both make "btrfs check" report "nbytes wrong" and date back to
> commit 2766ff61762c ("btrfs: update the number of bytes used by an
> inode atomically").
> 
> Patch 1: a reflink whose source starts with a hole drops destination
> extents across several transactions; the bytes dropped in a
> transaction that inserts no extent were never subtracted.
> 
> Patch 2: a shrinking truncate failing with -EDQUOT can leave extent
> items past EOF, and a later write past EOF then over-counts nbytes.
> btrfs/232 failed 11 of 360 runs without it and 0 of 384 with the
> series.
> 
> Patch 3: the direct IO change from v2, updated as listed below.

I didn't see any logical relationship between patch 1~2 and 3.

Don't add unnecessary patches to an unrelated patch.

> 
> Tests on fstests@: btrfs/366 (patch 3), btrfs/367 (patch 1) and
> btrfs/368 (patch 2). Each fails without its patch and passes with it.
> 
> Tested on btrfs for-next 14c2fa7e3d in QEMU with KASAN, lockdep and
> CONFIG_BTRFS_ASSERT: 953 tests (the quick group without btrfs/142 and
> 143, which hang here, plus btrfs/366 to 368) across 16 VMs. Only
> btrfs/366 to 368 differed between the kernels; no KASAN, lockdep or
> assertion reports.
> 
> A COW write still stops at a compressed extent and falls back to
> buffered IO. A full-block write does not read the old data, so it
> could extend past compressed extents. Is that worth a follow-up?
> 
> ---
> Changes in v3:
> - New patch 1: update nbytes in every round of
>    btrfs_replace_file_extents().
> - New patch 2: do not enforce qgroup limits on truncate transactions.
> - Patch 3: cap a COW mapping at fs_info->max_extent_size.
> - Patch 3: after a short allocation, cap the later mappings of the same
>    write at that length (a 128 MiB rewrite into 4 KiB free space holes:
>    35318 extent map lookups, against 294169 in v2 and 32768 unpatched).
> - Patch 3: cond_resched() in the extent map walk.
> - Patch 3: extent counts instead of throughput in the commit message.
> - Link to v2: https://patch.msgid.link/20261205-btrfs-cow-dio-extent-split-v2-1-03c41b39af5b@proton.me
> 
> Changes in v2:
> - Fixes: points to f85781fb505e instead of e9b7b9d9e78e (Qu).
> - Shorter commit message; no code change.
> - Cc: stable stays at 7.3+ (the patch uses extent map helpers renamed
>    in 6.16).
> - Rebased onto for-next 14c2fa7e3d.
> - Link to v1: https://patch.msgid.link/20261204-btrfs-cow-dio-extent-split-v1-1-7d0b7e2b2bc6@proton.me
> 
> ---
> Ernest Borowski (3):
>        btrfs: update nbytes for every round of btrfs_replace_file_extents()
>        btrfs: do not enforce qgroup limits on truncate transactions
>        btrfs: do not split COW direct writes at old extent boundaries
> 
>   fs/btrfs/direct-io.c | 83 ++++++++++++++++++++++++++++++++++++++++++++++++++--
>   fs/btrfs/file.c      | 14 +++++++++
>   fs/btrfs/inode.c     | 12 ++++++--
>   3 files changed, 104 insertions(+), 5 deletions(-)
> ---
> base-commit: 14c2fa7e3ddfa035a7c1521050bd8d94c3d37f05
> change-id: 20261204-btrfs-cow-dio-extent-split-a6f0dab10bdd
> 
> Best regards,
> --
> Ernest Borowski <ernest.borowski.git@proton.me>

