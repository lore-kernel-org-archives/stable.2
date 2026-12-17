Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520652;
	b=sXKfsDmCWGBjnhrLVqyZcAOSv1kAGB/Ms3vgZ/lboo6juJAouxJ90RshrRkU+oXNf+mF
	 w6p34ZL7Md6zd4NbsGesCAIfS4IaHoCpCYO5xDqTOmn33EoatgjjSos2RizD7K5Wz+rq6
	 U0H2lV18Y66z6/ap0J5BP6LND1lFJdPZ7ckKPz8cxoLribsbNYmiPPWOe/9QcDGew4dR5
	 Fip5I6xinKXXBD2RjN3wUUhQsnlnoyUTBDbGt/EVfpwuES31KgOcb1Z3x5+Nx64yoqvYu
	 RnLSHeEdRwEkGpYr9X52vvJ4/Rt+GRaHe7Y2HgUUVwcPxkJ4GZrLNrk9yzz/cWYKhlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hy2NzoOyor5A8d3stOVIzPe3buV+K81mnRjc9z5D7Rw=;
	b=YcVH7eSK9m0R5n8EcLhqa3wSkK2adzrcaWIx4MChXRY8X34TLR1g+n3ezlOSdFitvebc
	 JsYWTsZbYGnlkYa1iVQ3/qxI9QFjSFpxMceTnb9LwTwePzSzkXbYd0yFKzqHgdL9MED6H
	 Ua3MjFiZDW+MZ2gjV8PJ+Ov2pSgvN7uKyepC0u6JejeJmtbK91x9Um+kOoLZTsmo+KvDH
	 h5o+NuaQCndB1Uyl4nc+uONwqIjPIVVvqxp+noD83KNa0IoDwEDbA+CFfLQgtgtt4AV7J
	 AlAHYRC/wtLUgq4uGX9uX1PIUApP5+P84DIo5IlKCA0TpSCCQlFa7PxcxGmysWsiofA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfgkUXgB;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55940606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55940606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfgkUXgB
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so411802b3a.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520652; x=1798125452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hy2NzoOyor5A8d3stOVIzPe3buV+K81mnRjc9z5D7Rw=;
        b=FfgkUXgBdOLh7QPTNfko31FE7ZqycN6u1Wh4PG2pGd+ZAxK37lHU6pduwkBvaUTyWZ
         B7E1Tu+coKNIC1YUZqXrqT795R5Jyg8a7zssEVMEbubUTDQRCmwNDn+QB3E+0jhaT+TC
         f8dqvSkXICo3CUzTJY9N3ZQXVBKeVdrcfVZLGBcfGaq+PRolSqLvKpkKswhV38YrKrN5
         x1W4wfG8Ix6o7IDRua/dw4c91MD8Q57ZxSJQmQjjLQTJ2hdf+2+fUSqHasI9vJjudRqP
         V75M+JYyOBrgCFcIpK/cpPJN9tNzeAd0jiePZzymdRi9pjdllntWMQhsNrvVnZ3Tcb0+
         ztwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520652; x=1798125452;
        h=content-transfer-encoding:content-type:mime-version:subject
         :message-id:date:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hy2NzoOyor5A8d3stOVIzPe3buV+K81mnRjc9z5D7Rw=;
        b=UV3PnGhj+Zx/DXuuVjXmAG2rT9kRlNTCT4yTWQ7lu1e5/PyiZ6PBxB735Q4rFO7yIH
         vwsWFTc991QMewLmZHgyPhbNULW+TNmskYlfSmcYu5s5kS+Qp8+0U/mkPie3QrLMUFpl
         +/rSmAccqIfDtoeWjU3UovcagWkKeE/nSOqSQk9nlN/VG3Qpz92bY53ddlulrnDq8ahI
         raQJ91r8IyqMTRk/PlJQbDVKyxX+BU+wh+XmLc7sOqr6H6iFVVihysF9geRaMoET0zo5
         zr5JkR0VDFA9j39DFwcLsNnOSuEQr1gKBlc29MAd8WXxZE/rCd5+RiCjToEED79Ohk3/
         BPiA==
