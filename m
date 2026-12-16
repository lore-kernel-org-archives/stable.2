Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380445;
	b=ozga5hc/88WRL7Dle85iR7Rq1CvHIAIp3grpLBMPmi6fAesSUWv9c0U25TliRetMFSUc
	 I3MtNtktm1KvSDEma8qOqrML3ddDdRXKM8XIWvkrcd0OYsmP9KKplB7JWYB8eXoWkaTyf
	 9sLwHSE8rx72PgmeuIHrJxSys18aqsF/g3CG6vNgOZTUJqrmGDm08/vPOdwAKTjuikvu0
	 5moBwi7CR1BcY/jZv1DmXJsBbnsc/MNUZtFJPOru5e6xdkpMib4MH/mmjW/YLpJ82oXn8
	 vyxFk1+Qhj7oUXHEgdZ//kztisSR0BmoM8dNnx5jG86SVq6M3QUgIrqSBtsag0kKI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380445;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yntAAsoaj/PCgz15/LZt/tGnkrIGvMlSWCnCrPRvZ7Y=;
	b=mST0T/LEKG+TcTwfsahoFEvMhX5j2nLm9CkEMPLkhcct4QpqHMKfSTkmcSn025+I6wG+
	 wtJB+598buc4PaWbGhfDOUiB1HHPOtmFeJYOqmIu/IUXAnu9BrSZbr+wQDT2Gfw2HtIsa
	 Y1hj62CaIoasb3RUgmEBHQP9cMqaYLVg9POnXqoWud2VMOSCoFoiJv6Sv8i5QdJ2LBapM
	 PHYsLPMVN9URFm/1B8BN0j5tTvsqsCCHLzO4IhN5ViI8h1P+y0KcEWznIQlhlbHFQ+9NO
	 ljuV3eQAqgwAeyAQeSnptPj9TVXnHT78rfhnmgSC5If1wB1JXezIK98ECUS70jkuklQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZi6DLzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0326606A31D;
	Wed, 16 Dec 2026 00:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZi6DLzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD871F01562;
	Wed, 16 Dec 2026 00:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380444;
	bh=yntAAsoaj/PCgz15/LZt/tGnkrIGvMlSWCnCrPRvZ7Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iZi6DLziyvOUVmu1lvBamzpcRtPKlRYy35dFebbjGixRkr1a1avda1Evke5JCZCBa
	 9DAIkrWzU0s0vIV7DGtEU57bxVLLdVcVdNAUovZRtxICBKHUjBbf81B+MCwmz6Gxws
	 oEek4d+gpQESRzoNzeHoZWyCsVtkIMHagRfCT+2OhNSxNyr4Lcs9YDP3VXTbLM5OEM
	 io/bO3FHY09g2uwNqp/32pwSBo97oEAipVuirm08FBxGX+oGOguvmyL0JbDyTOo4ED
	 Bk2jIScnxL9OGVmyqaXmNDi+5QPMtBsO9+VWv7TXIh0PeiAAXAh+XdMXqDabAX4NvH
	 N81+wO2Ht/2fg==
Subject: Re: [PATCH net] tipc: reject plaintext packets while crypto is active
From: netdev-bot+sashiko@kernel.org
To: Jeremy.Jean@oss.cyber.gouv.fr
Cc: jmaloy@redhat.com, tung.quang.nguyen@est.tech, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, stable@vger.kernel.org
Date: Wed, 16 Dec 2026 00:20:43 +0000
Message-ID: <179738044327.3136.5532939687727800999@kernel.org>
In-Reply-To: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
References: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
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

- [Medium] The new plaintext gate only looks at the namespace-wide TX
  crypto state.

--

tipc: reject plaintext packets while crypto is active

With this patch, tipc_ehdr_validate() rejects packets that lack the
encryption envelope once the namespace TX crypto is marked working. The
working flag moves out of the shared flags bitfield into its own bool. A
synchronize_net() is added after key installation to drain plaintext
packets that were admitted earlier.

> diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c
> index ef08524ce2ca4..52f20183ed244 100644
> --- a/net/tipc/crypto.c
> +++ b/net/tipc/crypto.c

[ ... ]

> @@ -999,29 +999,35 @@ static inline int tipc_ehdr_size(struct tipc_ehdr *ehdr)
>  }
>  
>  /**
> - * tipc_ehdr_validate - Validate an encryption message
> + * tipc_ehdr_validate - Check whether an incoming message needs decryption
> + * @net: receiving network namespace
>   * @skb: the message buffer
>   *
> - * Return: "true" if this is a valid encryption message, otherwise "false"
> + * Return: The encryption header size, zero for permitted plaintext, or
> + * a negative error code if the packet must be dropped.
>   */
> -bool tipc_ehdr_validate(struct sk_buff *skb)
> +int tipc_ehdr_validate(struct net *net, struct sk_buff *skb)
>  {
>  	struct tipc_ehdr *ehdr;
>  	int ehsz;
>  
>  	if (unlikely(!pskb_may_pull(skb, EHDR_MIN_SIZE)))
> -		return false;
> +		return -EINVAL;
>  
>  	ehdr = (struct tipc_ehdr *)skb->data;
> -	if (unlikely(ehdr->version != TIPC_EVERSION))
> -		return false;
> +	if (unlikely(ehdr->version != TIPC_EVERSION)) {
> +		if (READ_ONCE(tipc_net(net)->crypto_tx->working))
> +			return -EACCES;
> +		return 0;
> +	}

[Severity: Medium]
Should this check also look at the per-peer RX crypto state?

It only checks crypto_tx->working. When a per-node key is installed for a
peer, __tipc_nl_node_set_key() attaches the key to that peer's RX crypto
and not to TX:

net/tipc/node.c:__tipc_nl_node_set_key() {
    ...
	case 0:
		mode = PER_NODE_KEY;
		if (memcmp(id, own_id, NODE_ID_LEN)) {
			n = tipc_node_find_by_id(net, id) ?:
				tipc_node_create(net, 0, id, 0xffffu, 0, true);
			...
			c = n->crypto_rx;
		}
    ...
}

tipc_crypto_key_attach() then does WRITE_ONCE(c->working, true) on that
RX object. However, net/tipc/ only reads ->working in two places: this
check and the one in tipc_crypto_xmit(). Both read the TX object.

Suppose an RX key for peer A is installed but the node's own TX key is
not. That can be an RX-only per-node setup, or the window before the own
TX key is added. Could a remote sender then send plaintext TIPC frames
that claim to come from A, either through msg_prevnode() or through the
LINK_CONFIG node id?

tipc_rcv()
  tipc_ehdr_validate()   <- crypto_tx->working is false, returns 0
  goto rcv
  tipc_msg_validate()
  ...
  tipc_node_find(net, msg_prevnode(hdr))

In that case the packet is processed without authentication.

The synchronize_net() drain is skipped here as well. The c != tx path in
__tipc_nl_node_set_key() still returns 0 rather than the new
rc != -ENODATA, so tipc_nl_node_set_key() never sees err > 0:

	} else if (c == tx) {
		...
		return rc != -ENODATA;
	}

	return 0;

The commit message says:

  "Once a key activates TIPC crypto, reject every packet that did not
  successfully enter the authenticated-decryption path."

Installing an RX key does set rx->working for that peer, but plaintext
that claims to come from that peer is still accepted. The cluster and
master key cases go through crypto_tx and are covered by this check. Once
the node's own TX key is installed, this path is closed too.

Would it make sense to also check crypto_rx->working for the node
resolved from the packet, and to run the drain after RX key installs?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211923.160233-2-Jeremy.Jean%40oss.cyber.gouv.fr
