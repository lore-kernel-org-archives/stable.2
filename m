Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164744;
	b=llDwtefl/UBVSg6HcP5ZW7BIWvwuY20JUsNYSs+zexheJANtQdcvJpUDwx3r+P4HWT1Z
	 0rE5ftTSovbIxo6epGmeOGIAeKozge1AN5zhI0GLrshabOAw1YB1KiKIURosCmb4hSVGm
	 4AVXbSd8wA5Zjo/uC6AozS+vYF2kn0pfoUxzqsEqX0JapHS/2LaxFnh+WjjNqPAbzp+DP
	 Sta6DjitKzyRkyrR55gZgJJK8o/nLHSZG64xi76ZNcValcd/UT8hB7ZFEtk2pY99ycqGV
	 /HEGefbjCsgO6lCzUmJVAmaeBFQKjgB1FoLLkWqumwzcR29uqALC9dpPqE4z1UQhKQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
	b=Mh5ufuf3Mx2dlyZN7zGDDpoJQE9Qr7wz7R5j5GEFQ/9t4/tuGgjnLxNN/9FJJ5NSFFry
	 BHRbC2SopUEKVGJY32TiZx6hwDPVPrkJIDCerD0u8DhKIBUBezM9GS+Fae4XNbqDWMcuC
	 WFRxofvzAGRUxpo/YXo3r0TIlWBM9BK7Csgu9PdrfZbJlqbcZ/pFtU1O1fV+0C0cvy2oL
	 jncNTNE6mZNvpaHPwPSLE2M9msjiGdeAaFY6R7/06Bd6Jd4bIeXz1ZLVljIw7iw7YqyP2
	 W4MH1SOFnGyfSzdE8fN7+IAAVeiGDNWeA4QKTcTA5ioDHoVnYW32OSwlEcg7RFm/vaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3l4L8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F88606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F88606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw3l4L8f
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so14568848a12.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:39:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164742; cv=none;
        d=google.com; s=arc-20260327;
        b=QRX2KB9nMuIXaH5Hv1LT6vXfMndCsY+55x9jaq3ycC2zrpVbCZ5SoSLLdM2y9hOQMu
         57wlVOA+gd5KBhPtzTZ3IpfCKFQG4q/n2D8KCIFS0yiO02NqVQEowf/uklP8mbT2EWGD
         4LWOKiCnrB5nqC5NTEyENuPN1Qqg1Fvroe8bebPnsL8XPFgZxUr5CGJQIgQT/2F9YDiv
         oMYxRBnceAXXHOPo9yp5O9nCPX+mPt+iOcrg5M/UveQIy7OCQc58OVbg7r/e37u7SlkP
         nDnLeYd8AfkUCXFOPiND4amTeHLj2Md+kN7Jja/ZnR17VoYzUpuKuoLQpH3dIbzkA5j+
         D6xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        fh=rlgq1a+yxqqjbEzQIvveo9Y7DyG/+vnMfcYtKO6fsOw=;
        b=RydntBlk70swJy4fO3Pf6B6gfoaKYm9qF+Mn8vsrPzdoCOzV64omi/4Kc4+xoF3/1M
         64V/39xLLo4vMowPouRaPna3PxIsLDblDWmbc4Ol+I0npKysreuA5QdmP4E8astC39XI
         Le8pOt8zfVMzVpCMUKajoWuKKu7Vcc2pLzsoimXpSfkMhlFGrLhOXLYdC7wDArRubPP3
         dpDrk2yevc/jqk62C5fdhI7PxUoUcCsWjcfFBjIecq6hNS0i/lOK2XUeN9GP9pdgFtTU
         Q7FhSoY+Gi+7L2nIheaO5ROdH7TnOINE2k7K3FJLO/XoME5DtqclR87gX32JuLSpi7F0
         FirQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164742; x=1796769542; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        b=nw3l4L8fL11+HOSnIWAxn/nKzepsZdJbiMLIoAs0F46I7zJLdJwYCuw5dz5BZBEC9d
         X+Gq6+rNruUcQFMluJdu2hW+YYUqMUn/NYXTNz+qcXRnzFeaCFEzN2D4p4zjAgdjgNCe
         2mDnIMAqi2+br3hiN3c6uttE8ClpDuAcl/LdwuuDH4Ih/GrX8fWIf4WE2iIZ8bMGaYX0
         lwFeqwZa1enUL6babxt/2zAweKI7HYM1wsdeYrpO7X87ELxn1zlEtnfs9Xw0N8y+FByb
         OInbk9j+sbun3CIx1bGZsujp/4Ef5gF3SZMYW0YvdK/4iqmab/DMX27GQG1jEE6v3Few
         sn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164742; x=1796769542;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CKNSPMG8dZVnsUqOsoUs6HRwqRXCQWwXX2xZxgUnFZs=;
        b=ZrABM9Ols4hJiHz7MtgBNeukSIITlb9ZQr217s+cidks4L63gqCAsBrdPVhOzxb2Am
         i+ki/sOwGQ9kh6FghpIOiSOFUDM0wVBeXau0/URU/UMoCOf2uv3HW9TTnves2CE4d+ei
         BGmf4USu4+zhkkHUx95tBaPFNFuKgCMUDbokezK9f8Mifn36VxqeJn0R+4v/E3h9wQ86
         nwc3pAT6l9dLhPkMOkmSLDY5xLI3myUdKEg6NDHNzU+LKwTB1doKZNL0yZuyqLGQFBxk
         JdTqFYMoYvg+KZ3P++fBA2xSy1wgp9a8La26cSNudfhAcPUavpCHx2v1UzyY/bh6Mbp5
         BfHw==