X-Forwarded-Encrypted: i=1; AL+hErHKewsrip3azW/gjeZ2Y2Yy5105wfR1Ax/za6A0KHrGutOEgd7WM+2QLjS/oyGn9t1zjlxKYPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHidTBfdW8htvbgdfhP7XGPpqDbYqQUiPlzTK+Z/s5H7dS7ucrf
	FGuAK6sMi/YgIm8H+aaCakLWcphIiVUn7UIsQsJH8nGktYdM/NkyLtNX
X-Gm-Gg: AZFdTZek8BxlLqVmurlB/eWnPlk6hOl+YX/Fb92QvsCup29UzKiV7GXpckUpQjd0IyH
	rJA4vL96Fno46MJGs/MfRmbxYzJKuo7ic6rQc+hDURwobX/uhITnAY0NcZXFI3Lond2bS/AK31K
	sxOI9agwLkeHd4Y6C35QfbqKXpfdFW2udHWuylzxnLowFItboF6Q6Xk05JqvBNhZviQLzSsyMA+
	LXJVJIYlw0eMePvB3CGaotUjatxnhXu3FlXJX/EKN2UrdrOZSs/OZS8wVk4LTIiNS6zIrc3ucTS
	o3kr11lyiN7nf+2dIUWdmZwtSvtdoAP1Z6lgW4T6M0gJNG77Z7pLX+wd2Ss08aNPV8/MdD2gmlJ
	Z8MMC/9UKXvoB4yI6gG9+lcoA99OnLtUTqXKkAJQ6IKXbtdR8VonS/LN6bL/9l/EIka6Hwy/cWl
	Tg93lBBhbHny4WQjDUrJXYMvISY+ymN/JFatOB1l3dQlxH6olG9oU/jCsQGn9l8Z+2HouK7fosk
	fBTZfjAtMpZ4ax+ZF8OFC65F5UuO6+sQYKZJpmk0WiI2TkrSkpu9X/OtvHoa4Ixhx/M181n1oEi
	Gyv/I8atgaqg07Nf7Rb38zBaUEKXb9/u1wBBIoXUyap8EKqKBqMzdlXh2LqvJHFPl0wqeuwJzTP
	EmO/hyOE7Pb50w6Ceman3rOan7ek8HxM=
X-Received: by 2002:a17:90b:3908:b0:3b9:461b:5f6f with SMTP id 98e67ed59e1d1-3b96ffd55f5mr1878320a91.45.1797520651390;
        Thu, 17 Dec 2026 07:17:31 -0800 (PST)
Received: from cover.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm17328004a91.15.2026.12.17.07.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:17:31 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev@vger.kernel.org,
    linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org
Cc: Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Thu, 17 Dec 2026 23:02:00 +0800
Message-ID: <cover.1797519720.git.xuyuqiabc@gmail.com>
Subject: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC
 compression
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

Hi Linux kernel maintainers,

We found an issue in net/6lowpan/iphc.c, net/6lowpan/nhc.c,
net/ieee802154/6lowpan/tx.c and net/bluetooth/6lowpan.c.  The reproducer
requires root: it needs a 6LoWPAN netdev on top of a mac802154_hwsim
radio, which is not tied to a net namespace.  Valid frames from the IPv6
stack and AF_PACKET SOCK_DGRAM keep taking the same compression path.
A frame with a missing or non-linear header falls back to the inline
nexthdr encoding or is rejected, and a transport header supplied at a
different offset is ignored in favour of the header directly after the
IPv6 header.

This bug is tracked at: https://bugtracker.nebusec.ai/f/10805

We will provide detailed information about the bug
in this email, along with a PoC to trigger it.

---- details below ----

Bug details:

lowpan_header_compress() parses the IPv6 header and then decides whether
to use NHC compression based on hdr->nexthdr.  Neither step checks that
the bytes exist inside the frame or lie in its linear area.

The NHC compress callback reads the transport header and
lowpan_nhc_do_compression() then pulls nhc->nexthdrlen bytes.  A frame
that carries only an IPv6 header, or that keeps its transport header in
a fragment, therefore has the callback read past the end of the linear
area, and the pull that follows is charged against bytes that do not
hold a transport header.

