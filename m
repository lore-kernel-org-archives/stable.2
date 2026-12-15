Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327726;
	b=t+JXPv5S/y6DdgdjfsUeW6dtTVva8oBLm7oSMshQNzci6iAKukTNEmPmr52IZqvlr2QZ
	 MeY7vaxmGLqARvMsjkvFjU0iTj1ll65AkQJFc21vGyGHZgCm0XB2V08d6hv0qx+H3UK9m
	 lI8BDa6NPkDLc82Ck/Pu4krI3l1L/imxmRoSQhonZDhDLOlWuavTkiCuZiqBwATYoII9G
	 OECCfEx460wtrdRK0gK0Wllum2CamXWlRlF8f6YLLjhe0UWDV96wCx00EE/DQOkIidXUB
	 aacAeV+N6y5pM7nuFZvjNkgc5m7f5uVwnLxcIWtwKsFc2l+lj9spwcaa23erdBXIf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327726;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YoCGy3HFZBHc84KiX4ZOc1gZBdkbKqm2KVuv9mJvobs=;
	b=oo80IzomNxirPnP5zHAVzEs77KUxHyESrEeSd4s8N7SXc4tLwAoG/paNXe7SU2iA45ZG
	 rJz3jIS/w0SD87hw0ZoOpDibP30PYEo2CsGsIa3xeQPHO+bqPcMrUVtu0WZ8t6pGjynb5
	 a/zyR0G2FCdNcTyNuvcnq3PPiINdSfK6NaEKJdJfa6xFUZRdyL6ushK6496AHQXqRmpxY
	 YQt3+YuvL6kxJW47OpFgYq66NfNCfsy8DKGOGBWMmyqRWV7G5e6TTRK/mdfaKaRKbWQPh
	 B4eQMI2Vx5k5j2s7Qx5yhIQLVvSyjVg5VU1a/aL7oZ8lubuYBawvh1wYF92myOtCAAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwe+Fm12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8C1606A31D;
	Tue, 15 Dec 2026 09:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwe+Fm12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE2C1F00936;
	Tue, 15 Dec 2026 09:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797327725;
	bh=YoCGy3HFZBHc84KiX4ZOc1gZBdkbKqm2KVuv9mJvobs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Fwe+Fm12Ntu7bgT8ohsuDYZm0vL+ya5IkOS/qt+cNvNEJEFORPPhAGmj6lwAFwahD
	 kNhhnkcJP1JEKlJkDBwI20DI+qbU5tFdc47C7fXA6XERFdGdEScTSfD69wURz9aqgM
	 70Ozt9mNMacZ9X5KNzq2c3NhQf7uH2ldCgiIJjqO+/rvRz9OXM3iqsSQu+kCFsOGU4
	 Nq95gxkuVzcrBnzKTizc7+xEPJVt31pelBjZY8PVbhKwm/kJ/ERR2lXirufX10VkO8
	 2Rfu9NlELLqZP41ZEHXOS4WI/qo8HefH/y5AikEmruHm3rv30Wo0vUkK7ap1GlkW9B
	 JVrq8WMjlJvfw==
Subject:
 Re: [PATCH net] dm9000: request the wakeup IRQ after mapping the registers
From: netdev-bot+sashiko@kernel.org
To: yuanfuxie@stu.pku.edu.cn
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 15 Dec 2026 09:42:04 +0000
Message-ID: <179732772486.3136.17904635197335524309@kernel.org>
In-Reply-To: <20261211092000.559664-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211092000.559664-1-yuanfuxie@stu.pku.edu.cn>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.

--

dm9000: request the wakeup IRQ after mapping the registers

This patch moves the platform_get_irq_optional() and request_irq() calls
for the shared wakeup interrupt in dm9000_probe() to after the ioremap()
calls and dm9000_set_io(). The goal is to stop dm9000_wol_interrupt()
from running while db->io_addr is still NULL.

> diff --git a/drivers/net/ethernet/davicom/dm9000.c b/drivers/net/ethernet/davicom/dm9000.c
> index 082bb560334d4..113c86a29ef7b 100644
> --- a/drivers/net/ethernet/davicom/dm9000.c
> +++ b/drivers/net/ethernet/davicom/dm9000.c

[ ... ]

> @@ -1611,6 +1585,31 @@ dm9000_probe(struct platform_device *pdev)
>  	db->flags |= DM9000_PLATF_SIMPLE_PHY;
>  #endif
>  
> +	db->irq_wake = platform_get_irq_optional(pdev, 1);
> +	if (db->irq_wake < 0 && db->irq_wake != -ENXIO) {
> +		ret = db->irq_wake;
> +		goto out;
> +	}
> +	if (db->irq_wake > 0) {
> +		dev_dbg(db->dev, "wakeup irq %d\n", db->irq_wake);
> +
> +		ret = request_irq(db->irq_wake, dm9000_wol_interrupt,
> +				  IRQF_SHARED, dev_name(db->dev), ndev);

[Severity: High]
This handles the start of the probe window. Is the same problem still
reachable at the other end of the device's lifetime?

There doesn't seem to be a free_irq(db->irq_wake, ndev) anywhere in
dm9000.c. The only free_irq() is free_irq(ndev->irq, ndev) in
dm9000_stop().

If probe fails after this request_irq(), for example on a chip ID
mismatch from the VID/PID loop, the code jumps to the out label:

dm9000_probe() {
    ...
out:
	dev_err(db->dev, "not found (%d).\n", ret);

	dm9000_release_board(pdev, db);
	free_netdev(ndev);
    ...
}

dm9000_release_board() calls iounmap(db->io_addr) and
iounmap(db->io_data), and then ndev is freed. The wake handler stays
registered on the shared line with dev_id == ndev.

dm9000_drv_remove() behaves the same way on unbind or rmmod:

	unregister_netdev(ndev);
	dm9000_release_board(pdev, dm);
	...
	free_netdev(ndev);

On either path, the next interrupt from another device on the shared
line would run:

dm9000_wol_interrupt() {
	struct net_device *dev = dev_id;
	struct board_info *db = netdev_priv(dev);
	...
	spin_lock_irqsave(&db->lock, flags);

	nsr = ior(db, DM9000_NSR);
    ...
}

Would this write into the freed netdev private data and then do MMIO
through an iounmapped db->io_addr? After module unload, the irqaction
would also point into freed module text.

The missing free_irq() was already there before this patch, since the
old placement never released irq_wake either. However, the commit
message (with Cc: stable) says the patch stops dm9000_wol_interrupt()
from running while the registers are not mapped, and the teardown paths
still allow that.

Should the probe error path free irq_wake after a successful
request_irq(), and should dm9000_drv_remove() free it as well? Moving
the wake IRQ request into a devm-managed or properly unwound section
would also work.

> +		if (ret) {
> +			dev_err(db->dev, "cannot get wakeup irq (%d)\n", ret);
> +		} else {
> +			/* test to see if irq is really wakeup capable */
> +			ret = irq_set_irq_wake(db->irq_wake, 1);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211092000.559664-1-yuanfuxie%40stu.pku.edu.cn