X-Forwarded-Encrypted: i=1; AL+hErE8zyXMOqx6NFm5Uet3gXcbBRkLf9saEC1A4DlUshE1k6I8Y6MKQ+6RGsIZKBDlMNvHvKbOaTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C4Wxyi3qLIk+5r8TGT1ND+90NLjyVgZqJp1v3GJXxURL+kCr5
	0bHY277wHROmsBscbRNmcIOzj88aqJa2qCH3g/OewbKuH+FFHtRTmRiz4ZcpyHWVQMhMn2VIS7Y
	pQ23Q81990O5ANYRaNI3bZgPehEO2eE0=
X-Gm-Gg: AZFdTZerNdFXjLwIdEc4+E++Z1TPzCOYQrhj7UJRzXvprkwyw9GK+xmuhOtU5fIW74R
	KP0xJeksWxA2y8m7prb8gmlhquBR9oQvJXw6Ucfox/oFkWqa7tK/fooK+NdpDTV47yW260GCJu3
	7o+5WVW1Zav2jGbLwiJkNwWqqybucjkBeGF9+BhPPEf0YPnW87m9a4Or7xktQuavDJ0yuXtVODp
	pcamnd5tIlWAlhOk4+SEYG+e4NVgi9+ydGChxPvyzZXWDtv8gbB6y23C1Py8y9NtiACErHRP1DD
	usYeVle5Q8W35iWV43JejtLsnxT+ZJDSGaqWW5FNFraRktGq0Uoa41wlL9aiSpL+X+5MAYKKU7t
	PClRJguZbFActz8Um1xeo8FzegOg62lpIAGmO12gevxID6y1v6qm92oqSw6QhzsE0I0e5JHoPf6
	p74Mx1EZxEaclaFSi/Lk4r8YuXkEx8txi5FVGmmV7BQqfdfA5/3icrhYLAlzrx7bjg6yQ8zQ==
X-Received: by 2002:a05:6402:51cd:b0:6ba:3a5f:ab13 with SMTP id
 4fb4d7f45d1cf-6ba3a5fad1fmr25525224a12.7.1796164742219; Tue, 01 Dec 2026
 14:39:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 14:39:01 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: aviral srivastava <aviralyash27@gmail.com>
Date: Tue, 1 Dec 2026 14:39:01 -0800
X-Gm-Features: Aa3M54o3xPhBe9iyzOiWlkZEqjB3es8CcIdylK_xL8fbXzP6tDCwv1gNz-9HgBk
Message-ID: <CAPPYDrArg6UbAhqxqPJ--di4DK2aDmmNkeQzY-99rHv+pBFxFA@mail.gmail.com>
Subject: [PATCH net v3] udp: gro: do not match tunnel-processed and plain packets
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	aviralyash27@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

udp_gro_receive_segment() matches an incoming UDP packet against the
held packets using udp_hdr(p), while every other GRO layer compares at
p->data + off. When an inner network header was parsed for p (vxlan,
geneve, or IPIP/SIT/GRE carried over FOU/GUE), the transport header of
p points at the inner L4 header. The port check then compares the ports
of an incoming plain UDP datagram with the inner TCP/UDP ports of the
tunnelled flow, and on a match the datagram is handled as the next
segment of that flow.

This needs both packets in the same GRO bucket with the same outer
addresses (no RX hash, or an equal one), a UDP tunnel GRO socket on the
receiver, and a UDP_GRO socket on the port, rx-udp-gro-forwarding or
rx-gro-list. Plain and tunnelled TCP cannot meet this way, their outer
IP protocols differ.

