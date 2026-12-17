Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477229;
	b=KL+noSfyKOa7qW04fw0xUuDWe6TJWGWBGVmlQal9GyFq8udrrMZPDZcq0clVOW2E6MDZ
	 OoyFIiGzI6RmS2C1Itw77NLMBYtBZgyaRe5tcFe9KbCRMCehNwBI/9jjW/Rpn/nq2OxI3
	 NzpuvxSpZpY0k5Mpveq3PteFGxfm52QRQ27lC/09GJBJDIi7+97VHN4Yx9mRUe5V2KPGx
	 7d69NgFEan4HQNyOc7N9Rh/MJy5VlAwhDbmfUj8PkAt/cYfuov2spkYRG7VZYoaElDMG6
	 FlebzLB6g3SZ6E76Bin3IX2rd2gH4QJVPz/irjIB49xcANy6YF8Sw3qtUz+yhBX09hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
	b=WiucGtbMVos5YnT9OfO5eQASlJgBp+GqKO3LWLugJZ0LVSspky5fA4GQpkOnoa+/H0KE
	 dV1hmpoTywPjVYz0vCMmIuKn6FqHd5JLsVyvflqZxaPDcsR1f9H5cENNvnSlNdIBwlfjP
	 cD0Vce/0AJOk8rDuQxnPttD3dHQRG4dyG3fYOFsm8U9k6I/447Au11tAZohDk6+kT+Sem
	 EjvJ/OMpi5gXSTfivvMz8dwUCysoUy0X4BWvT8HTZbkmL++8vCoO22Xe1rs7/e6BoHdwi
	 Hgma9QRjePZhfQ0ePq8qFvmVsfu4nelTvVGYqJC4kEisIu+XzvFRBff+VOiTIJws+QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INsnhbni;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA639606A681
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA639606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INsnhbni
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce12248de51so126276a12.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:13:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477228; x=1798082028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
        b=INsnhbniHMCIrs4psfr7ETPb/r9G59enoB4MoxO35ZOC0HVsZ5VdeQPU33z7NdAMt+
         k9La76VNnN8GqiwigCkRL+3FKmbYH4EzotaOIaSCpcuboKgLo8g/yndVMCBhX72mHsi6
         PmfCLHl7uxRqgNOVOHtwvEp+AMd5R9tV0nL6x7Je3cL1xX+J5e/eUbZ5PiZzlWWz6AS3
         R9aEdU2xyATBMBbme8HBQ8y1Eo36ni3205zju8LG3P40QOEHCn13M6pXirdeF5i5Et5c
         SgxTIhlbPm9MxNWyhRiYjmbes+rZzWWFw2UVWCIPe7H5KUUKhsVBdCaX/dJ2jCrfEYp7
         yQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477228; x=1798082028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n4sahP/WsXVw9s6ZrqGv8IYxYyTURijoJACxcJDdRzs=;
        b=z0nHC3BRzUJSdr49+cTLzKpzHekiTdTICD801tHAaP7vyTFw6dxdbYykJ6DASeNWJr
         22w2Ha4TvhJDV+cAo2wnA1fQ1pmcjvGXHxF0CONcvbnL2cPHUWraCAINJDFdtqpTQ27Q
         FpUUdSX9PlBP4AaFMuBCC/r7iiiyz0DEoJBWhzCgZTHfH0DcHJdIcMF3BayOpZrQG3oD
         3Lvsry8OX0JmJ1hLuo9PKh3NBqpo6NNBjAet8WmQVda8wkJ8LkVgV42Qnc2/4G2uujtn
         FjgN3t1qhstXT2EmzBtG6q2e2uIG66n1TntPKGTeUHRXGBy7CedK6Afk+gCZj4VzHZgd
         KqhQ==
X-Forwarded-Encrypted: i=1; AL+hErFVLFPJJesHKo0RUEVuRD1at+n2ozpLWrCvzdhbjeypRxNleMHpBurecroFPZNWFLJmEltgwAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV7nA9mk2OI689VHEwoakX6X3Hk6o9n3fqScaVy7aGfr5JHXXQ
	vy5GqDs3BVrdK5GdcysAMiuyF8Iq4oKbnV7/qCui1te7ruHmVQZtiqpZK0J2hyZ9G3hq3g==
