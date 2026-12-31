Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725300;
	b=bZy7tqSKeigM87NFEpr4cwAvzV1sDJ+2EzOmfn1E9H45ap8jSeUavqnDaHNYXmi6hPvI
	 HbL2h1S+fxc6YCIvdRlCI7TLaQ7YJGGW5GtSa7AE2vJyTomGZt8+L8ECnU5hi4RDaM+g0
	 MkEzL/Ogpu/3HkUMK+mRGrd35lwS0mMTLKoW1H2WBsyHzhO6c1MmoxCA08DSqfzh8XDJw
	 10MBQWZw/iTFAgeeOwvtA2Lpqj6i4ASARoX/VQjpsWijvtVIDJ3vRxlF9b79Q1ULxJB1/
	 BXXCwdpxivV/A3ZRLTlgwQtdYA2oK715Bjhdgp+r70p4NvX/aGQ5io9UyZvd0T88GYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725300;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I9eTKQwF+UzNgR5IPbMc1/8eNlFll8FYSbXUZmYpOJE=;
	b=lW8AVyLUCUPi+NexJ5motOMQ83czqSQVq5s25KtvNmiUUFCpD9ZZZ1M6gOeQgyC6Hjj4
	 wawJA+AKNKEaA/7Zk+4zIDf5WhgyqkqEVCm+sfxZ2+QbP+fHDMeDGzZitrGg2eEJ+L8Sw
	 Apd4poxoYeeNLHjp3dFytMO4O0d1Fgbts3gSTsju0ic2bfQO6iVfo01Dp29tNxcBOw++p
	 MMqdmoADQdsykEGpm7btKJP/fbrayARgZSuNVDS55Vou4ovvoXXKlZHb7DQZEp2VR4UTB
	 3U2CNd6dzbyNnzkPEs4DS3BL9xujQiTExcUske1UZCiwIy0HBcUu67MNFmkeKq9ACgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaZ7gpJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FDF3606A31F;
	Thu, 31 Dec 2026 13:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IaZ7gpJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 070441F000DB;
	Thu, 31 Dec 2026 13:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798725299;
	bh=I9eTKQwF+UzNgR5IPbMc1/8eNlFll8FYSbXUZmYpOJE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IaZ7gpJ0FCmtiNq4RsWxt8B9d5OSrFMkMh+MtfUGjZqjzbq1YMKwpKYRBhpt6NqKo
	 E7uxA6TQxd62TBeHYo6L6j6i3eL/rDU2zO5HBlPT1bsNpYDHSZUOuL45As0j8e9r3p
	 PU6dhqSU0G9K0IE7fHJObFIFZCE0T5AILXpPHbQxmo9iokc4+bcdmF+dvOBJ9qtzoU
	 IeK34BhUDfUx4cVVUUf5io/evX+1vc/E4hLGhTpw8es6dTRM5PplIHArnPt1XXinSf
	 uwFTEhtVMqTT75OPPxyq7S/iCAlAajwk9eJ4yHqfNE7hjOIBzDim7cSL4HdNw9qwnO
	 gsmuMv2dFbfpQ==
Subject:
 Re: [PATCH net] net: qrtr: Don't let remote nodes change local services
From: netdev-bot+sashiko@kernel.org
To: kernel@phwe.de
Cc: mani@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, andersson@kernel.org,
 courtney.cavin@sonymobile.com, loic.poulain@oss.qualcomm.com,
 muralikrishna2444b@gmail.com, linux-arm-msm@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 31 Dec 2026 13:54:58 +0000
Message-ID: <179872529853.2435140.7385141542959783491@kernel.org>
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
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

Critical: 0 · High: 0 · Medium: 1 (4) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix is incomplete in the endpoint layer: a remote node can
  still claim the local node's ID through the NEW_SERVER payload.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  qrtr_ns_worker() (net/qrtr/ns.c:651) interprets every received message…
- [Medium] This problem wasn't introduced by this patch, but name service
  nodes and servers are not cleaned up on endpoint removal if they were…
- [Medium] This problem wasn't introduced by this patch, but
  ctrl_cmd_del_server() (net/qrtr/ns.c:536) looks up the node with…
