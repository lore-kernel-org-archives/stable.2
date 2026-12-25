Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167632;
	b=HSeTTsih+j4Peo6ej28VHyn9VJQp5OJdJT24X6i6MZQw3R91H6kvd2DTCuQ2If1AzZAT
	 b1nqhLaZz457rT7zOOuRGZiLKjaLq3LfMmeISwRYyPyAd7kMwk/r3UkYcfuyVqYJ88wTJ
	 Z/joMywwwTSBF1ehVpIawkXYdX3ViGnEwUymwjkpmre4bcojTXRXxr/EhraZ3xfeV1FFE
	 vwA3dSvLT6sIYscKAmi0za+KLRFQLCcD1x/vjBBDIO7a/S0smK6DXcts1BZFt3NTLY48g
	 wT3pXTfbDQ6XdZAf815h6xsCIkjuzGx1ZrxmmxCRdtDjPHQW8igPtDt62VPQCSGBuuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167632;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aLcazdkOJ6p06hKaQiz6kwJDLZOQVrKpvaY43ejV48U=;
	b=rBNrMvVE7sITe7heG2itt2j2KJ6CvkyL/4wg7o+prAlRhy7vTIBTtOR4v3XYV59WUzsY
	 oQ5vzaN2ByVB1KcQn6T+wuGQaXBU+E1a4glJ0j9Yr94jK6/lCg6RGtAa8EN2kdFCLbuZA
	 imVO+UzW9O4MyKH+hzzidzx9k0HuOGbD7cSabaa2e9dx9wamLaHU0q3cwn5sVLlm4QzDD
	 p82037mrZJKROgbvuLSkMB57/aynmq/7mNYqjggRfD9w8yqDUyXbtrm7J3lIZ6l+Faj9f
	 Qm1Dd20lOM6oS5ada9mRH3ShZKxXJeBi5Y0XrUQ+TSE28afWOkSQu0K/4L7D1YZKdrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hxh/1Qaj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78EB606A324;
	Fri, 25 Dec 2026 03:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxh/1Qaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19DA51F000D9;
	Fri, 25 Dec 2026 03:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798167632;
	bh=aLcazdkOJ6p06hKaQiz6kwJDLZOQVrKpvaY43ejV48U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hxh/1Qaj0TcQxevaFJ9iTSkVVKslPEyj1TVL8QuabPpub5ElDvmpY8N856rfhfDWy
	 UZZckugvKOvClI5Ju1NqqLOi9VyHsNznxutLeGySSMnQcW4HOk/IxnQnkFkgiYvLdR
	 aatxp7viEr2dy9kBVmiDSY+KP4dk5/nBzSpCxjluQZMgQkX02dc5ZSvCc0+bBJavgk
	 Nd4L2q8hlp68DQk29CruEoSMcwl51XhqMja9LxcRd17CvAxL+c17E5YtBRn7desmnX
	 dZksvrjUlWDu11Gs2jhAe31h85GU/Dxlm2QCu4f0qFlF82C8Kk79k+NYpcfjsCGrlt
	 vm2/Dcgj5VjLg==
Subject: Re: [PATCH net v2 4/4] rxrpc: Fix release of the ID of a client conn
 displaced from its bundle
From: netdev-bot+sashiko@kernel.org
To: ihopenre@gmail.com
Cc: netdev@vger.kernel.org, linux-afs@lists.infradead.org, dhowells@redhat.com,
 marc.dionne@auristor.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 03:00:31 +0000
Message-ID: <179816763167.179043.7381692104225193871@kernel.org>
In-Reply-To: <20261222115807.289718-5-ihopenre@gmail.com>
References: <20261222115807.289718-5-ihopenre@gmail.com>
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

Critical: 0 · High: 0 (2) · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] rxrpc: unlocked IDR access and TOCTOU in
  rxrpc_put_client_connection_id()
- [Low] rxrpc: duplicate rxrpc_put_client_connection_id() in
  rxrpc_unbundle_conn()

