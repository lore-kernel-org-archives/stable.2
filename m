Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167631;
	b=LVbkgLPaea+2zue9JLEJoNqgjAkIY5+bo3yHaxbR+TxzebOLhc11lt3sGOlNopLpWCxY
	 On+bT3bbud6G1668lQpUSENOQM0q0XgaIyo9LVee8Bhsyzbo76VRSB0l5pyf1PmSLZU3j
	 48md4EuEAGgC/fPv41Y9CrAYOBI0umacfLat4DbgR1d0agciwlEBNovXTT12ITnXyWx+D
	 d68iRNNadhAx1EkSTR/KZL1rK2v4+vt9pU/Q2f7w71ThZi82vnFtP4ojWWK5ZUebQXa/5
	 uOsL+b3jPQ+T1HjX8r6yf5J0K8Dmrf5Wb3QzaUV6Wyc1sCjh/K5otW1SzCrikIwlw5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167631;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wpmwDBFlnNBWzlfIKUxWEpSr52wwvVOKlMY0evMYq9w=;
	b=t3MNI+LytY4vT7zqud1nQ/o6Kbf9NR6odBFkns3/Hf0j8cH/CFMHt/a0l25+eOY0YM/a
	 DLwFISih4em3hNpo9vDyCUuOVXaLFRozmhY8J5RReQRC0OlZmGcMwu06GOd2PJtD4Gxyd
	 g/tEkfzBlVAzSWXc2mh4chDHTQhD0t1l71fNQyrmqDwVtQztxxkzNufC8PT29uyEcoFZk
	 ybyBTJJUlv1wCvoRUwd8jEsmsPNkESSPXZJhBzfqGnsJiQuK5q2rt3QFHDlRt0/RFae/X
	 sBAHkS2AibmLkWRUZviGryyR+eONoKZfDLa1uNvNVzyfVq3zfVOj3kCvlRKJMGP4ybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AorFu7GE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD4C606A339;
	Fri, 25 Dec 2026 03:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AorFu7GE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6EBF1F000D9;
	Fri, 25 Dec 2026 03:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798167631;
	bh=wpmwDBFlnNBWzlfIKUxWEpSr52wwvVOKlMY0evMYq9w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AorFu7GENeZoN2lx6I5PPSiNjOx7vHKFcjJoRrP1Aw4loJRZzO0GbPnT9V1K48MNT
	 D/QrwJ+V6a0FmlDPsVte3/DFhR3SdDmWGzsAbcJ67rufdDLAUxuYUaSRjM4y8T2ftk
	 c3HrQ4n4prrjy7HlybovFeSfhzWGeQNbXPwBHnGfCFyOutEbtctUDxlK+QVoNCCt9M
	 YJtTcdnnJ8cBc6HQZHdpSrhgnBtV4Op6o9sy8COQq79/PY7qIJhL+uCUZou+tPZS3X
	 Hvnx61i7Fo3iyVDrxSiSI5GfStsfiJxw4ny19jTvX8VFtZnkq22aRkoibCgHnhhgJ6
	 RvJWRJ9d5sLSg==
Subject: Re: [PATCH net v2 3/4] rxrpc: Fix leak of conn ref if a CHALLENGE is
 queued for an aborted conn
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: netdev@vger.kernel.org, linux-afs@lists.infradead.org, dhowells@redhat.com,
 marc.dionne@auristor.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 03:00:30 +0000
Message-ID: <179816763046.179043.14987933483929895700@kernel.org>
In-Reply-To: <20261222115807.289718-4-ihopenre@gmail.com>
References: <20261222115807.289718-4-ihopenre@gmail.com>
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

- [Low] rxrpc: avoid self-referential conn ref on conn->rx_queue
  CHALLENGE skbs

--

> diff --git a/net/rxrpc/conn_event.c b/net/rxrpc/conn_event.c
> --- a/net/rxrpc/conn_event.c
> +++ b/net/rxrpc/conn_event.c
> @@ -407,6 +420,17 @@ void rxrpc_process_connection(struct work_struct *work)
>  	if (__rxrpc_use_local(conn->local, rxrpc_local_use_conn_work)) {
>  		rxrpc_do_process_connection(conn);
>  		rxrpc_unuse_local(conn->local, rxrpc_local_unuse_conn_work);
> +	} else {
> +		struct sk_buff *skb;
> +
> +		/* The local endpoint is going away, so nothing will process
> +		 * these packets.  Drop them or a CHALLENGE would pin the conn.
> +		 */
> +		while ((skb = skb_dequeue(&conn->rx_queue))) {
> +			if (rxrpc_skb(skb)->hdr.type == RXRPC_PACKET_TYPE_CHALLENGE)
> +				rxrpc_put_challenge_conn(conn, skb);
> +			rxrpc_free_skb(skb, rxrpc_skb_put_conn_work);
> +		}
>  	}
>  }
>  

[Severity: Low]
This isn't a bug, but does a CHALLENGE that goes onto conn->rx_queue
need to hold a ref on the connection at all?

rxrpc_post_challenge() sets sp->chall.conn with rxrpc_get_connection()
before it decides where the packet is going.  If the packet is then
passed to rxrpc_post_packet_to_conn(), the conn owns a queue holding an
skb that in turn pins the conn.  That cycle is what makes the leak
possible, and it is why both the aborted case in rxrpc_process_event()
and the new drain loop in rxrpc_process_connection() have to drop the
ref by hand.  Any early exit added later would have to do the same.

Only the OOB paths appear to read sp->chall.conn (oob.c, recvmsg.c and
the rxgk/rxkad kernel query/respond helpers).  rxrpc_process_event() and
the respond_to_challenge() implementations it calls are given conn
directly.  RESPONSE packets already sit on the same queue without a ref,
relying on rxrpc_clean_up_connection() to call cancel_work_sync() on
conn->processor before it purges conn->rx_queue.

Dropping the ref from within conn->processor also means that, if it is
the last one, rxrpc_put_connection() sees the work item as busy and has
to punt the teardown to conn->destructor on the system workqueue.

Would it be simpler to take the ref only when the CHALLENGE is handed to
rxrpc_notify_socket_oob(), and drop it there if the packet doesn't get
queued?  It looks like that would remove the need for
rxrpc_put_challenge_conn() and for this drain loop.  Or is there a
reason the packets on conn->rx_queue need their own ref?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222115807.289718-1-ihopenre%40gmail.com
