Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747442;
	b=kcRIOHgAQq3RR7lbWjXbMynCpbWHvL5ezGkK0F594AJESZ8oVqge+VTXg/Zwa2T9/X2D
	 dLgLPdHQnDdwL4XYbDW3/OjFSQ18i2VRn1D4SRHPg9Mz5cohvsONIzwgTOSTIos6FTvWa
	 0+8FzJGxCvxUbuWCbdQWpDJy6agf4n5myHgW1zZEWuJgkGln/reEnlL2q9og9HhvYF2UX
	 Qhvu5gCefR0wWTsEcxjUsQBzUaCd919ejqsw3wngt5t/ghvKAjGO4SkMHcPOXpfGtvAdc
	 BBIzr/IOBzF7U2AR4S34KR8TaBHYh+tRRmb8KtqsCKsXy5FtJbd1WNRhb3QZ/vmDNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747442;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pt+ll5iDQ1nnVMuhHfPlhxZHhMhrXqYjfgN9baZ3P30=;
	b=TCv2cBHPy9HlaZLYEF99z0+0bCZyXVuF54zln1QQ2I2ydM/3r02UF0H9TH3PfY6k4RC0
	 D+RCBV2DzBcLlBe9EfsXp8bDs5daHbKj2G2a4VdN64eaUHrEFqhIVQt/MXmp3YzPi9+fP
	 NftDlV1QHwK2t27r8yfpJ+2GtbXnSf2486JIyIptaQxgqpueZoBpVD9/uA5TsIeYTGk/g
	 bWll8/in+rcz9li3uAG3kXynvM6f9HUEAu+m61MAxtOTAc3xEq09SrueExFZXRO9SZTVa
	 uzxCwLDDWn1oMKKZNoP6vz0th4d4F9jBYwDgfM438LttlpoWpMOQYHiDm8PiGs3fCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbB8xXjl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6CF606A338;
	Sun, 20 Dec 2026 06:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbB8xXjl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C7D1F000DB;
	Sun, 20 Dec 2026 06:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747442;
	bh=pt+ll5iDQ1nnVMuhHfPlhxZHhMhrXqYjfgN9baZ3P30=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EbB8xXjlR8xWl4FYB1J7xWjJy3778c0WpzrdsrvxXH4FMK85w7q4f3nj8spxhAWjf
	 qQ59oIyq4mOEPOBcmIfHnGKcNo+18Z3flTpR0iTE8G55xmxgYB6oPrViNT3ZFpYlfj
	 A0TCCjhihKjAJJYp3fuFl+GP7qGOkf+Zbn+bRzJnhjsZHBR7VeUOQtEVWROrNfIYKi
	 LZecJ1fJs31v21SiOVm11qVMuqMHwCjWwpXlmkGRi3wbblAWh3WdONE+TEMchphKiK
	 AqubsQ0d4wlq55aff5JTQmrUrYFyL26gn4sMUPep+8QA4JhUVrb7Bz/7XuQ0ZM6eOz
	 m6EOTAe0tYYKg==
Subject: Re: [PATCH net-next 8/8] can: gw: avoid losing statistics updates on
 concurrent receive
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de, 25031212351@stu.xidian.edu.cn, stable@vger.kernel.org,
 byu@xidian.edu.cn, wencheng@xidian.edu.cn
Date: Sun, 20 Dec 2026 06:17:21 +0000
Message-ID: <179774744141.3144.8594760406566998771@kernel.org>
In-Reply-To: <20261218111320.787409-9-mkl@pengutronix.de>
References: <20261218111320.787409-9-mkl@pengutronix.de>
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

- [Low] The commit fixes a real data race but has no Fixes: tag.

--

can: gw: avoid losing statistics updates on concurrent receive

This commit converts the handled_frames, dropped_frames and deleted_frames
counters in struct cgw_job (net/can/gw.c) from plain u32 to atomic_t. The
reason is that can_can_gw_rcv() can run concurrently on several CPUs for the
same job. cgw_put_job() reads each counter once into a u32 for the netlink
dump.

Link: https://patch.msgid.link/20261111062907.16857-1-zhujun2@cmss.chinamobile.com

> can_can_gw_rcv() can run on multiple CPUs for the same gateway job. RCU
> protects the job's lifetime, but does not serialize its frame counters.
> Concurrent plain increments can lose updates, and netlink dumps race with
> the counter updates as well.

[Severity: Low]
This describes a real race on the counters in struct cgw_job, but the commit
has no Fixes: tag. Should one be added so stable trees can pick up the fix?

The racy plain u32 counters, and the increments in can_can_gw_rcv(), were
added by these commits:

  c1aabdf379bc ("can-gw: add netlink based CAN routing")
    handled_frames and dropped_frames

  e6afa00a1409 ("can: gw: indicate and count deleted frames due to
  misconfiguration")
    deleted_frames

The older commit covers every affected kernel, so would this tag work?

Fixes: c1aabdf379bc ("can-gw: add netlink based CAN routing")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218111320.787409-2-mkl%40pengutronix.de
