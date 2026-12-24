Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144560;
	b=hExM5adD20JjVcEDdLzqAKzt1r6Y6dyLzN0PS36pCdIjGNwXTMm0Yt0D7REUYISPIznC
	 sMvV/OoVYt7bcuGJMndGpUoj2v2EO5rsYr4pdeloUuDtXqo88UCFH8n0rPhV1qRTk4I78
	 bRzJuWvTZvvnCfMPIE66UrPgu7sgqbUA4re7/BED5TxURA94sOQ+U/z/kL+rbnAthaNZk
	 FQ+J92WrMjEEus9mAAgaZXXJsJw0NxsEvOV3yO+oKIwnbF29rga8kV9bBiD9tr+nJO37d
	 30zep6jfEdwjRNXa7tS1Nf+68L88o5L75Frt9DcqfZxsmyYRG64ceSsaZuvRCEQoI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144560;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GRuo2rpzEcnw7T/KQWKSX+o5BaH3DyZRXF+hqaicRcg=;
	b=ThCsjsoq9w8tOc2aRZETYnUygY2VV0Leq4/CNBHcZfYzAKDwzssbS+ImsRyjEk83kEcr
	 ZIlaHMr63SEZGjk/GAQ4Iv/QODrK5vogGC+slAP+5q6/nwjxfsLszQr36Lj2ArFTPMlQY
	 kce4z/0uAI9QWZ4U/UnAaGKrls/lZG6AgC/qtAu5ZELlHWVSIV3hJkdR5e6aawoxigT31
	 /AX9jTYZgWGFIUko6YeniIYmZlv01ea/Gz3G4uEOcjraxo658/cXDHTbqqb2T/yDf2wcr
	 gOU6m4QYAWuNRQjPoAPP2QxsA26w9x5aYCnFoWubaP0WK/QnsjZWJ1ubbTMujhLLXCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amDO+m9U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03843606A682;
	Thu, 24 Dec 2026 20:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amDO+m9U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C11C1F000D9;
	Thu, 24 Dec 2026 20:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144559;
	bh=GRuo2rpzEcnw7T/KQWKSX+o5BaH3DyZRXF+hqaicRcg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=amDO+m9Un8xNuQKIkRRVmYBiP4jX7zLYo9Qz77+cU4awV6lDzNtg1Q8bIPidEctwI
	 wgf+HbP7HywqqnlNAv0Ua+s8D7uOzd6yfze4yVd7EUSQoFJVFuiSh7qVi8NchmDON/
	 pLxQ5QoW8KoQvPNjtNyPjTKM0OxFyzbxJLGQjlDLwACdnENnYv/6R4sMgu8YkSFlYo
	 WBYWiJ+WMMMjhexllIUYvR8bpNLt1qQWtn4swKIM/lOlyXrRnxIsr9W0qpadryyPxY
	 m2vVYNXhKTAgKNcZbpG+Uj2ANv64BUNFWRPyA2L2PdRz+LU4EZ0+U3nHAaRD46acRX
	 pB1Qg3IwfDY/Q==
Subject: Re: [PATCH 2/2] x25: re-validate neighbour and state after
 release_sock in sendmsg
From: netdev-bot+sashiko@kernel.org
To: sid753855@gmail.com
Cc: ms@dev.tdt.de, linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 20:35:59 +0000
Message-ID: <179814455915.179043.12952084801517372854@kernel.org>
In-Reply-To: <20261221143411.1737-3-sid753855@gmail.com>
References: <20261221143411.1737-3-sid753855@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix does not cover the sendmsg path it claims to fix.
- [High] x25_recvmsg() has the same NULL-neighbour-after-relock bug and
  the patch leaves it alone.
- [Low] x25: Fixes tag cites 1da177e4c3f4 instead of 4becb7ee5b3d

--

x25: re-validate neighbour and state after release_sock in sendmsg

This commit adds a re-check of x25->neighbour and sk->sk_state to
x25_sendmsg(), right after the socket lock is retaken around
sock_alloc_send_skb(). It is meant to avoid a NULL dereference of
x25->neighbour when x25_disconnect() runs while the lock is dropped.

> diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
> index ddb32d582e4f8..6d38bf68b9977 100644
> --- a/net/x25/af_x25.c
> +++ b/net/x25/af_x25.c
> @@ -1174,6 +1174,18 @@ static int x25_sendmsg(struct socket *sock, struct msghdr *msg, size_t len)
>  	lock_sock(sk);
>  	if (!skb)
>  		goto out;
> +
> +	/*
> +	 * The socket may have been disconnected via the backlog while
> +	 * release_sock() processed pending BH packets (e.g. a
> +	 * CLEAR_REQUEST calling x25_disconnect() which sets
> +	 * x25->neighbour to NULL).  Re-check state before touching
> +	 * neighbour.
> +	 */
> +	if (!x25->neighbour || sk->sk_state != TCP_ESTABLISHED) {
> +		rc = -ENOTCONN;
> +		goto out_kfree_skb;
> +	}