- [Medium] This problem wasn't introduced by this patch, but
  qrtr_ns_remove() (net/qrtr/ns.c:789-808) does not free the name…
- [Low] This problem wasn't introduced by this patch, but the check under
  the comment 'Local servers may only unregister themselves' in…

--

net: qrtr: Don't let remote nodes change local services

This patch drops packets from remote endpoints that use the local node ID as
their source. It also makes the name service reject NEW_SERVER and DEL_SERVER
commands from remote nodes when the payload names the local node.

> diff --git a/net/qrtr/af_qrtr.c b/net/qrtr/af_qrtr.c
> index 45cb8e8c36ca2..7bc9049b57f9c 100644
> --- a/net/qrtr/af_qrtr.c
> +++ b/net/qrtr/af_qrtr.c
> @@ -531,6 +531,10 @@ int qrtr_endpoint_post(struct qrtr_endpoint *ep, const void *data, size_t len)
>  	    cb->type != QRTR_TYPE_RESUME_TX)
>  		goto err;
>  
> +	/* Only local sockets can use the ID of the local node */
> +	if (cb->src_node == qrtr_local_nid)
> +		goto err;
> +

[Severity: Medium]
Can a remote node still claim the local node ID through the NEW_SERVER
payload? This check only looks at cb->src_node, but a few lines further down
qrtr_endpoint_post() also assigns the node ID from the payload:

	if (cb->type == QRTR_TYPE_NEW_SERVER) {
		...
		pkt = data + hdrlen;
		qrtr_node_assign(node, le32_to_cpu(pkt->server.node));
	}

qrtr_node_assign() only filters out QRTR_EP_NID_AUTO, so with server.node set
to the local ID, the remote endpoint's node is inserted into qrtr_nodes under
that ID. ctrl_cmd_new_server() rejects the command later in the worker, but
nothing removes the mapping again.

When the endpoint goes away, qrtr_endpoint_unregister() queues a BYE for each
index that maps to the node:

	src.sq_node = iter.index;
	...
	qrtr_local_enqueue(NULL, skb, QRTR_TYPE_BYE, &src, &dst);

One of these then has the local node as its source.

In this tree, the check in ctrl_cmd_bye() rejects that BYE:

	if (from->sq_node == qrtr_ns.local_node)
		return -EINVAL;

