Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471465;
	b=L0VvMj2/cB1/4D8t1XCv63KurGYb209/xkl2MCPPXlg7wQEOPj1e+DP0+5uc2f9dJh1g
	 3jISVIunJK9OPKf4p/GzlrILA7P/cYFwLSYf2Hs5sqZqmyFeQZ6trDB2HteEtSzFKZVGT
	 /CQ4Io0yjYTjKkjXGp9i6omI5YuBTWLavtyIQFHVF7qmwAGoESrKzJRKJQz0DXRMMN71R
	 MFfO8W1J5yVmqp9x9ia1v5mbKPlTDHqiob1llft6LKgpPNjtdr1K7731nz+lY71N3SstN
	 DHroYceLZQhoqxT8Qd2EBlzAucZo7aIckzBtfAyvCxyYaPEa/qMVyCfLD58HTiCi7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pSNtPfMmBvf7OLdsXj3JFGEFUeqfuKaxPlnKNfV0G1s=;
	b=udPCphhmeu2pfocKj0piIOg10x1adsZUSGFQEJ2eFbz08j/i0YVvz+d5ohJ8PO8x0xPb
	 rLwyftSGmQNMat8cTK2Ronv7PwtT8atfJEtGrIWW7pslH6BB7Z33zuVQ5nFABuLGD1DE3
	 rKo+ZTWIoND1kBYINxJ+LKkQbHRR0FY6RGddqUO5gFfhjVJ+75W5eY54HtKJUXJ5EqplE
	 ZiM6PF4F0ZWFeUz9p/ziWlRwXDFFMOZBfBrBS5ulFF6umSSo6lwm7F6nVwwfA1WNxS4Rm
	 f6GTbhpX/Dq/iHsUnrXQJ8IjKJvxj2qldQmlO4HCYsqSP5rglByszm4F0heyf8B9gZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="PR/oGiT1";
	arc=none smtp.remote-ip=209.85.128.199
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1101606A320
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1101606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PR/oGiT1
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7c87b7ebbso3492997b3.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797471464; x=1798076264; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pSNtPfMmBvf7OLdsXj3JFGEFUeqfuKaxPlnKNfV0G1s=;
        b=PR/oGiT1Z5jsTIqbTWoKPL6RBsolHBoSBWqsskqKrlLirc32Y37u1S/ajQZhJWnDCj
         9imO1flPFXsvPpqL6sgjsIBNQ0I6brt+GNIvwMtkO4dBrSgMj9DekeI9w9AzMMc16k9+
         EdBGw9Z0Hu9g/o0CLy2+GW4dAtXGutGMhnOqabJS+FXWFEBU6DsMVYaNU938whibX1vf
         TYcWknJsz4wb6pt6X0zbjky2MSbVNw1VVndSib5ouxgQDiqTMnYPCkOXbvteVEHtFh/H
         zvg314Y2DKBOtD3pmAueJdt/+SC0PpaAD/n7J/hsIxDqPeXmqDak2/LqfhMvi23vpoUf
         CbDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471464; x=1798076264;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSNtPfMmBvf7OLdsXj3JFGEFUeqfuKaxPlnKNfV0G1s=;
        b=i9/EFrV1QAeZUrhgapERZJ00NqcuU7zeHV2AuwyDaWUuJON4JQOS0pnammHkVR1ae9
         p/HlLxVAnxIPObnV/nMsTQ0/eVgefSRuCFE7r01Tnc+2zzhEHfpxJPPuTG8FkIrSTVlw
         lxCnyTuWwcOSb4IR1IMa+g2FB8owjvGJlea9PJjlVjDcJk7Onlucxe74ZSMh6IaCdhXg
         zvkhYT1CbvQ6e7wB7rxBR5TCSoTmP5wSTRqd/oUU2Tn4EDgxa2WKcqDauy8ANhp18lT1
         31CgfGCl11TjRlWh6NGsu/NORA5tRHdm4jG8G85x4axqFLhG+dBNj3zC+AHb+yz8fQlJ
         +F5w==
