Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168709;
	b=TK8gR4DrbXjVpPC9tggPOxJNMF8HMhfyV5sxz23+fY6jHHoqci4l8XfI6hMRyEvJBl0H
	 oCHdwjslhp4jqjffP4OvnU8FILegdEVqGaJ8ROEJF+LcXfLBd19cqZOsJ7lqjEeN8uxrY
	 4aziMbE0pkIztCDZOgSIUCb/me4Ax2RWKG1AQTuTK4sgvk8zk3jb+phAPtaORVvkEZhyt
	 Q4J8A4mzopyHI32EOgMUso5/sjuFKaPf00vzqG2Z0XavhGAKBmrRBRYGWWMX+sxs150Lp
	 H8utiiqxW5VNlHacT5ejsq0Ssl6I0r75XR65geJrAsdB/GVszaC68dHVIZiBfrpfqCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168709;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vbdkHxvLdkGwzVrNNMmsC84sSfqgMyIP5Xf69iRv5f0=;
	b=tivfNgdv3au3fqOjYa+tSt43WPba8METhGlFObh6oqBT7m9uNQ/Bnv6yCi8qeNfj15FK
	 lIWLQYHSZBILLlDPn0aLe5ULs5NPxucZrhPhI4RXdeHqI2rQexYvJNv8hmX6axC2vx2uq
	 8E3UOKTcYA1MBdJHTd7rf3Jfvleinn4dCxglz0z0njC8q8QVJXCgaS6DjqJZemioNzsfd
	 X6junJp302nqHYu7XITTZiJAyabPNXKEzfACrdkTYpLiJ98dGrf4zXAJgDm6eCbgfjo8X
	 rY7OLv75ONTrbTdbOgjf7yUwoaZDBrmR4QiR7XvZ/TCPYdYJ46GSxphn3gFViAS4M9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpRLFeUd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCA3606A31D;
	Sun, 13 Dec 2026 13:31:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DpRLFeUd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21741F01562;
	Sun, 13 Dec 2026 13:31:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168709;
	bh=vbdkHxvLdkGwzVrNNMmsC84sSfqgMyIP5Xf69iRv5f0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DpRLFeUdhZBrHiHnJ4+5FXQWcR0u4+MrkezUkX2Cntk3wlcGhfUJsn6YMvPtesH8r
	 wos6ODBK27sdWlWJnP2yGgtj6n4bmFaldO4+k9VdNn8vS7vc0RYH4uF5KksqPsaqcW
	 YpUxKNtNyisXp3NAfUBSop9qOPUQ3tHrbmpIufdASNGsdZBY+3D35hSYNY5GF3JpLz
	 x2EJr0Fo8G2PDnPEgcNsS5vuvTiwQJzQvWrsx4+7Te+0UJJ1yD0U0yC0LaObeZLCx5
	 6w0I1p0T+yoDSDa3tW6LDKro6b5LG2c2B4btXpYtdJyzi5Y4TFuciDv3gVPvfc1JG6
	 FpPuk7f4OINfw==
Message-ID: <6dd935eb-9994-499a-bdb5-2625b4157050@kernel.org>
Date: Sun, 13 Dec 2026 14:31:44 +0100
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
Subject: Re: [PATCH v3] usb: typec: tipd: fix stale connect error in polling
 mode
To: Lingfei Cheng <chenglingfei@foxmail.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Dan Carpenter <error27@gmail.com>, a-govindraju@ti.com, rogerq@kernel.org,
 radhey.shyam.pandey@amd.com, ethantidmore06@gmail.com,
 marian.c.rotariu@gmail.com, sashiko-bot@kernel.org, stable@vger.kernel.org
References: <tencent_119A4E882821361B0F445CC8CF386407D806@qq.com>
 <ax0fmBcws5hfstzR@stanley.mountain>
 <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <tencent_319874A444E7B0FD78BCE3267E6221ADC109@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 13.12.26 11:48, Lingfei Cheng wrote:
> If the connect callback fails, tps6598x_probe() logs the error but
> continues with interrupt setup. In polling mode, it queues tps->wq_poll
> and then jumps to err_disconnect because ret still holds the connect
> error. This leaves the work queued, so tps6598x_poll_work() can run
> after devres has freed the driver data.
> 
>    BUG: KASAN: slab-use-after-free in regmap_raw_read+0xa4/0x8c0
>    Read of size 8 at addr ffff888010dce8e8 by task kworker/u8:0/13
>    Workqueue: events_power_efficient tps6598x_poll_work [tps6598x]
>    Call Trace:
>     __asan_load8+0x94/0x100
>     regmap_raw_read+0xa4/0x8c0
>     tps6598x_block_read+0x12b/0x200 [tps6598x]
>     tps6598x_interrupt+0xf1/0x540 [tps6598x]
>     tps6598x_poll_work+0x4a/0xc0 [tps6598x]
> 
> Move the ret check into the client->irq branch immediately after
> devm_request_threaded_irq(), so only IRQ registration failure takes the
> error path. Polling mode no longer inherits the connect error and probe
> can complete successfully.
> 
> Fixes: 0d6a119cecd7 ("usb: typec: tps6598x: Add support for polling interrupts status")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---

Reviewed-by: Sven Peter <sven@kernel.org>



Thanks,

Sven

