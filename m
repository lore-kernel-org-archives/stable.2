Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483549;
	b=BvQnjo3AnF6LSZK4MjbHDJ9bJ1pWskJ5GE41ly2sQfpwXAdODFmHGT8gxnDZeg77fNxq
	 GveQegUUUsUIXfp/wrbsvTPPh3ZcGPIgYyM8fq6DWmpUzxJh9wQ93tAnnQ4Yi5illGq8g
	 L6Dicu308Lh/O9qCMEEKnDvP4PnYDfXsUovFPMjQv70Z68UpbWA5yGjrd35NHIpbDnTR5
	 gLesUL6BkyKagnH9EhLsauWddOim4Eujprrw42Oy+hBdiywYL2SXr7Ygnu+ZKg46+s3hU
	 zhphalv5raDDhJqFze1wt7o85SemIjAJM7oelGflLIrqMXbehJiXQP8gMzfAtQA/2gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483549;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z1KOW5sdaDQg7xLnXSar6PtCt5A1/+sMSfA58Fjf/yo=;
	b=U13cJ4rO583N7JU7ezROBLWZfpjnvIz9eX6saKAIF6SAneg6PEnh/EdWdxiVvQqCXtIj
	 bZcrZV6bJx+J63anmkEjt850ehrURb8KKUNq0K7D/5NXFosB2/T6S8qdK542HeaEE2WOQ
	 v3FdmFT4kD8JyjlUpy+WUf9ERcvRVNwjeJEjOsWWaVZkvoTx4Sr96ebu7nRVSi9n7Fqth
	 Kk0/PLA6cH9d7gZxrTHz7P0xaRkh7sQAwIReANIN/9wHxq4v8nFFSf7OfVc++t6HZc/py
	 U+mbX1EnwRB5+YHNohwg/HKmEsGOn/qETp9O1vwaI6v09GLPnNtT5QNo+8R48BNEpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHJfRvBS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F93606A324;
	Thu, 17 Dec 2026 04:59:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHJfRvBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145CB1F00936;
	Thu, 17 Dec 2026 04:59:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797483548;
	bh=Z1KOW5sdaDQg7xLnXSar6PtCt5A1/+sMSfA58Fjf/yo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GHJfRvBSH8QjTdmTjllLnyVFj22uPaXl2O5AanVn0n7Yc1f7qUAihw1SLx68FnGp4
	 EUIFcHiZSI3/cDRgQJkyI47uo1caqc//nvM/UdrPsqk0bSFkoegP2W5UWBTOK8j1W6
	 C6AfKXjqWT4+nHvsvem/O7v4cvr7G0nvmpS6FKdMfZZo5tkU6SbBSn6WreHh24yj4k
	 /x7tdwFd+ci+6gVprZ1IcPVW6oU6nTY1Bw+LRuY/n++pZRu4Iliy+ziWfpAtdbnStc
	 Jq27D9whnsRqg4T1m8KdszD3RmUu6V/Pd4DvMPxw0HJViOo37xT8yhc1z5BCxrmxoD
	 dr3JsiqbEVkhg==
Subject: Re: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized
 PCAN-USB CAN channel ID
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Thu, 17 Dec 2026 04:59:07 +0000
Message-ID: <179748354760.3144.406026677583472250@kernel.org>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, PCAN-USB Pro still has the same
  ETHTOOL_GEEPROM disconnect-window leak, and there it leaks 4 bytes.

Pre-existing issues:
- [Low] After this patch, pcan_usb_get_can_channel_id()
  (drivers/net/can/usb/peak_usb/pcan_usb.c) still reports success for a…

--

can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID

This patch zero-initializes args[] in pcan_usb_get_can_channel_id().
Without it, an ETHTOOL_GEEPROM request that races with peak_usb_disconnect()
can copy an uninitialized stack byte to userspace. When the device is no
longer connected, pcan_usb_wait_rsp() returns success without filling
args[], and the function now returns a null ID.

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
> index 0b494b89ba72a..00e608194361c 100644
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -386,7 +386,7 @@ static int pcan_usb_get_serial(struct peak_usb_device *dev, u32 *serial_number)
>   */
>  static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_id)
>  {
> -	u8 args[PCAN_USB_CMD_ARGS_LEN];
> +	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};

[Severity: Medium]
Does the PCAN-USB Pro variant have the same disconnect window leak, but
with 4 bytes instead of one?

In pcan_usb_pro.c, pcan_usb_pro_get_can_channel_id() passes only one
variadic argument for GETDEVID:

	pc = pcan_msg_init_empty(&um, dev->cmd_buf, PCAN_USB_MAX_CMD_LEN);
	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx);

The GETDEVID case in pcan_msg_add_rec() consumes two:

	case PCAN_USBPRO_SETBTR:
	case PCAN_USBPRO_GETDEVID:
	case PCAN_USBPRO_SETDEVID:
		*pc++ = va_arg(ap, int);
		pc += 2;
		*(__le32 *)pc = cpu_to_le32(va_arg(ap, u32));

That leaves the dev_num field of the request record in dev->cmd_buf
holding whatever register or stack value the missing u32 va_arg picks up.

Once peak_usb_stop_rx() has cleared PCAN_USB_STATE_CONNECTED,
pcan_usb_pro_send_cmd() and pcan_usb_pro_wait_rsp() both return 0
without doing any USB transfer. The request record is then read back as
though it were the response:

	pdn = (struct pcan_usb_pro_devid *)pc;
	*can_ch_id = le32_to_cpu(pdn->dev_num);

peak_usb_get_eeprom() then copies that value to userspace and caches it
in dev->can_channel_id. While the device is connected, these same
undefined 4 bytes also go to the device with every GETDEVID request.

The later patch in this series, "can: peak_usb: pass the dev_num argument
of PCAN-USB Pro GETDEVID", fixes this by changing the call to:

	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx, 0);

>  	int err;
>  
>  	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);

[Severity: Low]
This isn't a bug introduced by this patch, but should
pcan_usb_get_can_channel_id() fail for a disconnected device instead of
reporting success with an ID of 0?

pcan_usb_wait_rsp() returns 0 without doing any transfer:

	/* usb device unregistered? */
	if (!test_bit(PCAN_USB_STATE_CONNECTED, &dev->state))
		return 0;

As a result, the zero-filled args[0] is treated as a real reply.

Between peak_usb_stop_rx() and unregister_candev(), ETHTOOL_GEEPROM
returns success with data 0. It also overwrites the cached
dev->can_channel_id, which the can_channel_id sysfs attribute shows,
with 0.

An ETHTOOL_SEEPROM in the same window, through peak_usb_set_eeprom(),
merges the user bytes into that fake 0. Then
pcan_usb_set_can_channel_id()->pcan_usb_send_cmd() also returns 0
without sending anything. A flash that never happened is reported as
successful, and the result is cached:

	/* update cached value with the new one */
	dev->can_channel_id = ch_id;

The existing helpers already behave this way: pcan_usb_send_cmd() and
pcan_usb_wait_rsp() report success on disconnect, and the Pro and FD
versions do the same. The uninitialized data leak described in the
commit message is closed by this patch. This behaviour is still present
at the end of the series.

Would returning an error such as -ENODEV in this case be more accurate?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-canfd_check_channel_idx-v11-0-f90986b7ff65%40peak-system.fr
