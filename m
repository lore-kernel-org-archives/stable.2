Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449325;
	b=bGjfix7AKGXt38+sycIcSq/OW0aDNIcMmqrebRnAbjqgFYWpTAWi4EckQqy3+rgiFiLk
	 CcNTMGdVTk9+5Dpoex4HIQseazjUbjPJpioE9bkhPMeCE6RQM0JUYn50oa9gZBj9gNORt
	 5JTId/SvTz8Vekn12tWzoy8ooDKkd6H7YUJHpl6p/1JxNMbkTlQhdZ30i/ygcKuInQYTD
	 tKngyB31beHI6So7LApIkEV7Jpsri87KzDQChDcDi+ZBHO/ThpUYpthbca7uDFMmj5n3R
	 BHb5XkFfxpZaVuUE9svJArb9ws0fhu5Iu7gqU9r6MUagJK0pApCbc23GKlEqG5uau6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449325;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=s12vRa+gt56lsQY4GncC4cM82MbEmCXzoiBecxJr/u8=;
	b=v0mhB+HH/rQ8kzib4LXwmNpCf7RJS5TINmvi/jyz+qPziLdmXTNGgSTkgBwE/Xo17lBB
	 NQwDdUUuSjh5cfpFKamEeE53TlMzyowW4Wmf8KIkhNA1ZV+ygEoajTG0KVsJwvWsCgidB
	 h9pVzflCZW9qaqy6vpHro0OSAhzwUSbK6T3/vrxc2FCsRWHaOHbaTUgjjSGG+NtIjF4ic
	 +u4ErdAV3XtgtaZrjhIcr7gmTX+0udhEZBWftFWXrqB3lJVwt/edE0C3o819bh0YVNJZH
	 vaj/OFdVrIUauAmq3Tu67/zSle7kOYWhAo1SwJ0eihlXAs0E5eyaZUKLcqBiLlHTzXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Azqxxv6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55961606A33D;
	Wed, 16 Dec 2026 19:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Azqxxv6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63C661F01566;
	Wed, 16 Dec 2026 19:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449325;
	bh=s12vRa+gt56lsQY4GncC4cM82MbEmCXzoiBecxJr/u8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Azqxxv6pIKeW0W+5+aRWU91fdZeskMeGINMzlAjFkl6fBoMXE1WANttNLCPFX8Jp4
	 6KLx4xOIeevxsSNpChOU9lVLueJObouGNzRUSsgVm7+h/+1ixcEtByBI4rjrBo4WoO
	 oNK/kTAv3XnJKWM92iKyr1PikOcoU3tedfL+xzcveeTntdI8F2zU0lLt5sFyjwtEOW
	 i7QOz/cEvIWAq7yAxbEBNYv7KrZViAfSuUDGRZv1Y245BN+ajYH6elKZ6e6ZRdquXl
	 1K5Xg0wwz3Nzl8gaotFSWWXNxYZSwRr8VS1OWUGGOkpBlYTUBl8FYXZWToy2e0Xl6y
	 56WD/WWgXxO4A==
Subject: Re: [PATCH can 4/4] can: j1939: transport: honour the packet count of
 an ETP DPO
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, robin@protonic.nl, socketcan@hartkopp.net,
 bst@pengutronix.de, ecathinds@gmail.com, dev.kurt@vandijck-laurijssen.be,
 maxime.jayat@mobile-devices.fr, lkp@intel.com, linux-can@vger.kernel.org,
 kernel@pengutronix.de, stable@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 19:28:43 +0000
Message-ID: <179744932392.3133.13231225904398478965@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-4-aff464566204@pengutronix.de>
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

- [Low] The new block-end code in j1939_xtp_rx_dpo_one()
  (net/can/j1939/transport.c:1888-1890) sets `session->pkt.last =…

--

can: j1939: transport: honour the packet count of an ETP DPO

This commit makes j1939_xtp_rx_dpo_one() end the receive block after the
number of packets announced in an ETP.CM_DPO, when that count is smaller
than what the last ETP.CM_CTS allowed. Before this, the receiver waited
for packets that never came and the session ended with a T1 timeout.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index a3351e17dab5c..400701dad2cfc 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1879,6 +1879,15 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
>  	/* transmitted without problems */
>  	session->pkt.dpo = dpo;
>  	session->last_cmd = dat[0];
> +
> +	/* The originator may send fewer packets than the CTS allowed. The
> +	 * DPO announces how many follow; end the block there, so the next
> +	 * CTS is sent after them instead of waiting for packets that will
> +	 * not come (ISO 11783-3:2014, 5.11.4.1, NOTE 4).
> +	 */
> +	if (!session->transmission && dat[1] &&
> +	    session->pkt.dpo + dat[1] < session->pkt.last)
> +		session->pkt.last = session->pkt.dpo + dat[1];

[Severity: Low]
Can this move pkt.last below pkt.rx when the remote DPO offset is behind
the receiver's position?

On the receive side, pkt.last comes from the loopback of our own CTS in
j1939_xtp_rx_cts_one():

    session->pkt.tx_acked = pkt - 1;
    ...
    session->pkt.last = session->pkt.tx_acked + dat[1];

so tx_acked equals rx at that point. A conforming originator answers with
an offset equal to tx_acked, as j1939_session_tx_dpo() does:

    session->pkt.dpo = session->pkt.tx_acked;

The only check on the incoming offset in j1939_xtp_rx_dpo_one() is
dpo >= pkt.total. A peer on the bus can therefore send any offset below
rx.

For example, take rx = 10 and a CTS of 10 packets, so last = 20. If the
peer then sends a DPO with offset 5 and count 3, the new condition
5 + 3 < 20 is true and pkt.last becomes 8, which is below rx.

On the next ETP.DT, j1939_xtp_rx_dat_one() computes:

    packet = (dat[0] - 1 + session->pkt.dpo);
    ...
    if (packet == session->pkt.rx)
        session->pkt.rx++;
    ...
        if (session->pkt.rx >= session->pkt.last)
            do_cts_eoma = true;

packet never equals rx, so rx stays at 10, and 10 >= 8 schedules the
txtimer. j1939_xtp_txnext_receiver() then takes this branch:

    } else if (session->pkt.rx >= session->pkt.last) {
        session->last_txcmd = 0;
        ret = j1939_session_tx_cts(session);

This sends a CTS for packet 11 while the originator is still sending the
block it just announced.

last_txcmd is cleared, so the duplicate check in j1939_session_tx_cts()
does not stop it. The same thing can repeat on each later stale data
frame, until the CTS echo restores pkt.last in j1939_xtp_rx_cts_one().

There is no memory-safety impact here. Before this patch, the same
malformed DPO ended in a T1 timeout abort. With the patch it produces
unsolicited CTS frames instead. If the offset is above rx, behaviour is
unchanged.

Would it make sense to shrink pkt.last only when dpo == session->pkt.rx,
or to compute it from session->pkt.rx? Either would keep the intended
fix and close this gap.

>  	j1939_tp_set_rxtimeout(session, 750);
>  
>  	if (!session->transmission)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204%40pengutronix.de
