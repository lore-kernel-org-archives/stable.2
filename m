Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072094;
	b=0JUsZqqu8M2VRwq3RvoHhLxOmuTnbCECCVqLwiA/iRM3tjq67SSr33hA5Ao95Vst7+8U
	 EZp9p6V9IQ/KXbNZUeVd2JeYXF4g2mf0lMSllSszpnKtnj8FDfC0rOkomSTaSnVtd3kBH
	 sqxBXXxTmW348GJxE0dGj1aGBTljXDvGaVXCYDgskZ+Ek6z/TxFUym1WLiPp6pfbt0WG0
	 q46aI4OBaXvmfTxd3jpobnixUZPjwNG8qpzPjdl+8V/osedRXx/qLFezqkqerB91CerX4
	 UPQdjN8vtfYlYAXQJV75Gd0rr7tux5yaa4xMEEuzhWG9RtDKcDN2uxmKXK3JB+sMNDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072094;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TJsyyWAwqNmtg1l1NyYXSRajIxgRvysvs7JfsMLkWjo=;
	b=AC3kP6iHWjNZ+TuGFTeIBb8wa9V1UEVDFTJyBjHLIqtM0wq4LRN5Tt1KzuJhp1pJO3Vh
	 zyVarvGah925Cp22iZEXIrfgaFS1jh2qQ7U3WZzDC0BSuC8+IGxYyYB54FyEwLLOO5KBO
	 Zst5zdFh2RySiYoLrEBGN7K9SzjkaWsc/MhhUZMwKt8mhHLSWRRQmbY5oHl8/2pts/JrZ
	 XrBy6D8GhVt7Aen42hrkA08JvXsqlutu8SHbrcmLy4DhjWOH58yQ2VvZVSmVSsnbTNrRX
	 xJnPV6vYW1keUns3l138/fCFpjLJaNMUJnn1RMV9k3lmHQqWydotz3OGizz/IhmoI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4LzFzUG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28C7606A31A;
	Thu, 24 Dec 2026 00:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4LzFzUG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E7E1F000D9;
	Thu, 24 Dec 2026 00:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798072094;
	bh=TJsyyWAwqNmtg1l1NyYXSRajIxgRvysvs7JfsMLkWjo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=d4LzFzUGSb7VWxdnQeeajEDLWYOBrWMAMrNsOmrryICeb7AoMoGycAeWbNxZGlo+m
	 KcotS8Z2o+CALpp9RPNXqEgTamrxYQ8UW6kZLwFktUIyUAOaQ5cY5B6FHallhxXA2h
	 wLglg23r/uZJX3gMbfoXMOuSD5wtAs3MnvmqOATxj5BUTgFU8ex19JtcmxxWotGM4L
	 5fA5YqhkK+WnZertZaZ/SvbgQbwgS0/uP48wrsEyvyw4FgqMjK/bpnWb0rZ0GYJaQz
	 9W8gLeWVmhmVYqvHcLtz6pRCxMoeCQ9AEl929AFwnGk0U9VuTI7lRf8Wizdh271eeR
	 4inQqxsQSseOA==
Subject: Re: [PATCH net 1/2] net_failover: Initialize stats_lock in
 net_failover_create()
From: netdev-bot+sashiko@kernel.org
To: runyu.xiao@seu.edu.cn
Cc: sridhar.samudrala@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, jianhao.xu@seu.edu.cn,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 00:28:13 +0000
Message-ID: <179807209324.179043.3840796653772653561@kernel.org>
In-Reply-To: <20261220102809.4083760-2-runyu.xiao@seu.edu.cn>
References: <20261220102809.4083760-2-runyu.xiao@seu.edu.cn>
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

- [Low] The committed changelog makes its test claims depend on two
  changes it never identifies.

--

net_failover: Initialize stats_lock in net_failover_create()

This commit adds a spin_lock_init() call for nfo_info->stats_lock in
net_failover_create(), before register_netdev() runs. Without it,
net_failover_get_stats() takes an uninitialized lock during registration,
and lockdep reports a non-static key warning and turns itself off.

> Discovered and verified at runtime in QEMU on x86_64 7.4.0-rc6 with
> CONFIG_PROVE_LOCKING=y and -device virtio-net-pci,failover=on. Before
> this patch, boot immediately hit the non-static key warning above and
> turned lockdep off; with this patch (and patch 2/2 plus the
> failover_unregister() fix), lockdep stayed enabled (debug_locks=1) with
> zero warnings across boot, VLAN add/del, and PCI unbind.

[Severity: Low]
This isn't a bug, but the test claims here rely on two changes that the
changelog never identifies.

After this is applied, the subject has no series marker, so "patch 2/2"
points at nothing in git history. Within the series it looks like it means
"net_failover: Use rtnl_dereference() in RTNL-protected paths".

"The failover_unregister() fix" is not part of this series either. It is
not named by subject, commit id or Link: tag.

This patch carries Cc: stable. Could a stable backporter take those two
changes to be prerequisites?

As far as I can tell, the code change does not depend on them. stats_lock
is only taken and released in net_failover_get_stats(), and the new
spin_lock_init() in net_failover_create() runs before register_netdev().

Could the changelog either name the related fixes explicitly, or move the
series-specific test notes below the --- line?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220102809.4083760-1-runyu.xiao%40seu.edu.cn