The callback also trusts skb->transport_header:
lowpan_nhc_do_compression() only set it when it equalled the network
header, and AF_PACKET can already set it through PACKET_VNET_HDR with a
csum_start near the end of the frame.  Checking only the network offset
would let udp_compress() read past the linear area.

Measured with dynamic debug on a 40-byte IPv6 frame whose nexthdr is UDP
and which carries no UDP header at all.  udp_compress() runs, logs
"UDP header: can't compress", and encodes the source port, destination
port and checksum it read past the end of the frame.  The IPHC header
for that frame is 41 bytes instead of the 35 bytes the inline nexthdr
encoding needs.

The same happens on the AF_PACKET SOCK_RAW path.  A lowpan device
reserves hard_header_len bytes, so an 80-byte raw frame with the IPv6
header at offset 40 reaches compression with a non-zero network offset,
and the transport header lands one byte past the last byte of the
frame.  An 80-byte raw frame reproduced the same "UDP header: can't
compress" line on the unpatched tree.

The fix validates the IPv6 header before it is parsed, drops the link
header ahead of a non-zero network offset so the pulls that follow start
at the IPv6 header, requires the transport header to be in the linear
area before taking the NHC path, and sets the transport header to the
position directly after the IPv6 header before calling the compress
callback.  The header is still pulled in with pskb_may_pull() before hdr
is taken; only the later linear-area test uses skb_headlen(), because a
pull at that point can move skb->head and leave hdr dangling.  Both
tests are relative to the network header, not to skb->data.  The
ieee802154 caller subtracts the dropped link header from the datagram
size it reports, so fragment header size and offsets describe the IPv6
datagram.  Both callers now propagate the compression error; on the
Bluetooth side a frame that fails compression is dropped instead of
being sent unmodified.

