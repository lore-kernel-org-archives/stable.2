Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039762;
	b=xutWKVYHpFEN5PT06t4UB00iGI7fv7zaw6Pt7iS7pyL4rBBADWgoA4dqTq6FRSR4nkHX
	 Vq2iK1lHW2+ObeV5NroIbVmjFYA6AgwKwxi+v5xS3w8qzqHluDa2azrjhQyGaQ6016TTz
	 ssh9E19t+RPyL7NVpmJ5THDqVSAo3YgumlTWK9TMLm0s2OuYZ5ewP2CcVho5mDf75hWwS
	 G0lq6wZ0kN1TXpepN8N7KI35Fe8igbGz3njHm+Hr+OwrydOmKNOE3iaX/1vkN8aHRfOdl
	 yTP3mOI33vreVcnFX2Xhva6vzWGHBipr/sgDTPWfVtb6kpFklXf9gRPR6m6rPNwV60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039762;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rhkdln22oK5i5nZR5ydUeo8ehXdDPTim76VtRwGJK1A=;
	b=QaZMEv0o6K3qcwHrBp5g3Fc7RCoKGnV9RRP3i46wj0Cw22SFZ0YTk3kOERnEfUIhGz01
	 9R2sXQ2ihq4yIDIli8THsrx1hYLCyn6j2+AM7hxw9c7T6AOkPDFkuBuXC8YIc6mA052Ka
	 93luGmvoKKlA37zLtfr7YSgqfmJNWqlO+EYG+rkEx/OVjk7UjRcJUkNRHFox3PnkIgG1p
	 MXhm2IUnWUIgbSrvtikDb/63tMmQEcwg41sSJntCnBtVaVDVXUTPbED2m9o3kRpjaHnMC
	 UckkHmZ6fiPpvz+cmVorgtTp1xFuXW3zdUOdo+mAvLqTmR7NL8fQ+nBJJ+1cXE6VgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeNUmq6O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E4F606A684;
	Wed, 23 Dec 2026 15:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CeNUmq6O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E771F000DA;
	Wed, 23 Dec 2026 15:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039761;
	bh=rhkdln22oK5i5nZR5ydUeo8ehXdDPTim76VtRwGJK1A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CeNUmq6O0dDiUxLGHhkLFHy92ypFn1dNgz6gxvjFlluGQ7S4fR44nwWdT5IujAI2Y
	 Tp+NSf4389b6VXgaaos/kDEUaDjLQm8N2XlaCL5naplh1ypi9ywAMlgaVKdDRbT63/
	 Q32U3lS3ggHlcz7ladOz7aFs+IVy40RFNDr3cXQ7eDCqiytecC9PoQVkBkjpawuxtv
	 JUoqkpxeALs2uRuIGb5U0ARwde9N73hTSQMGjTkUsz9i4PGh3j9BpJL1iGWAIjGkuf
	 d8KU38jGcWkz+2rHMaApD8miGFoJntxyotiMkP2VjVi0pxxmnPhHv0MkV+IbTXkld5
	 NVsE/35QsPzqA==
Subject:
 Re: [PATCH net v2] net: hns3: fix copper link down on skipped MAC config
From: netdev-bot+sashiko@kernel.org
To: jinxiaobo25@foxmail.com
Cc: shenjian15@huawei.com, shaojijie@huawei.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yanghuaisong@h-partners.com, kuba@kernel.org,
 pabeni@redhat.com, stable@vger.kernel.org
Date: Wed, 23 Dec 2026 15:29:20 +0000
Message-ID: <179803976084.179043.16678829978282948406@kernel.org>
In-Reply-To: <tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309@qq.com>
References: <tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309@qq.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new skip path in hclge_set_autoneg_speed_dup()
  (drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c:9495-9500)…
