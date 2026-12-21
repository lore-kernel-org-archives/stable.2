Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858808;
	b=g/61RlkqmKtY4JlJkZHczEehYm2w4V7YuqdLk/vfq/jY5xNQDJ3alUu9RmuCbtwpC823
	 M1acRBXZU6MRdFxLYycXE6UytS//t5DprrLqSjQzPrbcepMbbBSx6WBKGPJS0asLUeXpl
	 E71RrNCXITdYDTrdNSElH7GrOEnSPbD3hDXwetu7QCw7eY2CeHTQsF9XlgA7ZweS31KZY
	 xofxb+CdKBw2YS0PL4I487UHyBl+9A2EWivKeBAWZNM4k+CJ4PBwjrkNgQQzP3A+yoMaz
	 CqOkZSkNLESKxVnYlpqVMEhStR1S3PoRKs5SQObAk5PjETkbBk7GRAdRya8ZmCiAWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858808;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=O5vOOOz34RL+UfwiYi28MClHy+lmb7+inJgz2fN2Trs=;
	b=qJEJ3tqRc7pcqniOq7UjLoZzfHmh8WY54GZKoiTStiQA742V8KwUs7pn2moOWmW8mg88
	 h17eu/rnu+ZiyPOOoIle+i8ICAhns/AzJBFmf3kxIg2FAPFQCehhmNM50jSmIbjHgPlA3
	 f+NUY4NUVITk6rdyUHtk4SB5eWVXQsrQKd9yUfoxb34iX/QiUCy8jgzzn8ivDL1dRDIsS
	 Wuc+sHV2Z4J9BEAqzOU1ysMViHwkSAY7kfd/9kJsvt1/6dskTi86qKVi25uScoQ7dBY6s
	 +7+YBID8njapP05ydg55gAEBQUXg7omUlUk0k8mjOKyThwyHmlOiNbVNORb6bsiQ0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeWObsqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ECA606A31A;
	Mon, 21 Dec 2026 13:13:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeWObsqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAD51F000D9;
	Mon, 21 Dec 2026 13:13:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797858807;
	bh=O5vOOOz34RL+UfwiYi28MClHy+lmb7+inJgz2fN2Trs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YeWObsqMGjkO1G63vQeqmLCfGMrqJf1Z4OaIeLhco7To8PB7er2BI8BXF6dbo3LVx
	 pkznbZ4SOg68IThs9KZBQ19lXaO05/ukWLpEV6o89SVBdH05dXRcihfEhYSvUpmVdx
	 eSd8eP4kVKlqIlZdv1YznNkmAyW5sGgiHpVc+krDfFAUxosycP+tCPjgtQwrFi3HRi
	 r4FJ7qqb3K6ro/4L8vE2JR7CiBtHtv+tuTjfr+sxU+cWhPm3SaST0eg1HjqcLjZiXA
	 bQ8r7j/wOjTrO8Cb9YtGQSYYOkbM7feGhMjK1p9aZZUKnIoNkYsrVAO5AJPLfRJ7Y+
	 EkvrL2oUKQuHQ==
Subject:
 Re: [PATCH net] net: qrtr: don't flow control messages to the control port
