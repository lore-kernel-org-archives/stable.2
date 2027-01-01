Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764566;
	b=KuzKna21zETLzG0mgty/tT/yRsYDHvZ79hsBQmYVa/R3M90FNBXP0cjhI+rSTL28OZ+x
	 ZQKHh09wtvbh57Ox2HzQhemE0IRZ/w3Qmr2ftWwqBJNEgHFFpKsio8prdzHCBX33aJi2a
	 78LAgYbsIoEQkPPbtYDuorvifRQuHZE7XE55/9teLtNIuS8HKIf1LnZVVBZ0bcQ+pcWjM
	 CxCAGvnAkymJ7mj5BpzzisHxXQK6HIKlKFzwcrkWidvNyn036EuWGPoX+ZMVaHELsCf20
	 Hd9/CwSjEs10qB5kRPjmB6Tk6ywkekxS49MYZ18h3TOpUpPSdkxBoLF0E4VYtb+hEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764566;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Tyj8YQa34JURZqdSym/DnkdN9YWkuPFkaxr4mmd1pTA=;
	b=Wz5sy+5t8lTiPcU+hDTHkWCVj1Gjdz8BCPKYupJn+tGL1dfXyB0yhVTenosMKFSkV2IA
	 MsmVhoBOpF6K+etXYg5foq+tOyJ4HFUD3eexdgm+VhCNh5leLmehil9jU7DJUDDkAJQBl
	 8WsQEORuP00a+ROHINKW5ynkfLbCzmzxu574nrAw5bhDUpXa2EUb/JtcTbWwJWxkdbV/I
	 3MsaZkTnzTI3weiHLdW6qAivoZ8BNRXfTkHytSf7AH/fePt2dUSW8ZgrOTpTHDbpZwE9h
	 caOV4vbmPFt1Ns4j1HQS7yeg5kl3yOEoZneBxSDk3BSqHXd1ZQJ5l1K/HgeRAKuL0Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lswjItR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1378B606A31F;
	Fri,  1 Jan 2027 00:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lswjItR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 168391F000C4;
	Fri,  1 Jan 2027 00:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764565;
	bh=Tyj8YQa34JURZqdSym/DnkdN9YWkuPFkaxr4mmd1pTA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lswjItR+RYx5iBtIvxD95fubAKzonxnmwIXXsohJWDtbI4ClgmYIx39h8yCV8z+in
	 MR56lHiGD8ZN+d6JVTABRmhd6qQ3/l/X0QclnuvSU+C/9nnC2oBvaAVI50qOYMOEdQ
	 dJ4ICmM/UgphJk61KTIIFEY5mm6938r3DP2P4MRbJ6H7b0O9QlA928X8A3bd7I1k5l
	 nuFq0phSO7n6xRmryXiH0pcsHjqNP7z54ldFH9j04ayopEWbukIKOc0KprTQJIam0M
	 6XSub+QI6wXuQKg5j/coGabcpUsKFeyIEKqbA7oSSWfgeJUlMd/Yf3ZaQqb1km8/b9
	 cRZ1LdAAr+s1w==
Subject: Re: [PATCH net] net: qualcomm: rmnet: Queue the acknowledgment of a
 MAP command
From: netdev-bot+sashiko@kernel.org
To: kernel@phwe.de
Cc: subash.a.kasiviswanathan@oss.qualcomm.com,
 sean.tranchetti@oss.qualcomm.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Fri, 01 Jan 2027 00:49:24 +0000
Message-ID: <179876456459.2435140.6094172463627341605@kernel.org>
In-Reply-To: <20261229124837.393465-1-kernel@phwe.de>
References: <20261229124837.393465-1-kernel@phwe.de>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (2) · Low: 3 (5)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] rmnet_map_send_ack() now hands the received skb to
  dev_queue_xmit(), where the lower device's qdisc may hold it…
- [Medium] net: rmnet: missing TC_PRIO_CONTROL on ACKs in
  rmnet_map_send_ack()
- [Low] The commit message leaves out a precondition of the bug it fixes.
- [Low] rmnet_map_send_ack() scrubs some receive-path state before the
  new dev_queue_xmit() call.
- [Low] rmnet_map_send_ack() uses skb_clear_tstamp() to drop receive-path
  timing state before the new dev_queue_xmit().

