Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021086;
	b=TO5DedzNdU6cJ/X1bxeuumSCNrVFGweAHByI46g29mKPBE6Ml3ltKMxSkb1vno8Z1fPI
	 DTqhjOfkmoLa6Va6iXMEqHTPzfFSaT56gMbWTAG8sXkK8ZjyEnsZ4vfeV2n5xp8cM+q7R
	 qcR9wtdGbXoHsJjfZhw0tC/2eOIcJQ+Tank1FmmUHL2dfBLXaoZTV0vi7WEE24roJ9IIC
	 Ni/ehr6FP1FBXC9YcLyApgImIpFSrPz3WTUOBJ+BCrp/ne4hwfSqdMsuEBECZxzpOByQ+
	 8Ygv03u16aArfSjNFruAL8TsRfM8LwgxqL1kDDDi3hspi3d9W2nbhupKNtdFNlbWGYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021086;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gC6kW0GxCbN9h8LPUPOp1buBnc4UIxKBZ9xfnc5MX3Q=;
	b=UG2jT43YuIeEY8KvkIFVs78JNrbzGuZu6JPqfh2XttvomeXj0flR88VlgJTGYqgRdULB
	 imtB2iaixBnMtkONwyu6rnCRYrQY9ElJF2oZI514S8wXKiAh5VOyZdrwlCVX/Qo0C7rHF
	 4ekwjntGS6YH6dk7b/VfdqG0ti6bE/8dfZXwCpRMZiYgHX+xi4mWetB70BRczeQZqRjCK
	 Rtq4foxBFM9ssr5YyQxvdanQWFkAeKwOTO8SxulJ3rmXxKrKBIgtPFY3qMXK0DZtpuX/7
	 X8jvdZirwbQ/sigZYkxmi33Xcn6Isnn+I+QkuqwMi0P34pSpErpQQpLo9ucKde/AkUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYKOXENa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC131606A33A;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYKOXENa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021086;
	b=C8Mbx5XZ3MjiuRdchGNwJ95d96uyx7LGWTeaHEslpFj7m0YLzIz+DAJbM+n011JogdDO
	 iERKNErRdGkpuN/BqaZMg1I1lARK2y5j5gusV2yyQ5ab68JSMUCV+E5GY7bb4xFvxo1gq
	 VJmdENw9XB5UlhoBRS1nFHrUi23wEgNSeHTEVYEwuXeOq1S2NgMcIxYnKs04NKTXDN7NB
	 uf3rqryTTIpHp3TLfRP3mFJcnqaf67DLl3FQ0Rgat4CUBwnHMGly9GUjjUNx69STfkdIn
	 j8PYpwzlkcmKAGETYgr6/bxtUlzjEjH9WfMczuGeUULCqkGYYgnBGpLAu82qvIt11OQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021086;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gC6kW0GxCbN9h8LPUPOp1buBnc4UIxKBZ9xfnc5MX3Q=;
	b=nXoK34DIXxdNDUhUh9TUYbuv/XYibd6EFjMB+epfPbfTDOI307jz4U7T40tjZM8cAP/y
	 VAb+IXWQvMULNH9OxR289Vtwa5XAWkXPxihaPZbP+IjywYar/xCkybd/0E/12lf+Vbhg7
	 bJv2Ws7WUjXzDkTep6osf8gq7ktq1143cwy6cT7vrNdIP6+Xn6ECTWCOXY+6TTn20akxy
	 UVA1vJHuVhW2LkanudJgzdBh2TPyobZd6ZCnwiPztg6AxAlvDYUrUcQYedBHlQH+aOkQl
	 GGuMgxXG6zK01SK+zlUO1FbUiI1UoHJZMSV6rElmhsIJEOUH/n9HC1zVb2SUrgLdggg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 568731F01566;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021086;
	bh=gC6kW0GxCbN9h8LPUPOp1buBnc4UIxKBZ9xfnc5MX3Q=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ZYKOXENayuWlok8HIMQ/kI4MwhkIqA6aNpqBeJvCLvUPf2YU5H4GoQ9EkVG2OA0Xu
	 VEjiiTCPml9O0mbHvjVFD4AvvBgNBOENLklU6Zv212d0uD07ONgOwUgd7O4jIUh8f6
	 pxfNoCNDYqR8ZId6nZs2yLWoEd8sQb188Q3apXWd+V2os0x/sj7E2p1Trzq8zQIoot
	 SQkTl1asAb+vXK5vdLLBnZyTT9xSu+5IHaFhapwok650dNASifsXRDVkzTD/rzoNqH
	 cRBtw06emXnSe1/Z4r2EhMmhdOuf4DdaMPs+8XAoUuGy557UVrioaqGLBZ89r1IiAh
	 ZtERjNtb+J+yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB3DC52A42;
	Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Subject: [PATCH net 0/9] net: wwan: t7xx: Fix TX stalls and an RX panic
Date: Sat, 12 Dec 2026 00:31:23 +0400
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27EKz2ib6FfFg4qZdwSjZKIHSv
 xvtcQZmFlDOwgqnboHMH1F5pgZm10GYr2lilFtjoJ5GQ4bQH7DYWjE+9kOPajA6Oo7OW2cDQct
 emaPU//IMiQtcNqlvf+dQfjNY1y95BHs2eQAAAA==
X-Change-ID: 20261212-b4-t7xx-fm350-s1-f82968b787c2
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Maksim Kukuruza <cyeteam@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=5695;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=QXGWubxUCOsXLhOdZpY332LU1iIKkf+jZUmn0zNnmUc=;
 b=f5pFfIsBW3BzhJxo+j+qrZk9dGjInxDyATaMq6CwD4CZVoUPBQNwRnBaLDaA6ZqIWEBEdhPG5
 CEpACXJ9z21DSADnogcmiPDarw8bfMt/yGe50yKLHbeyAz7dkhSkPmc
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me