Since commit e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
the datagram can be merged into the tunnelled aggregate. On v6.6.162 a
plain datagram with ordinary outer header values (same TTL, TOS and DF
as the vxlan packet) is appended to the inner TCP segment and never
reaches the UDP socket.

Since commit 4b0ebbca3e16 ("net: gro: move L3 flush checks to
tcp_gro_receive and udp_gro_receive_segment")
gro_receive_network_flush() also derives the network header of the
incoming skb from p's offsets (outer network header to inner transport
header: 70 bytes for vxlan over IPv4, more with larger inner headers)
and reads before the incoming skb's network header, out of bounds on
skbs with small headroom:

  BUG: KASAN: slab-out-of-bounds in __gro_receive_network_flush
  Read of size 1 ...
   udp_gro_receive <- udp4_gro_receive <- inet_gro_receive <- dev_gro_receive

The merge then depends on the bytes read there. When it happens with
rx-gro-list and forwarding, the datagram is forwarded as part of the
inner flow's aggregate, so netfilter rules matching the datagram itself
are not applied to it. Without a merge, the wrong comparison still
flushes the tunnelled flow on every such datagram.

When udp_gro_receive_segment() runs, NAPI_GRO_CB()->encap_mark is set
only if an inner network header was parsed for the packet, which is
also the only case where the transport header is past the first UDP
header. FOU and GUE clear encap_mark, but when they carry an L4
protocol directly the transport header and network offsets still
describe the outer headers, the same layer as for plain UDP; when they
carry IPIP, SIT or GRE the inner handler sets it again. Skip held
packets whose encap_mark differs from the incoming packet: both are 0
or both are 1 within one flow, so legitimate aggregation is unchanged.

Found by an AI code review agent (Claude) reviewing the UDP GRO code.
Confirmed with reproducers on unmodified kernels (arm64 QEMU with
KASAN, network namespaces over veth), and the fix was tested there:
- torvalds/master 4843f6873f7c, vxlan, geneve, and FOU/GUE carrying
  IPIP, SIT, GRE and vxlan: KASAN reports on every run before, none
  after; forced merge of 98% of the datagrams before, none after.
- v6.6.162 with this change backported, vxlan and geneve: 2000 of 2000
  datagrams merged before, none after; no KASAN report either way.
- Plain UDP GRO, UDP and TCP in vxlan, UDP in geneve and UDP in
  FOU/GUE + IPIP/GRE still aggregate.
Not tested: x86_64, real NICs, vxlan-gpe.

Fixes: e20cf8d3f1f7 ("udp: implement GRO for plain UDP sockets.")
Fixes: 4b0ebbca3e16 ("net: gro: move L3 flush checks to
tcp_gro_receive and udp_gro_receive_segment")
Cc: stable@vger.kernel.org
Signed-off-by: Aviral Srivastava <aviralyash27@gmail.com>
---

Notes:
    v3:
    - Condense the encap_mark comment to one line, per review.
      No functional changes.
    v2:
    - Add Fixes: e20cf8d3f1f7 and Cc: stable. The merge without the
      out-of-bounds read is reproduced on v6.6.162 (Sashiko).
    - Reword the comment and changelog on what encap_mark means with
      FOU/GUE. No functional change: FOU/GUE carrying L4 directly keep the
      transport header at the outer UDP header (Sashiko).
    - Changelog: state the preconditions, correct the netfilter sentence
      (the hooks see the aggregate, not the datagram), move discovery and
      testing into the changelog, add geneve, FOU/GUE and v6.6 results.
    - v1 reported "28 and 29" KASAN reports; that was the dmesg ring
      limit. The console logs of those runs hold 1023 and 308 reports.
    v1: https://lore.kernel.org/netdev/20261122183951.73210-1-aviralyash27@gmail.com/

    The analysis, reproducers, fix and changelog were drafted with an LLM
    coding assistant (Claude). I reviewed them before sending. Reproducers
    and logs are available on request.

 net/ipv4/udp_offload.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index b77ae2f00c62..a9368a6abde2 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -723,6 +723,12 @@ static struct sk_buff
*udp_gro_receive_segment(struct list_head *head,
 		if (!NAPI_GRO_CB(p)->same_flow)
 			continue;

+		/* Do not merge packets with different encapsulation states. */
+		if (NAPI_GRO_CB(p)->encap_mark != NAPI_GRO_CB(skb)->encap_mark) {
+			NAPI_GRO_CB(p)->same_flow = 0;
+			continue;
+		}
+
 		uh2 = udp_hdr(p);

 		/* Match ports only, as csum is always non zero */
-- 
2.55.0