Pre-existing issues:
- [Medium] No length check covers the MAP command header.
- [Medium] rmnet_map_command() dispatches only on cmd->command_name and
  never checks that cmd_type is RMNET_MAP_COMMAND_REQUEST (0).
- [Low] After this patch, rmnet_map_send_ack() clears ip_summed and the
  timestamp before re-injecting a received skb with dev_queue_xmit().
- [Low] struct rmnet_map_control_command declares `u8 cmd_type:2; u8
  reserved:6;` with no __LITTLE_ENDIAN_BITFIELD/__BIG_ENDIAN_BITFIELD…
- [Low] rmnet_map_send_ack() reuses the received MAP header and command
  in place and changes only cmd_type.
- [Low] rmnet_map_send_ack() writes cmd->cmd_type into skb data without
  making sure the data is private.
- [Low] On the non-deaggregation path, rmnet_map_ingress_handler() uses
  the result of rmnet_map_validate_packet_len() only as a boolean and…

--

net: qualcomm: rmnet: Queue the acknowledgment of a MAP command

This commit makes rmnet_map_send_ack() send the acknowledgment with
dev_queue_xmit() instead of calling ndo_start_xmit() of the lower device
directly. The direct call used the queue mapping left over from the receive
path, which could index past the queue array in tun_net_xmit(). Some receive
state is cleared and the network header is set before the skb is queued.

> rmnet_map_send_ack() passes the received skb to ndo_start_xmit() of the
> lower device. If the driver has recorded the receive queue, the queue
> mapping of the skb is still the number of this queue plus one. Drivers rely
> on the core to only pass queues that exist.

[Severity: Low]
This isn't a bug in the code, but could the commit message mention that the
problem only occurs with RMNET_FLAGS_INGRESS_DEAGGREGATION cleared?

rmnet_newlink() in rmnet_config.c enables deaggregation by default:

	u32 data_format = RMNET_FLAGS_INGRESS_DEAGGREGATION;

In that mode rmnet_map_ingress_handler() passes on a new skb from
rmnet_map_deaggregate(). It comes from alloc_skb(), so its queue_mapping is 0,
and only skb->dev is copied from the received skb.

The received skb, with its recorded queue, reaches rmnet_map_send_ack() only
through the non-deaggregating branch, which means the flag has to be cleared
through IFLA_RMNET_FLAGS first.

> diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
> index d334727e1f525..22f95807aa41d 100644
> --- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
> +++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
> @@ -52,7 +52,6 @@ static void rmnet_map_send_ack(struct sk_buff *skb,
>  {
>  	struct rmnet_map_header *map_header = (void *)skb->data;
>  	struct rmnet_map_control_command *cmd;
> -	struct net_device *dev = skb->dev;
>  
>  	if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4)
>  		skb_trim(skb,

[Severity: Low]
This is a pre-existing issue, but should rmnet_map_send_ack() trim the skb to
the length declared in the MAP header?

Without deaggregation, rmnet_map_ingress_handler() in rmnet_handlers.c uses
the validated length only as a boolean and passes on the whole skb:

	if (rmnet_map_validate_packet_len(skb, data_format))
		__rmnet_map_ingress_handler(skb, port, data_format);

rmnet_map_validate_packet_len() rejects skbs that are too short, but accepts
longer ones. The trim here only removes the size of the checksum trailer from
skb->len.

If the skb holds more data after the first MAP frame, such as further
aggregated frames, is that data sent back as part of the acknowledgment?

> @@ -64,9 +63,11 @@ static void rmnet_map_send_ack(struct sk_buff *skb,
>  	cmd = (struct rmnet_map_control_command *)(map_header + 1);
>  	cmd->cmd_type = type & 0x03;

[Severity: Medium]
This is a pre-existing issue, but can this cmd_type write in
rmnet_map_send_ack() land past the end of the packet?

rmnet_map_validate_packet_len() in rmnet_map_data.c has no minimum size for
command frames, so a 5-byte frame with MAP_CMD_FLAG and pkt_len == 1 passes
when CKSUMV4 is off. command_name is at offset 4 and in bounds, but cmd_type
is at offset 5, one byte past skb->len.

With FLOW_ENABLE or FLOW_DISABLE on a configured mux_id, the byte is then
modified outside the packet, and the 5-byte acknowledgment doesn't contain
cmd_type at all.

With deaggregation the write lands in the tailroom of the new skb, and with
CKSUMV4 it lands in the trimmed trailer. Without deaggregation, it would reach
skb_shared_info->flags if skb->tail == skb->end, and could set
SKBFL_ZEROCOPY_ENABLE there. No lower device producing that layout was found.

Would it make sense to check that skb->len covers the command header before
the command is processed?

[Severity: Low]
This is a pre-existing issue, but is cmd_type encoded correctly by
rmnet_map_send_ack() on big-endian hosts?

struct rmnet_map_control_command in rmnet_map.h has no endian guards around
the bit-fields:

	u8  cmd_type:2;
	u8  reserved:6;

rmnet.rst places the command type at bits 46-47, which are the two least
significant bits of that byte. This matches the layout on little-endian, but
on big-endian the assignment writes the two most significant bits.

[Severity: Low]
This is a pre-existing issue, but should rmnet_map_send_ack() also clear the
reserved fields before the frame is sent?

The received header and command are reused in place, and only cmd_type is
changed. The reserved bit of the MAP header and the reserved and reserved2
fields of the command go back as they were received.

rmnet.rst says:

  Reserved bits must be zero when sent and ignored when received.

[Severity: Medium]
This is a pre-existing issue, but can an acknowledgment sent by
rmnet_map_send_ack() be acknowledged again by the receiver?

rmnet_map_command() only looks at command_name and never checks that cmd_type
is RMNET_MAP_COMMAND_REQUEST. MAP_CMD_FLAG, mux_id and command_name are all
unchanged in the acknowledgment, so a peer rmnet port treats it as a new
request:

rmnet_map_command()
  rmnet_map_do_flow_control()
  rmnet_map_send_ack()
    -> peer: rmnet_map_command()
         rmnet_map_do_flow_control()
         rmnet_map_send_ack()
           -> and back again

If both ends of a veth pair have rmnet ports with
RMNET_FLAGS_INGRESS_MAP_COMMANDS and matching mux_ids, does a single
FLOW_ENABLE or FLOW_DISABLE command bounce between them indefinitely when
CKSUMV4 is off?

[Severity: Low]
This is a pre-existing issue, but can this cmd_type write in
rmnet_map_send_ack() modify data that is shared with a packet socket?

If an AF_PACKET socket is attached to the lower device, packet_rcv() clones
the skb and queues the clone. The original skb then reaches
rmnet_rx_handler(), where skb_linearize() doesn't copy an skb that is already
linear.

rmnet_map_ingress_handler() only calls pskb_expand_head() for ARPHRD_ETHER
devices. On other lower devices, such as tun in IFF_TUN mode, without
deaggregation, the data is still shared at this point.

Would the packet socket then see the modified command type instead of the
received one?

>  
> -	netif_tx_lock(dev);
> -	dev->netdev_ops->ndo_start_xmit(skb, dev);
> -	netif_tx_unlock(dev);
> +	/* The skb can still carry state from the receive path */
> +	skb->ip_summed = CHECKSUM_NONE;

[Severity: Low]
Should rmnet_map_send_ack() also clear the GSO state here?

gso_size, gso_type and gso_segs in skb_shinfo(skb) are left as they were. A
tun writer using a virtio-net header can set them on a MAP command, and
without deaggregation the same skb arrives here.

With ip_summed set to CHECKSUM_NONE, netif_needs_gso() in netdevice.h is
always true for such an skb:

	return skb_is_gso(skb) && (!skb_gso_ok(skb, features) ||
		unlikely((skb->ip_summed != CHECKSUM_PARTIAL) &&
			 (skb->ip_summed != CHECKSUM_UNNECESSARY)));

skb_mac_gso_segment() then finds no offload for ETH_P_MAP and returns
-EPROTONOSUPPORT, so validate_xmit_skb() frees the acknowledgment. It may also
be dropped earlier, in qdisc_pkt_len_segs_init(), with
SKB_DROP_REASON_SKB_BAD_GSO.

The direct ndo_start_xmit() call didn't go through these checks. Would calling
skb_gso_reset() here close this gap?

> +	skb_clear_tstamp(skb);

[Severity: Low]
Does skb_clear_tstamp() clear enough for rmnet_map_send_ack()? It keeps the
timestamp if a delivery time clock is set:

	if (skb->tstamp_type)
		return;

	skb->tstamp = 0;

A packet socket on a veth peer can set a CLOCK_MONOTONIC delivery time with
SO_TXTIME. veth forwarding keeps it, because skb_scrub_packet() uses the same
helper. Without deaggregation, the acknowledgment then inherits the delivery
time of the request.

If the lower device uses fq, fq_enqueue() takes this as the time to send. Can
the acknowledgment then be delayed, or dropped with QDISC_DROP_HORIZON_LIMIT
if the time is beyond the horizon?

Would an unconditional reset work better here, for example:

	skb_set_delivery_time(skb, 0, SKB_CLOCK_REALTIME);

> +	skb_reset_network_header(skb);
> +	dev_queue_xmit(skb);

[Severity: Medium]
Should rmnet_map_send_ack() also set skb->priority now that the
acknowledgment goes through the qdisc of the lower device?

The direct ndo_start_xmit() call bypassed the qdisc, so the priority
didn't matter there. With dev_queue_xmit(), pfifo_fast_enqueue() uses it
to select the band:

	int band = sch_default_prio2band[skb->priority & TC_PRIO_MAX];

An skb from rmnet_map_deaggregate() has priority 0, which maps to
band 1. This is the same FIFO that holds normal uplink data. ipa and
mhi_net set tx_queue_len to 1000, so with pfifo_fast the acknowledgment
can wait behind up to 1000 queued frames, each of which may be a large
MAP aggregate. If band 1 is full, the acknowledgment is dropped.

FLOW_DISABLE commands are likely to arrive when the uplink is congested,
so the acknowledgment would be delayed or lost just when flow control is
needed.

Without deaggregation, the received skb is reused and keeps whatever
priority was set on the receive path. That can also put the
acknowledgment in band 2, behind all other traffic.

Would it make sense to set this before dev_queue_xmit(), as bonding does
for LACPDUs in bond_3ad.c?

	skb->priority = TC_PRIO_CONTROL;

This maps to band 0, which has its own queue and is dequeued first. It
would also overwrite a stale priority from the receive path.

[Severity: High]
Can the socket in skb->sk be freed while the acknowledgment waits in the
qdisc? rmnet_map_send_ack() doesn't release skb->sk and skb->destructor before
calling dev_queue_xmit().

A tc ingress BPF program on the lower device can attach a socket with
bpf_sk_assign(). For SOCK_RCU_FREE sockets this takes no reference, so the
socket is only valid within the current RCU read-side section:

	skb_orphan(skb);
	skb->sk = sk;
	skb->destructor = sock_pfree;

If the program returns TC_ACT_OK and deaggregation is disabled, the same skb
gets here:

sch_handle_ingress()
rmnet_rx_handler()
  rmnet_map_ingress_handler()
    __rmnet_map_ingress_handler()
      rmnet_map_command()
        rmnet_map_send_ack()
          dev_queue_xmit()
            q->enqueue()

Before this patch, tun_net_xmit() called skb_orphan() synchronously, still
within the RCU section. Now the skb can stay in the qdisc if the queue is
stopped or a shaping qdisc delays it.

If the socket is closed and freed after a grace period, does sock_pfree() or
sk_validate_xmit_skb() then access freed memory?

skb_do_redirect() in net/core/filter.c handles the same situation:

	/* redirect may outlive rcu protection for a prefetched socket */
	if (skb_sk_is_prefetched(skb))
		skb_orphan(skb);

Separately, an skb allocated by tun with sock_alloc_send_pskb() stays charged
to the socket of the tun writer while it is queued.

Would calling skb_orphan(skb) before dev_queue_xmit() address both?

[Severity: Low]
This is a pre-existing issue, but should rmnet_bridge_handler() in
rmnet_handlers.c clear the receive state as well?

It also passes a received skb to dev_queue_xmit(), but only pushes the MAC
header and changes the device:

	if (bridge_dev) {
		skb->dev = bridge_dev;
		dev_queue_xmit(skb);
	}

With this patch, rmnet_map_send_ack() clears ip_summed and the timestamp
before dev_queue_xmit(), while the RMNET_EPMODE_BRIDGE path doesn't. No
concrete misbehavior was found for the common case of a receive timestamp in
the past, so this is mainly an inconsistency between the two paths.

>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229124837.393465-1-kernel%40phwe.de
