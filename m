Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798340511;
	b=zkO1WcVqZ8fort4wfKg+DVvCVUoFBQbZpnZAWKf9xq5F4eHBKzrFCpakqShdyIyPk5wm
	 AfOSzTY7/RzWCr+gjxuPc8NaYSHsN0zGwB4hHssmlcz06bVjd0xa6Ar2meXgauXQ/gQBJ
	 J4KnAe2zoNPh/kW86RRXNlpC956gcnlXofc24r6XGtJ22VdEo1KDuW6hlc3yJfG/zKxiE
	 T5KLNdB3FFDKW9OnC1SG0QW1EQ8r41NcKnWFuYeKW9nRyYn5BONBB08FMIZN/8aNzG6Eo
	 x1mAlQLMK6OMWeVhmGji1oL7wcYXHfgWXamlkKF1b/e8sLF5vzJAImXvp/xdDzwqN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798340511;
	h=DMARC-Filter:DKIM-Signature:From:Content-Type:X-Original-From:
	 In-Reply-To:References:Content-Transfer-Encoding:Subject:Message-Id:
	 X-Lms-Return-Path:To:Cc:Mime-Version:Date;
	bh=j8yqjGm9ZTTFxYOtaOGRbXuhTfwWv5dY2Ymc/MKpaVo=;
	b=av6t3bQvBUaoFTboQjs6ZUcpUeUFR3zH0kb2jdYMB5EWWNUFJK0nIf1tzrSeOC7XoPOZ
	 zvhSke5HGpndNtMSfQhfBuygom4KXdWQmoC68+CXG6zMpGn3TuJV1TlD0qjjX92V/dqfd
	 PVZxucEHq5vSdj47U47WeTls70AI+FaBFSy/vnycLX/j74dXm5dGlZm6DYiGgmxCmw1FI
	 BSZpTv6L6YoY3Cjyysk2x1zTwmfFlMqWRhOROU4fEcbSSfmrz5P53LjTNeuLOpzqBYOZD
	 njuzgWvzjk/LakERgHRKni9LhKzEIZNGBWIGDZga8Q9aBl0Tyr3GVHWXg5a/NUUjQcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VfXWDHoJ;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEAD606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VfXWDHoJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798340505; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=j8yqjGm9ZTTFxYOtaOGRbXuhTfwWv5dY2Ymc/MKpaVo=;
 b=VfXWDHoJxCM/zDUNAi2sIfpOz7CHlz5GOxNM3olzvctNXCjZhh+uoDVTtBqro6xps/bRNd
 HTJOYhwTErEjfJguFzXwiWMzT9rPQR1w2uQGDjvcK+UWTXXIsvxdGxrjp97XctuzP8VwaU
 SwygWf3gAZy29Wec+y9EgGrdH3eC7Gz7tMmm5qnV8bB7x6kluSjxCb5dR5jQJ/4SYYG4ne
 wS36GQZbdXXkOXUd38u1h40Ri3LajQAHSbZgeKHMk6rgGnyUH4AHaFwX/ntuERsd7CSUtM
 bUhbwjedx9vF/AqZMVkizJKpsdBaIWSkrp1KuElfwfF7PSrt6UY7iaYM13Q1kQ==
From: "Xing Ma" <maxing.lan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Original-From: Xing Ma <maxing.lan@bytedance.com>
In-Reply-To: <20261222113355.1448910-1-maxing.lan@bytedance.com>
References: <20261222113355.1448910-1-maxing.lan@bytedance.com> <CACmSc3idUVm1rm-EAoNO6PzWz0ugpX2F9MxeNiSHGBH9_ixnmA@mail.gmail.com>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] ext4: bound online discard scan and keep WAS_TRIMMED in FITRIM
Message-Id: <20261227110129.3037749-1-maxing.lan@bytedance.com>
X-Lms-Return-Path: <lba+26b307f97+12b964+vger.kernel.org+maxing.lan@bytedance.com>
To: "Malcolm Macdonald" <malcmacd@gmail.com>
Cc: "Theodore Ts'o" <tytso@mit.edu>, "Jan Kara" <jack@suse.cz>, 
	"Zhang Yi" <yi.zhang@huawei.com>, 
	"Baokun Li" <libaokun@linux.alibaba.com>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, "Ye Bin" <yebin10@huawei.com>, 
	<linux-ext4@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Date: Sun, 27 Dec 2026 11:01:29 +0800

On Sun, Dec 27, 2026 at 09:12:03AM +1100, Malcolm Macdonald wrote:
> I hit this on real hardware, and your patch fixes it there. Thank you!
>
> The machine is an iPad mini 1 (32-bit ARM) running v6.12 with
> out-of-tree device support; its ext4 is unmodified. The root is ext4
> with -o discard on raw NAND, and the block driver counts the blocks it
> is told to discard. Deleting 26,655 files (4.5 GiB) at once made ext4
> discard 850 GiB in total, on a 6 GiB filesystem.
> ...
> The obvious one-line fix, max + 1 instead of last + 1 in
> ext4_try_to_trim_range(), also bounds online discard, but then FITRIM
> misses that straddling extent. So the separate limit is needed.
> ...
> Tested-by: Malcolm Macdonald <malcmacd@gmail.com> # v6.12, arm and x86-64

Hi Malcolm,

Thanks a lot for testing this on real hardware and sharing the numbers!
850 GiB of discards from deleting 4.5 GiB on a 6 GiB raw NAND rootfs is
a much clearer real-world data point than a synthetic null_blk setup,
and thanks as well for checking the lockdep/KASAN/bigalloc cases and
verifying the straddling-extent FITRIM behavior.

Since Gmail did not add an In-Reply-To header (so Patchwork missed it),
I am replying under the original patch thread here with the Lore link to
your report (and your Tested-by quoted above) for the maintainers and
b4/Patchwork tracking:

https://lore.kernel.org/all/CACmSc3idUVm1rm-EAoNO6PzWz0ugpX2F9MxeNiSHGBH9_ixnmA@mail.gmail.com/

If a v2 is needed, I will carry your Tested-by verbatim as well.

Thanks again,
Xing