That check was added by commit 955ca0b401da ("net: qrtr: ns: reject BYE from
local sockets"), which has no stable tag. This patch does have one, and it
doesn't name 955ca0b401da as a prerequisite.

If a stable tree takes this patch without 955ca0b401da, wouldn't the BYE
delete all services of the local node and broadcast the removals? The commit
message says:

    With the fix, a remote node can't add or
    remove a service of the local node anymore.

Would it make sense to skip the assignment, or drop the packet, when
pkt->server.node is qrtr_local_nid? The check in the name service would still
be needed for packets whose header type differs from the payload command.

>  	skb_put_data(skb, data + hdrlen, size);
>  
>  	qrtr_node_assign(node, cb->src_node);

[Severity: Medium]
This is a pre-existing issue, but can name service nodes and servers outlive
the endpoint that created them if the header type and the payload command
differ?

Right after this line, qrtr_endpoint_post() registers the payload node ID only
if cb->type is QRTR_TYPE_NEW_SERVER, while qrtr_ns_worker() dispatches on
pkt->cmd.

If a remote sends a QRTR_TYPE_DATA packet to QRTR_PORT_CTRL with cmd set to
NEW_SERVER and an arbitrary non-local server.node:

qrtr_endpoint_post()
    payload node ID is not added to qrtr_nodes

qrtr_ns_worker()
    ctrl_cmd_new_server()
        server_add()
            node_get(node_id)    <- allocates the node

qrtr_endpoint_unregister()
    no qrtr_nodes entry for this ID, so no BYE is sent for it

The node and its server then stay after the endpoint is gone. Lookups still
report the server, and the node keeps counting against QRTR_NS_MAX_NODES.

> diff --git a/net/qrtr/ns.c b/net/qrtr/ns.c
> index 61310933fa1db..d925bb37f9d1f 100644
> --- a/net/qrtr/ns.c
> +++ b/net/qrtr/ns.c
> @@ -484,6 +484,9 @@ static int ctrl_cmd_new_server(struct sockaddr_qrtr *from,
>  	if (from->sq_node == qrtr_ns.local_node) {
>  		node_id = from->sq_node;
>  		port = from->sq_port;
> +	} else if (node_id == qrtr_ns.local_node) {
> +		/* Remote nodes can't change the servers of the local node */
> +		return -EINVAL;
>  	}
>  
>  	srv = server_add(service, instance, node_id, port);

[Severity: Medium]
This is a pre-existing issue, but can service, instance, node_id and port be
left over from an earlier message here?

qrtr_ns_worker() allocates recv_buf zeroed once and reuses it for every
message in the loop. It only checks msglen for negative values before reading
the buffer as a full struct qrtr_ctrl_pkt:

	pkt = recv_buf;
	cmd = le32_to_cpu(pkt->cmd);

qrtr_endpoint_post() enforces the minimum size only for two header types:

	if ((cb->type == QRTR_TYPE_NEW_SERVER ||
	     cb->type == QRTR_TYPE_RESUME_TX) &&
	    size < sizeof(struct qrtr_ctrl_pkt))
		goto err;

A 4-byte DEL_SERVER from a remote node, or a 4-byte NEW_SERVER command under
another header type such as QRTR_TYPE_DATA, passes this check.

If it is handled in the same worker run as an earlier full message, wouldn't
ctrl_cmd_del_server() or ctrl_cmd_new_server() act on the fields of that
earlier message, possibly from another sender? Should the worker compare
msglen with the size that the command needs?

> @@ -521,6 +524,9 @@ static int ctrl_cmd_del_server(struct sockaddr_qrtr *from,
>  	if (from->sq_node == qrtr_ns.local_node) {
>  		node_id = from->sq_node;
>  		port = from->sq_port;
> +	} else if (node_id == qrtr_ns.local_node) {
> +		/* Remote nodes can't change the servers of the local node */
> +		return -EINVAL;
>  	}
>  
>  	/* Local servers may only unregister themselves */

[Severity: Low]
This isn't a bug introduced by this patch, but can the check under this
comment in ctrl_cmd_del_server() ever reject anything?

	if (from->sq_node == qrtr_ns.local_node && from->sq_port != port)
		return -EINVAL;

For a local sender, the block above has already set port to from->sq_port, so
the comparison is always false. A local DEL_SERVER with another port isn't
rejected. The supplied port is ignored and the sender's own server is removed.

[Severity: Medium]
This is a pre-existing issue, but does a DEL_SERVER for an unknown node ID
create a node here? A little further down, ctrl_cmd_del_server() does:

	node = node_get(node_id);
	if (!node)
		return -ENOENT;

	server_del(node, port, true);

node_get() allocates and stores a new node if the ID is unknown. server_del()
then finds no server and returns -ENOENT, which is ignored, so the empty node
stays in the nodes xarray.

qrtr_endpoint_post() doesn't add DEL_SERVER payload IDs to qrtr_nodes. Unless
the ID is registered in another way, qrtr_endpoint_unregister() sends no BYE
for it and the node is never freed.

If a remote sends DEL_SERVER with enough distinct unknown IDs, node_count
reaches QRTR_NS_MAX_NODES and node_get() fails for legitimate new nodes, even
after that remote has disconnected.

Could this path use xa_load() instead of node_get()?

[Severity: Medium]
This is a pre-existing issue outside of the quoted hunks, but does
qrtr_ns_remove() in net/qrtr/ns.c leak the nodes, servers and lookups of the
name service when the qrtr module is unloaded?

	cancel_work_sync(&qrtr_ns.work);
	synchronize_net();
	destroy_workqueue(qrtr_ns.workqueue);
	...
	sock_release(qrtr_ns.sock);

Nothing here walks the nodes xarray, the servers xarray of each node or the
qrtr_ns.lookups list.

The entry of the local node always remains once node_get() has created it,
since ctrl_cmd_bye() is the only function that frees a node and it returns
-EINVAL for the local node.

Remote nodes and lookups can remain as well, if their BYE or DEL_CLIENT
messages are still queued when cancel_work_sync() cancels the pending work.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229135304.454244-1-kernel%40phwe.de
