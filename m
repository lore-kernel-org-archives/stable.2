Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770079;
	b=dR33XsFg18tsPaWmzlJC1hZ+44qLIN55poLvYJaRR1bEFj/9wDpK6lJ3HWOGLtk0Q7l2
	 PnX7rShfpG90OyJIT8mECX1/UQ4+w3t0pBpgy//MYy4bzFoL5RACgNSLWh0Aom5u0X8fV
	 kc4K/LjNlK1KRKJoBrJmr+SpSPuvms9BPgUC08DgL7xCWHvPiNNuk4czN40FlVvext1i1
	 8PeGiVzMn6LzuOKceB35YVBVQrGWxqki67GfDG8Q6nmh/j67IygGVZP30DZnrE4ABeM94
	 DTyM9hS034MfAhVGG1z8JejxmH5g7vtB0FQwzef/D19jm4JrvGpvWHEYanhknwq/DlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GqYdzw2j1FO7cuXUoVFIxamYNdi1aJUrfr5p5K1hUNE=;
	b=wTWwX+GHcgmJVl7KMlbRgkrRSvh8fZIKkMueJM+/+qK9/LTMyYNPpGHr5eMKFz/au4+8
	 rRUKGibRJorGvxQTR3hxOBt4zde5ReN/640fMURI1uQliBCZEaQV7e7zmSlj6y8kTQeYP
	 nESMRWoaUiBJ0itHNngemX4rA3dyiKkZDSnh0tzKierwxBESzf2m2JUnlnbssMYXC5SFE
	 7Ow2zflwcq0G6lYEJICnUvUhrZn3x83tagHMiEn3JzCluRL3etH/akcXrIVsSB2gxVR7F
	 FvmrN7Vm5507z1KYT2xl01WHlG7+2LOClL8PrTGWw/c3KhSAfwV87o9onrwPTV5OFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRkefkpP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07C0606A31F;
	Fri,  1 Jan 2027 02:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRkefkpP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970641F000CA;
	Fri,  1 Jan 2027 02:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798770079;
	bh=GqYdzw2j1FO7cuXUoVFIxamYNdi1aJUrfr5p5K1hUNE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CRkefkpPuUAXn9aR1sYP+Xo0In2v8VMNZkFaDTO+DywDPM47iAmBzwNpludsnathV
	 RfjeTtDxXUTSTReJc0JlBRSM3QEDoQmNfub0i/d9ztQBvSVYOaXhloCS9oi7hVDPo2
	 7fg+25iHKb50ZDZgzudQ+bgdz80wo/Ut8zJN2JVD/zwcmoDbGWuI8Y+XcEsoq+JMVW
	 KGLyvWCnQwjmOdSEH+A7TIk/ycM9FxshZccA4xE6cdtC91Jx1cUmla6qbf4Ivvy3WG
	 HGMkyL4eJ+kDlnDgN18A3hFE2/I7SdNpWRlLjTt5euuiusMFdpDdad4eeQGDLkvOIw
	 ojss0bwfquudA==
Subject: Re: [PATCH ipsec 2/5] xfrm: iptfs: don't keep the device of a partly
 received packet
From: netdev-bot+sashiko@kernel.org
To: sbfmt06@gmail.com
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, chopps@labn.net, ipsec@lists.linux.dev,
 netdev@vger.kernel.org, kipreyyy@gmail.com, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 02:21:18 +0000
Message-ID: <179877007813.2435140.5957801891265321299@kernel.org>
In-Reply-To: <20261229072014.142-3-sbfmt06@gmail.com>
References: <20261229072014.142-3-sbfmt06@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 (1) · High: 1 (1) · Medium: 1 (3) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The use-after-free that this patch sets out to close is still
  reachable for reassembled packets.
- [Medium] When reassembly completes, iptfs_reassem_cont() switches
  newskb->dev to the device of the last outer packet but leaves…

Pre-existing issues:
- [Critical] This problem wasn't introduced by this patch, but the runt
  branch that the patch edits delivers an skb whose MAC header was never…
- [High] This problem wasn't introduced by this patch, but the reassembly
  state is not serialized when two CPUs process payloads for the same…
- [Medium] This problem wasn't introduced by this patch, but
  iptfs_reassem_cont() checks the wrong byte when it handles a zero…
- [Medium] This problem wasn't introduced by this patch, but
  iptfs_reassem_cont() drops a valid partial packet when a continuation…
- [Medium] This problem wasn't introduced by this patch, but completing
  or aborting a reassembly can leave packets in the reorder window with…

--

xfrm: iptfs: don't keep the device of a partly received packet

