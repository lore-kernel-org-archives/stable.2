Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449711;
	b=icPunOXt4zuCJ9oHb1hoWmJRmWvsjiv+H1eBPv+bl+HyukF5KnXI41yKwHuL5NyfNeD/
	 Mk9Sce0tHMX8TARww8H6EyHQCool35y2B02TCnk2bTgevAhEXjTPhWfjBrgMKW+BJPvyu
	 AqkXPKPRh/0wmHxmIaxukRxxIPTa2rEyj0kt0ixEvG2MUAq5PoTMz/8cu+Um1VhdMFSog
	 ZDiCb+hhb50emP5fEeiWrHqCKd/rKa9b1BZTw3wz6ME6GycoG/oWUaRFl8LLKshzYnOxh
	 V1ltfpMclA37RVILjP8x01MVM/MwWtJDHP0YCyGsDBnvDGkzozBwiE4pBivIyu8TRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449711;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0nd4d7Od9gv6pc6VqsoypG9rTQoDrceoUdg7mqutZD8=;
	b=sLYxxTpC3+jBeBNRrxWlcOaKyR5jtyA/X06T0kehv+XoDJz6pWXxLQT0KSAL/zJ9AlVF
	 o+pET21Lfu0FQZaPJ2BooPXRZqRqzCGnGt/AkNnIeDSPv8howgQd0pTxTyii/effQLPEM
	 3CJRGX0ESLlkTneTJlHbQgryJYALG8WHWTvxH3R+NERPXiSGKCmH5i5bzNt8L/jRAryHL
	 ZzeKpPR/16QZOEn3CIhOwYHeJEldmGHKSbijY5Nqt3ulkz4ukL7nt6GrybUIrFXra+O9T
	 7vrc0GPR93a++5OxPfbnK3O3y+QsDQ+Dx+llp8rN2+72U2aOVxDlb34ZdS5HOrkNh2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR54xFwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B12B606A682;
	Mon, 28 Dec 2026 09:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR54xFwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E8B1F000D9;
	Mon, 28 Dec 2026 09:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449711;
	bh=0nd4d7Od9gv6pc6VqsoypG9rTQoDrceoUdg7mqutZD8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SR54xFwf6nUSEprQguTFj6+DCwpCTff1SQH+dY73OfdUGRZ1cBA/lTVQ3HhhoQjkh
	 j0/wk5PPb9QcCsn7EPbi7EzkPfx4gKmLd0wBtc7JpIjuRXEryWM7ocCgHNJWoa2riv
	 UAaz2M4FPEt/PMqU0qS2/l5yRZpVnM5RHE8zGwUx1xbMY3j1g0Wn4tlAPxBUDy8LHc
	 zsz6eut2pRN84Sqd0I5b6VCHJMSu3Psge67rlc3RWQUUot2zZ75uG1yMTH+hc5WH/B
	 uTNM1g14YhsSf1bi7dTZjFvP2aIFAvImnytRxYDBrexFKtwlcPgKV+fkrPHmWrQ1cm
	 1CmlSZpVIJaXA==
Subject:
 Re: [PATCH net] ppp: do not overwrite the frag_list of multilink fragments
From: netdev-bot+sashiko@kernel.org
To: james@jamessawyer.co.uk
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, paulus@ozlabs.org,
 qingfang.deng@linux.dev, linux-ppp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Date: Mon, 28 Dec 2026 09:21:50 +0000
Message-ID: <179844971018.179043.15342045624587635919@kernel.org>
In-Reply-To: <20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk>
References: <20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk>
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

Critical: 0 (1) · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ppp: unconditional unclone/linearize on B|E, stale, and !B MP
  frames
- [Low] ppp: skb_unclone() before skb_linearize() causes double head
  expansion

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but
  ppp_mp_reconstruct() in drivers/net/ppp/ppp_generic.c can keep using…

--

ppp: do not overwrite the frag_list of multilink fragments

ppp_mp_reconstruct() chains later multilink fragments on the frag_list of the
first one, which loses data if that skb already had a frag_list from IP
defragmentation. This patch unclones received fragments and linearizes those
that carry a frag_list in ppp_receive_mp_frame(), before they are queued.

> diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
> index bf8885314465a..4a2f31c71511c 100644
> --- a/drivers/net/ppp/ppp_generic.c
> +++ b/drivers/net/ppp/ppp_generic.c
> @@ -2703,6 +2703,13 @@ ppp_receive_mp_frame(struct ppp *ppp, struct sk_buff *skb, struct channel *pch)
>  	if (!pskb_may_pull(skb, mphdrlen + 1) || ppp->mrru == 0)
>  		goto err;		/* no good, throw it away */
>  
> +	/* ppp_mp_reconstruct() chains the following fragments on the frag_list
> +	 * of the first one: it must be empty and not shared with a clone.
> +	 */
> +	if (skb_unclone(skb, GFP_ATOMIC) ||
> +	    (skb_has_frag_list(skb) && skb_linearize(skb)))
> +		goto err;
> +

[Severity: Medium]
Does this need to run for every multilink fragment, before the sequence
number and BEbits have been decoded?

ppp_mp_reconstruct() only writes to the frag_list of the first skb, and
only when the packet has more than one fragment:

	if (head != tail) {
		struct sk_buff **fragpp = &skb_shinfo(skb)->frag_list;
		...
	} else {
		__skb_unlink(skb, list);
	}

