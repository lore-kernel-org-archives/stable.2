Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090066;
	b=wiu14XCbOfGv/TGLqdZXnf3f33clC/MN5P9sYJpg20CFbRIyYS/It81uZkaXrlTXM0UY
	 VdbQdcrTBMayyucuWDIKWN5cs2VwO4okRSeT4R8g5nhNIhFuKOATpZuYRjblDboq+Ztk1
	 f4iOdPwzhKtxYA/4eUhHpXJYh+XsEKlYKyumlCHHVTFPxdLhsR9dgSGfX70qoJISi96lU
	 2BQprMHYJgL25Sy9QyxfsYAXpmOZaQxV1Xzb271/3T/qoFjH/DX48T+2FtZSs4ae42zpP
	 rMzyo6du4UT1hYAkMEKl1cNt7HUtyCmWXFsTv0yL5ooyC+tYFI0d8qnQaFLJ65YPmCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
	b=Vc9SZ0GutRx6+4bRwuSJtxW1rqbEiSEJYb6wJ4s4MWdkrF20KeQ9RbT5Gkt8WvFKtPB/
	 7wWQDwBIXI0VccGNAXe8ccqUoi+3eddEIp/z4CuIoqW3MUpG5nPhP+S8Dn+aJDhFKjRZr
	 Jtc29b0jshFmynXZRvIJE5dUIK6/RzM6abRgVBmwe4j68TWfTtAM6LeokGNBpqdqUbpn/
	 tXo+HjdpCfkQdFREA9FCb1FvdNReb7E4ZuXDljSI+i/1S+r5GH3vic+w2FeLvw32IERt9
	 8/DAGR5MC7cBbGvNYTri8/8YSNbhmEOu8g5ax6KqQi0RsFKoKHbUdAWb2PgSI3GkghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TA+uHM0c;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F04606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TA+uHM0c
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso983241a91.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 07:41:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797090065; x=1797694865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
        b=TA+uHM0cMJIaqXpnRCuH/2n4xGpZp3+hZJYeTIxkaIFWl1MzZbB9pVSE0ozbTQSgMw
         fmErU4gWl4pqeEQGKr5iP5XIoDNcVgt+rvTiWW8MjgQL7nAdhrjcECIin96nCq4ztQz8
         Dz7+j0pb4e8rHFHM7LOOD+0k08j++mcJ3DrMhz0X11CXCOPWJrDNOykwOa+uC2ASS+4z
         K7iJreuRC6L0oth3QTIWBRu91lCS9Uvwwulr+ALb7zb8FWqb8rD1BWkH2A+4LVErejQs
         VvKHoq/NLo1vPGO9IPBdUyxCNEVduhCQq66mrdUTy1UhWYwV8DUVpwhcW6ZYs+Z6MMtP
         EW6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090065; x=1797694865;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6x34gLDRRSfU7xFPwGiwhyiIIpOCIWHbEA16r7MTzI=;
        b=WVcoGbjUxxSfzVbDcReZttTYNXqwmYpLJ/s7vyCj3Y4HN3CjgTr2h7kyHkCOE7hRkG
         vBfG8zbwjCvRWyXhfVw48pRWxrhn6g7YunsYk1u3URJ3QDowac6H4GLsiKNvB61KbN/P
         9mLRuXueFCPK3cI68z1n41DA2AVSNPsp8jFeH1SNo9oWeyYKq879UtBT81FbfzO+TBmm
         IhIzlUnhISEmT9RU20v/mx1xtAZTTdXpeuvd/scyX4MPajzTtpeGmqw42blvmTlJ/qhJ
         kXlhyRQEG6OXh7Re1bcukDTQ9QqxPyz2P4eUN+pItylxHk5o7rTHQLjoKpXNwpKe4gAl
         XHEQ==
X-Forwarded-Encrypted: i=1; AL+hErFdJeUc4S418V0Vo0Agp1MtUn71YYxV3QBOTFc65mgWDbLlwrt3B7cXE5Y8xqgtoO5wIZr9X2A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEVld5d06oS6H8xpqMTjEzcbW5M4H0gvzEWD/cUJYZDyfIqRei
	ogFgqgx3OcsYGosTNjtYVOJQ5zHpN6mPqf0ysYcWXkJFHZnMrGkl02O+