This commit clears skb->dev while a partly received inner packet waits in
xtfs->ra_newskb, since nothing holds a reference on that device. When
reassembly completes, the inner packet is given the device that the last
piece was received on.

Link: https://ratatoskr.run/netdev/2026/12/18182382 [1]

> diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
> index b621d61884640..85f4ab6182115 100644
> --- a/net/xfrm/xfrm_iptfs.c
> +++ b/net/xfrm/xfrm_iptfs.c
> @@ -862,6 +862,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
>  			XFRM_INC_STATS(xs_net(xtfs->x), LINUX_MIB_XFRMINERROR);
>  			goto abandon;
>  		}
> +		newskb->dev = NULL;

[Severity: Critical]
This is a pre-existing issue, but can the skb allocated in this runt branch
of iptfs_reassem_cont() be delivered with a MAC header that was never set?

newskb comes from iptfs_alloc_skb(), which leaves mac_header at its initial
0xFFFF value. __input_process_payload() rebuilds the MAC header for the skbs
it creates, but neither this branch nor the completion block does.

If the completed packet is received on a device with header_ops (Ethernet or
veth, for example) while a SOCK_RAW packet socket is listening,
net/packet/af_packet.c:packet_rcv() does:

	if (sk->sk_type != SOCK_DGRAM)
		skb_push(skb, skb->data - skb_mac_header(skb));

The difference is negative and becomes a huge unsigned length, so wouldn't
skb_push() end up in skb_under_panic()? tpacket_rcv() has the same
expression.

gro_list_prepare() in net/core/gro.c could also read at skb->head + 65535
when another packet with the same hash is on the GRO list.

The trigger is a peer that ends an IPTFS payload with fewer than 4 (IPv4) or
6 (IPv6) bytes of an inner packet and sends the rest in the next payload.
This was found by reading the code and has not been reproduced.

>  		xtfs->ra_newskb = newskb;
>  
>  		/* Copy the runt data into the buffer, but leave data

[Severity: Medium]
This isn't a bug introduced by this patch, but is the padding test earlier in
iptfs_reassem_cont() looking at the right byte?

	if (blkoff == 0) {
		if ((*skb->data & 0xF0) != 0) {
			...
			goto abandon;
		}
		...
		xtfs->ra_wantseq++;
		/* will end parsing */
		return data + remaining;
	}

iptfs_input_ordered() only advances its local data offset, so skb->data still
points at the IPTFS header. That byte is the subtype, which has already been
checked to be 0 or 1, so its high nibble is always zero.

If the expected sequence arrives with blkoff == 0 and a real IPv4 or IPv6
packet at the start of the payload, is the whole payload skipped as padding
while the obsolete reassembly state is kept?

Should the test read the byte at offset data instead?

[Severity: Medium]
This is a pre-existing issue, but can iptfs_reassem_cont() drop a valid
partial packet when a continuation payload ends exactly at the end of the
inner IP header?

