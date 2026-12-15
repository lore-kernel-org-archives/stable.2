Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316746;
	b=y/iHfowdeNLGqssOzsyML338ZinychUmmuhTyPlOJ0h19/Yoi3pT+5qsZiUvQ2pisIYq
	 TW92FMiA42Gyy5U2b9FzJinqxTKRrwe76WJXwGsytQr4yyRFrp56cX0hbv2sDCJyumgC8
	 bxxao/xZy3RuUWh+I9EosfTZnsz/moy4IsLzUazHmfkX5qTfakBz0yqNn+tEFOyGHIQks
	 /CGdCiWqlVsdgPyLOx28G6HquLjvEpySnfQzeYxtPiVyOrNSnrEqbuQKESoRpQUs2c2rN
	 VVoFlq46NRqKEZ0LeqH3QsMAmoFBvYSovPjskyVwnzad0woiqPzRQuyqQdJC5LEUvBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316746;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Z2Umh9P24lDN9GxUK3a0ZypVAwiJ9elPuayaauKGfx8=;
	b=VPeuuFfz1CdJhnD1HJ5aJ3hlF25vvSn+HaTS+d8+uocUmP/xGmoZJVar7asvls21rmzt
	 1aNHHfIRnRK1Z573fziwUIbw66iU3CPbBunbEoJ9aTJ2ntu90b8pBcII0BN9HID30I6OK
	 lHXdHFPbpsuJ62lxuzy+eJum6DkM0aKi0kJKi/+VkoLAbta1F9k1h+5GiDByeSEcdu5nf
	 tE1MX3aOMAK7bi7W9nd3NBgxfbu/y9oiuEuqHjbjCD/87aMLNB/ZvWV+gZbxTMK2PSciB
	 3wz1rsgsTwSNdZsw8xKOYN+eyzvfFaGobbKEKB3jAA03xhf3tmNbbN91T8qUZCRBsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPjqeT7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39D8606A681;
	Tue, 15 Dec 2026 06:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPjqeT7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BCC91F01565;
	Tue, 15 Dec 2026 06:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316745;
	bh=Z2Umh9P24lDN9GxUK3a0ZypVAwiJ9elPuayaauKGfx8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gPjqeT7Hl+W3dtmOR8WV7XQB9q57OpI6ui82q34piUBLQ97xfACzJNbGEIFnl0d8j
	 kq7vazWJX99XdR0R2CIv9G8Z5GKsLeWXr8/Xu9ajrTsbU/92Xkfw9jwfzADEQjvs2X
	 DnFA9p4moen1Mn+0u+r1os4ZAG2bDYvOCqSf314jhq2H0NiNKi5JJNRAFLIKTKJuqW
	 /tj4UKZIyrsvJu0aTNzSGCk8Q3CG7hWA/iyZJnGfTMzTc2eYOxCpvPJvIOvmfG1tJu
	 cNsUlGphhkVas2nCSO5vF+BRfW3rnh/9JbJ3/qVTCHJY2DFUuQk3KYAdzwZFWARxAo
	 kSYgY2S5JW+2g==
Subject: Re: [PATCH v2 08/10] can: ucan: Validate error and RTR frame lengths
 in ucan_rx_can_msg()
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 06:39:04 +0000
Message-ID: <179731674469.3133.8201625167847430394@kernel.org>
In-Reply-To: <20261213172231.3533738-9-lee@kernel.org>
References: <20261213172231.3533738-9-lee@kernel.org>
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

- [Medium] The new error-frame length check in ucan_rx_can_msg()
  (drivers/net/can/usb/ucan.c:588-593) drops more frames than the out-…

--

can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()

This patch adds length checks to ucan_rx_can_msg(). Error frames must now
carry at least CAN_ERR_DLC payload bytes, and RTR frames must carry the dlc
byte before it is read. Error frames also always get cf->len set to
CAN_ERR_DLC.

Closes: https://sashiko.dev/#/bug/linux-70d98dfa-6f2f-4ace-9d79-e06e3a14c8b1

> diff --git a/drivers/net/can/usb/ucan.c b/drivers/net/can/usb/ucan.c
> index a50e2e7e48a91..79d283e953f83 100644
> --- a/drivers/net/can/usb/ucan.c
> +++ b/drivers/net/can/usb/ucan.c
> @@ -583,7 +583,16 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
>  	/* handle error frames */
>  	canid = le32_to_cpu(m->msg.can_msg.id);
>  	if (canid & CAN_ERR_FLAG) {
> -		bool busstate_changed = ucan_handle_error_frame(up, m, canid);
> +		bool busstate_changed;
> +
> +		if (len < UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id) +
> +		    CAN_ERR_DLC) {
> +			netdev_warn(up->netdev,
> +				    "invalid error frame len: %d\n", len);
> +			return;
> +		}
> +
> +		busstate_changed = ucan_handle_error_frame(up, m, canid);

[Severity: Medium]
Is this check stricter than the out-of-bounds fix needs? It returns
before ucan_handle_error_frame() runs. An error frame with m->len between
8 and 15 now loses its state handling, not just its payload copy.

Only two branches in ucan_handle_error_frame() read the payload:

	if (canid & CAN_ERR_CRTL) {
		u8 d1 = m->msg.can_msg.data[1];
	...
	if (canid & CAN_ERR_PROT) {
		u8 d2 = m->msg.can_msg.data[2];

The CAN_ERR_LOSTARB, CAN_ERR_BUSERROR, CAN_ERR_ACK and CAN_ERR_BUSOFF
handling uses only canid. The existing len check already covers canid:

	if (canid & CAN_ERR_BUSOFF)
		new_state = CAN_STATE_BUS_OFF;

Before this patch, a short error frame without CRTL, PROT or RTR set was
handled safely. The state change happened, and cf->len came from
can_cc_dlc2len(len - 8), so the memcpy() into cf->data stayed in bounds.

With this patch, a short bus-off error frame only produces a
netdev_warn(). can_bus_off() is never called, so restart handling does
not run. The bus_off, arbitration_lost, bus_error and tx_errors counters
are not updated either.

The UCAN protocol documentation says errors are encoded as CAN error
frames, but it does not give a required m->len for them. The previous
code treated the error frame length as variable. It is not clear whether
real firmware ever sends shorter error frames.

Would a narrower check close the same out-of-bounds read? For example,
require len >= 10 only when CAN_ERR_CRTL is set, len >= 11 only when
CAN_ERR_PROT is set, and a minimum length when CAN_RTR_FLAG is set on an
error frame. Then copy min(len - 8, CAN_ERR_DLC) bytes into the already
zeroed cf->data.

If the stricter check is intended, could the commit message say that
state handling for shorter error frames is dropped too? Right now it
only says:

  "Check that error frames carry at least CAN_ERR_DLC payload bytes"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213172231.3533738-1-lee%40kernel.org
