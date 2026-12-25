Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798173106;
	b=cshsNdwok1N7464r/bRqjuSVXme1Ps2DvRTsp4RbpoRGaAJKx52Hglw0U4eS1nqJh80M
	 D7dNygwW02I2WkXBUZDZbU/jBTFEQMyyCbMFwVYScYlvOZaDrv/H8/ZL+c2ompAbUMOyC
	 WT32/9mzN3uojOqQ+fMHFQ0OtzaAOGETNzUNEp+OtN3ukYur5GyQbZDnCIgWM8lvY3e3b
	 46ZgpbkAqo6FGj/7t4oeUGn0ijXV07EkwqduUqqggiMaTrE4YRAhJCwig+I4Hdpb+Qbph
	 wEGWrppXMNJkuPMAP8DCAy2GKI3ZcW3qJ3ynqq25oIvaz7JjQeW2xP8bFOW+HjHRp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173106;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/sy6nWD0wo5WvDR9SfvFlbHNXrg1a8Fh+imWQmbq8I0=;
	b=TRXynGzLA3V1idFxve7RYDRSyPcXhDirOjkdci0SdjUIpaoDNIfwQrbcTw5I08FXwD7u
	 b0gx8lFllRWkCJj4riw+2G1WNHjxgp7M76jp0/oM0Gdw3k3g1q+pHk3jsdNCANv/o3VVH
	 OTvA8TAkEz0Wou4YfexvyJ4WqgZHdyphGK11+CicXuZ7ZpktwliDvwOyzDXYOhIF8vZa6
	 GYDiLAbJ5H0a9VoyfSLpPBvZbx3MjEEYf8VRvEZev6xcb70suk69PXPqRL9SE9x7MScwb
	 0VvutlGk8Jm3QfPsBUzbNAKPzBkWcCfgeEQDJ6SAayPXCLEcWlCjHQsCPzTGzhKFjUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZHbKhqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87599606A321;
	Fri, 25 Dec 2026 04:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZHbKhqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852C81F00AEA;
	Fri, 25 Dec 2026 04:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798173106;
	bh=/sy6nWD0wo5WvDR9SfvFlbHNXrg1a8Fh+imWQmbq8I0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fZHbKhqBiv7s862pBs4CbbAmOuwYfLeQ4aqhZoWabPMUoVxOoPnuaE6Fwuj2GzGyO
	 i6VmG6UpFQ2xwJRQFgCgIktoT4rM/RVOHYzVN+xFOs8VOeuT283DDmtHaS/w6EJbFv
	 dgJEM51NRdYey9LIct5SSnpMecIOB/H3YNbITNP+pgFlU9JwaslqeNpUu5JVWVxdxY
	 qW4/4WRNjf2pkoD2rtqeCt0z3m+MLXKsYtCBx6XEbznv+DFkDJnnyG4oAHx8PmGkJj
	 eQnjdbq9ml8l8Yj2os2v2gyx8vyWksOy5kEFQwRMDf4K/etelIugWYl19gFCYiI4OS
	 wWNnRZqxRboNA==
Subject: Re: [PATCH v4 08/10] can: ucan: Validate error and RTR frame lengths
 in ucan_rx_can_msg()
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 04:31:45 +0000
Message-ID: <179817310512.3130.5364717168487920860@kernel.org>
In-Reply-To: <20261223143500.2034586-9-lee@kernel.org>
References: <20261223143500.2034586-9-lee@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 0 (1) · Medium: 2 · Low: 0 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In ucan_rx_can_msg() (drivers/net/can/usb/ucan.c), a truncated
  error frame is now always delivered with cf->len = CAN_ERR_DLC (8) and…
- [Medium] The new drop path in ucan_rx_can_msg()
  (drivers/net/can/usb/ucan.c:611-618) discards RTR frames that are too…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ucan_open() (drivers/net/can/usb/ucan.c) does not call close_candev()…
- [High] This problem wasn't introduced by this patch, but
  ucan_handle_error_frame() (drivers/net/can/usb/ucan.c) loses bus-off…
- [Low] This problem wasn't introduced by this patch, but two struct
  comments in drivers/net/can/usb/ucan.c disagree with the wire format…
- [Low] This problem wasn't introduced by this patch, but for non-error,
  non-RTR frames ucan_can_cc_dlc2len() passes the 16-bit payload length…

--

can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()

This commit adds payload length checks to the ucan receive path so that short
error frames and short RTR frames no longer cause reads past the end of the
USB message. Error frames are now always delivered with a length of
CAN_ERR_DLC and zero-filled data where bytes are missing. Non-error RTR
frames without a DLC byte are dropped with a ratelimited warning.

