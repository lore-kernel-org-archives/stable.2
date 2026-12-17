Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475583;
	b=AN6j6WSky5DM3EVqBxwa83Px2nXiDTL16B1Zik35xT8WEQRZm8P+w0YrE5twxhKc55A1
	 rUn8xdxnyA5ELjrdfazef2a1/iYfaIFmmCLyLdlK9dBMO0HGcrAoEqEckKRxzQwJC0hgM
	 PWWLEejOd2xztYeR51eJKOFN1mhmqCak5Bmdzyza1GNIgL4L/bMoUg9uLO8IYuzLVY76E
	 nydt1+U0pAlFCY9lnDYVlmkbe2yGilu5PeAUyOWlxgjcwKjbl/oEe+PW3Seiz5IS6hzqD
	 +fWXKs7UWJh/Msyf4nPYk6dkjDmdsS+vAHU65Elc1CiFmhSP/LDk+ShDeijNTdF3GuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
	b=dSIr5rhcUlXgEhL9gMgGM+1ywz+Efs0423pubd0D0nUZK0MWiJCSysH1lO2jLeqpNjqp
	 G5lX5gQn9DW0LywRBnpjU8+opIJDZNz4NgcC5pyxCfxkzx0YwtJQQzk5SDy4C+bgDrlHh
	 ms5gWPXllpoxy+We9p9Rj/R7zWmG+/g3G7AMBoVc6YzS6Gpqu7xiNc6F9zCIrG4kNVy2o
	 h33DTR188BMpapQsuomWJCWntn44Jp7RdSfNlQAcExtgK6BGuol/B0xuZHRjLUgXnbiuQ
	 wybyDHwDT8qFXOD0cmd2d7V+oEC+PL6qKUy3VvNVmSEI23+GRAA7/SVtjuayRsp1IsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeXKvlwa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99956606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99956606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeXKvlwa
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso154746e0c.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:46:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475581; cv=none;
        d=google.com; s=arc-20260327;
        b=C34khr8ZqSZKXcstzfmtTkhGGNF1iuqLh4zkwBD+/AtyAUal82HEpR4W7vsYSnIZAp
         fS9G8thY6L2HSmZ67hiuds6I1pSVca0os1s3fZ/xtQ6VoNIuyYYgTxrIjb7F4sxTX0nc
         p4gTxjR/hSpVSuJAJhuaTcjO4b9npszLXuCR1x43MXyJuohIrosD2xZ1gSvpRpvuD7pO
         dTvO47sg5FdxyCyccqVxf++YHNVKonopn8gubaK4RAd5fz/MqU3Plz9anmBGQpB9mGVG
         KXjr3ZpZK99GgJW3kl76r0QOTXd2ZlQjKPM/f0O/YlscBLPICUeE95vlEsGKj8bhNvbF
         69/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        fh=/IXAlK4o2G11oY0JL8zoTs+6QxmG6js6Zq76AihPZ2Y=;
        b=PrVbAzudsZNr4Pe5Mj3Md36ECsagsUItxeHgO4hObID0sh7IVd9Hzn2Vykx55PakFG
         9oA3AC0mYE3PcIDxtVCj283IDUBCaO/1i5qBvW9L/I5vtraFeRQEe9TNetJXANLFYiaP
         CnrFkEPkru99AFXG4i87mRoY/RxU9R00C4h+zyrjlPSs91MuQ5fmDBgX/y+EYDsJZRV4
         7HGpemZ1PtxAnvuQMQh+UvM2/tFSQRREm2ZNxl1g7wQ+kfSMkl2+FXq5YMigiWtTwsXx
         SkJKsWmcvDR7CaXDvTEqLNccFH9EG8RnqMUyDisWBYo7Cg2lSfGMlaBLyUYeV5O2AdM/
         U8lQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475581; x=1798080381; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        b=zeXKvlwa2SZDE9Udx8eoJ9TKSmo1nEGt+p1aceoc5swI5fDHuP1b5vxl6iN1QJIZg7
         +A7Nq4o09fIWxUkLxerdSXUv3SVsG292D4V55sbOKODGiHyO22K8/0pnCsUHTAi7fde+
         ir2GYUMOaSxlQM7fKk+h4vXN5gWmm+VkMbJcLYDa/794zMRy1JXGCEhsaxyCA5pmP8km
         /D/KsDn5QHfNIvNLGYrqb9ODe5dDt0WRD8Kfu+5vjtTl1Bi1iQXR3BYJu+JMXRP/rTo5
         R9vgw3FnInbTXJmBykKjd5xuQKDLFKJ6V/quMkAtr+lJysqKDbpRMM40yxKSSQR4Jo+i
         X9uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475581; x=1798080381;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OOBM9fC7Ltcs8HGxy86mSfWV48iaqBUGvxn0rPAkVM4=;
        b=h078UTMK1o9Faa5X9kcewLw3Dj3x2m0gvxrNncdJutLwhSx+UuNzj1T0etlQ4wKjUV
         MHlAjTaUD3OaFTDO5VC1DvUGxE9l0xSENQPWVdSGajau4mmehC2RqmU6Sx2LnwNnXMvG
         gecxVMK+YRiK9tzcW+Hwodgq5AXkZe8tQehfJQ8UhhiLLkABOkFZ7ARsWYSETZLaecdc
         cyyhM/kJGlX2dHUWcCX6J5eXtWu97jVke2ubW5tbVN+ucOpTslmGD3eky+a4QBf+6Nvs
         RxaT5cjC9S2b6zigdU32639cCxYUWSMKi7kXJtXe06eH/LS2TmQg1kmKB3e7o0KTMU5W
         QAqQ==
