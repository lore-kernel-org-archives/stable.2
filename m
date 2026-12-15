Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316742;
	b=lLeHHQ73Ebd/8d/hCG2Eb+nZhjyOzhV3I5a9YPpZyUV1PgyY5fiXP7FxAkwa1te0AMap
	 8tZ98cl6VWdZx1lB0/0eaK38Vsh+TPQ+n46DKcO9a/EezRno6LmDt0dGE7gGXV2FS/2Hx
	 60dPNRTf+VZSvYf+CLUaYkfIDxXBjlU98Tbw03C2RahKa0Bbct/CUcix+ayw8h1WAxP+N
	 FRUH/wAh76wkw3h1QR5yMenYZvWMmYrmXrRak2y/2Hs635xuz+kPxXrYyLonqKLqSzs/9
	 Bv3LOh9SGYJqLOv4EBZGNAPiPKoNywansRuXKqq9YdHY2m5pvCsmNGqctuV+zUPfNqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316742;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ddv5BhdVpYVEEe3UVbCkosvhj686T8/+RgZRKTv7Qj0=;
	b=OIuc7SoTtd6uVXWoAZoGvc++VARb9oNw87vgzQK6iJlfEU1DfxAKyFWT2X2WV9h3kwt3
	 M1lXkM++H65uOFxi8ZqKpWIzFH5nar9EOUV234A6VYVAeuGKI2Ayp6W/MfkFFfiYCONr1
	 ZnuUTABXOJr6fN5BET4rSxqQXk0aDkATUZW35oPPN8h8zL7/k2l9pjiHCE5GnyCMd18dR
	 PKF1/Y2nsBF842ny1WKS3oh1xJZpoJZTjTzQ1yUpxhGcYswgRnfCNfLGJ6P1ftoBXjpF7
	 iDklFXq98bGfcjTXnnG+BnTm6nX2oO9cVUZBIHbd07s+TcYg3Idpt/+rX19Eh8tb3yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBuhQAUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DAF606A31D;
	Tue, 15 Dec 2026 06:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBuhQAUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D231F00936;
	Tue, 15 Dec 2026 06:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316741;
	bh=ddv5BhdVpYVEEe3UVbCkosvhj686T8/+RgZRKTv7Qj0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NBuhQAUpnRUCmnykSEDiIltgXMyZkHntiYkfdO8P1KKlSidjGy/fBxAlGO+68e5Pu
	 5HIcY+oRnRTEbeTgT5X1HGyPBGT4XUOUq6JWwSQsGFDIYVCkPraZqtS8oMHrZ7Jisk
	 Tl4SmbOojxvGJuUAFhwCXKMbpMA/VpeG/wdEhf74zEL+S0GLnMkkik4NgmwxbmDfHt
	 PSTENsBlOzETakKQclRI3Cl6OBInj/rCQ8Kk/mY0jpOEqVG5qhJVKNPpwKUIY9gofP
	 KnAITkyKxqk4Hxz760qoXcchhxGHjJmLRNNEyFrOJCleOeqVGvhtB7ugtm3lUQHqT2
	 aa1uRF016xHDA==
Subject: Re: [PATCH v2 02/10] can: can327: Validate DLC and skip payload copy
 on RTR frames
From: netdev-bot+sashiko@kernel.org
To: lee@kernel.org
Cc: mkl@pengutronix.de, mailhol@kernel.org, pengpeng@iscas.ac.cn,
 haas@ems-wuensche.com, davem@davemloft.net, wg@grandegger.com,
 linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Tue, 15 Dec 2026 06:39:00 +0000
Message-ID: <179731674081.3133.10567573761197924096@kernel.org>
In-Reply-To: <20261213172231.3533738-3-lee@kernel.org>
References: <20261213172231.3533738-3-lee@kernel.org>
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

- [Low] The commit message for "can: can327: Validate DLC and skip
  payload copy on RTR frames" understates the bug.

--

can: can327: Validate DLC and skip payload copy on RTR frames

This patch changes can327_parse_frame() to reject a DLC character that
hex_to_bin() cannot decode, and to clamp the DLC with can_cc_dlc2len().
It also skips the payload copy for RTR frames, so frame->data[] can no
longer be overrun.

Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341

> In can327_parse_frame(), elm->rxbuf[datastart - 2] may be a space
> character (causing hex_to_bin() to return -1, which wraps to 255 in
> u8 frame->len) or a hex digit above 8.  Because RTR frames bypass the
> subsequent line-length check, the payload loop then writes up to 255
> bytes into the 8-byte frame->data array, overflowing the skb.

[Severity: Low]
Does this description cover all of the overflow? It reads as though only
RTR frames could overrun frame->data[]. Before this patch, non-RTR frames
could overrun it as well.

Non-RTR frames get only one length check in can327_parse_frame():

drivers/net/can/can327.c:can327_parse_frame() {
    ...
	if (!(frame->can_id & CAN_RTR_FLAG) &&
	    (hexlen < frame->len * 3 + datastart)) {
    ...
}

can327_parse_rxbuf() treats a line as garbage only when
len == CAN327_SIZE_RXBUF (1024). A single line can therefore be up to
1023 characters long and still reach can327_parse_frame().

With a DLC nibble of 'F', a non-RTR line of 15 * 3 + 6 = 51 hex and space
characters passes this check. The payload loop then writes 15 bytes into
the 8-byte frame->data[].

When the DLC position holds a space, frame->len becomes 255. A non-RTR
line of 255 * 3 + 6 = 771 characters fits in rxbuf and passes the same
check. The loop then writes 255 bytes into frame->data[].

The new i < 0 reject and the can_cc_dlc2len() clamp already fix both
non-RTR cases, so the code looks complete. The open question is the
wording.

Could the commit message say that non-RTR data frames were affected too?
Stable and CVE triage may rely on this description to judge which frames
were exposed.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213172231.3533738-1-lee%40kernel.org
