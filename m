Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586115;
	b=YgKnX9jBLtmIMeDhtwv/PkwDU590SLdqYePzvpYu9SDd2WwVuCU05wYwWIaxRUttPadC
	 MsDfrDe6avJXYZLLDMcbw93ZXoW/tPJD0Wyde5kr17BJYGyJis6zRRPLp5ozPtRxnV1qs
	 3Knha4JgE03/l+QFGcUSGWZQt2aB1O0u1Th09v84t4bF/zf14gfaCeBEkeSNqO6IZ8Vvh
	 QlZinuhbgtyVnpoMaE9JGzJJ/tyz0guAqJKsinWG38tBSjB/d86PjyrkrZR9usUAfYy2R
	 VnVkuMnHCNb/c9tz738K5QPUlVg6tOsm+51Om7+b3zRIEe66+/q5Ua9r7V7ZyI4/JvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586115;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=;
	b=Dz7E+Y0mfOIpZSpCWHVCbsjoVOiNgLHqTqZwklVZP0605kD88xsPqnGQOUpgsULEW+9j
	 jNga8ZWGHx7ZZc2KSSILGcqsJmJMuV3RGaJvNVqLXaSyLwl9F9KgdbHpPr+CVTGcAZfuL
	 33OFsa6jFMb2lLbD/mqhVLTFSh9qRTM9lkp7+m2hpV1ybVor3eEfWGY7X3PluMQfVXFBs
	 qKpWKnHsAlIV8gY144/UdmCwueviiUhgIIjSfngbHrdPGspmSWV6Gys7BW1dOwdFlugus
	 xlyAOB/7Adll7YKc3NG79Pd/nWhr0Az117I8hCKW5RZBIAw5vY1JNfufZ0mzEfvt6bA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQzWfIcU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340DC606A31F;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQzWfIcU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798586114;
	b=QN710XT6V6MfelPGgXRxle7vfXWIJWHcvzkr5o3G1UI1o+XwjA5VGo8ODrZ1KvBTEzMn
	 z9cMEsfvxC6SHqyJLIjRmu903d1EDKROUh7mLjRHoAJS6QQiLGXerNTTqlqVD3xNHeS5L
	 37cNc7RxtoaiB3QgZEP331fP31wsy5DSsggs4WfCV6DIoOUCszvzjl7JhaqGRNn6celnP
	 2v0utcotcNloD5ofENGmVD2n7LRH1gQH09DBlDmDPXUmCIjJSi3z+TOxcCShVe23Awhav
	 Zqw/ln9TlJrUHQFPA2Fwaz5HH7jPyk/FVTFfKh1oRlSwQNry5XHDyvYF68/FB4Dfxeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798586114;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=;
	b=vJaxdGlt0BS42f29B4mm8PRucoetJxzRE/ZrikHj0ZM2B/6WkHTrkzI1EWG23r/5SO59
	 c7XAnCtRDI3SqqEFKceroWcAgWx39eanKnaltGWiP904HOnWFC/1mU8+2wqrSWVb4eHWC
	 NWfRgZuJ6mxie483l4fZgd247+u/U9nb7nCN08lyemuPpTfmmbLkLTE6Cp5TmbUYPEKj5
	 h4CbgIfA4IY+okM+WQFh0qWXjfG/C9K/xDDlmg4mobyq+eM396BpPhhNYNXXWkDMpta9G
	 EI9dMTvKn4nurZUeZ4Xwlkiv/cVhUkGFyVxER8yWt3YFFC5EUnOrxMjT+vmkXfkK+HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 318921F000DB;
	Tue, 29 Dec 2026 23:15:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586114;
	bh=RudoI4zayAaBUlCalZ7fAxohrib9cckidxMpKyZazPY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KQzWfIcUmRu3ezgJL5mMAX6logArM6iYCIZgF8QNPJUmU86t7FMThOv+GyA2cxzih
	 02T799hYKNiwlW6chw/dNaepb0Iww23rnIj84gHziip1cOPi0qUOwECoLEkMHKZ51P
	 lj2U3rHV5e6mjsdYcRPrHfhCT7RnyDHZosYcd6JSt3jlRPmeUlDYqeTUYcgNM1UGpe
	 2JZdX9uWqgw2eI69QivjJcU5NWUGRMjobUpxNs3bZken6yiOgtQWSlq9dNQazpZ0nW
	 q0zwZ3akxCTcvNSyCw4kdXGHmykw4wrDU5noZxlKlI9wWBKZWaK9r2flIhJOj0quyl
	 2vtC1Eam9lFSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8716A5890C;
	Tue, 29 Dec 2026 23:15:13 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Subject: [PATCH 0/2] mailbox: mtk-gpueb: fix rx_status race and noirq
 suspend IRQ
