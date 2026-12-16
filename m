Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449321;
	b=rUI7DHLY/WWUe0seiAEhvQBb85kwSeQGQpvNDV0mPazLbiNlbQ8oQ9QyfPIoyMv/VpF+
	 0xgxvYFi1OlsDKz96GORp6QaHu5HfXr1E6spkBX4VVh4vl/N8b6N8p2pD5gErHW1JpE9x
	 lDTloAhORRZvI1d563p2lZklvgNG15Jf5lOQHqoD0Ov66Rrf4UlxklCyu7xDwkh0Wn4CR
	 sDSFKrEJDz1WMPYb695l5ECkfwBWExzvvi+1KWTneF03qqX8Kld8zA1e37KHh6xDrsmGg
	 4DCWdEWE2EY62NqBecRb1Fc3mTax3NZ2QblzjadFDMMwqCnLpzJDuf8JEL0EgsMfYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449321;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5nHvhkkbE4NiSgjpbsAqDtOZaQSo0/NBVSrz6xGRGDc=;
	b=zb82+pZw1cjc8yGkHJ51Q2x83DNeNu56osnS+CH7yvhZlNkbeawFncguvO7MePctfXMb
	 Uk38Vt0kWlp8jMrDyGskkDCMD8vrDiQEdzh+6ylMlIsyHy0JO8idGx4jvRL8b2eYWuYx4
	 K3PpnGGpDUwK8Z84Lbz/SJx/0pSVNcCl44jmYHnPr6ubEvVLwd8w4j7oG2aOeICft0MjB
	 Z58Y6SqUpx/Hg9GS3O/psIfa0CJWwG669FdU/t3S5DY8ejca0PIVFu17SoYz4aaDgM/rT
	 p8ANsXiQtSnseCjQqDzTnA9m+rhjYtw+LebfHDDfPPvmvpTJ9ael8bpWZ7XimUiOEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STaJw4lY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6811D606A326;
	Wed, 16 Dec 2026 19:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=STaJw4lY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 466641F00936;
	Wed, 16 Dec 2026 19:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449321;
	bh=5nHvhkkbE4NiSgjpbsAqDtOZaQSo0/NBVSrz6xGRGDc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=STaJw4lYzyOe7rflTrjw3DomU4XHBBkqBF0SSSiZzjHUoiMC8TQxsQVVSXLic4Z9x
	 nLxtDBEkOQ3rF+MBZeDPCgDnHp/T8kKTlDZXlE0Q/EXGqanKer1eIL32pAe/QiWQW7
	 6uL5w6gNGdgs6zInTtysY30OU7xNHpudbz7h1K0Jth/AWWPxqbBeh3iI2PjuPhW6QB
	 7SdZt/9NRYePHgjMjCpZkfnLJTvT1TXh3UyXCNtQdTnYaAxr9eE1tdSeuxPDfcPf9V
	 a1Hg38AZodTJdd2D5y+p8qJQyE4WNiUlvSOgODYGU3OtiwQT3ni041/e3SR1Nf0pr9
	 q9eCI//t9NJcA==
Subject: Re: [PATCH can 1/4] can: j1939: transport: do not complete a receive
 session before the data
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, robin@protonic.nl, socketcan@hartkopp.net,
 bst@pengutronix.de, ecathinds@gmail.com, dev.kurt@vandijck-laurijssen.be,
 maxime.jayat@mobile-devices.fr, lkp@intel.com, linux-can@vger.kernel.org,
 kernel@pengutronix.de, stable@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 19:28:39 +0000
Message-ID: <179744931977.3133.1698117839102190971@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-1-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-1-aff464566204@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new EOMA guard in j1939_xtp_rx_eoma_one()
  (net/can/j1939/transport.c:1434), `if (!session->transmission &&…

--

can: j1939: transport: do not complete a receive session before the data

This commit makes j1939_xtp_rx_eoma_one() ignore an EOMA on a receiving
session while pkt.rx is below pkt.total. The goal is to stop a peer from
completing a receive session with a spoofed local-source EOMA, which
would hand a zero-filled message of the announced size to sockets.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..fc9316a16f98c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1426,6 +1426,18 @@ j1939_xtp_rx_eoma_one(struct j1939_session *session, struct sk_buff *skb)
>  
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
>  
> +	/* The kernel sends its own EOMA only after every packet has
> +	 * arrived (j1939_xtp_txnext_receiver()). A receiving session
> +	 * completes on the loopback copy of it, but a bus frame with a
> +	 * local source address also reaches this code.
> +	 */
> +	if (!session->transmission && session->pkt.rx < session->pkt.total) {

[Severity: High]
Does this check still let a TP (non-ETP) receive session complete before
its data arrives?

For TP, pkt.total comes from the peer, not from the announced size.
j1939_xtp_rx_rts_session_new() computes it from len and then replaces it
with the packet-count byte from the RTS. A mismatch only logs an alert:

net/can/j1939/transport.c:j1939_xtp_rx_rts_session_new() {
    ...
	session->pkt.total = (len + 6) / 7;
	session->pkt.block = 0xff;
	if (skcb.addr.type != J1939_ETP) {
		if (dat[3] != session->pkt.total)
			netdev_alert(priv->ndev, "%s: 0x%p: strange total, %u != %u\n",
				     __func__, session, session->pkt.total,
				     dat[3]);
		session->pkt.total = dat[3];
		session->pkt.block = min(dat[3], dat[4]);
	}
    ...
}

So a node on the bus could do this:

  TP.CM_RTS with size N and dat[3] = 0
    -> receive session with pkt.total = 0, pkt.block = 0
  TP.CM_EOMA for the same PGN with the local ECU address as SA
    -> j1939_can_recv() sets J1939_ECU_LOCAL_SRC
    -> j1939_tp_cmd_recv()->j1939_xtp_rx_eoma()->j1939_xtp_rx_eoma_one()
    -> the size mismatch only warns, and the new check is 0 < 0, so false
    -> j1939_session_completed()->j1939_sk_recv()

The socket then gets an N-byte zero-filled message. This looks like the
same outcome the commit message describes for ETP.CM_RTS, reached through
TP.CM_RTS.

There is also a variant that needs no spoofing. If dat[3] = k and k is
less than (N + 6) / 7, the peer sends k data frames and pkt.rx reaches
pkt.total. j1939_xtp_txnext_receiver() then sends the kernel's own EOMA:

	if (session->pkt.rx >= session->pkt.total) {
		ret = j1939_session_tx_eoma(session);

Its loopback copy completes the session. The socket gets N bytes, but
only 7 * k of them came from the bus. Doesn't that contradict the new
comment saying the kernel sends its EOMA only after every packet has
arrived?

The later patches in this series don't seem to touch the dat[3] handling
in j1939_xtp_rx_rts_session_new() or this check, so the gap appears to
remain at the end of the series.

Would it work to compare against the count implied by the announced
size? For example:

	session->pkt.rx < DIV_ROUND_UP(session->total_message_size, 7)

Another option is to abort a TP.CM_RTS whose dat[3] differs from
(len + 6) / 7, or at least one where dat[3] is smaller.

> +		netdev_warn_once(session->priv->ndev, "%s: 0x%p: EOMA after %u of %u packets, ignored\n",
> +				 __func__, session, session->pkt.rx,
> +				 session->pkt.total);
> +		return;
> +	}
> +
>  	session->pkt.tx_acked = session->pkt.total;
>  	j1939_session_timers_cancel(session);
>  	/* transmitted without problems */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204%40pengutronix.de