[Severity: High]
This check covers the first time x25_sendmsg() drops the lock. Can the
same sendmsg() call still hit the NULL dereference later, in x25_output()?

For non-OOB data, x25_sendmsg() calls x25_output(). If the message is
longer than x25_pacsize_to_bytes(x25->facilities.pacsize_out), which is
128 bytes by default, the fragmentation loop drops the lock again for
each fragment:

net/x25/x25_out.c:x25_output() {
    ...
		while (skb->len > 0) {
			release_sock(sk);
			skbn = sock_alloc_send_skb(sk, frontlen + max_len,
						   noblock, &err);
			lock_sock(sk);
    ...
			if (skb->len > 0) {
				if (x25->neighbour->extended)
					skbn->data[3] |= X25_EXT_M_BIT;
    ...
			skb_queue_tail(&sk->sk_write_queue, skbn);
    ...
}

Nothing checks the neighbour or the state after lock_sock() here.

When the socket is not owned, a CLEAR_REQUEST from the peer is handled
directly in softirq:

x25_receive_data()
  x25_process_rx_frame()
    x25_state3_machine()
      x25_disconnect()
        x25->neighbour = NULL;

x25_kill_by_neigh() can do the same when the link goes down.

The sock_error() and SEND_SHUTDOWN checks in sock_alloc_send_pskb() catch
a disconnect that happens while the backlog is drained. They don't catch
one that arrives during alloc_skb_with_frags() or before lock_sock() is
retaken. That is the same window this patch closes in x25_sendmsg().

A 64KiB message opens roughly 500 of these windows. The last fragment
skips the dereference. Would the loop still queue skbn on sk_write_queue
after x25_disconnect() has already purged it?

Could x25_output() also re-check x25->neighbour and sk->sk_state after
each lock_sock()? Another option is to cache the extended flag and bail
out on disconnect.

[Severity: High]
The commit message describes a disconnect while the socket lock is
dropped, followed by an unchecked x25->neighbour dereference after the
lock is retaken. Does x25_recvmsg() have the same problem?

It checks x25->neighbour once on entry and then drops the lock around
skb_recv_datagram():

net/x25/af_x25.c:x25_recvmsg() {
    ...
		release_sock(sk);
		skb = skb_recv_datagram(sk, flags, &rc);
		lock_sock(sk);
		if (!skb)
			goto out;
    ...
	x25_check_rbuf(sk);
    ...
}

x25_check_rbuf() calls x25_write_internal(sk, X25_RR) when
X25_COND_OWN_RX_BUSY is set and sk_rmem_alloc is below sk_rcvbuf / 2.
x25_write_internal() then does:

	if (x25->neighbour->extended) {

Several things keep this reachable after a disconnect:

x25_disconnect() does not purge sk_receive_queue and does not clear
x25->condition.

A state 3 CLEAR_REQUEST calls x25_disconnect(sk, 0, ...). sk_err stays
0, so skb_recv_datagram() still returns a datagram that was already
queued.

x25_clear_queues() purges fragment_queue and interrupt_in_queue. Their
skbs are charged to sk_rmem_alloc, so the rmem < rcvbuf / 2 condition
is easy to meet right at the disconnect.

A peer could do the following while a reader is blocked in recvmsg():
send one complete data packet, then enough M-bit fragments to set
X25_COND_OWN_RX_BUSY, then a CLEAR_REQUEST. The reader would get the
first packet back and then fault in x25_write_internal().

The timer caller of x25_check_rbuf() runs only in X25_STATE_3. It is
safe because x25_disconnect() sets X25_STATE_0. x25_recvmsg() has no
such guard.

Should the receive path get the same re-check? Without it, stable trees
that take this patch keep the crash in recvmsg().

[Severity: Low]
The Fixes tag points at the initial git import. I don't think the
NULL dereference goes back that far.

In 1da177e4c3f4, x25_disconnect() never touched x25->neighbour.
x25_sendmsg() also did not drop the socket lock around
sock_alloc_send_skb(). The release_sock()/lock_sock() pair arrived
later with 77b2283604bd ("x25: remove the BKL").

Even after that change, a disconnect inside the window left
x25->neighbour pointing at a valid neighbour. The later read of
x25->neighbour->extended was therefore harmless. The existing
sk->sk_state != TCP_ESTABLISHED check before x25_output() then caught
the teardown.

The dereference only became a NULL dereference with 4becb7ee5b3d
("net/x25: Fix x25_neigh refcnt leak when x25 disconnect"). That
commit added x25_neigh_put(x25->neighbour) and
x25->neighbour = NULL to x25_disconnect().

Should the trailer point at 4becb7ee5b3d instead? The stable
maintainers rely on this tag to decide which trees need the fix. With
the current tag, the patch would be pulled into trees that cannot
hit the crash. It also hides the actual introducing commit.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221143411.1737-1-sid753855%40gmail.com
