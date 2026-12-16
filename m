Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797449324;
	b=TIdL/IGeULO4wk8Si/BbqDGZ5XufsHkBX/DEVKGVdd/CHPCTM3vaIkAvkbGl7UUJqIKd
	 yiDasJSe0/AEa7KAIDs25vDZdqzTCEHm8KQ9ubCnTOP0969zDTBKgecrYx296ZrpXV/Cq
	 rIblIJcEkWZlo0qnilXS78NssRvZZ2+7NLkFnRgyMTSf+mjv5/NpGVJebsunbSY0E8U9N
	 NJp98rs3AUBdlhmIr/ATfrYGfStrCCmFf633HiAqJIOMHkJHPY4A0jbbilBjWqWEwOOjS
	 /ujXh4QzC1tDTJUP3nv1uU7B+hBRcUTH1CGF/kIICh2sCrXfRcsZE/45YNX12fEO0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449324;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rddGTrj5Bdl7HjkL9dvnRtsfv6e3MtyDj07M0U21S4o=;
	b=sAmVqfWnMKcU+mUnSUBbGSmHYWp7ksXWkPzhr7hZiS4J/7Jk27STt+WkLTSxhe+49O0U
	 yogxJ83rQ/RvNS8aiHLmgIUHP3Hnscf4jD6ckj4dcgS2z/N6WzGdbxs6QN8esJLlP6PRC
	 f4o0kvxbPSVcvnHbHAPipoNxwf7mh690YBJqKZ+OVvbAeptHhG2AUHW7geu/Y4Jg5Qj7k
	 5RjAOmRBvz6/kYxVN/pU3ULftGIbg9jwH37GO/BU5pkhc/3AWCB/LQFuT7jsWyakExF7x
	 9fEHqMg+CKMSBUfaJiRgZb1gs32CwM59LYNmb4TUIwzboI/clyJjQR4L7e1ETvLZ0iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msKFS6oN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2513F606A332;
	Wed, 16 Dec 2026 19:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msKFS6oN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148481F00936;
	Wed, 16 Dec 2026 19:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797449323;
	bh=rddGTrj5Bdl7HjkL9dvnRtsfv6e3MtyDj07M0U21S4o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=msKFS6oNrV4cyaM4WurhxShhHRgfFj97Cjhi/3iHzju4NFTva9B+G72tRPF/nAloI
	 E0YjcHpq5/VL3r+l8i4YD3+/rFCZd8OeHq1bulMg7d5I9r/Vi3McpOHsy0jtG0m0hD
	 Fnm8KtJkpspFqLmaaaotP+8yfGBmXqvQ163ZDxAjFiRH4tmGJatvfPa8sZ3w1kmYfY
	 GssuYCBmy/rBuUSgyLpFpXvAAeOXfEdjO65mEN0Las4jR6rWSWtBMGqBtP/PMz5vQd
	 f1OE5UhSFq3id8xMKvD65nO7yWfP+90nS9FHNYjF60/7w7taC7U04cVBjHxpUMkYtk
	 V8OW9e665EBgQ==
Subject: Re: [PATCH can 3/4] can: j1939: transport: abort a receive session on
 a DPO past the message
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, robin@protonic.nl, socketcan@hartkopp.net,
 bst@pengutronix.de, ecathinds@gmail.com, dev.kurt@vandijck-laurijssen.be,
 maxime.jayat@mobile-devices.fr, lkp@intel.com, linux-can@vger.kernel.org,
 kernel@pengutronix.de, stable@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 19:28:42 +0000
Message-ID: <179744932264.3133.18398958256784326945@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-3-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-3-aff464566204@pengutronix.de>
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

- [Medium] In j1939_xtp_rx_dpo_one() (net/can/j1939/transport.c), the new
  reason-12 (J1939_XTP_ABORT_BAD_EDPO_OFFSET) check only rejects a DPO…

--

can: j1939: transport: abort a receive session on a DPO past the message

This commit makes j1939_xtp_rx_dpo_one() check the packet offset of an
ETP.CM_DPO before storing it. If a receiving session gets an offset at
or past the total packet count, the session is aborted with reason 12,
"Bad EDPO offset".

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index d97124bc78796..a3351e17dab5c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c

[ ... ]

> @@ -1864,8 +1865,19 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
>  
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
>  
> +	dpo = j1939_etp_ctl_to_packet(dat);
> +
> +	/* a receiving session holds no data past its last packet */
> +	if (!session->transmission && dpo >= session->pkt.total) {

[Severity: Medium]
Should this check compare dpo against session->pkt.rx, and not only
against session->pkt.total?

On the receive side, j1939_session_tx_cts() asks for exactly one starting
packet:

net/can/j1939/transport.c:j1939_session_tx_cts() {
    ...
	if (session->skcb.addr.type == J1939_ETP) {
		pkt = session->pkt.rx + 1;
		dat[0] = J1939_ETP_CMD_CTS;
    ...
}

The local originator side, j1939_session_tx_dpo(), answers with that
value minus one:

	session->pkt.dpo = session->pkt.tx_acked;

pkt.rx cannot change between the CTS and the DPO. A DT that arrives while
last_cmd is J1939_ETP_CMD_CTS takes the default branch in
j1939_xtp_rx_dat_one() and cancels the session. That leaves pkt.rx as the
only valid offset.

If a peer sends a DPO whose offset is in [0, total) but is not pkt.rx,
the offset is still stored without a check:

	session->pkt.dpo = dpo;

j1939_xtp_rx_dat_one() then computes:

	packet = (dat[0] - 1 + session->pkt.dpo);
	...
	if (packet == session->pkt.rx)
		session->pkt.rx++;

If dpo > rx, packet never equals pkt.rx, so rx stops advancing. The
payload is copied to the wrong offset in the reassembly skb. The session
then ends on the rx timeout with J1939_XTP_ABORT_TIMEOUT, not reason 12.

If dpo < rx, data that was already received gets overwritten.

Documentation/networking/j1939.rst lists "Invalid PGN or offset in
EDPO/ECTS" under EPROTO. Here, only offsets past the end of the message
get that error.

pkt.rx is less than pkt.total while a session is receiving. Could a
dpo != session->pkt.rx check therefore replace the new comparison? It
would cover both the case this patch handles and the in-range mismatch.
The final patch in the series still has only the dpo >= pkt.total test.

> +		netdev_warn_once(session->priv->ndev, "%s: 0x%p: DPO offset %u beyond %u packets\n",
> +				 __func__, session, dpo, session->pkt.total);
> +		j1939_session_timers_cancel(session);
> +		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);
> +		return;
> +	}
> +
>  	/* transmitted without problems */
> -	session->pkt.dpo = j1939_etp_ctl_to_packet(skb->data);
> +	session->pkt.dpo = dpo;
>  	session->last_cmd = dat[0];
>  	j1939_tp_set_rxtimeout(session, 750);
>

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204%40pengutronix.de
