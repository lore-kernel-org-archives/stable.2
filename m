Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620676;
	b=PK+m4XT41D/eY5BYlJkOKRzVaBTmI52dEv54ikzjcxNvZTIK5px95f8dA7vdqPibNYHC
	 q2/lcHQB4Xj8/fSvGnlL9v4zh0gEjCCCpqEYvvM65I12vQQSeCZzo6Z0Fc+frgAJbg9aW
	 tm3KWIzzsEduSzcZuQMiR9k/SZH7AZNgkwu4SeAPbMrcgg4PUK478nBV+YsqcFZkGsSxU
	 n8ajv8r4J+33SLHkiT9tMOiDltJk8gZIYNswxeFQDvfJrMhjznNbyMh48eziCl0pj6i1D
	 ggzNMq+Zyxec2n4vHlSaA8UGUgq0nIXgZt9sYZTgD0U4Z8pUaTF/6KyMljFRWqv15Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
	b=IoxcZf6QOFtRt8LiPgYmFvhuRi3mbBJQBJe8TtcFOkaQ2V83nkMqe7qABMtx1vz+Wm0w
	 lKrNhY512KXg1I1tJ3NptfUPVMPTrPW9rOqi7xJ2H1b7hHEJkh5g1B033dt1FzZGAPW8j
	 sEUPILGurMIaoOP03V3PcPdkj1HyKZF/HCXZGN+YLYo9Peu4ltiRjwhrPURNOnk8KDSR7
	 mVI06k8J2PteTLckjJXQapjsPRFihziWqYUJRGjH34z11/x/XT00uA1rdrjR5bHLlyFo1
	 zMKqtyBrUtdewGiPatFwn/lo0EJcBGqnTm6Kzf0BB5w4toN8YFTICfj3RHwWPjxhe2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVsJZmpj;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65DC606A690
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65DC606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVsJZmpj
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so3405003a12.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620674; x=1798225474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=HVsJZmpjgWSnHu95470P57yBOTNuQEkAtxXS84u+tZ016FWyz7hvuB+LYKfQlaRxzA
         oCiKX+yJIYHQvZj/OoGOsOgqCfysRrHYN80Rh7bJ5yQnUyAByjhJAQnigMYmMYonBLed
         BXHbbFXaEKiyYLnGH6YKKFkdzkyfPoUZJr6HFSWzbyyj5CiZi97s8O+SAL1I9EQlxnqE
         sBoA1YDQ/l1hImQDDeqitoUqP4+QgSq5Vjcj0Gi2aikanx3r9Ct+oagpy5yzA7fAhA1/
         kK0sA+DeNKhwXjZMBbMlJQinA0bdJt7s2QGuFKcp5FJTTZWo8Msrsc3b+syy8FyLYXVD
         N4WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620674; x=1798225474;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=za8gmA8+PNv3oAOOAj1kkP6GZlROWj8KTM6TKPr0H6w=;
        b=Vn1w6RrMh+g1HLl/6E3CPUEWTngauHSeB2eYJMA5ZzxZHCa6NsbAvlxJU7V6yttKxU
         61W0XFGhvyDTHCdcl6WqeylZ9sBr96oEWDbZxLN72j94tAJi8s+JpKMdE1AFn4fg5uNG
         bu105QqS4z/5VwziVt6bsf1dQZb+Tek3mqlVm5tpb3DO6AGZwElRVPjcYPTOdYTiPqHG
         DCCry8Tpx0l36TiwwSlxo0DeJM6ffre4+Xxs5bTt0Hk+FP4ISR9UCRy5ufVVLmm7vWoZ
         vE6BeoOvNtUtzfm2HnyZFvLjDAgwg9rtx9jAeEE3MXe+n00X3yu0GYBDL5XlvTAAI+MK
         5QFQ==