Date: Wed, 30 Dec 2026 10:14:36 +1100
Message-Id: <20261230-upstream-mtk-gpueb-mbox-v1-0-e451d8ded5b2@retsim.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQRrTqVcRFE//UUdKGTCKF0
 rsbdfkt3ltJkQRKl2alhLeozFNFt2vIPYZpBMu9mkxrjp3Zt1yi5oQhcMgvHmOB5WDnheHP/eH
 kXW/hqNYxwcvyO19vf2uxT7j83dG2fQAbOyG/ewAAAA==
X-Change-ID: 20261230-upstream-mtk-gpueb-mbox-ef9758fc7bec
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Venkat Yadlapati <venkat.yadlapati@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798586112; l=2325;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=TAJV5NPBIIo3LCLc6vILf3JpoK8chE2GUzgXXpoIxRM=;
 b=MG5RmI8OnWuo4dzRlVzlzBy2iO+fp4eWK+rZ4Xc2iv3xeYXk6fi1sWf8X8lbuFPs7lcnmodVN
 emfB8Xow81IDc4OC3EZ9LNYiEsRnbcrzangU2UFtWs6gosSiYjMQV6w
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com

Hi all,

This series fixes two bugs in mtk-gpueb-mailbox that I ran into while
getting s2idle working on a Lenovo Chromebook Plus 14
(google,navi-sku5, MT8196):

1. mtk_gpueb_mbox_thread() clears ch->rx_status after calling
   mbox_chan_received_data(), which races against back-to-back IPIs
   from woken callers and can leave a stack-allocated message pointer
   stranded in chan->msg_data[].
2. mtk_gpueb_mbox_startup() doesn't pass IRQF_NO_SUSPEND, so
   mtk-mfg-pmdomain power_off() / power_on() IPIs time out inside
   genpd_{suspend,resume}_noirq() once suspend_device_irqs() masks the
   mailbox IRQ.

Regarding the pending MT6983 GPU series, Venkat Yadlapati's December
2026 submission ("mailbox: mtk-gpueb: Add MT6983") adds a per-variant
irq_no_suspend flag for MT6983 only. Since MT8196 hits the same
genpd_suspend_noirq() timeout, patch 2 passes IRQF_NO_SUSPEND
unconditionally so MT8196 and stable kernels get the fix too, and the
MT6983 series can drop the variant flag if this lands first.

I compile-tested both patches individually on vanilla v7.4 with
ARCH=arm64 LLVM=1 W=1 and got zero warnings, and boot-tested this exact
series on the MT8196 Chromebook running v7.4 with the cabochon/linux
rauru-7.3 patch stack and local mtk-mfg-pmdomain GHPM/clock fixes
(details in each patch). I haven't tested full s2idle on vanilla v7.4
without those mtk-mfg-pmdomain fixes.

Following Documentation/process/generated-content.rst, I used an AI
coding assistant to help audit the mailbox/genpd concurrency paths,
suggest the atomic_cmpxchg() refinement, draft the commit messages and
cover letter, and run the clean v7.4 build and checkpatch checks. I did
all the hardware debugging and testing on my MT8196 Chromebook, and I've
reviewed every line of the patches myself.

Thanks,
Lewis

Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Lewis Lakerink (2):
      mailbox: mtk-gpueb: clear rx_status before mbox_chan_received_data()
      mailbox: mtk-gpueb: request IRQ with IRQF_NO_SUSPEND

 drivers/mailbox/mtk-gpueb-mailbox.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)
---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261230-upstream-mtk-gpueb-mbox-ef9758fc7bec

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>