From: netdev-bot+sashiko@kernel.org
To: hyeonjunhong330@gmail.com
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, andersson@kernel.org,
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 21 Dec 2026 13:13:26 +0000
Message-ID: <179785880640.3147.8365705346873875690@kernel.org>
In-Reply-To: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
References: <20261217123439.2226605-1-hyeonjunhong330@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new early return in qrtr_tx_wait()
  (net/qrtr/af_qrtr.c:283-284, `if (dest_port == QRTR_PORT_CTRL) return…
- [Medium] The fix is incomplete for the legacy alias of the control
  port.

--

net: qrtr: don't flow control messages to the control port

This patch makes qrtr_tx_wait() skip outgoing flow control when the
destination port is QRTR_PORT_CTRL. Without it, broadcasts to the control
port can pile up pending counts that no RESUME_TX ever matches, and the
sender then sleeps while holding qrtr_node_lock. Control messages sent by
the name service were already exempt because they are not QRTR_TYPE_DATA.

> diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
> index 45cb8e8c36ca2..a3c5917150a8f 100644
> --- a/net/qrtr/af_qrtr.c
> +++ b/net/qrtr/af_qrtr.c
> @@ -275,6 +275,14 @@ static int qrtr_tx_wait(struct qrtr_node *node, int dest_node, int dest_port,
>  	if (type != QRTR_TYPE_DATA)
>  		return 0;
>  
> +	/* The control port is not flow controlled. The header carries the
> +	 * node's own id as the destination, so a RESUME_TX from the remote
> +	 * could never be matched to a flow keyed by what the sender asked for,
> +	 * and broadcasts get here with qrtr_node_lock held.
> +	 */
> +	if (dest_port == QRTR_PORT_CTRL)
> +		return 0;

[Severity: Medium]
Is this exemption broader than the key mismatch it is meant to fix?

The comment says a RESUME_TX "could never be matched". That holds for
broadcasts and for unicast to a bridged nid. Is it also true for unicast
DATA to a directly connected neighbour's control port, {X, QRTR_PORT_CTRL}
with node->nid == X?

In that case qrtr_tx_wait() keys the flow as (X << 32 | QRTR_PORT_CTRL).
The header rewrite in qrtr_node_enqueue() then writes the same value back:

    if (to->sq_port == QRTR_PORT_CTRL) {
        hdr->dst_node_id = cpu_to_le32(READ_ONCE(node->nid));
        hdr->dst_port_id = cpu_to_le32(QRTR_PORT_CTRL);

On the remote side, qrtr_recvmsg()->qrtr_send_resume_tx() echoes that
header destination:

    pkt->client.node = cpu_to_le32(cb->dst_node);
    pkt->client.port = cpu_to_le32(cb->dst_port);

Back on the sender, qrtr_tx_resume() builds the same key:

    key = remote_node << 32 | remote_port;

So before this patch, flow control for direct unicast to a neighbour's
control port appears to have worked. Senders were throttled at
QRTR_TX_FLOW_HIGH and woken by RESUME_TX.

After the patch, any local socket can send DATA to {X, QRTR_PORT_CTRL}
with no backpressure, and confirm_rx is never set. The commit message
only mentions testing ordinary ports before and after, not this case.

Could the check be narrowed to cases where the keys really differ, for
example when to->sq_node != node->nid? Another option is to key the flow
on the effective header destination. If the wider exemption is intended,
could the comment and commit message say so?

[Severity: Medium]
Should QRTR_PORT_CTRL_LEGACY (0xffff) also be covered here? The comment
says "The control port is not flow controlled", but the receive path
treats 0xffff as the control port too.

A local socket can sendto() {remote_nid, 0xffff} with QRTR_TYPE_DATA.
That send does not hit this check, so qrtr_tx_wait() keys the flow as
(remote_nid << 32 | 0xffff) and increments pending. qrtr_node_enqueue()
does not rewrite the header because to->sq_port != QRTR_PORT_CTRL.

On a Linux receiver, qrtr_endpoint_post() normalises the port before
delivering the packet to the ns socket:

    if (cb->dst_port == QRTR_PORT_CTRL_LEGACY)
        cb->dst_port = QRTR_PORT_CTRL;

The RESUME_TX sent by qrtr_send_resume_tx() then carries
client.port = QRTR_PORT_CTRL. On the sender, qrtr_tx_resume() looks up
(remote_nid << 32 | QRTR_PORT_CTRL) and never resets the 0xffff flow.

After QRTR_TX_FLOW_HIGH sends, would every sender to {remote_nid, 0xffff}
sleep in wait_event_interruptible_locked_irq() until it gets a signal or
the endpoint is unregistered? The flow is per destination, not per
sender, so one user could stall all other users of that destination.

Broadcast to 0xffff is rejected in qrtr_sendmsg() because qrtr_local_nid
is not QRTR_NODE_BCAST. So this case is unicast only, and qrtr_node_lock
is not held during the wait. This also assumes the remote normalises
0xffff the same way Linux does.

Would treating QRTR_PORT_CTRL_LEGACY the same as QRTR_PORT_CTRL here, or
normalising it on transmit, close this gap?

> +
>  	mutex_lock(&node->qrtr_tx_lock);
>  	flow = xa_load(&node->qrtr_tx_flow, key);
>  	if (!flow) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217123439.2226605-1-hyeonjunhong330%40gmail.com