So there seem to be several cases that now pay for an allocation and a
copy without needing it:

- Frames with both B and E set always have head == tail, so their
  frag_list is never overwritten. If the outer packet was defragmented,
  they used to be passed up without a copy and are now fully linearized.

- Stale or duplicate fragments are linearized and then freed right away
  by the seq_before(seq, ppp->nextseq) check further down in
  ppp_receive_mp_frame().

- Cloned fragments without B set and without a frag_list are only linked
  through p->next, which is not in the shared info, but they are
  uncloned anyway.

The copy can be up to 64 KB with GFP_ATOMIC, and it runs under
ppp_recv_lock(), which is shared by all channels in the bundle. If the
allocation fails, the goto err also drops B+E frames that would have
been delivered fine before this patch.

Could this be moved after the seq_before() check and limited to the
fragments that need it, for example by skipping B+E frames and only
uncloning when B is set? Fragments without B that carry their own
frag_list would end up nested below the first skb, so do those still
need to be linearized?

If doing it unconditionally is a deliberate choice to keep the fix
simple for stable, could the changelog mention the cost?

[Severity: Low]
This isn't a correctness problem, but does calling skb_unclone() before
skb_linearize() reallocate the head twice when a fragment is both cloned
and carries a frag_list?

skb_unclone() calls pskb_expand_head(skb, 0, 0, GFP_ATOMIC), which
allocates a new head, copies the old head and shared info, and takes a
reference on every frag_list member through skb_clone_fraglist().

skb_linearize() then ends up in __pskb_pull_tail(), which expands the
head again if the tailroom can't hold the non-linear data:

	if (eat > 0 || skb_cloned(skb)) {
		if (pskb_expand_head(skb, 0, eat > 0 ? eat + 128 : 0,
				     GFP_ATOMIC))
			return NULL;
	}

In that case the first allocation is thrown away and the frag_list
references just taken are dropped again, all under ppp_recv_lock().

Since __pskb_pull_tail() already handles a cloned skb in the same
pskb_expand_head() call, could the two checks be swapped?

	if ((skb_has_frag_list(skb) && skb_linearize(skb)) ||
	    skb_unclone(skb, GFP_ATOMIC))
		goto err;

After a successful skb_linearize() of a frag_list skb, skb_unclone()
has nothing left to do, and fragments without a frag_list behave as
they do now.

[Severity: Critical]
This is a pre-existing issue, but can ppp_mp_reconstruct() keep using head
after freeing it when the first skb on ppp->mrq has a sequence number before
ppp->nextseq?

head is set to the first queue entry, and the bad seq branch frees that entry
without updating head:

drivers/net/ppp/ppp_generic.c:ppp_mp_reconstruct() {
	...
	head = __skb_peek(list);
	tail = NULL;
	skb_queue_walk_safe(list, p, tmp) {
	again:
		if (seq_before(PPP_MP_CB(p)->sequence, seq)) {
			...
			__skb_unlink(p, list);
			kfree_skb(p);
			continue;
		}
	...
}

If the next fragment has the expected sequence number and has E set but not B,
head is not reassigned and this check reads the freed skb:

		if (lost == 0 && (PPP_MP_CB(p)->BEbits & E) &&
		    (PPP_MP_CB(head)->BEbits & B)) {

The comment in the bad seq branch says this can't happen, but it looks
reachable with duplicate sequence numbers. ppp_receive_mp_frame() only drops
fragments before ppp->nextseq, and ppp_mp_insert() queues a fragment with an
equal sequence number after the existing one.

For example, with two channels in the bundle:

channel A: seq 0 (B+E)     packet completes, nextseq = 1
channel B: seq 2 (E)       queued, seq 1 is missing
channel B: seq 2 (B)       duplicate, queued after the first seq 2
channel B: seq 3 (E)       queued
channel A: seq 1 (B)       queue is now 1(B) 2(E) 2(B) 3(E)

The first ppp_mp_reconstruct() call returns 1(B) + 2(E) and sets nextseq to 3.

The while loop in ppp_receive_mp_frame() then calls it again with head
pointing at the duplicate 2(B). That skb is freed as a bad seq, and 3(E) then
reaches the BEbits check above with head still pointing to the freed skb.

If the stale B bit is still visible, tail is set to 3(E) and the discard loop
runs because the sequence in head differs from nextseq:

			skb_queue_walk_safe(list, p, tmp) {
				if (p == head)
					break;
				...
				__skb_unlink(p, list);
				kfree_skb(p);
			}

Since head is no longer on the list, doesn't this free every queued skb,
including tail?

After that, these run on the freed head:

			p = skb_queue_next(list, head);
			__skb_unlink(skb, list);

The earlier __skb_unlink() set its next and prev to NULL, so would the
next->prev = prev assignment write through a NULL pointer, or through
whatever is there if the memory was reused?

Since the sequence numbers and B/E bits come from the received multilink
header, a peer with two links in the bundle appears able to trigger this.

Could head be advanced when the freed skb is head, or could ppp_mp_insert()
drop duplicate sequence numbers?

>  	/* Decode sequence number and begin/end bits */
>  	if (ppp->flags & SC_MP_SHORTSEQ) {
>  		seq = ((skb->data[2] & 0x0f) << 8) | skb->data[3];

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-ppp-mp-v1-1-87254b45932a%40jamessawyer.co.uk