X-Gm-Gg: AZFdTZdQcQySqh2LeIF3HKRfHJALRXWDz4GBgLEDHkQJiHZFMey1wCWELr+bE+y2hUd
	QKOPGsRcwvOE3fenRo/uBOTZdCgKqW7GInHNQpW/SXx25QEGGpsb3eMuxfUzjXF23xRYZrZDJuC
	63LfTxZKsEMjc2lwzHjrEhiky0wtkUqAOXlzGe4A6cVB1Tg0zLi5BLKNPfQ9jgWSdl3XY1o+Jog
	/F8O5Nh0k0lfiWF9mJ1ETU4KRq8xCDLGsdgx9kdN/1QbxtTbvU+vvNVD+qZWA0lczFIhJjJmpxZ
	aQKm3uPdUyrAqUci25IL15h4XbWInTyHxbXLv64Kx9L5kmEzY/tKnwa/qbmoRMGqQhHH3Q89x7t
	ycZ0M3+P06iQK6l/J9tzDyVieuK3O0MmMnlLPw2LfXeCS/d+d0iofJ7QMeQU5CQpgJxBIZI039w
	XLVGFHbcgrVh6IlZX0HFj4PXs+4Jtg1Sfm6kRysURNtWt0gYDzbiBs6EEtcFE1Rz/+GAwSvyZoe
	FazbMXMlqLR0P05cPjTIPaVuL9bxwgGlJaN4IkqnuDtxJnECU2l3XCWYXewcZHxDL7y+9A4IdV9
	+6MHQuM9mRLe25N9jyiijma053++yyY0
X-Received: by 2002:a17:90b:2d07:b0:3b0:a3eb:75a0 with SMTP id 98e67ed59e1d1-3b8ea00e7efmr868632a91.23.1797090065276;
        Sat, 12 Dec 2026 07:41:05 -0800 (PST)
Received: from ssy-wujie15pro ([43.108.12.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8796238a91.5.2026.12.12.07.41.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:41:04 -0800 (PST)
From: SiyunaSun <a879650736@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	SiyunaSun <a879650736@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] udp: gso: preserve outer pseudo-header checksum for non-partial GSO segments
Date: Sat, 12 Dec 2026 23:40:45 +0800
Message-ID: <20261212154045.56798-1-a879650736@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Cross-host TCP performance tests over Geneve showed low throughput.
In the test setup, a veth pair connected the gateway network namespace
to the host routing stack.
The receiver dropped packets with UDP_CSUM. Packet captures showed
that their inner TCP checksums were valid and their outer UDP
checksums were incorrect.
Tracing on the sender showed that the outer checksum was already wrong
when the second round of software segmentation returned on the bond
slave, before the driver received the packet.

Software segmentation of a UDP tunnel packet with a frag_list can
return segments that are still GSO without setting SKB_GSO_PARTIAL.
If an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment()
sets encapsulation and calls gso_make_checksum() for the outer UDP
header. This overwrites the pseudo-header sum that a second round of
software segmentation needs to adjust for the new segment length.

In the software checksum path, keep the pseudo-header sum when the
segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize
the outer CHECKSUM_PARTIAL metadata when the device can offload the
outer checksum and the inner checksum does not require encapsulation.
This also covers remote checksum offload, which clears ip_summed after
inner segmentation.

On a veth/bond/Geneve setup, receiver-side verification found 1643
bad outer UDP checksums in 1997 packets on the unpatched kernel. All
1997 passed on the updated kernel. A separate in-kernel test with a
controlled inner segmentation callback confirmed that a non-partial
GSO child with remote checksum offload retained the pseudo-header sum
and had csum_start and csum_offset set for outer UDP. An IPv4 VXLAN
remote checksum offload transfer also delivered 1 MiB intact.

On the d712527-based kernel used for testing, all 1995 packets
checked in a repeat Geneve run had valid outer checksums. The
udpgso.sh, udpgro_frglist.sh and udpgro_fwd.sh networking selftests
passed on the same kernel.

With GCC 16.2.1 on x86-64, W=1 C=1 allmodconfig and allyesconfig
builds completed successfully on both the d712527 parent and patched
trees using identical configs. The patch introduced no new diagnostics
in either configuration. In allmodconfig, five existing sparse
diagnostics moved with the changed lines. These builds and runtime tests
were completed before rebasing onto 035e85510185; they have not yet been
rerun on that newer base.

Codex assisted with analysis, patch drafting, and test execution.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Signed-off-by: SiyunaSun <a879650736@gmail.com>
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 243bd75302..49324cd4d0 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,9 @@ static struct sk_buff *__skb_udp_tunnel_segment(struct sk_buff *skb,
 				       (__force __wsum)htonl(len)));
 
 		if (skb->encapsulation || !offload_csum) {
-			uh->check = gso_make_checksum(skb, ~uh->check);
+			/* Keep the pseudo-header sum for the next segmentation. */
+			if (!skb_is_gso(skb) || gso_partial)
+				uh->check = gso_make_checksum(skb, ~uh->check);
 			if (uh->check == 0)
 				uh->check = CSUM_MANGLED_0;
 		} else {

base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