- [Medium] The new trigger in hclge_set_autoneg_speed_dup()
  (hclge_main.c:9493-9494), `!mac->support_autoneg &&…
- [Medium] net: hns3: mac->speed update skips TM port shaper config on
  reload
- [Medium] net: hns3: unvalidated autoneg speed/duplex breaks reset or
  caches bad duplex
- [Low] The commit message understates what the v2 changes affect.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but in the V2
  QUERY_SFP_SPEED path (old firmware with resp->speed_ability == 0),…

--

net: hns3: fix copper link down on skipped MAC config

This patch changes hclge_set_autoneg_speed_dup() to program the MAC
speed/duplex explicitly in one more case: the port reports no MAC autoneg
support and the PHY is not IMP-managed. That fixes copper ports that stayed
link down after c711f6d1cee9. It also normalizes the duplex, syncs
mac->speed/mac->duplex after programming, and skips the configuration with
a warning when req_speed is invalid.

Link: https://lore.kernel.org/netdev/tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com/

> diff --git a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> index 67327ae6cd3cd..84b0e4323ebb3 100644
> --- a/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> +++ b/drivers/net/ethernet/hisilicon/hns3/hns3pf/hclge_main.c
> @@ -9472,20 +9472,46 @@ static int hclge_set_wol(struct hnae3_handle *handle,

[ ... ]

> -	if (!hdev->hw.mac.req_autoneg) {
> -		ret = hclge_cfg_mac_speed_dup_hw(hdev, hdev->hw.mac.req_speed,
> -						 hdev->hw.mac.req_duplex,
> -						 hdev->hw.mac.req_lane_num);
> +	/* A kernel-managed PHY does the autoneg on copper, so
> +	 * support_autoneg stays 0 while req_autoneg remains
> +	 * AUTONEG_ENABLE. The MAC speed/duplex must then be programmed
> +	 * explicitly, otherwise the firmware reports the port link down
> +	 * and tx_timeout storms follow. Ports with an IMP-managed PHY are
> +	 * left to the firmware.
> +	 */
> +	if (!mac->req_autoneg ||
> +	    (!mac->support_autoneg && !hnae3_dev_phy_imp_supported(hdev))) {

[Severity: Medium]
Should this condition also check the media type?

The comment above and the commit message both describe this as the
copper / kernel PHY case. The commit message also says:

  "Fiber behavior is unchanged, as support_autoneg is set for those ports."

However, mac->support_autoneg is only written in hclge_get_sfp_info():

	mac->support_autoneg = resp->autoneg_ability;

So it reflects the module that is currently plugged in, and the service
task refreshes it through hclge_update_port_info().

Take a fiber port on a device without the PHY_IMP capability.
hclge_init_ae_dev() syncs req_autoneg from mac.autoneg only at probe, so
an autoneg-capable module leaves req_autoneg = 1.

If that module is swapped for one with autoneg_ability = 0,
support_autoneg drops to 0 but nothing clears req_autoneg.
hclge_set_autoneg() returns early without touching it:

	if (!hdev->hw.mac.support_autoneg) {
		if (enable) {
			...
			return -EOPNOTSUPP;
		} else {
			return 0;
		}
	}

hclge_reset_ae_dev() also calls hclge_set_autoneg_speed_dup() without
re-syncing it.

On the next reset this fiber port takes the new forced branch. It sends
HCLGE_OPC_CONFIG_SPEED_DUP with req_speed and overwrites mac->speed. On
fiber, req_speed is never refreshed from the SFP query, so it still holds
cfg.default_speed or an old user value.

For QUERY_ACTIVE_SPEED ports, hclge_update_port_info() returns before it
reprograms the MAC, so the wrong speed is not corrected later. Before this
patch, this state did not force the MAC speed.

Would limiting the new case to mac->media_type == HNAE3_MEDIA_TYPE_COPPER
(or to ports with a phydev) better match the intended topology?

> +		if (hclge_convert_to_fw_speed(mac->req_speed, &speed_fw)) {
> +			dev_warn(&hdev->pdev->dev,
> +				 "invalid MAC speed %u, skipping config\n",
> +				 mac->req_speed);
> +			return 0;
> +		}

[Severity: Medium]
Is req_speed/req_duplex validated enough for the new autoneg-on case?

Before this patch, req_speed and req_duplex were only used here when
req_autoneg was 0. With the new condition, they are also used on
copper ports with a kernel PHY while autoneg is on. In that mode,
nothing validates them.

ethtool_set_link_ksettings() and ethnl_set_linkmodes() pass speed and
duplex through, and phy_ethtool_ksettings_set() only checks them
when autoneg is AUTONEG_DISABLE. hclge_set_phy_link_ksettings() then
stores them unconditionally:

	if (cmd->base.speed != SPEED_UNKNOWN)
		hdev->hw.mac.req_speed = cmd->base.speed;
	if (cmd->base.duplex != DUPLEX_UNKNOWN)
		hdev->hw.mac.req_duplex = cmd->base.duplex;

The guard here, hclge_convert_to_fw_speed(), only checks the global
hclge_mac_speed_map_to_fw[] table, which covers 10M to 200G. So
"ethtool -s ethX autoneg on speed 10000" on a 1G copper port passes
the guard, and HCLGE_OPC_CONFIG_SPEED_DUP is sent with 10G during
hclge_reset_ae_dev(). If the firmware rejects it, hclge_reset_stack()
returns after HNAE3_UNINIT_CLIENT without reinitializing the client.
Each retry fails the same way, and the PF is left in
HCLGE_STATE_RST_FAIL until the driver is reloaded.

The duplex has a similar gap. For 10M and 100M,
hclge_check_speed_dup() returns req_duplex unchanged. A value such
as 2 is then programmed as full duplex by
hclge_cfg_mac_speed_dup_hw(), which sets HCLGE_CFG_DUPLEX_B for any
non-zero value. The raw value is still cached in mac->duplex. From
there it is reported by hclge_get_ksettings_an_result() and pushed
to VFs by hclge_push_vf_link_status().

Would it be better to check req_speed against mac->speed_ability here
and map req_duplex to HCLGE_MAC_HALF or HCLGE_MAC_FULL? Or should
hclge_set_phy_link_ksettings() stop storing speed and duplex when
autoneg is enabled?

[Severity: Medium]
Can this skip path bring back the copper link down that this patch is
fixing?

When req_speed is not in the firmware speed map, no
HCLGE_OPC_CONFIG_SPEED_DUP is sent. mac->speed/mac->duplex keep their
pre-reset values. hdev is not reallocated on reset, and hclge_mac_init()
does not reset mac->speed. The cache therefore still looks valid for a
MAC that has not been programmed since the reset.

Later the kernel PHY links up at the cached rate.
hclge_mac_adjust_link()->hclge_cfg_mac_speed_dup() hits the cache check
and returns:

	if (!mac->support_autoneg && mac->speed == (u32)speed &&
	    mac->duplex == duplex && (mac->lane_num == lane_num || lane_num == 0))
		return 0;

So the MAC is never programmed after the reset.

An invalid req_speed looks reachable. On copper with a kernel PHY,
hclge_set_phy_link_ksettings() only rejects 1000/half before calling
phy_ethtool_ksettings_set(). That function does not check the speed when
autoneg is enabled. The driver then stores:

	if (cmd->base.speed != SPEED_UNKNOWN)
		hdev->hw.mac.req_speed = cmd->base.speed;

For example, "ethtool -s ethX autoneg on speed 2500 advertise 0x3f" would
store req_speed = 2500.

hclge_mac_adjust_link() also writes req_speed = phydev->speed even when
hclge_cfg_mac_speed_dup() failed:

	ret = hclge_cfg_mac_speed_dup(hdev, speed, duplex, 0);
	if (ret)
		netdev_err(netdev, "failed to adjust link.\n");

	hdev->hw.mac.req_speed = (u32)speed;

If a reset runs while the link is down, before adjust_link has replaced
req_speed, the sequence above happens.

Would invalidating the cache in this path (for example setting mac->speed
to SPEED_UNKNOWN) let the next adjust_link program the MAC?

> +
> +		duplex = hclge_check_speed_dup(mac->req_duplex,
> +					       mac->req_speed);
> +		ret = hclge_cfg_mac_speed_dup_hw(hdev, mac->req_speed,
> +						 duplex, mac->req_lane_num);
>  		if (ret)
>  			return ret;
> +
> +		/* Keep the cache in sync, otherwise a later
> +		 * hclge_cfg_mac_speed_dup() may skip the command and leave
> +		 * the MAC at the wrong rate.
> +		 */
> +		mac->speed = mac->req_speed;
> +		mac->duplex = duplex;

[Severity: Medium]
Does this cache update hide a speed change from the TM port shaper?

hclge_tm_port_shaper_cfg() programs the port shaper from
hdev->hw.mac.speed. After init, its only caller is
hclge_update_port_info(), which only calls it when the cached speed
changed:

	if (mac->speed != speed)
		(void)hclge_tm_port_shaper_cfg(hdev);

Take a V2+ fiber port that was forced to a lower speed (say 40G
with autoneg off), then the driver is unloaded and reloaded. In
hclge_init_ae_dev(), hclge_configure() sets mac->speed and
mac->req_speed to cfg.default_speed (say 100G), and
hclge_tm_schd_init() programs the shaper for 100G.

hclge_update_port_info() then reads the stale 40G from the firmware,
sees the change and lowers the shaper to 40G. Next, req_autoneg is
synced to 0, and hclge_set_autoneg_speed_dup() programs the MAC
back to req_speed, 100G.

Before this patch, mac->speed was left at 40G. The next
hclge_update_port_info() from the service task read 100G, saw the
mismatch and raised the shaper back to 100G.

With this patch, mac->speed is set to 100G here, but the shaper is
not reprogrammed. Every later hclge_update_port_info() sees 100G on
both sides and never calls hclge_tm_port_shaper_cfg() again. The
port TX rate stays capped at 40G until the next reset, DCB change or
speed change.

Should this path also call hclge_tm_port_shaper_cfg() when it
changes mac->speed? Or should the cache update be left to
hclge_update_port_info() for ports that report their speed through
the SFP query?

[Severity: Low]
This isn't a bug, but is the commit message accurate about what the v2
changes affect? It says:

  "The v2 changes only add guards on the error paths and leave this path
  unchanged"

and:

  "Fiber behavior is unchanged"

The duplex normalization, this cache update and the invalid speed
return 0 are all inside the combined if block. That block also runs the
existing !req_autoneg forced-mode branch for fiber/backplane ports and for
IMP-PHY ports with autoneg off. The cache update is also on the success
path, not an error path.

On V1 fiber, mac.autoneg is never set, so req_autoneg = 0 and this branch
is always taken. Before the patch, mac->speed held the SFP speed, since
hclge_update_port_info() runs first. The service task's
hclge_cfg_mac_speed_dup(sfp_speed) then hit the cache and skipped.

With this patch mac->speed = req_speed, so the service task now
reprograms the MAC to the SFP speed.

The invalid speed check also turns what used to be an -EINVAL from
hclge_init_ae_dev()/hclge_reset_ae_dev() into a warning and success for
every forced-mode port.

Since this is tagged for stable and the v2 changes were not tested on
hardware, could the commit message describe these effects on fiber and
IMP-PHY ports?

>  	}
>  
>  	return 0;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but the
new cache sync does not seem to help the V2 QUERY_SFP_SPEED case (old
firmware with resp->speed_ability == 0).

In hclge_update_port_info(), hclge_get_sfp_info() overwrites the cache
first:

	mac->speed = le32_to_cpu(resp->speed);

and then the caller does:

		return hclge_cfg_mac_speed_dup(hdev, mac->speed,
					       HCLGE_MAC_FULL, mac->lane_num);

So the cache check in hclge_cfg_mac_speed_dup() compares mac->speed and
mac->lane_num with themselves. mac->duplex is already full, and
support_autoneg is never set for this firmware, so the command is never
sent.

On these ports mac.autoneg is never set, so req_autoneg is 0 and
hclge_set_autoneg_speed_dup() forces req_speed (cfg.default_speed).

If the SFP reports a different speed, does the MAC stay at default_speed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_99CEBCD3FBC66DF8E1376853CB84A59E8309%40qq.com