In that case the header copy succeeds and leaves remaining == 0, so copylen
becomes 0. The copy path still calls:

	if (skb_copy_seq_read(st, data, skb_put(newskb, copylen),
			      copylen)) {

with data equal to the end of the source skb. skb_copy_seq_read() in
net/core/skbuff.c calls skb_seq_read() before looking at the length:

	sqlen = skb_seq_read(offset, &data, st);
	if (sqlen == 0)
		return -EINVAL;

skb_seq_read() returns 0 at the upper offset, so iptfs_reassem_cont() takes
the abandon path. The inner packet is then freed and counted as a buffer
error, whether it was a header-only packet that is now complete or one still
waiting for its payload.

Could the copy be skipped when copylen is 0?

> @@ -956,6 +957,7 @@ static u32 iptfs_reassem_cont(struct xfrm_iptfs_data *xtfs, u64 seq,
>  	} else {
>  		/* We are done with packet reassembly! */
>  		iptfs_reassem_done(xtfs);

[Severity: Medium]
This isn't a bug introduced by this patch, but can completing or aborting a
reassembly leave packets in the reorder window with no drop timer?

drop_timer is shared by reassembly and the reorder window, and
__iptfs_reassem_done() cancels it without checking xtfs->w_savedlen:

	/* We don't care if it works locking takes care of things */
	hrtimer_try_to_cancel(&xtfs->drop_timer);

For example:

  seq 1 starts a partial packet and arms the timer
  seq 4 is saved while seq 2 is wanted, timer already queued
  seq 2 completes the inner packet and cancels the timer
  seq 3 is lost
  seq 5 is saved, but the timer is not armed

For seq 5, iptfs_set_window_drop_times() stops at the slot occupied by seq 4,
so index never reaches -1 and hrtimer_start() is not called:

	if (index == -1 && !hrtimer_is_queued(&xtfs->drop_timer))

The saved packets then stay until seq 3 arrives, the window overflows, or a
new partial packet arms the timer. This also extends how long their
unreferenced skb->dev pointers are kept.

> +		newskb->dev = skb->dev;

[Severity: High]
Can skb->dev already be stale when iptfs_reassem_cont() copies it here?

skb is the outer packet carrying the last piece, and it may itself have
waited in the reorder window. __reorder_future_fits() and
__reorder_future_shifts() both save it with skb->dev intact and no reference
held:

	xtfs->w_saved[index].skb = inskb;

For example:

  seq N   (first piece)  arrives on device A
  seq N+2 (last piece)   arrives on device B, saved in w_saved[]
  device B is deleted
  seq N+1 (middle piece) arrives on device A and releases N+2

iptfs_input() or iptfs_drop_timer() then passes the saved skb down this path:

  iptfs_input_ordered()
    iptfs_reassem_cont()
      newskb->dev = skb->dev;      <- freed device B
    __input_process_payload()
      xfrm_input(newskb, 0, 0, -2)
        dev_net(skb->dev)          <- use-after-free

gro_cells_receive() would then use the same pointer again.

Before this patch the inner packet kept device A in this ordering. Does the
new assignment make a case that was previously safe use the freed device?

The commit message says the reorder window patch [1] is still needed, but
nothing in this series provides that protection. Could [1] be made a
prerequisite that keeps skb->dev valid until iptfs_input_ordered() and the
nested xfrm_input() finish, or could the device be taken from a packet known
to be live?

[Severity: Medium]
Does the MAC header still match the device after this assignment in
iptfs_reassem_cont()?

Only newskb->dev changes here. mac_header, mac_len and the MAC header bytes
stay as __input_process_payload() built them from the first outer packet:

	skb_set_mac_header(skb, -first_skb->mac_len);
	memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);

iptfs_complete_inner_skb() resets the network and transport headers, but not
the MAC header.

If the first piece arrives on a headerless device (tun or raw-IP wwan) and
the last piece on Ethernet, the skb is delivered on the Ethernet device with
mac_header at the start of the inner IP header.

packet_rcv() in net/packet/af_packet.c would then give a SOCK_RAW socket a
frame with no Ethernet header, and eth_header_parse() would report inner IP
bytes as the source MAC address. In the reverse order, a headerless device
sees a packet with a 14-byte MAC header.

Before this patch the device and the MAC header both came from the first
packet. Should the MAC header be rebuilt or reset when the device is
switched?

>  		iptfs_complete_inner_skb(xtfs->x, newskb);
>  		list_add_tail(&newskb->list, list);
>  	}
> @@ -1185,7 +1187,10 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
>  		data += capturelen;
>  
>  		if (skb->len < iplen) {
> -			/* Start reassembly */
> +			/* Start reassembly. The device may go away before the
> +			 * rest arrives, use the one that the rest arrives on.
> +			 */
> +			skb->dev = NULL;
>  			spin_lock(&xtfs->drop_lock);
>  
>  			xtfs->ra_newskb = skb;

[Severity: High]
This is a pre-existing issue, but can this assignment in
__input_process_payload() leak an skb when two CPUs process payloads for the
same SA?

xfrm_input() drops x->lock before xfrm_inner_mode_input(), and iptfs_input()
holds drop_lock only while it pulls ordered skbs out of the window.
Consecutive sequences can then run iptfs_input_ordered() in parallel, and the
drop timer can also run it in parallel with receive.

If both payloads end with a partial inner packet:

CPU0 (seq N)                          CPU1 (seq N+1)
iptfs_input()
  __reorder_this() advances w_wantseq
  spin_unlock(&xtfs->drop_lock)
                                      iptfs_input()
                                        iptfs_input_ordered()
                                          xtfs->ra_newskb = P2
  iptfs_input_ordered()
    xtfs->ra_newskb = P1

The old value is neither checked nor freed, so is P2 leaked here together
with its dst and secpath references? ra_wantseq can also move backwards.

In addition, iptfs_input_save_runt() writes the runt state with no lock held:

	memcpy(xtfs->ra_runt, buf, len);

	xtfs->ra_runtlen = len;
	xtfs->ra_wantseq = seq + 1;

iptfs_reassem_cont() reads and modifies the same fields under drop_lock. Can
it see a mix of old and new values?

This race was found by reading the code and has not been reproduced.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229072014.142-1-sbfmt06%40gmail.com
