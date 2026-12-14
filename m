Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239279;
	b=QK3YbgvCOaPvG7lx45cT5cntbOSAue2ijvpm+ogHfoTJq0V9zWg0MOlzt/Eg3v28SHI6
	 h02Q1UkWEjGPw359I26VVaZZp3xqAdpiJ3L+NV9gozXx5tLRHxpAcCtclWtbbIt/U6Sc4
	 uBTPRntc1iJAxRu5tdQ+Fw6DkhMN/TtyeXWyFLugUT69h0wVCHb/ij07Xask93Z+Subu/
	 ACyxWf8D7Oo3+gyyLLrmGkXcE3MALmEvQf4f/NPj8prX6lwTSc/0HvpkSSd9hqCD8sgTr
	 sKu5Ar8fNhMhDruWUimZIsQrH4DFyoed+Sdz2p50X38A1IKfGWScA8zUDhOlJoMnRxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YB9FdANBX9T4k9geC7jZsVYCfkbA8Csx9rL63In84DQ=;
	b=QKLLi/Ii/F+BiKV0MBIBukrrSfRp9vhCbCI/23WPQ/vlgTEfEtS1XvD08+ZavQEJbHHC
	 h7DCfyRHoCNI0+CihSxaqu0gmkNqUGE1+VoqcXUpy1MyeH7oihnctktQWyGphcJ393RS5
	 gD6NcTFz8X6BH8L0KXUsTkctp/zAvlqRMaJaOFKGreO4AZ2ASE3AcKvp3U8l5ZpQdP5tp
	 /DZyEQn3K+CbFCgm0tC0J8mHW0A+NyJF/DHjot+xtASCyhAiSrdgF0TjDAiv452e8Pg/Z
	 yfUXgE5FuzOW3SONgvHhcRtgSR7JimEjKDCwT5wKQy5HwzavEGbDB3UqvjBmz6aIn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3SG8Mz2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16808606DDAD;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P3SG8Mz2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ABC71F01823;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239278;
	bh=YB9FdANBX9T4k9geC7jZsVYCfkbA8Csx9rL63In84DQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P3SG8Mz2JRyl7HC0+KnzsyeOeUH60ufgkTT5KQlJgqUD4Fri3l4JnkpdXO5lNy1tX
	 Y5PB7GqO0LKAE3mN60RfYmaoxg/vOJzGr53QuRQzAbULxRVHDzyeJ7f7UkOKQ0d2Gr
	 liGVfhYrsgvkeITFVVRlyl+UN2QArHHTmedE1nBGFcFT+HyXVGMTxpn1E5+R+h+L5L
	 d/opV/Enx2b8zEQcm2kWk0OrxC6Xy0v4cd8vOihEsorLIxIp1Z47U3nUGcqHF5UIQa
	 s0I+xsFTP1dhPe0k+u13DMDEBFMzSNhvV/dmSVDwPK6aX01M5+z1qmgE4OxVpi1GM/
	 hRhqOBFHp+PwQ==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, 
	Daniel Scally <dan.scally@ideasonboard.com>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	linux-media@vger.kernel.org, stable@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: [PATCH 0/2] media: mali-c55: assign the back-pointer before
 publishing the video nodes
Message-ID: <20261214-enigmatic-swinging-turtle-6de1ac@quoll>
References: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 22:48:39 +0800, Yuanfu Xie wrote:
> mali_c55_register_params() and mali_c55_register_stats() both publish a
> video node with video_register_device() before storing the back-pointer
> to struct mali_c55 in the node's private structure.  The character
> device and its sysfs node become visible inside video_register_device(),
> so a user that opens the new node in that window reaches buffer-prepare
> or stream-on code paths that dereference the still-NULL pointer.
> 
> The two fixes are independent one-liners that move the assignment ahead
> of the registration; they are sent together because they touch the same
> probe path and share the maintainers.
> 
> Both were reproduced with KASAN+LOCKDEP debug kernels and
> kprobe-widened windows: patch 1 on the shared v7.3 evidence kernel
> (clk/reset stubs), patch 2 on a v7.4-rc6 debug kernel because the v7.3
> tree lacks CONFIG_COMMON_CLK.  Reproducers are available on request.
> 
> Thanks,
> Yuanfu Xie
> yuanfuxie@stu.pku.edu.cn
> 
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