Pre-existing issues:
- [High] Bundle active-count leak when a client conn is displaced from
  its bundle slot.
- [High] A displaced conn corrupts the bundle's avail_chans bitmap for
  the slot it no longer owns.

--

rxrpc: Fix release of the ID of a client conn displaced from its bundle

This patch makes rxrpc_unbundle_conn() release the connection ID for a
client conn that rxrpc_add_conn_to_bundle() has already displaced from
its bundle slot. It also changes rxrpc_put_client_connection_id() so it
only removes the IDR entry if the entry still points at this conn. That
makes a second release on final put safe.

> diff --git a/net/rxrpc/conn_client.c b/net/rxrpc/conn_client.c
> index 48519f0de1853..a9d2379d5a522 100644
> --- a/net/rxrpc/conn_client.c
> +++ b/net/rxrpc/conn_client.c

[ ... ]

> @@ -692,6 +698,13 @@ static void rxrpc_unbundle_conn(struct rxrpc_connection *conn)
>  		rxrpc_put_client_connection_id(bundle->local, conn);
>  		rxrpc_deactivate_bundle(bundle);
>  		rxrpc_put_connection(conn, rxrpc_conn_put_unbundle);
> +	} else {
> +		/* The conn was displaced from the bundle by
> +		 * rxrpc_add_conn_to_bundle(), but still has its ID.  Release
> +		 * that now rather than when the last ref is put as a dead call
> +		 * may hold a ref beyond the destruction of the local endpoint.
> +		 */
> +		rxrpc_put_client_connection_id(bundle->local, conn);
>  	}
>  }

[Severity: Low]
This isn't a bug, but both branches of rxrpc_unbundle_conn() now make
the same rxrpc_put_client_connection_id(bundle->local, conn) call, and
it is the only statement in the new else branch.

The release only uses conn->proto.cid and local->conn_ids. It doesn't
depend on bundle->conns[], bundle->conn_ids[] or bundle->avail_chans
having been cleared first.

Could the call be moved above the bundle->conns[bindex] == conn check,
together with the comment about displaced conns, and the else branch
dropped? The ID would still be released before rxrpc_deactivate_bundle()
and rxrpc_put_connection(), and it would be clear that the ID is always
released here whether or not the conn still owns its slot.

[Severity: Medium]
Is rcu_read_lock() enough to protect local->conn_ids here?

It only covers the lookup in idr_find(). idr_remove() does no locking of
its own and relies on the caller to exclude other modifications of the
IDR. It also doesn't check that the entry is still the one idr_find()
returned, so the check and the removal are not atomic.

The other users of local->conn_ids all run in the local I/O thread
without a lock: idr_alloc_cyclic() in rxrpc_alloc_client_connection(),
the release in rxrpc_unbundle_conn(), and idr_destroy() in
rxrpc_destroy_client_conn_ids().

However, rxrpc_put_client_connection_id() is also called from
rxrpc_kill_client_conn(). rxrpc_clean_up_connection() runs that in
whatever context puts the last ref on the conn, or from the
conn->destructor work item.

Take the case in the commit message, where a dead call holds its conn
ref past rxrpc_destroy_local(). Can't this happen?

  I/O thread                        last put of the conn
  rxrpc_destroy_local()
    rxrpc_destroy_client_conn_ids()
                                    rxrpc_kill_client_conn()
                                      rxrpc_put_client_connection_id()
      idr_destroy(&local->conn_ids)     idr_find(&local->conn_ids, id)

idr_destroy() resets the tree root with a plain store, so this is a data
race, and idr_find() may also run on an IDR that has already been
destroyed.

Since rxrpc_unbundle_conn() now releases the ID in both branches, the
idr_find() from rxrpc_kill_client_conn() should no longer match, so I
don't see the idr_remove() itself racing today. If it ever did, it could
corrupt the radix tree or remove an ID that had just been reallocated to
a live conn.

