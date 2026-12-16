Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445421;
	b=aDCNFq4bLaTtr4y+XwMC7qVjLyTdgT+IPKbVnH0evW9zJhmfF56jReGq5ut+arvejdsS
	 gGNfC3K5P0Je4VEzSzo1ta2EA4zhe2SI2ISEhkK3JnDvS5xjRzXIJiiE+v0wdkY80NqKE
	 BjhVZqRpK9xP8KsCVNYTqDfZtiEe6J3JXM42YB4+s2LaoG0nfacoYhQwoN4xAbS4s2F3E
	 RFhgSUPeGQunPL3VXibmANaPMXnrnagTynGPXdUR8ufh4/FBQfkLS480anlUIQ4iiWPzh
	 GlmwFdkpintV3me/wUxDQTQt+W8Dt7N4QGu4DY+wULhnm1/+4TXC6qz9egquCg7FFjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445421;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PN5gTJYjX5MiB9QIj5GgEGiSE2vjTJtrIMa/e1p0pwI=;
	b=iNBNAhqmnaHOnc4keKlx88NMnXk1QYi0fS+TjVCrP4KrAxkvYPchM6OsMu6pxX/5WyMD
	 KfVdS6Y/D+xmZW3wPR1TK0EA0f72kPOd1XPNzDPPYqEzuiPh/Za3Y+8KIrirnyiB5YQIM
	 3KSg6UDfI0iZQb4Kf7mSFEYqfNqj5u+1D1AiMH0VxCeNdZBE9k1dg4oA+Wa6Y0tmK5cAB
	 y31hl3BjB/O+Y4E/kc42gzznCsKLcof8HpPHEjK4VDfTawyByDSXht7jpXzShU0ITMy8W
	 TQ3+B4cRF3y+yR5z8Hvuk52wLzSWtddTCQoa2BuAwjp4Fbw06m7nYnDS+qT6ntMCO3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1WsTpu4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3518606A327;
	Wed, 16 Dec 2026 18:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1WsTpu4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25E6D1F01568;
	Wed, 16 Dec 2026 18:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445421;
	bh=PN5gTJYjX5MiB9QIj5GgEGiSE2vjTJtrIMa/e1p0pwI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a1WsTpu4NgIb99FbfL1hsbnjJ+DrsbsX/LzbN1J75S/cuSdkHy1PdOY2A4nnjMQqH
	 NaPXyA956MG9QO+njIStWmIHPXq2RPLGssxtZl7IOj88aLHC42Zk0zPePnhhkmXo7t
	 Lm76TWI8Ix8GNRP1M6l7IGVkOAnej/5O48t3+bBUFANVc2tfsbTYwpPJwM9AjCY1vP
	 Ngl97XwihN0VEqzBdSuvU/EEJMRuIAyWjz9pPqQY1JMyC6XR9zih5wPYjYmObO+kYh
	 cdHTn288xLJcyTg0qmB5evFeqhcSzQwp5EKDio/rU4qXNJZ/ExtqnxhDOzyHniE+GS
	 YRx4RRN5ThB9Q==
Subject: Re: [PATCH net] net: hns3: fix copper link down on skipped MAC config
From: netdev-bot+sashiko@kernel.org
To: jinxiaobo25@foxmail.com
Cc: shenjian15@huawei.com, shaojijie@huawei.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yanghuaisong@h-partners.com, kuba@kernel.org,
 pabeni@redhat.com, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 18:23:40 +0000
Message-ID: <179744542065.3136.8038081963800629719@kernel.org>
In-Reply-To: <tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com>
References: <tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes hclge_set_autoneg_speed_dup() always write
  req_speed/req_duplex to the MAC on copper.
- [Medium] The new condition in hclge_set_autoneg_speed_dup(),
  `!hdev->hw.mac.support_autoneg || !hdev->hw.mac.req_autoneg`…
- [Medium] With the new `!support_autoneg ||` term, every copper port
  sends the stored req_speed to hclge_cfg_mac_speed_dup_hw() on every…
- [Medium] net: hns3: hclge_set_autoneg_speed_dup() allows unsupported 1G
  half-duplex

--

net: hns3: fix copper link down on skipped MAC config

This patch changes hclge_set_autoneg_speed_dup() so that it always programs
the MAC speed/duplex through hclge_cfg_mac_speed_dup_hw() when
support_autoneg is 0. Before, it only did so when req_autoneg was disabled.
The goal is to fix copper ports whose MAC rate was never configured after
commit c711f6d1cee9, which left the link down.

Closes: https://atomgit.com/openeuler/kernel/issues/9784

> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> index 67327ae6cd3cd..fa4a1a42770b3 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> @@ -9480,7 +9480,12 @@ static int hclge_set_autoneg_speed_dup(struct hclge_dev *hdev)
>  			return ret;
>  	}
>  
> -	if (!hdev->hw.mac.req_autoneg) {
> +	/* Copper ports have their autoneg handled by the external PHY, so
> +	 * support_autoneg is 0 and the MAC speed/duplex must always be
> +	 * configured explicitly, regardless of req_autoneg. Otherwise the
> +	 * firmware reports the port link down and tx_timeout storms follow.
> +	 */
> +	if (!hdev->hw.mac.support_autoneg || !hdev->hw.mac.req_autoneg) {

[Severity: Medium]
With the new !support_autoneg term, copper ports with req_autoneg ==
AUTONEG_ENABLE now reach hclge_cfg_mac_speed_dup_hw() on every reset.
Can req_speed and req_duplex hold 1000M half-duplex at that point?

hclge_cfg_mac_speed_dup_hw() uses the duplex as given and only sets
HCLGE_CFG_DUPLEX_B when it is non-zero. It does not go through
hclge_check_speed_dup(), which hclge_cfg_mac_speed_dup() uses to force
HCLGE_MAC_FULL for every speed other than 10M and 100M.

hns3_set_link_ksettings() rejects 1000/half, but only when both fields
arrive in the same request:

	/* Chip don't support this mode. */
	if (cmd->base.speed == SPEED_1000 && cmd->base.duplex == DUPLEX_HALF)
		return -EINVAL;

phy_ethtool_ksettings_set() and hclge_ethtool_ksettings_set() only
check speed and duplex when autoneg is AUTONEG_DISABLE. After that,
hclge_set_phy_link_ksettings() updates the two fields independently:

	if (cmd->base.speed != SPEED_UNKNOWN)
		hdev->hw.mac.req_speed = cmd->base.speed;
	if (cmd->base.duplex != DUPLEX_UNKNOWN)
		hdev->hw.mac.req_duplex = cmd->base.duplex;

Take a 1G copper port with the link down, so get_link_ksettings
reports SPEED_UNKNOWN and DUPLEX_UNKNOWN. "ethtool -s ethX autoneg on
duplex half" reaches ethnl_update_linkmodes() with speed still
SPEED_UNKNOWN and duplex DUPLEX_HALF. That passes the check above and
leaves req_speed at SPEED_1000 from hclge_configure() with req_duplex
set to DUPLEX_HALF.

The next reset then does:

hclge_reset_ae_dev()
  hclge_set_autoneg_speed_dup()
    hclge_cfg_mac_speed_dup_hw(hdev, SPEED_1000, DUPLEX_HALF, ...)

Doesn't this send 1000M half-duplex to the firmware, the mode the
comment in hns3_set_link_ksettings() says the chip does not support?
The driver code does not show whether the firmware rejects the
command, which would fail reset recovery, or programs the MAC into the
unsupported mode. Neither outcome looks intended.

Before this patch, copper ports with autoneg enabled never reached
this call, so a leftover DUPLEX_HALF in req_duplex was harmless.

Would it make sense to normalize req_duplex with
hclge_check_speed_dup() before calling hclge_cfg_mac_speed_dup_hw()
here? Another option is to validate the resulting req_speed/req_duplex
pair in hclge_set_phy_link_ksettings(), rather than only the fields of
a single request.

[Severity: Medium]
Is this condition true on every copper port, including ports where the
PHY is managed by the IMP firmware (hnae3_dev_phy_imp_supported, no
phydev)?

hclge_get_sfp_info() is the only writer of mac.support_autoneg. For copper
media, hclge_update_port_info() returns through hclge_update_tp_port_info()
before it gets there, so support_autoneg stays 0.

On IMP-managed PHY ports, the reset path now becomes:

hclge_reset_ae_dev()
  hclge_set_autoneg_speed_dup()
    hclge_cfg_mac_speed_dup_hw(hdev, req_speed, ...)   <- MAC forced
  hclge_tp_port_init()
    cmd.base.autoneg = hdev->hw.mac.req_autoneg;       <- PHY autoneg on

Doesn't this bring back the split where the MAC is forced and the PHY
autonegotiates? Commit c711f6d1cee9 says it removed that split, "ensuring
both MAC and PHY consistently enter the autoneg branch to eliminate
configuration discrepancies during reset recovery".

The req_speed value can also be stale on IMP ports.
hclge_update_tp_port_info() only updates mac.speed, mac.autoneg and
mac.duplex. hclge_set_phy_link_ksettings() keeps the old req_speed when
autoneg is turned back on:

	if (cmd->base.speed != SPEED_UNKNOWN)
		hdev->hw.mac.req_speed = cmd->base.speed;

Take "ethtool -s ethX autoneg off speed 10 duplex full" followed by
"ethtool -s ethX autoneg on". Would the next reset then program the MAC to
10M while the firmware PHY autonegotiates something like 1000M?

Before c711f6d1cee9 the condition was !mac.autoneg. On IMP ports that field
reflects the firmware PHY state, so the forced write was skipped while the
PHY was autonegotiating. Whether this actually breaks the link depends on
whether the IMP firmware reprograms the MAC after PHY link-up, which the
driver code does not show.

The commit message says "Fiber behavior is unchanged" but does not mention
IMP-PHY copper. The new comment refers to "the external PHY", which matches
the phylib case tested here (YT8521).

Would a narrower condition keep the c711f6d1cee9 behavior for IMP ports?
For example, force only when hdev->hw.mac.phydev is set, or when
!req_autoneg.

>  		ret = hclge_cfg_mac_speed_dup_hw(hdev, hdev->hw.mac.req_speed,
>  						 hdev->hw.mac.req_duplex,
>  						 hdev->hw.mac.req_lane_num);

[Severity: High]
hclge_cfg_mac_speed_dup_hw() does not update hdev->hw.mac.speed or
hdev->hw.mac.duplex. Can the hardware and the cached values still disagree,
so that the link-up command gets dropped as the commit message describes?

hclge_cfg_mac_speed_dup() has this shortcut:

	if (!mac->support_autoneg && mac->speed == (u32)speed &&
	    mac->duplex == duplex && (mac->lane_num == lane_num || lane_num == 0))
		return 0;

On copper, support_autoneg is 0, and hclge_mac_adjust_link() passes
lane_num 0. So the speed and duplex comparison is the only thing that
decides whether the command is sent.

Here is a possible sequence on a phylib copper port:

1. With the link down, "ethtool -s ethX autoneg off speed 10 duplex full"
   sets req_speed = 10 in hclge_set_phy_link_ksettings().
   hclge_mac_adjust_link() returns early on phydev->link == 0, so
   mac->speed stays at 1000.

2. "ethtool -s ethX autoneg on" leaves req_speed at 10.

3. A reset (devlink reload, FLR, RAS or IMP reset) runs
   hclge_reset_ae_dev()->hclge_set_autoneg_speed_dup(), which programs the
   MAC to 10M. hclge_mac_init() does not touch mac->speed during reset
   handling.

4. The PHY negotiates 1000/full.
   hclge_mac_adjust_link()->hclge_cfg_mac_speed_dup(1000) hits the shortcut
   and returns without sending the command.

Would the MAC then stay at 10M while the PHY runs at 1000M, until another
reset or a renegotiation at a different speed?

hclge_mac_adjust_link() also writes req_speed when
hclge_cfg_mac_speed_dup() fails:

	ret = hclge_cfg_mac_speed_dup(hdev, speed, duplex, 0);
	if (ret)
		netdev_err(netdev, "failed to adjust link.\n");

	hdev->hw.mac.req_speed = (u32)speed;

That looks like another way to end up with req_speed != mac->speed.

Could hclge_set_autoneg_speed_dup() update mac->speed and mac->duplex after
hclge_cfg_mac_speed_dup_hw() succeeds? Another option is to invalidate the
cache so the next adjust_link always programs the MAC.

[Severity: Medium]
With the new !support_autoneg term, every copper reset passes req_speed to
hclge_cfg_mac_speed_dup_hw(), even with autoneg enabled. Can req_speed hold
an unsupported value at that point?

hns3_set_link_ksettings() hands copper media straight to
ops->set_phy_link_ksettings() and returns before
hns3_check_ksettings_param(). In the phylib branch,
phy_ethtool_ksettings_set() only checks the speed when autoneg is
AUTONEG_DISABLE:

	if (autoneg == AUTONEG_DISABLE &&
	    ((speed != SPEED_1000 &&
	      speed != SPEED_100 &&
	      speed != SPEED_10) ||

An ethtool netlink set_linkmodes request with autoneg=1 and a speed such as
12345 is therefore accepted, and hclge_set_phy_link_ksettings() stores it
in req_speed. The value survives resets, because hclge_configure() only
runs from hclge_init_ae_dev().

On the next reset:

hclge_reset_ae_dev()
  hclge_set_autoneg_speed_dup()
    hclge_cfg_mac_speed_dup_hw()
      hclge_convert_to_fw_speed()   <- returns -EINVAL

hclge_reset_err_handle() would retry up to MAX_RESET_FAIL_CNT times with
the same value and then set HCLGE_STATE_RST_FAIL. Does that leave the PF
unusable until the driver is reloaded?

Before this patch, copper ports with req_autoneg == AUTONEG_ENABLE never
reached this call. Would it help to sanitize req_speed and req_duplex when
autoneg is on, or to use a known-valid speed here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09%40qq.com