My home router is an ASUS laptop with a Fibocom FM350-GL (MediaTek T700)
as its 5G uplink, forwarding all of the apartment's LAN traffic to the
modem. On the stock mtk_t7xx driver TX died five times in about seven
hours. With these nine fixes in place, the link has stayed up.

Most of the series deals with TX stalls:

- Patches 1 and 2 fix the TX release path, where an empty pass could
  free buffers the modem hadn't fetched yet and unmap released slots a
  second time.
- Patches 3 and 4 fix register polls that spun for about 12 s instead
  of 10 ms after the v6.5 iopoll change. Patch 4's Fixes tag points at
  that iopoll commit, since zero-delay polls worked fine while the
  helpers still read the clock.
- Patches 5 and 6 fix two ways a sleep-lock timeout leaves TX wedged.
- Patch 7 linearizes TX skbs that carry an empty frag, so the driver
  stops emitting zero-byte payload DRBs for them, which most likely
  froze the UL engine. If someone at MediaTek can confirm whether the
  UL engine accepts a zero-byte payload DRB, or has other limits on
  packets with multiple payload DRBs, that would settle patch 7.

Two other fixes are included. Patch 8 sets the MAC header on RX to stop
a 6.12 kernel panic under an ingress redirect, and patch 9 fixes the
private data lookup in tx_timeout.

Other t7xx fixes on the list

Liu Chao posted a fix for the same release loop in October [1]. That
patch still unmaps a slot with no skb, which patch 2 skips. Tim JH
Chen's v7 series [2] also touches the DPMAIF TX and RX paths, and both
series apply on top of each other in either order. Patch 4 leaves the
zero-delay poll in t7xx_dpmaif_rx_stop() alone because v7 6/6 rewrites
that function. Wanquan Zhong's series [3] edits
t7xx_txq_burst_send_skb() right next to patch 6 and applies cleanly in
either order as well.

AI use

Claude Opus 5.5 (Anthropic), running in Claude Code, did nearly all of
this work from late November onward. I asked it to figure out why the
uplink kept stalling, fix the driver on my machine without a rewrite,
and then prepare the fixes for upstream. It read the logs and traces,
tracked down the bugs, and wrote the code, the commit messages, and an
earlier draft of this letter. A separate code audit I ran with Gemini
(Google) first spotted the ordering bug in patch 6, and Claude verified
it against the driver. Every commit message notes how its bug was found
and that Claude wrote it. Before posting, I rebased the series onto
current net, ran another review pass with Gemini and DeepSeek, and
reworked this cover letter from the same facts.

Testing

The hardware is an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with the
FM350-GL in its second M.2 slot (14c3:4d75, subsystem 1cf8:3502,
firmware 81600.0000.00.29.23.30_5000.0002.021.102.002_F32).

The live tests ran on an out-of-tree build carrying earlier versions of
these fixes, backported to Debian's 6.12 and running since 2026-12-02.
Changes from patches 1 to 4 and 9 ran before that, starting on
2026-11-25 and 2026-11-26 on a 7.2 kernel. That build also carries
debug counters, a fault injector, and three extra changes not in this
series: a check on the hardware read index, a 100 ms sleep-lock hold,
and NETIF_F_SG turned off. Any place where the out-of-tree build
differs from an upstream patch is called out in that commit's message.

With the full set running, the uplink hasn't stalled since 2026-12-04
(with the caveat in patch 7). Patches 2, 5, and 6 also went through the
fault injector, with 8000 flood pings after each injected fault. There
are no kernel selftests for this driver.

This exact upstream series has only been built, not booted. Every patch
builds on net (base-commit below) with allmodconfig and W=1. The whole
series also builds under allyesconfig (W=1) and clang (W=1), passes
sparse and smatch with no new warnings, and is clean under
checkpatch --strict.

What I couldn't do

I don't have a reproducer on an unmodified kernel for patches 5 and 6,
and I didn't run the fault injection without the fixes. I can't prove
empty frags caused the UL stalls in patch 7, since the trace only
recorded DRB counts. All testing happened on one machine, one modem,
and one firmware.

[1] https://lore.kernel.org/netdev/20261016041156.2295670-1-liuc63@xiaopeng.com/
[2] https://lore.kernel.org/netdev/20261120015556.131547-2-tim770802@gmail.com/
[3] https://lore.kernel.org/netdev/0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116@163.com/

Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
Maksim Kukuruza (9):
      net: wwan: t7xx: Skip TX release when no DRB is done
      net: wwan: t7xx: Move on from a TX slot that has no skb
      net: wwan: t7xx: Don't poll for the UL interrupt unmask
      net: wwan: t7xx: Add a delay to the atomic polls
      net: wwan: t7xx: Retry TX done when the sleep lock times out
      net: wwan: t7xx: Take the sleep lock before writing TX DRBs
      net: wwan: t7xx: Linearize TX skbs that have an empty frag
      net: wwan: t7xx: Set the MAC header of RX packets
      net: wwan: t7xx: Use wwan_netdev_drvpriv() in tx_timeout

 drivers/net/wwan/t7xx/t7xx_dpmaif.c        | 73 ++++++++++++++----------------
 drivers/net/wwan/t7xx/t7xx_dpmaif.h        |  1 +
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 48 ++++++++++++--------
 drivers/net/wwan/t7xx/t7xx_netdev.c        | 25 +++++++++-
 4 files changed, 88 insertions(+), 59 deletions(-)
---
base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
change-id: 20261212-b4-t7xx-fm350-s1-f82968b787c2

Best regards,
--  
Maksim Kukuruza <cyeteam@proton.me>


