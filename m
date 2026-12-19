Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654234;
	b=PCDNQktuV8X05lgoyEHAQX8EybcXY+1NlNz9naxj/aWCeZCsqWyLb2kS1Z0NGXOTpAll
	 dxO1QwOMe6pEevQvODSejBcfnGvLt1MF2hVxc8igDsE4EZ5z+kSbLliI+BDLwFxSaLmS+
	 mI2KFI8IQStMnDWmbw4bdERVtBzeaz2kvtF5AOHQMNDacMAMd6XhCHcG9AQfTxSKYfek3
	 NyhZY2tqVH21CeEy1Cine7oKx2QQg+L8W4GoLsXo13wLmrIHwzC5icVlYuMAZKYSR9/WT
	 3LHrfBBKJvCWAUl4WlRIUbait4N+7d6t3/Z43WkJDsS4wwTWT1K3dYN/41vSxukgSsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654234;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CFtRVSVWqaMLjXkMEHYwMjyBSDwHIAu5ERQDdeKoIjQ=;
	b=WkoTbbNdbeiNhF9BN8qoZpsQKOELCVL/a42TMRwj9Xs84hThn9POETRHvwNfFDZV0xQ3
	 rCA7hAffIicFUEkCw+ZC/WMh2XqvezN+Qp9USdQOiPVdwQPXT9UCAi48T08sEJm6Qv2cT
	 xAe6MB7ia9qnBVRhXxx3VTE71kSW3+mK4pqbUvsQOLoOQu9sKxTVM/KP5qHBtzDI39t4G
	 0qNinQBwAluV798jV9GbX5it0VnKpCiU7+4tQWooibVIl++qcUj4csuu26XS0KA6oX1uj
	 haiTc0Go2WpOOWqwKDdCtAl+S7vbmt7UW8+81qfEz5j6Bas+g9lYdC+vfLbX2uU6Vjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjwR7p3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D127606A695;
	Sat, 19 Dec 2026 04:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjwR7p3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E2F61F000E7;
	Sat, 19 Dec 2026 04:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797654234;
	bh=CFtRVSVWqaMLjXkMEHYwMjyBSDwHIAu5ERQDdeKoIjQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hjwR7p3Fbh77gHPnnNF8wwzfhukYEw+KTBKP+R5FRr6DotRjydNojemDHvjMUx8ZJ
	 +QAOG8AtBLhXJhGABCRIrn24FDxFgDlIJWMRzHfWkkwOOe+NfW04ON6kLneE3tWhtJ
	 lsT4mQhkX8nhXoq6Lj4P+ELT5cNxg8W18hcEzXi39rIOBtWZN7wXSyzyJigGylI6W8
	 AOOsuhtda6ykEgSqcxGAaxQ6ghAslJN47WPnmFRaU0dEnab8R94BAubRyt9Ot5alcZ
	 lIIK92Dvr6+1r+x04vGvh84++sJkPDZ7WG9fAms2OYdKr+DZAlPrLh7uPnvu3Cw5gC
	 vMNOp+jH9Zkzg==
Subject: Re: [PATCH v12 12/15] can: peak_usb: don't return an uninitialized
 PCAN-USB CAN channel ID
From: netdev-bot+sashiko@kernel.org
To: s.grosjean@peak-system.fr
Cc: mkl@pengutronix.de, mailhol@kernel.org, wg@grandegger.com,
 error27@gmail.com, lukas.magel@posteo.net, linux-can@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristmd@gmail.com, tristan@talencesecurity.com,
 stefangun@pm.me, joasantonio108@gmail.com, stable@vger.kernel.org,
 kuba@kernel.org
Date: Sat, 19 Dec 2026 04:23:53 +0000
Message-ID: <179765423306.3144.18362314987263772076@kernel.org>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] can: peak_usb: ethtool EEPROM ops fabricate 0 and omit -ENODEV
  on disconnect

--

> diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
> --- a/drivers/net/can/usb/peak_usb/pcan_usb.c
> +++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
> @@ -386,7 +386,7 @@ static int pcan_usb_get_serial(struct peak_usb_device *dev, u32 *serial_number)
>   */
>  static int pcan_usb_get_can_channel_id(struct peak_usb_device *dev, u32 *can_ch_id)
>  {
> -	u8 args[PCAN_USB_CMD_ARGS_LEN];
> +	u8 args[PCAN_USB_CMD_ARGS_LEN] = {};
>  	int err;
>  
>  	err = pcan_usb_wait_rsp(dev, PCAN_USB_CMD_DEVID, PCAN_USB_GET, args);
>

[Severity: Medium]
This closes the stack leak, but doesn't it trade it for a silent wrong
answer? In the disconnect window pcan_usb_wait_rsp() still returns 0
without talking to the device, so pcan_usb_get_can_channel_id() now
reports success with *can_ch_id = 0. Since 0 is a perfectly valid
PCAN-USB channel ID (pcan_usb_set_can_channel_id() accepts 0..255),
userspace has no way to tell it apart from a real read. On top of that,
peak_usb_get_eeprom() also overwrites the cached dev->can_channel_id
with it, and that is then what the can_channel_id sysfs attribute
shows.

The write side has the same problem. peak_usb_set_eeprom() goes through
dev_get_can_channel_id() and dev_set_can_channel_id(), and
pcan_usb_send_cmd() also returns 0 once PCAN_USB_STATE_CONNECTED is
cleared. So ETHTOOL_SEEPROM reports success and updates
dev->can_channel_id without anything being written to the device. As
far as I can tell, the PCAN-USB Pro and FD paths behave the same way
through pcan_usb_pro_wait_rsp(), pcan_usb_pro_send_req() and
pcan_usb_fd_send_cmd().

peak_usb_stop_rx() clears PCAN_USB_STATE_CONNECTED under rtnl_lock(),
and the ethtool ops also run under RTNL. Given that, would it make more
sense to check the bit in peak_usb_get_eeprom() and
peak_usb_set_eeprom() and return -ENODEV, the way peak_usb_ndo_open()
already does? Or would you rather have pcan_usb_wait_rsp() return
-ENODEV when disconnected? Keeping the zero init as belt and braces is
fine, but I don't think it should be what decides what userspace sees
here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8%40peak-system.fr