> diff --git a/drivers/net/can/usb/ucan.c b/drivers/net/can/usb/ucan.c
> index 744d5ee5ec40f..7804697462679 100644
> --- a/drivers/net/can/usb/ucan.c
> +++ b/drivers/net/can/usb/ucan.c

[ ... ]

> @@ -502,7 +502,7 @@ static bool ucan_handle_error_frame(struct ucan_priv *up,
>  		new_state = CAN_STATE_BUS_OFF;
>  
>  	/* controller problems, details in data[1] */
> -	if (canid & CAN_ERR_CRTL) {
> +	if ((canid & CAN_ERR_CRTL) && payload_len > 1) {
>  		u8 d1 = m->msg.can_msg.data[1];

[Severity: High]
This is a pre-existing issue, but can ucan_handle_error_frame() in
drivers/net/can/usb/ucan.c lose a bus-off event when the device sets both
CAN_ERR_BUSOFF and CAN_ERR_CRTL in one error frame?

The bus-off state is selected first:

	if (canid & CAN_ERR_BUSOFF)
		new_state = CAN_STATE_BUS_OFF;

If payload_len > 1 and data[1] has any state bit set, this block then
replaces it with a less severe state without looking at new_state:

	if (d1 & CAN_ERR_CRTL_ACTIVE)
		new_state = CAN_STATE_ERROR_ACTIVE;

	if (d1 & (CAN_ERR_CRTL_RX_WARNING | CAN_ERR_CRTL_TX_WARNING))
		new_state = CAN_STATE_ERROR_WARNING;

	if (d1 & (CAN_ERR_CRTL_RX_PASSIVE | CAN_ERR_CRTL_TX_PASSIVE))
		new_state = CAN_STATE_ERROR_PASSIVE;

The CAN_STATE_BUS_OFF case in the later switch is then never reached, so
bus_off is not incremented and can_bus_off() is not called. The carrier stays
on and no automatic restart is scheduled.

A manual restart is refused as well, since can_restart_now() returns -EBUSY
when priv->state is not CAN_STATE_BUS_OFF.

Documentation/networking/can_ucan_protocol.rst says the device does not
recover from bus-off automatically. Would the interface then stay unusable
until it is closed and reopened?

Should the data[1] state bits be ignored once CAN_STATE_BUS_OFF has been
selected?

[ ... ]

> @@ -580,10 +580,13 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
>  		return;
>  	}
>  
> +	payload_len = len - (UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id));
> +

[Severity: Low]
This isn't a bug introduced by this patch, but two struct comments in
drivers/net/can/usb/ucan.c disagree with the wire format used here.

The formula in struct ucan_can_msg leaves out the one-byte subtype field, so
it gives a result one larger than payload_len:

	/* note DLC is computed by
	 *    msg.len - sizeof (msg.len)
	 *            - sizeof (msg.type)
	 *            - sizeof (msg.can_msg.id)
	 */

The comment in struct ucan_message_in says can_msg applies only when
CAN_RTR_FLAG is clear:

	/* CAN Frame received
	 * (type == UCAN_IN_RX)
	 * && ((msg.can_msg.id & CAN_RTR_FLAG) == 0)
	 */

but ucan_can_cc_dlc2len() reads can_msg.dlc when that flag is set.

Could these comments be updated to match the code?

>  	/* handle error frames */
>  	canid = le32_to_cpu(m->msg.can_msg.id);
>  	if (canid & CAN_ERR_FLAG) {
> -		bool busstate_changed = ucan_handle_error_frame(up, m, canid);
> +		bool busstate_changed = ucan_handle_error_frame(up, m, canid,
> +								payload_len);

[Severity: Critical]
This is a pre-existing issue, but can the restart work armed from this call
outlive the netdev private data if ucan_open() fails?

When restart_ms is non-zero, a bus-off transition arms priv->restart_work:

ucan_read_bulk_callback()
  ucan_rx_can_msg()
    ucan_handle_error_frame()
      can_bus_off()
        schedule_delayed_work(&priv->restart_work, ...)

ucan_open() calls open_candev() and then submits the RX URBs one at a time in
ucan_submit_rx_urbs(). An early URB can complete while later ones are still
being submitted.

If that URB carries a CAN_ERR_CRTL frame with CAN_ERR_CRTL_ACTIVE followed by
a CAN_ERR_BUSOFF frame, the state goes from CAN_STATE_STOPPED to
CAN_STATE_ERROR_ACTIVE to CAN_STATE_BUS_OFF, and can_bus_off() is called.

If a later usb_submit_urb() then fails, for example during unplug, the error
path does not call close_candev():

drivers/net/can/usb/ucan.c:ucan_open() {
	...
	ret = ucan_submit_rx_urbs(up, urbs);
	if (ret)
		goto err_stop;
	...
}

so the cancel_delayed_work_sync() in close_candev() is skipped.

ucan_disconnect() does not cancel the work either. The interface was never
marked up, so unregister_candev() does not call ucan_close(), and
free_candev() then frees the private data.

Can can_restart_work() then run and dereference the freed can_priv?

Would calling close_candev() when ucan_submit_rx_urbs() fails fix this?

[ ... ]

> @@ -604,6 +607,15 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
>  				    canid, canid_mask);
>  
>  		canid &= canid_mask;
> +
> +		if ((canid & CAN_RTR_FLAG) &&
> +		    payload_len < sizeof(m->msg.can_msg.dlc)) {
> +			if (net_ratelimit())
> +				netdev_warn(up->netdev,
> +					    "invalid RTR frame len: %d\n",
> +					    len);
> +			return;
> +		}

[Severity: Medium]
Should this new drop path in ucan_rx_can_msg() in drivers/net/can/usb/ucan.c
increment stats->rx_errors and stats->rx_length_errors?

When a non-error RTR frame arrives with payload_len == 0, the frame is
discarded and the only trace is a ratelimited message, so some drops may not
be recorded anywhere.

include/uapi/linux/if_link.h describes rx_length_errors as:

	@rx_length_errors: Number of packets dropped due to invalid length.

and says rx_errors must include those events.

gs_usb_get_rx_data_length() in drivers/net/can/usb/gs_usb.c counts short
frames in both:

	stats->rx_errors++;
	stats->rx_length_errors++;

The older "invalid input message len" return earlier in ucan_rx_can_msg()
has the same omission.

>  	}
>  
>  	/* allocate skb */
> @@ -614,12 +626,16 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
>  	/* fill the can frame */
>  	cf->can_id = canid;
>  
> -	/* compute DLC taking RTR_FLAG into account */
> -	cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);
> -
> -	/* copy the payload of non RTR frames */
> -	if (!(cf->can_id & CAN_RTR_FLAG) || (cf->can_id & CAN_ERR_FLAG))
> -		memcpy(cf->data, m->msg.can_msg.data, cf->len);
> +	/* compute DLC taking RTR_FLAG and ERR_FLAG into account */
> +	if (cf->can_id & CAN_ERR_FLAG) {
> +		cf->len = CAN_ERR_DLC;
> +		memcpy(cf->data, m->msg.can_msg.data,
> +		       min_t(u16, payload_len, CAN_ERR_DLC));

[Severity: Medium]
Can this report error counters to userspace that the device never sent?

In ucan_rx_can_msg() in drivers/net/can/usb/ucan.c, cf->can_id takes the
device's error class bits unmasked, and cf->len is now always CAN_ERR_DLC. If
CAN_ERR_CNT is set and payload_len is less than 8, one or both of data[6] and
data[7] stay at zero.

include/uapi/linux/can/error.h defines that bit as meaning the counters are
present:

	#define CAN_ERR_CNT          0x00000200U /* TX error counter / data[6] */
						 /* RX error counter / data[7] */

Zero is a valid counter value, so a reader can't tell that the bytes were
missing. Before this patch, cf->len for a non-RTR error frame came from the
message length, which did show that.

Should CAN_ERR_CNT be cleared from cf->can_id when payload_len is less than
CAN_ERR_DLC?

> +	} else {
> +		cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);

[Severity: Low]
This isn't a bug introduced by this patch, but is cf->len computed correctly
here when a non-error, non-RTR message has 256 or more payload bytes?

ucan_can_cc_dlc2len() in drivers/net/can/usb/ucan.c passes the 16-bit payload
length to can_cc_dlc2len(), which casts it to u8 before clamping:

	#define can_cc_dlc2len(dlc)	(min_t(u8, (dlc), CAN_MAX_DLEN))

A payload length of 256 gives cf->len = 0 and 257 gives cf->len = 1, instead
of 8. The same value is added to rx_bytes.

ucan_read_bulk_callback() only checks len against the remaining
urb->actual_length, so such a message can get here if the bulk endpoint's
max packet size is large enough, for example 512.

Could payload_len be clamped before the u8 conversion, or oversized messages
be rejected?

> +		if (!(cf->can_id & CAN_RTR_FLAG))
> +			memcpy(cf->data, m->msg.can_msg.data, cf->len);
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223143500.2034586-1-lee%40kernel.org