X-Forwarded-Encrypted: i=1; AL+hErEKPjuoFRXuZVsfYBgEE1DIACwdIgzU8/ouLczhrKm5bv+n9RKQ9oTvhunAdKJoDfiK8bBKjMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrcnWeOGZqqN96wcryAh7CzzAjZ5ZU+QEsUw9TBljC+RRGDHVo
	gSXvm1O1VEq5d1Smk2Fk6q0/fOC7r8MeC5f7B0z14skHeUZnLuk+FpX8liXgl8XelNEqmzyboOz
	kMSuzVWtp1Ov+IqIQQR1wXysySKonh1g=
X-Gm-Gg: AZFdTZc2av3Fm/PUGdll/NLhLHYpQWrJ4Eh88VFa7iD3AaKIYD0LsYvKmBX1u3MC6F9
	C5uwCEoRoSivpBdQ4cUtVAJx7c3/jCzM29BY1IabIs5HgSE0LVlckM0TNvCeqlxz/OSd4FhzcXa
	QsC8cl9kWFERVwgiP7OI5JMQf6dBqdI/558rdbaBjDXqLGylh0uWA5PPSz4NQBW4c6SLMsOTtIv
	1GzAM6OkD9Tx660v92OEHk54kXYAkM8tguvBFGvgwrGrXvhm6SwEl2i1CkAT2kRoWZZpCQlLF7C
	FNjDNfX/M2JEX+ofGqdGaQohIm7mM+xY6lcWSq1C2wn92/F4U48U9HOxigeNgJvx0ihID8nNQoF
	bxNhgguVOMMsbso3ezgVHSHoc9HA5bmCkbHjoNAgJ9Re4amNbeOnMgLVThQdIdHJIu86GJulqyv
	Qz9NNZDpwijP7Tj3ONrSdoaDovdDm6/YMu2PeJHWKa
X-Received: by 2002:a05:6122:e011:10b0:5f0:36dd:5381 with SMTP id
 71dfb90a1353d-5f1bfbc6d46mr80975e0c.13.1797475581501; Wed, 16 Dec 2026
 18:46:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: si yuan sun <a879650736@gmail.com>
Date: Thu, 17 Dec 2026 10:46:09 +0800
X-Gm-Features: Aa3M54qTXdQD4h4UC5Lzo26lrxnuUYLeQ_kz51Y79asH7s7iuCSRbLsACrHBh3Y
Message-ID: <CAFdca_2Gu5rEJcnw_Hga9hSUMUKEdYiq+ScZpMUfnaW_WeGXRQ@mail.gmail.com>
Subject: [PATCH net v2] udp: gso: preserve outer pseudo-header checksum for
 non-partial GSO segments
To: netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, steffen.klassert@secunet.com, 
	alice.kernel@fastmail.im
Content-Type: text/plain; charset="UTF-8"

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
Changes in v2:
- Rebased on the latest net tree.
- Added missing maintainer Cc entries and fixed the checkpatch line length.
---
 net/ipv4/udp_offload.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95..9f6d4cffb 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -295,7 +295,9 @@ static struct sk_buff
*__skb_udp_tunnel_segment(struct sk_buff *skb,
        (__force __wsum)htonl(len)));

  if (skb->encapsulation || !offload_csum) {
- uh->check = gso_make_checksum(skb, ~uh->check);
+ /* Keep the pseudo-header sum for the next segmentation. */
+ if (!skb_is_gso(skb) || gso_partial)
+ uh->check = gso_make_checksum(skb, ~uh->check);
  if (uh->check == 0)
  uh->check = CSUM_MANGLED_0;
  } else {

base-commit: c4d02c5edb1218ccb97c886b0ba2034689c677dc
-- 
2.50.1 (Apple Git-155)
