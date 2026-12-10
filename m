Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912880;
	b=TpnxzAovrzhw5OnLQQ767+re5+tEgGALSg19ycIxr0JMriPM6/PKs3mCPYO/6rd5JGXU
	 pK0A+cVa29dcCLwKKYyEanhU/hEBlgB+mUt7gp02xRi4h733mhG310zONutE/89upw5ah
	 QxWGiBouKZIcK4dfF9rzKn1dVF5IV8KIqgGgx9OxFF/yEe0HyvxrFbieSDSG4YoGA7AIh
	 eBn6WgJcP7kO4wwRDfA90xSVO0uiPTGkU7iL/HvMgGi8calT7x9uVyM3kDP9aJsYFgIsx
	 SPN06rEfEVXPnJ1YBNegCy5TITZPIZD9hjXlntOZ0Yw8Vxeb2Z4ETCjZ1QDyPYKRkLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912880;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GBfMb4hhIQfTzHMOIWR9EasFxTvXtpzAQsQM7ZGh9XQ=;
	b=LNtj5uHidebGAKTbW061pGlglAudynamcq+W6sQ0GaEM+EadPSEjGkwTVeOnhZPke4l9
	 amGT3DpN1UcNLAz+0UJbc+R/Cb1+fngC/DkzHbq3Eiid21gqLH+THQicr3NdbawXG6tbU
	 YX3FR6oxTYuZejAJszYDBhyrAX7ykkOiDGeAxouqZFj0hnfK9azkIpe7ZX7a9RBGT8L1L
	 QY/W1VctQLEhRC7Do6vzQ/FZt3AG9yiSt+aptT5hGUzVqwv5sIxMefi1AEqYKe2Fk74wN
	 el2rDEcN9yTgDTS3BIrd08FQOnVMMmqojhfBeWGPSJt2dZesZw4RKwwYyE0fGUAo6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQEeFBLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BFF606A32F;
	Thu, 10 Dec 2026 14:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQEeFBLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755361F0092B;
	Thu, 10 Dec 2026 14:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912880;
	bh=GBfMb4hhIQfTzHMOIWR9EasFxTvXtpzAQsQM7ZGh9XQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BQEeFBLIix90iCbygclyrNFmPqTfgqXEKSvLmAzjCd1PWzU5pfCM44ngQo2ZH9hpS
	 lEaBWw65cGzbju5V7zL7rU3nvxh7GKHB4hE7GCzNTHv9HIYl72iWUCxLNluA18RiFH
	 Eac/wICdtGWpLsyqc/qZNMzGdtUWbhm8X7Bofr0uZIr8EXsXGIvzR4clAfOJ2dMDqw
	 i/Ry1K9C8LSMjnmgRCxtEU1WLlWd1K5iCWlsGTp/Nz3DHCZfEQpwvZ/0IItEp2hrtl
	 /RHqOmw81sR0nENm37WknwCUo3JEzQyV1kame/bQeShB1OuJorncquywxDb4Fm4sSa
	 RyHr443we+7TA==
Subject:
 Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
From: netdev-bot+sashiko@kernel.org
To: r772577952@gmail.com
Cc: kuba@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 horms@kernel.org, cong.wang@bytedance.com, peilin.ye@bytedance.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 14:27:58 +0000
Message-ID: <179691287899.3148.15635878986190132274@kernel.org>
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>
References: <20261206141144.713822-1-r772577952@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new NSIM_BUS_DEV_MAX_PORTS cap applies only to the initial
  port_count in new_device_store().
- [Medium] new_device_store() in drivers/net/netdevsim/bus.c checks
  port_count and num_queues one at a time (port_count <= 256, 1 <=…

--

netdevsim: bound port_count and num_queues in new_device_store()

This patch adds NSIM_BUS_DEV_MAX_PORTS (256) and NSIM_BUS_DEV_MAX_QUEUES
(4096). Writes to /sys/bus/netdevsim/new_device with port_count or
num_queues outside those limits are now rejected. The aim is to avoid
long rtnl, bus and devlink lock hold times when large devices are
created.

Closes: https://lore.kernel.org/lkml/CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com/

> diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
> index b792ee10b1c1a..39bcca0cd2b9f 100644
> --- a/drivers/net/netdevsim/bus.c
> +++ b/drivers/net/netdevsim/bus.c
> @@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus, const char *buf, size_t count)
>  			pr_err("Value of \"id\" is too big.\n");
>  			return -EINVAL;
>  		}
> +		if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> +			pr_err("Value of \"port_count\" is too big.\n");
> +			return -EINVAL;
> +		}