X-Forwarded-Encrypted: i=1; AL+hErE7YKwrAbi4ATZJanvhNenZH9homiGlC1jz4IJFp/g3ZQzX2htap9Lzz7Iok1XQF/mgVWcgcKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4WDjs6Xmdfvcq7X3YwM9Xoer88OMWuMb1WKyNVbN4ZHVaFVbC
	Gs0q8pHQVPfibCLkRiD3be5FlrcVzzmLjDUnnt5KTF12blraRhPFNnSj
X-Gm-Gg: AZFdTZctsEYl166wBnz9KSevIWH57wGQSNRBCj+fBgIoKXhk2lmoE95CU4otaECchNx
	RZT5yp+vqbhCxD9LSdgVlE5tjwMWBLdKDCh3yaQ6McLUUx8BBjYScRm1zlQVSSDyRG0jNims4QL
	g+eDSQQfQJ1GYvC/PqIU3Zi72cReMmzwvvAg48ij2qjXWaoGE88OFWHN0EX7piYrXKvTIgOg6w0
	dw0U6pgtUx+M1696anMr3OZcYaMJqOaX8E42GpA4EycanS1eMhZeG96j9DaGSihnnYejd7VjZSE
	Gv91gZl2WvWjlW9pl0Eg8tL8kaWPOrcORKeGuxZGk9IVXIVMuc+UBggbAvtiV9j3sgdvSSnFcH9
	EdcUtxP9YjtU01m9TPStvCnRZZGh9AVdJCuxsEgZD/6lkVg/o67ksLTL6cCjwSmUbPY1SMAAQX4
	+RDOBRZNvrREUTqCM7uSJ89VVY2FPYUuTKxlaKsLra0cQuhjif+euCKJuou9IvN1oQzngKeb9KS
	+TRmaK7SenmLrekndiq9PvzpNt9td5zvOC4+XZnwiyamvzQK50oJpBejLHWfM1DnnemgRp1qCUW
	+MFxmg+Su9q0b3jTlttJi4wIKOVIr7HhUotQw9MlxRBQKJzt8Vl57MRa520hz5v0lvNUkKRzlqL
	9g/O8j1oRxD5cwRUHhjo+ZeqsuJ1uYee2kDNT
X-Received: by 2002:a05:6402:1e88:b0:6b7:d22b:c3ed with SMTP id 4fb4d7f45d1cf-6ccb0133cbemr2015845a12.27.1797620674020;
        Fri, 18 Dec 2026 11:04:34 -0800 (PST)
Received: from maven.tailfd215.ts.net (2e09bc65.bb.online.no. [46.9.188.101])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650e85sm4066146a12.6.2026.12.18.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:04:33 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B8rnar=20Snoksrud?= <snoksrud@gmail.com>
To: alexander.duyck@gmail.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	horms@kernel.org,
	kernel-team@meta.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	tactii@gmail.com,
	willemb@google.com,
	joshwash@google.com,
	hramamurthy@google.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [REGRESSION] gve HW-GRO packets dropped when forwarded, since "net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist"
Date: Fri, 18 Dec 2026 20:04:25 +0100
Message-ID: <20261218190426.4108813-1-snoksrud@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
References: <179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Regression report for
https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa

Since 6.18.66, TCP traffic that a GCE host forwards from its gVNIC (gve)
into a bridge is mostly dropped while hardware GRO is on. Downloads in
guests behind the host stall; the host's own traffic is unaffected.
Reverting fdca4b030c78 ("net: Segment CHECKSUM_UNNECESSARY GSO skbs
other than fraglist"), 90428ca0f2c7 in 6.18.y, on top of 6.18.68 fixes
it.

Setup: one GCE c4-highcpu-2 VM, gve in DQO RDA queue format,
rx-gro-hw on (the default). It booted two kernels built from the same
6.18.68 source and config; the only difference is that the second one
has 90428ca0f2c7 reverted. The host routes into a bridge with an IPv4
address, a veth into a netns is a bridge port, and egress is
MASQUERADEd out eth0. The script below sets this up and downloads a
154 MB file over HTTPS in the netns.

kernel           gro-hw  download         br tx   br drops
6.18.68          on      stalled, 0.4 MB  ~120    14-19
6.18.68          off     1.2-1.9 s        ~38k    0
6.18.68 -revert  on      0.9-1.3 s        ~9.5k   0
6.18.68 -revert  off     0.4-0.6 s        18-33k  0

(download: 154 MB, 90 s limit, two runs each; br: bridge tx_packets
and tx_dropped deltas; -revert: 6.18.68 with only 90428ca0f2c7
reverted)

I have not tried mainline. On our staging hosts, where we first saw
this (c4-highcpu-8, also gve DQO), 6.18.64 was fine and 6.18.68 is not.
There the drops are tx_dropped on the bridge device, with none on the
veth port behind it, and a skb:kfree_skb trace puts them in
validate_xmit_skb with reason NOT_SPECIFIED.

gve's RSC path matches what the patch now resegments:
gve_rx_skb_csum() sets CHECKSUM_UNNECESSARY, and gve_rx_complete_rsc()
sets gso_type SKB_GSO_TCPV4/6 and gso_size but leaves gso_segs at 0.
The commit message says IP forwarding and bridging turn LRO off, but
they leave NETIF_F_GRO_HW on, so these aggregates do reach a forwarding
transmit path. With the revert they pass through the bridge unsegmented,
as before (the lower tx packet count above). I have not worked out why
the software segmentation of them fails, so whether the fix belongs in
gve or in the core I'll leave to you. As a workaround we turn rx-gro-hw
off on these hosts.

#regzbot introduced: 90428ca0f2c7

Reproducer (run as root on a gve host; eth0 is the gve uplink):

#!/usr/bin/env bash
# Usage: repro.sh [URL]   (root; eth0 is the gve uplink)
set -uo pipefail
URL=${1:-https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.18.tar.xz}
HOST=$(echo "$URL" | sed -E 's#https://([^/]+)/.*#\1#')
NAT="-s 10.99.0.0/30 -o eth0 -j MASQUERADE"
cleanup() {
  ip netns del gvr 2>/dev/null
  ip link del br-gvr 2>/dev/null
  iptables -w -t nat -D POSTROUTING $NAT 2>/dev/null
  iptables -w -D FORWARD -i br-gvr -j ACCEPT 2>/dev/null
  iptables -w -D FORWARD -o br-gvr -j ACCEPT 2>/dev/null
}
cleanup
sysctl -qw net.ipv4.ip_forward=1
ip link add br-gvr type bridge
ip addr add 10.99.0.1/30 dev br-gvr
ip link set br-gvr up
ip netns add gvr
ip link add vh-gvr type veth peer name vg netns gvr
ip link set vh-gvr master br-gvr up
ip -n gvr addr add 10.99.0.2/30 dev vg
ip -n gvr link set vg up
ip -n gvr link set lo up
ip -n gvr route add default via 10.99.0.1
iptables -w -t nat -A POSTROUTING $NAT
iptables -w -I FORWARD 1 -i br-gvr -j ACCEPT
iptables -w -I FORWARD 1 -o br-gvr -j ACCEPT
IP=$(getent ahostsv4 "$HOST" | awk 'NR==1{print $1}')
S=/sys/class/net/br-gvr/statistics
d0=$(cat $S/tx_dropped); p0=$(cat $S/tx_packets)
FMT='%{http_code} bytes=%{size_download} secs=%{time_total}'
res=$(ip netns exec gvr curl -s -o /dev/null --max-time 90 \
        --resolve "$HOST:443:$IP" -w "$FMT" "$URL" \
      || echo "curl-exit=$?")
d1=$(cat $S/tx_dropped); p1=$(cat $S/tx_packets)
gro=$(ethtool -k eth0 | awk '/^rx-gro-hw/{print $2}')
echo "kernel=$(uname -r) rx-gro-hw=$gro $res"
echo "bridge_tx=$((p1-p0)) bridge_tx_dropped=$((d1-d0))"
cleanup

Thanks,
Bjørnar