X-Gm-Gg: AZFdTZd/c6q4+96jmdVs3VAOiK7Ol6Er90q8z6Z45Oag0NfFCau4KP5tKa2RQCTBf5T
	6YFCy7ArMGS675KEDqtr/TE1LZCkamHELKB8nNV5lsRdGdljyG3lDfB3qqkXp2/1SaV7epGB46x
	YUYXwSfxjtBzSZfUT+g8LIgjT9nuSNihoiVEnOejTSbXFlsg/X9zvlViLgAZ6/brLZHr1+/jVqj
	pLOOZsW4jukr8M/ILNrPA3dsFfdJopV61V8Nt1M3JNuVl0fvCb7NhVqbGgANXBD66TMNiRouMjv
	lXROyQNsJUxWlLBm0oq+y93zr1FSoApGNZReKPVFiMsBoygvWRoa1lNQVGMpSxW1vC2so34yhrp
	vQn4JmTuNIcv1JH9MTFeRCRVCk+z/80y4Ym6MxuQ1NpIyrcSIt4dEkC9RD5SojwhwoY7J094mOS
	1EwPayZSCapdugrmXDF9pNTRGXFNFYLkeWMlw6iMkKNJAro3/PU+a/kd4fVtUd2nE2BcD5sD9K/
	Qsk4DXJs3nV3ndvZeXefsTeQq1SLk+O0VsD5BcmTCthHi/aKcixNodb8lAub3FZoutqP788n4Ls
	2bLLyFdHa9dEPJcu2r3Ojy3Fi5VafiLCrBQPDVxGI+ng81QXznkiZORnvFQY0n0Q5mf0y6H/ZDL
	tL1Woawxn2vHcOy3/3pIVygRxO2/FagIw1jg47GQDfzEM1TZvpOiuYyb2VV5oDA==
X-Received: by 2002:a17:90b:3b8a:b0:3b3:be94:8ddc with SMTP id 98e67ed59e1d1-3b96fe5ea41mr351084a91.12.1797477228159;
        Wed, 16 Dec 2026 19:13:48 -0800 (PST)
Received: from localhost.localdomain ([128.14.112.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm15803245a91.9.2026.12.16.19.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:47 -0800 (PST)
From: a879650736@gmail.com
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	stable@vger.kernel.org,
	steffen.klassert@secunet.com,
	alice.kernel@fastmail.im,
	SiyunaSun <a879650736@gmail.com>
Subject: [PATCH net v3] udp: gso: preserve outer pseudo-header checksum for non-partial GSO segments
Date: Thu, 17 Dec 2026 11:13:39 +0800
Message-ID: <20261217031339.68080-1-a879650736@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: SiyunaSun <a879650736@gmail.com>

Cross-host TCP performance tests over Geneve showed low throughput.
In the test setup, a veth pair connected the gateway network namespace
to the host routing stack. The receiver dropped packets with UDP_CSUM.
Packet captures showed that their inner TCP checksums were valid and
their outer UDP checksums were incorrect. Tracing on the sender showed
that the outer checksum was already wrong when the second round of
software segmentation returned on the bond slave, before the driver
received the packet.

Software segmentation of a UDP tunnel packet with a frag_list can
return segments that are still GSO without setting SKB_GSO_PARTIAL. If
an inner segment uses CHECKSUM_PARTIAL, __skb_udp_tunnel_segment() sets
encapsulation and calls gso_make_checksum() for the outer UDP header.
This overwrites the pseudo-header sum that a second round of software
segmentation needs to adjust for the new segment length.

In the software checksum path, keep the pseudo-header sum when the
segment remains GSO without SKB_GSO_PARTIAL. Continue to initialize the
outer CHECKSUM_PARTIAL metadata when the device can offload the outer
checksum and the inner checksum does not require encapsulation. This
also covers remote checksum offload, which clears ip_summed after inner
segmentation.

On a veth/bond/Geneve setup, receiver-side verification found 1643 bad
outer UDP checksums in 1997 packets on the unpatched kernel. All 1997
passed on the updated kernel. A separate in-kernel test with a
controlled inner segmentation callback confirmed that a non-partial GSO
child with remote checksum offload retained the pseudo-header sum and
had csum_start and csum_offset set for outer UDP. An IPv4 VXLAN remote
checksum offload transfer also delivered 1 MiB intact.

On the d712527-based kernel used for testing, all 1995 packets checked
in a repeat Geneve run had valid outer checksums. The udpgso.sh,
udpgro_frglist.sh and udpgro_fwd.sh networking selftests passed on the
same kernel.

With GCC 16.2.1 on x86-64, W=1 C=1 allmodconfig and allyesconfig builds
completed successfully on both the d712527 parent and patched trees
using identical configs. The patch introduced no new diagnostics in
either configuration. In allmodconfig, five existing sparse diagnostics
moved with the changed lines. These builds and runtime tests were
completed before rebasing onto 035e85510185, and have not yet been rerun
on the updated net tree.

Codex assisted with analysis, patch drafting, and test execution.

Fixes: 07b26c9454a2 ("gso: Support partial splitting at the frag_list pointer")
Cc: stable@vger.kernel.org
Cc: steffen.klassert@secunet.com
Cc: alice.kernel@fastmail.im
Signed-off-by: SiyunaSun <a879650736@gmail.com>

---
Changes in v3:
- Preserve patch whitespace when sending through email.
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95..9f6d4cffb 100644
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

base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
-- 
2.50.1 (Apple Git-155)