[Severity: High]
Is new_device_store() the only place that enforces the per-device port
limit? The commit message says ports "can be added later through
new_port_store()". That path never checks NSIM_BUS_DEV_MAX_PORTS:

drivers/net/netdevsim/bus.c:new_port_store() {
    ...
	ret = nsim_drv_port_add(nsim_bus_dev, NSIM_DEV_PORT_TYPE_PF, port_index,
				addr_set ? eth_addr : NULL);
    ...
}

drivers/net/netdevsim/dev.c:nsim_drv_port_add() {
    ...
	devl_lock(priv_to_devlink(nsim_dev));
	if (__nsim_dev_port_lookup(nsim_dev, type, port_index))
		err = -EEXIST;
	else
		err = __nsim_dev_port_add(nsim_dev, type, port_index, perm_addr);
	devl_unlock(priv_to_devlink(nsim_dev));
    ...
}

Only duplicate indices are rejected. After creating a device with
"id 1 1", root can write 1, 2, ... N to netdevsimN/new_port. Any
port_index up to UINT_MAX is accepted, and each port gets num_queues
queues.

Each new_port write holds devl_lock for only one port. Teardown,
however, walks the whole port list in one critical section:

del_device_store()               /* nsim_bus_dev_list_lock held */
  nsim_bus_dev_del()
    nsim_drv_remove()            /* devl_lock held */
      nsim_dev_reload_destroy()
        nsim_dev_port_del_all()
          list_for_each_entry_safe(...)
            __nsim_dev_port_del()

Devlink reload-down uses the same nsim_dev_reload_destroy() path.

Doesn't this leave the case described as "An unbounded port_count
likewise loops ... under bus and devlink locks" still reachable? Should
nsim_drv_port_add() also enforce the limit for PF ports?

> +		if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
> +			pr_err("Value of \"num_queues\" is out of range.\n");
> +			return -EINVAL;
> +		}

[Severity: Medium]
port_count and num_queues are checked separately, so writing
"<id> 256 4096" to new_device is still accepted. Can that still hold
devl_lock and nsim_bus_dev_list_lock long enough to trigger hung-task
warnings?

nsim_drv_probe() calls devl_register() and then keeps devl_lock held
across the whole port loop:

drivers/net/netdevsim/dev.c:nsim_drv_probe() {
    ...
	err = nsim_dev_port_add_all(nsim_dev, nsim_bus_dev->port_count);
	if (err)
		goto err_hwstats_exit;

	nsim_dev->esw_mode = DEVLINK_ESWITCH_MODE_LEGACY;
	devl_unlock(devlink);
    ...
}

Each of the 256 iterations calls __nsim_dev_port_add() -> nsim_create().
Each port then:

  - calls alloc_netdev_mq() with 4096 queues
  - allocates 4096 nsim_rq in nsim_queue_init()
  - registers 4096 rx-* and 4096 tx-* queue kobjects in
    register_netdevice()

In total that is about 2M queue kobjects and 1M nsim_rq allocations
while devl_lock, the device lock and nsim_bus_dev_list_lock are held.
The commit message says the 65535-queue single-port case is enough to
exceed the hung-task timeout, and this is roughly 16 times that.

nsim_init_netdevsim() takes rtnl_lock per port, so the rtnl hold time
is bounded. Devlink netlink requests on this instance and other
new_device/del_device writers would still block for the whole
operation.

Would it help to cap port_count * num_queues, or to use a smaller
per-port queue limit when port_count > 1?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206141144.713822-1-r772577952%40gmail.com