Farhad Alemi posted a fix for the same missing checks in September
(https://lore.kernel.org/all/CA+0ovCgMrVBnn+0d198i0th0bcr0EAwNZ=0juh1ug8DdJX5mPw@mail.gmail.com/).
It added a caller-side pull, but also pulled again inside
lowpan_nhc_check_compression(), where a pull can move skb->head under the
caller's hdr pointer, and it did not change the two callers that ignore
the error.  This patch keeps the pull in the caller that owns hdr, tests
the linear area with skb_headlen() without reallocating, and updates both
callers.  The six Fixes tags point at the commits that introduced the
missing checks, the ignored errors, and the dropped link-header
accounting: IPv6 header dereferences without a linear check in the
ieee802154 and Bluetooth code, UDP header compression reading the
transport header without a linear check, the ieee802154 and Bluetooth
callers discarding lowpan_header_compress()'s return value, and the
ieee802154 datagram size no longer subtracting the link header.

Reproducer:

  # modprobe mac802154_hwsim
  # ip link set wpan0 up ; ip link set wpan1 up
  # ip link add link wpan0 name lowpan0 type lowpan
  # ip link set lowpan0 up
  # gcc -O2 -static -o poc poc.c
  # ./poc lowpan0

  poc.c sends one 40-byte IPv6 header with nexthdr set to UDP and no
  transport header at all.  packetdrill cannot express this trigger: it
  depends on a 6LoWPAN netdev created over a simulated 802.15.4 radio.

We reproduced the behaviour on the unpatched tree and on the patched tree
in the same x86 QEMU guest (2 vCPU, 2 GiB) with CONFIG_KASAN=y, loading
mac802154_hwsim, and dynamic debug enabled for the 6lowpan and nhc_udp
modules.

Observed on the unpatched tree.  The frame enters compression with
skb->len = 40 and the transport header at network_header + 40, one byte
past the last byte of the frame.  The DBGENTRY line below comes from a
temporary print added to the test kernel, not from this patch:

  DBGENTRY len=40 data_len=0 headlen=40 th=136 nh=96
                  nexthdr = 0x11
                  dest    = 2001:db8::2
  UDP header: can't compress
  header len 41 skb 73

The final length follows from the pulls: 40 - 8 (the pull keyed on
nhc->nexthdrlen, which removes the first 8 bytes of the IPv6 header) = 32,
the pull of the 40-byte IPv6 header is a no-op because skb_pull()
returns early when len > skb->len, and pushing the 41-byte IPHC header
gives 73.

With the patch the same frame does not take the NHC path, so no
transport byte is read or pulled and the inline nexthdr encoding gives a
35-byte header:

                  nexthdr = 0x11
  header len 35 skb 35

Both lines above, and the patched raw line below, come from a kernel
built from commit 702a3867a84661386b85220a24eb45a0f0290076 (version
7.4.0-rc6-00241-g702a3867a846).  The unpatched raw line below comes from
the baseline test kernel.

The 80-byte SOCK_RAW frame reaches compression with the same IPv6 header
and network offset 40:

  unpatched:  "UDP header: can't compress", "header len 41 skb 73"
  patched:    "header len 35 skb 35", no NHC line

  The raw variant is the same program with SOCK_RAW and a 40-byte link
  header prepended to the IPv6 header.  The patched run drops the 40-byte
  link header after validating the IPv6 header, then removes the IPv6
  header and pushes the inline 35-byte header, so skb->len is 35.

Neither kernel reported a KASAN splat for these frames.  The read lands
inside the skb head allocation for these producers, so the bug is
visible through the encoded header rather than through KASAN.  The other
nexthdr blocks in the logs are unrelated IPv6 traffic on the same radio.
The trailing "Kernel panic - not syncing: Attempted to kill init" in the
logs is the test script powering the guest off, not a crash from the PoC.

------BEGIN poc.c------
#define _GNU_SOURCE

#include <arpa/inet.h>
#include <errno.h>
#include <linux/if_packet.h>
#include <linux/if_ether.h>
#include <net/if.h>
#include <netinet/ip6.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

static void die(const char *msg)
{
	perror(msg);
	exit(1);
}

int main(int argc, char **argv)
{
	const char *ifname = argc > 1 ? argv[1] : "lowpan0";
	struct sockaddr_ll addr = {
		.sll_family = AF_PACKET,
		.sll_protocol = htons(ETH_P_IPV6),
		.sll_halen = 8,
	};
	struct ip6_hdr hdr = { 0 };
	unsigned char frame[sizeof(hdr)];
	unsigned char bcast[8] = { 0xff, 0xff, 0xff, 0xff,
				   0xff, 0xff, 0xff, 0xff };
	int fd;
	ssize_t ret;

	addr.sll_ifindex = if_nametoindex(ifname);
	if (!addr.sll_ifindex) {
		fprintf(stderr, "if_nametoindex(%s) failed\n", ifname);
		return 1;
	}
	memcpy(addr.sll_addr, bcast, sizeof(bcast));

	fd = socket(AF_PACKET, SOCK_DGRAM, htons(ETH_P_IPV6));
	if (fd < 0)
		die("socket(AF_PACKET)");

	hdr.ip6_flow = htonl(6u << 28);
	hdr.ip6_plen = htons(0);
	hdr.ip6_nxt = IPPROTO_UDP;
	hdr.ip6_hlim = 64;
	if (inet_pton(AF_INET6, "2001:db8::1", &hdr.ip6_src) != 1)
		die("inet_pton(src)");
	if (inet_pton(AF_INET6, "2001:db8::2", &hdr.ip6_dst) != 1)
		die("inet_pton(dst)");

	memcpy(frame, &hdr, sizeof(frame));

	ret = sendto(fd, frame, sizeof(frame), 0,
		     (struct sockaddr *)&addr, sizeof(addr));
	if (ret < 0)
		die("sendto");

	printf("sent %zd-byte IPv6 header-only packet on %s\n", ret, ifname);
	close(fd);
	return 0;
}
------END poc.c------

Best regards,
Yuqi Xu

Yuqi Xu (1):
  6lowpan: validate the headers used by IPHC compression

 net/6lowpan/iphc.c          |   12 ++++++++++++
 net/6lowpan/nhc.c           |   21 ++++++++++++++++-----
 net/bluetooth/6lowpan.c     |    8 +++++++-
 net/ieee802154/6lowpan/tx.c |   11 +++++++++--
 4 files changed, 44 insertions(+), 8 deletions(-)

-- 
2.56.1