X-Forwarded-Encrypted: i=1; AL+hErGqxYZSjCKfK8d60k5xf9BfSLb/Xvz5FiBHVUdF0nD6EmXRzN/Wfd7gmrHOKZdixrEZ5HbHseo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNNwlvMfEeR9t6peuXl2LN/dRIwi1TOT0MvZieoTF1TV79AFD0
	+iA+BrwDfDDVquY/hKkIBLvjR1wsZcF+PtbAqOAhtj34WEeDEzh3aX9MpR75sG6hB6Je+/NWC1H
	xnwuQ+Q1c8Q==
X-Received: from ywet5.prod.google.com ([2002:a05:690c:c745:b0:8b4:cd81:b089])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:690c:e185:20b0:8b4:f3a1:aa65
 with SMTP id 00721157ae682-8b7d89b5a7bmr294377b3.23.1797471463595; Wed, 16
 Dec 2026 17:37:43 -0800 (PST)
Date: Wed, 16 Dec 2026 20:37:42 -0500
In-Reply-To: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217013742.624215-1-willemb@google.com>
Subject: Re: [PATCH net 0/9] net: wwan: t7xx: Fix TX stalls and an RX panic
From: Willem de Bruijn <willemb@google.com>
To: cyeteam@proton.me
Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, Liu Haijun <haijun.liu@mediatek.com>, 
	Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 12 Dec 2026 00:31:23 +0400, Maksim Kukuruza wrote:
> My home router is an ASUS laptop with a Fibocom FM350-GL (MediaTek T700)
> as its 5G uplink, forwarding all of the apartment's LAN traffic to the
> modem. On the stock mtk_t7xx driver TX died five times in about seven
> hours. With these nine fixes in place, the link has stayed up.
>
> Most of the series deals with TX stalls:
>
> - Patches 1 and 2 fix the TX release path, where an empty pass could
>   free buffers the modem hadn't fetched yet and unmap released slots a
>   second time.
> - Patches 3 and 4 fix register polls that spun for about 12 s instead
>   of 10 ms after the v6.5 iopoll change. Patch 4's Fixes tag points at
>   that iopoll commit, since zero-delay polls worked fine while the
>   helpers still read the clock.
> - Patches 5 and 6 fix two ways a sleep-lock timeout leaves TX wedged.
> - Patch 7 linearizes TX skbs that carry an empty frag, so the driver
>   stops emitting zero-byte payload DRBs for them, which most likely
>   froze the UL engine. If someone at MediaTek can confirm whether the
>   UL engine accepts a zero-byte payload DRB, or has other limits on
>   packets with multiple payload DRBs, that would settle patch 7.
>
> Two other fixes are included. Patch 8 sets the MAC header on RX to stop
> a 6.12 kernel panic under an ingress redirect, and patch 9 fixes the
> private data lookup in tx_timeout.
>
> Other t7xx fixes on the list
>
> Liu Chao posted a fix for the same release loop in October [1]. That
> patch still unmaps a slot with no skb, which patch 2 skips. Tim JH
> Chen's v7 series [2] also touches the DPMAIF TX and RX paths, and both
> series apply on top of each other in either order. Patch 4 leaves the
> zero-delay poll in t7xx_dpmaif_rx_stop() alone because v7 6/6 rewrites
> that function. Wanquan Zhong's series [3] edits
> t7xx_txq_burst_send_skb() right next to patch 6 and applies cleanly in
> either order as well.
>
> AI use
>
> Claude Opus 5.5 (Anthropic), running in Claude Code, did nearly all of
> this work from late November onward. I asked it to figure out why the
> uplink kept stalling, fix the driver on my machine without a rewrite,
> and then prepare the fixes for upstream. It read the logs and traces,
> tracked down the bugs, and wrote the code, the commit messages, and an
> earlier draft of this letter. A separate code audit I ran with Gemini
> (Google) first spotted the ordering bug in patch 6, and Claude verified
> it against the driver. Every commit message notes how its bug was found
> and that Claude wrote it. Before posting, I rebased the series onto
> current net, ran another review pass with Gemini and DeepSeek, and
> reworked this cover letter from the same facts.
>
> Testing
>
> The hardware is an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with the
> FM350-GL in its second M.2 slot (14c3:4d75, subsystem 1cf8:3502,
> firmware 81600.0000.00.29.23.30_5000.0002.021.102.002_F32).
>
> The live tests ran on an out-of-tree build carrying earlier versions of
> these fixes, backported to Debian's 6.12 and running since 2026-12-02.
> Changes from patches 1 to 4 and 9 ran before that, starting on
> 2026-11-25 and 2026-11-26 on a 7.2 kernel. That build also carries
> debug counters, a fault injector, and three extra changes not in this
> series: a check on the hardware read index, a 100 ms sleep-lock hold,
> and NETIF_F_SG turned off. Any place where the out-of-tree build
> differs from an upstream patch is called out in that commit's message.
>
> With the full set running, the uplink hasn't stalled since 2026-12-04
> (with the caveat in patch 7). Patches 2, 5, and 6 also went through the
> fault injector, with 8000 flood pings after each injected fault. There
> are no kernel selftests for this driver.
>
> This exact upstream series has only been built, not booted. Every patch
> builds on net (base-commit below) with allmodconfig and W=1. The whole
> series also builds under allyesconfig (W=1) and clang (W=1), passes
> sparse and smatch with no new warnings, and is clean under
> checkpatch --strict.
>
> What I couldn't do
>
> I don't have a reproducer on an unmodified kernel for patches 5 and 6,
> and I didn't run the fault injection without the fixes. I can't prove
> empty frags caused the UL stalls in patch 7, since the trace only
> recorded DRB counts. All testing happened on one machine, one modem,
> and one firmware.
>
> [1] https://lore.kernel.org/netdev/20261016041156.2295670-1-liuc63@xiaopeng.com/
> [2] https://lore.kernel.org/netdev/20261120015556.131547-2-tim770802@gmail.com/
> [3] https://lore.kernel.org/netdev/0cfb6f26ef0a027fbfc9e74fb19e7a4e66a5d21b.1796279181.git.zwq2226404116@163.com/
>
> Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
> ---
> Maksim Kukuruza (9):
>       net: wwan: t7xx: Skip TX release when no DRB is done
>       net: wwan: t7xx: Move on from a TX slot that has no skb
>       net: wwan: t7xx: Don't poll for the UL interrupt unmask
>       net: wwan: t7xx: Add a delay to the atomic polls
>       net: wwan: t7xx: Retry TX done when the sleep lock times out
>       net: wwan: t7xx: Take the sleep lock before writing TX DRBs
>       net: wwan: t7xx: Linearize TX skbs that have an empty frag
>       net: wwan: t7xx: Set the MAC header of RX packets
>       net: wwan: t7xx: Use wwan_netdev_drvpriv() in tx_timeout
>
>  drivers/net/wwan/t7xx/t7xx_dpmaif.c        | 73 ++++++++++++++----------------
>  drivers/net/wwan/t7xx/t7xx_dpmaif.h        |  1 +
>  drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 48 ++++++++++++--------
>  drivers/net/wwan/t7xx/t7xx_netdev.c        | 25 +++++++++-
>  4 files changed, 88 insertions(+), 59 deletions(-)
> ---
> base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
> change-id: 20261212-b4-t7xx-fm350-s1-f82968b787c2
>
> Best regards,
> --
> Maksim Kukuruza <cyeteam@proton.me>

This series does not apply cleanly to the current net tree. As a result,
the NIPA checks could not run. Please rebase onto the latest net and
resend as v2.

-- 
pw-bot: cr
