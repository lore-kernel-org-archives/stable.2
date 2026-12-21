Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869000;
	b=Ge7CP6pAquC3c36pZqw82Fng9cE0DZifEBdB+MShkiMWpaRVsVA3A32wGvOpXfTCkixg
	 k2c07AkljBnTzaf2dDZFyq+LnKV+N2wbNqcy7TwmTQ25/3FBg3B/IOTfwLcn1x7HKbqy9
	 G69p68p28CrhtomL0o61Fml7KPb6qqz0UXUlIC73y4ivQD8aOuE5xCLD/fD51yR7vP0aL
	 SjaSs465DekyNBgIQxshDDkSOZgdzqagKzXagog9x5qRoJO9aRtsWx4HPAEuEyGJu6fXM
	 3h9M7Lpo8csNsFIdS+h/tmMb2gqKKX+TE2d/GBZqZ/2fPXGxIroaE7vMBWQLLeAgxnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869000;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=neXb3BsnG1EuvDyJL2oS6I9icomxon71ToeerCMVOmE=;
	b=0plOFXzh/6oihu1y7XIlQnG/A6+E12OpUMoF0g0Ecggy0ycQjTQqWRWH48d2A0Ev4Jua
	 crxTxfugIaXdjLr+yGEEU9tmvctsVK+q0E67Mn8rLTWhNRLptOagqF6LNlEjG59H+UHQZ
	 tV87u5CS2jQBGX3cNCGaC1jLcnxWDgPrQ4Al7zL3dSPnqJiXr8PFA1qQthaOnW2vdVV7P
	 pomOzmiKNDDQaEZE4KHbB/VrP3Pq7DbBI5dwSSPzmIE0iIxSKkEW/BRnjokpEtKOmVjOD
	 hNkZFvVHYXsH7vvUvTUrT4pW5o/44KSLBzC0cijFeoagxcT2hr//RjqybRXCS/92wgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYgFzEbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391A0606A33C;
	Mon, 21 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYgFzEbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4072D1F000DA;
	Mon, 21 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797868999;
	bh=neXb3BsnG1EuvDyJL2oS6I9icomxon71ToeerCMVOmE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dYgFzEbeHcXGOCIc+B/yMYzFPtkluF7mNo0iLOXWU30fwMCNIqw8dpXVATeboNIKI
	 ZVJzjrQ5FeY/hxps80eyOb5DbDklXIhhuIeIkQigB9PWm5X5Lm5tNDeizLql84UZXJ
	 pQxBp3OiIdEQOERM9hiUTq3jWeU0NDq9FpyCky8jVVP9naly3liz229FIpf0qTIYqf
	 Hp+C+Lzpxo+1SXVUMN9LJJk6by+CQQQQTMMgMDGnwvQuelHKB7aIRx9UGuYDeWbyRF
	 JFrr49tUhwxmQVKdfw6ajekhy5JrOoaW0qynqQk3ktFlEYt9Pmwb0u9RJdhQR/jZDT
	 UEbUB75PZXT3g==
Subject: Re: [PATCH net 2/2] rocker: Initialize ageing_time before arming the
 FDB timer
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: jiri@resnulli.us, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, qikeyu2017@gmail.com,
 horms@kernel.org, netdev@vger.kernel.org, jianhao.xu@seu.edu.cn,
 ziwenwang@seu.edu.cn, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 16:03:18 +0000
Message-ID: <179786899884.3147.6475548915798651896@kernel.org>
In-Reply-To: <946bfac57852904cfe9ccf8859ef66e6978ffb84.1797520957.git.runyu.xiao@seu.edu.cn>
References: <946bfac57852904cfe9ccf8859ef66e6978ffb84.1797520957.git.runyu.xiao@seu.edu.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not say what effect the race has, and the
  code shows there is none.

--

rocker: Initialize ageing_time before arming the FDB timer

This patch moves the ofdpa->ageing_time = BR_DEFAULT_AGEING_TIME
assignment in ofdpa_init() so that it comes before the FDB cleanup timer
is set up and armed. The commit message calls the old order a race, in
which ofdpa_fdb_cleanup() could read the interval before the default is
set.

> ofdpa_init() arms the FDB cleanup timer for the current jiffy before
> setting the default ageing interval. The callback can therefore read
> the interval before the default is in place.

[Severity: Low]
Could the commit message say what happens when the callback reads the
interval early? From the code, it doesn't seem to have any visible
effect.

rocker_world_init() allocates the ofdpa private data with kzalloc()
before it calls the init op:

drivers/net/ethernet/rocker/rocker_main.c:rocker_world_init() {
    ...
	rocker->wpriv = kzalloc(wops->priv_size, GFP_KERNEL);
	if (!rocker->wpriv)
		return -ENOMEM;
	if (!wops->init)
		return 0;
	err = wops->init(rocker);
    ...
}

So an early read in ofdpa_fdb_cleanup() sees ageing_time == 0, not
garbage.

ofdpa_init() also runs from rocker_world_check_init() before any
ofdpa_port_pre_init(). That means fdb_tbl is still empty when the
callback runs:

drivers/net/ethernet/rocker/rocker_ofdpa.c:ofdpa_fdb_cleanup() {
    ...
	unsigned long next_timer = jiffies + ofdpa->ageing_time;
    ...
	hash_for_each_safe(ofdpa->fdb_tbl, bkt, tmp, entry, entry) {
    ...
	mod_timer(&ofdpa->fdb_cleanup_timer, round_jiffies_up(next_timer));
}

The callback walks the empty table and re-arms the timer for about a
second later. On that next run it reads the 300 * HZ default and carries
on as normal.

As far as I can tell, the only effect is one extra, empty timer wakeup
at probe time. No FDB entry is aged out early and nothing is
dereferenced.

> Fixes: 3a8befcd7872 ("rocker: move ageing_time from struct rocker to struct ofdpa")

This is a net patch with a Fixes: tag, so stable backporters may take it
as a fix for a real bug. Could the message say that the reordering has
no functional impact? Alternatively, could this go to net-next as a
cleanup?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797520957.git.runyu.xiao%40seu.edu.cn