The out-of-thread call predates this patch, but the new check under
rcu_read_lock() makes it look safe when it isn't.

Could the call in rxrpc_kill_client_conn() simply be dropped, leaving
the I/O thread as the only user of local->conn_ids? Or can a client conn
still get there with its ID allocated, without having gone through
rxrpc_unbundle_conn()? In that case, would a lock covering the
allocation, removal and destruction be needed instead?

[Severity: High]
This is a pre-existing issue, but it involves the same displaced-conn
path this patch handles. Is bundle->active left one too high whenever
a conn is displaced?

rxrpc_add_conn_to_bundle() activates the bundle once for every conn it
installs. It displaces the old conn without a matching deactivation:

net/rxrpc/conn_client.c:rxrpc_add_conn_to_bundle() {
    ...
	old = bundle->conns[slot];
	if (old) {
		bundle->conns[slot] = NULL;
		bundle->conn_ids[slot] = 0;
		trace_rxrpc_client(old, -1, rxrpc_client_replace);
		rxrpc_put_connection(old, rxrpc_conn_put_noreuse);
	}
    ...
	rxrpc_activate_bundle(bundle);
    ...
}

The only per-conn rxrpc_deactivate_bundle() is in the in-slot branch of
rxrpc_unbundle_conn(). The new else branch copies only the ID release,
so the activation taken for the displaced conn is never dropped.

For example:

  bundle allocated                       active=1
  conn A added                           active=2
  A's call cleaned up                    active=1
  A aborted, new call finds the bundle   active=2
  A displaced by conn B                  active=3
  that call cleaned up                   active=2
  A reaped via the else branch           active=2
  B reaped in its slot                   active=1

The atomic_dec_and_lock() in rxrpc_deactivate_bundle() then never hits
zero. Doesn't that mean a non-exclusive bundle is never rb_erase()'d
from local->client_bundles, and the tree's bundle ref is never put?

That would leak the bundle along with its peer and key refs. Because
the peer holds a ref on the rxrpc_local, the local would leak too.

A remote peer can make a conn non-reusable by sending a connection
ABORT, and busy clients hit it through the ID-distance check. Could an
unprivileged user repeat this cycle and leak memory without bound?

Should the else branch, or the displacement in
rxrpc_add_conn_to_bundle(), also call rxrpc_deactivate_bundle()?

[Severity: High]
This is also a pre-existing issue and was not introduced by this
patch. Can a displaced conn still corrupt bundle->avail_chans for the
slot it no longer owns?

rxrpc_add_conn_to_bundle() displaces a non-reusable conn even while it
still has active calls. The replacement conn gets the same slot and the
same bundle_shift. When a call on the old conn later disconnects,
rxrpc_disconnect_client_call() sets the bit without checking that the
conn still owns the slot:

net/rxrpc/conn_client.c:rxrpc_disconnect_client_call() {
    ...
	/* Deactivate the channel. */
	chan->call = NULL;
	set_bit(conn->bundle_shift + channel, &conn->bundle->avail_chans);
	conn->act_chans	&= ~(1 << channel);
    ...
}

If the replacement conn B is already using that same channel, B's bit
gets set again while its channel is still busy. The next waiting call
then goes through rxrpc_activate_channels(). It takes the bit via
__ffs(avail), picks conn = bundle->conns[slot], which is B, and calls
rxrpc_activate_one_channel(B, channel). That function does:

	chan->call		= call;

Doesn't this overwrite B's live call on that channel?

When B's original call later completes, it would hit:

	if (WARN_ON(chan->call != call))
		return;

If B's original call was never exposed, chan->call_counter was not
incremented. Would the new call then get the same call_id, so that two
concurrent calls share one CID and callNumber, and replies could reach
the wrong call?

Should rxrpc_disconnect_client_call() skip the set_bit() when
bundle->conns[conn->bundle_shift / RXRPC_MAXCALLS] != conn?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222115807.289718-1-ihopenre%40gmail.com
