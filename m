Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959380;
	b=g29DoGgL+GC8gcjQpTNv/3Gt5HtEvKyPrb3j8WOyhRF4DftRLR4rbnAITm+7XPILL3R9
	 lhl7J8cf1H3J3G667FvEyvDr8VDT8r11YoMG5QPGznpjbVp/x3bYxMo9zQz1lEmPcRkZD
	 shLM9YLac2CMi7XRS569Fqk/ttHKbK6BjWWtqYopVef0N/sqFHRFCoNIO0o472J4ZqEFa
	 lODfWJ604ZsRGpSoKbLIsY+K4iDCLZa+APQtDdd3xczlGeYWRBcrMTxsrRi+shqQRr/Tg
	 5GPNjQfk83aB839vL9i5weHSL0O5EGTlVC8Tothudnoz6TZCtBxtJgrUaI+zGRt/nIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LM+bW1xGkdjzqwdgDdFHWHw88tuGw4Waat+MG6bMVII=;
	b=EU7/FaPVCHRGbBDTOQMm4efig/MFDRhwgKreNUYtfRaXBqjr6hum/q1Q+CRTlPEjyc/I
	 YyBeX80MkhcvF0m2i3QXbsrVBBQPtl8LL1xrCS3LOQ77WGumsSLO90IMp3LnUg1K0bB35
	 N+SAUgBVT+CzGDrBKHgjhvBPk0JCrHftC0xHVzFJYuAw/ZXJF7wjvc2h5X7XUJzEF8bcK
	 CS0BtyXgSa5NNh0m62aYKsohbfDeJMOeDZSTqDa1T951f6A7CgZWF6Z/ipvsBRh8YZoF0
	 gQY5DwBNOEKIh1jf+Wguqhtuok++N30+8qOR3d/si9RvDJ+vKo2VcZaNKcvuwUxyKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKRuR0w2;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FD3606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 13:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FD3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKRuR0w2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so3496077a91.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 05:36:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959379; x=1796564179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LM+bW1xGkdjzqwdgDdFHWHw88tuGw4Waat+MG6bMVII=;
        b=kKRuR0w2VvhAWmKxdT5gPl4NRWv1G1rApWcEIRaXvnElP9SNml0VBZfWCMF78wxqt2
         o/jJRiCDt3NeDHoeNejS4K6tlC897kxQ8NGuN0c9qzuNTK5L/iinMy+iGOD2ZJHBx2Rh
         YmDI1+PUYZYdKvC7HPJ9FM0LNE+WcsvApeLVKzQRfzGfKJGXjufL3Q2iSKtHTw52khjz
         1vdls9bXTh8hXH0ExiTYE8qSKO5TklBdtt8esxBFxDti6+G709x/H9//SvSubfTkPJYR
         e8fDBGUDupJ4QnpBFz9HOgnN/g4TXA3vrqfN8FAy876U9CmWhHgKRDR0NTgyk7BIpc3u
         JQug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959379; x=1796564179;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LM+bW1xGkdjzqwdgDdFHWHw88tuGw4Waat+MG6bMVII=;
        b=D/jcBj7tF12deACTEONVQQC4OuDowx4Ty4gqaAi2PatsB6sY9OkrwSR5M7t4L0YzXo
         7GPAOzOJIl88nBARAwimDskyLUShKqa31VVmOWHzYPC3cNyWdM/qobCaCTbDi5bPpvSv
         xHPkAEjP7hLIkpVYj388Qtl9vi8qriBI5iAKGIMacO/AI65BJWphNsEMWor293SNzBo8
         VmjDfKEl7mgKbbpmKuMHfjr62nGFdkONJ5HECGFWkb2nqb9JWNQqULBwfVkazG+3k+Rj
         cFw/XtTiKxMLxn1oBOreyQJf1FvmmGCA79Vqt1Ze86hHxzk0nCulafCke8Kk6bjZvIGZ
         S+/A==
X-Forwarded-Encrypted: i=1; AL+hErGw4tN3UAuuKatnSsNI91VIR8MLmIY0NzecAlk1Lh2PBd/TQ5vXdz/z9yxjxsRaKOwGXg99Z2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ECoqvz5modtARH6WoUrX1OnFYxbc2h0UWQuns39JMaHv5k4bV
	jFgo/OCIGLAytiS+QkiYkx4O1c0bMPJ4gG33FUq0OdpTj2sXLp8TSN/bwaDdfkvgKdk=
X-Gm-Gg: AZFdTZfQ7LezQqc2vbJkCWxOu8LliQLomZNgoiY86T12NIe3cv/dqxPVMyGi4R18T+y
	AN29AYXnWEZTAXWqcZd6laK/+SwPLBrkBLbnyKX+vK5LjOZ6y9MVliWtqTcMCPJXuj5bjE92qPS
	nmJqxSzghbW0dUTM2A1DBsvQ3919b4BP3B6i0cLMxdAFZehVQa8nLfP8WLo7cJ7Kpy30nwvoxHf
	gVCnz4aM7mOjizY6I/eeiRs9QCT2axcH9BPGtJrHvHX+mBk5AHioRmJRR+xpunNuXXL/CmbCKht
	PgRdFUXWxHkcTaUJyvlNLk/vAkA0tQBGPqsW7cf8M1JxxSVS2IDiFAwb5+IG9rhsHCJ+PPfWFcN
	UcJ9tI2FEnq7AoKbSTPl+yOCAOLK4yu46HVl0IQwarUzVcXCW6g5bgrNtQ348Km+YK2btnRIlZY
	L/jwOSWK1xq0UcgLEU1UI0amfvlZkW7MmD2GV214ytxQ35u3aUMm5wdUemdMFC69yZcD5kKq1/G
	/DjY7Y7dlnJUu91sbg6NC+DDOwiYRIcYB24w95BKBJaEywuCZ76L36S8+pkzO9+l5e9dqrxUXAG
	LVfzAcrHsz4G9UjhydE5o7tpQAoX4ZT8AK6f39cKgvyJG9uxBgovMkeox6uD5s0q0LVgbZPihFY
	ZaxHsZBqvEZHHtcIF9BMuIQvxgasApU5vGSUy8fnkxcSxCsbG7XGSQ2fHxw==
X-Received: by 2002:a17:90b:3b86:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b41c9c34b5mr29596393a91.54.1795959378797;
        Sun, 29 Nov 2026 05:36:18 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b53479b149sm13827947a91.6.2026.11.29.05.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:36:18 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: f_ncm: drop datagrams larger than the NTB
Date: Sun, 29 Nov 2026 22:36:08 +0900
Message-Id: <20261129133609.403044-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When no NTB is pending, ncm_wrap_ntb() starts a new one sized by the
NTB input size the host selected, and copies the datagram into it:

	unsigned	max_size = ncm->port.fixed_in_len;
	...
	ncm->skb_tx_data = alloc_skb(max_size, GFP_ATOMIC);
	...
	skb_put_data(ncm->skb_tx_data, skb->data, skb->len);

fixed_in_len comes from SET_NTB_INPUT_SIZE (ncm_ep0out_complete()
accepts 2048..16384). The size check in front of this only runs when
an NTB is already pending, so nothing checks that a datagram fits in an
empty NTB. With an MTU larger than fits in the selected input size, a
large frame is written past the end of the NTB skb and skb_put()
panics in the transmit path.

Reproduced with dummy_hcd and an ncm gadget with
max_segment_size=8000 and MTU 7986, a host that selects rx_max 2048,
and "ping -s 7900" from the gadget side:

[   47.833862][    C0] skbuff: skb_over_panic: text:ffffffff87d15a83 len:7954 put:7942 head:ffff888047ad2000 data:ffff888047ad2000 tail:0x1f12 end:0xec0 dev:usb0
[   47.834376][    C0] ------------[ cut here ]------------
[   47.834380][    C0] kernel BUG at net/core/skbuff.c:215!
[   47.834392][    C0] Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
[   47.837564][    C0] CPU: 0 UID: 0 PID: 0 Comm: swapper/0 Not tainted 7.4.0-rc3-g666539eecdf4 #1 PREEMPT(full) 
[   47.838571][    C0] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.15.0-1 04/01/2014
[   47.839478][    C0] RIP: 0010:skb_panic+0x157/0x1d0
[   47.839995][    C0] Code: b6 04 01 84 c0 74 04 3c 03 7e 21 41 56 8b 4b 70 45 89 e8 48 c7 c7 e0 0f 43 8d 41 57 56 48 89 ee 52 4c 89 e2 e8 8a e5 07 f8 90 <0f> 0b 4c 89 4c 24 10 48 89 54 24 08 48 89 34 24 e8 74 f5 a1 f8 4c
[   47.841907][    C0] RSP: 0018:ffffc90000007390 EFLAGS: 00010082
[   47.842510][    C0] RAX: 000000000000008a RBX: ffff888052e77000 RCX: 0000000000000303
[   47.843297][    C0] RDX: 0000000000000000 RSI: ffffffff81a10b90 RDI: 0000000000000005
[   47.844083][    C0] RBP: ffffffff8d433400 R08: ffffffff81a092f1 R09: 0000000000000000
[   47.844869][    C0] R10: ffffc90000007167 R11: 0000000000000000 R12: ffffffff87d15a83
[   47.845651][    C0] R13: 0000000000001f06 R14: ffff888027258120 R15: 0000000000000ec0
[   47.846434][    C0] FS:  0000000000000000(0000) GS:ffff888095a93000(0000) knlGS:0000000000000000
[   47.847322][    C0] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
[   47.847977][    C0] CR2: 00007ffd7a70ffb8 CR3: 0000000052c93000 CR4: 0000000000350ef0
[   47.848770][    C0] Call Trace:
[   47.849099][    C0]  <IRQ>
[   47.849387][    C0]  ? ncm_wrap_ntb+0x5d3/0x11a0
[   47.849873][    C0]  skb_put+0x174/0x1b0
[   47.850288][    C0]  ncm_wrap_ntb+0x5d3/0x11a0
[   47.850758][    C0]  eth_start_xmit+0x3ac/0x1390
[   47.851245][    C0]  dev_hard_start_xmit+0x17f/0x790
[   47.851763][    C0]  sch_direct_xmit+0x1c6/0xe60
[   47.852245][    C0]  ? __pfx_sch_direct_xmit+0x10/0x10
[   47.852801][    C0]  ? lock_acquire+0x1bf/0x370
[   47.853269][    C0]  ? do_raw_spin_lock+0x12b/0x270
[   47.853785][    C0]  ? __pfx_do_raw_spin_lock+0x10/0x10
[   47.854323][    C0]  __dev_queue_xmit+0x3685/0x41d0
[   47.854833][    C0]  ? irqentry_exit+0x407/0xb40
[   47.855319][    C0]  ? __pfx___dev_queue_xmit+0x10/0x10
[   47.855861][    C0]  ? __lock_acquire+0x509/0x2110
[   47.856364][    C0]  ? lock_acquire+0x1bf/0x370
[   47.856838][    C0]  ? find_held_lock+0x2b/0x80
[   47.857312][    C0]  ? __asan_memcpy+0x3d/0x60
[   47.857791][    C0]  ? eth_header+0x11d/0x200
[   47.858247][    C0]  neigh_resolve_output+0x51e/0x8f0
[   47.858776][    C0]  __neigh_update+0x9cd/0x2b50
[   47.859259][    C0]  arp_process+0x96d/0x2540
[   47.859731][    C0]  ? nf_hook.constprop.0+0x453/0x720
[   47.860265][    C0]  ? __pfx_arp_process+0x10/0x10
[   47.860771][    C0]  ? __pfx_nf_hook.constprop.0+0x10/0x10
[   47.861337][    C0]  ? arch_stack_walk+0x86/0xf0
[   47.861823][    C0]  ? __lock_acquire+0x509/0x2110
[   47.862329][    C0]  arp_rcv+0x3c6/0x510
[   47.862697][    C0]  ? __pfx_arp_rcv+0x10/0x10
[   47.863115][    C0]  __netif_receive_skb_one_core+0x1b4/0x1e0
[   47.863632][    C0]  ? __pfx___netif_receive_skb_one_core+0x10/0x10
[   47.864211][    C0]  ? process_backlog+0x330/0x1540
[   47.864657][    C0]  ? process_backlog+0x330/0x1540
[   47.865112][    C0]  __netif_receive_skb+0x1d/0x160
[   47.865557][    C0]  process_backlog+0x382/0x1540
[   47.865994][    C0]  __napi_poll.constprop.0+0xb3/0x540
[   47.866468][    C0]  net_rx_action+0x9b1/0xea0
[   47.866884][    C0]  ? __pfx_net_rx_action+0x10/0x10
[   47.867336][    C0]  ? napi_skb_cache_put+0x31f/0x760
[   47.867801][    C0]  ? __pfx_xfrm_dev_backlog+0x10/0x10
[   47.868275][    C0]  ? napi_skb_cache_put+0x324/0x760
[   47.868742][    C0]  ? net_tx_action+0x83f/0xf30
[   47.869167][    C0]  handle_softirqs+0x20e/0x9e0
[   47.869592][    C0]  __irq_exit_rcu+0x184/0x240
[   47.870022][    C0]  irq_exit_rcu+0x9/0x30
[   47.870403][    C0]  sysvec_apic_timer_interrupt+0xa8/0xc0
[   47.870907][    C0]  </IRQ>
[   47.871167][    C0]  <TASK>
[   47.871427][    C0]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[   47.871958][    C0] RIP: 0010:pv_native_safe_halt+0x1e/0x30
[   47.872465][    C0] Code: 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 0f 1f 44 00 00 eb 0c 0f 1f 44 00 00 0f 00 2d 29 f8 15 00 0f 1f 44 00 00 fb f4 <c3> cc cc cc cc 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 90 90 90 90
[   47.874144][    C0] RSP: 0018:ffffffff8fa07ce8 EFLAGS: 00000206
[   47.874676][    C0] RAX: 00000000000b725f RBX: ffffffff8fa91740 RCX: ffffffff8bd63249
[   47.875366][    C0] RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000000
[   47.876065][    C0] RBP: fffffbfff1f522e8 R08: 0000000000000001 R09: ffffed1005686825
[   47.876762][    C0] R10: ffff88802b43412b R11: 0000000000000001 R12: dffffc0000000000
[   47.877448][    C0] R13: 0000000000000000 R14: 0000000000000000 R15: 0000000000013bd0
[   47.878142][    C0]  ? ct_kernel_exit+0x1d9/0x240
[   47.878572][    C0]  default_idle+0xe/0x20
[   47.878954][    C0]  default_idle_call+0x6c/0xb0
[   47.879377][    C0]  do_idle+0x3c1/0x5c0
[   47.879747][    C0]  ? __pfx___schedule+0x10/0x10
[   47.880182][    C0]  ? __pfx_do_idle+0x10/0x10
[   47.880592][    C0]  cpu_startup_entry+0x4f/0x60
[   47.881023][    C0]  rest_init+0x1ee/0x330
[   47.881400][    C0]  ? __pfx_rest_init+0x10/0x10
[   47.881837][    C0]  ? acpi_ut_value_exit+0xff/0x180
[   47.882293][    C0]  ? __pfx_kernel_init+0x10/0x10
[   47.882738][    C0]  ? acpi_ut_status_exit+0x103/0x1c0
[   47.883205][    C0]  ? acpi_enable_subsystem+0x370/0x5b0
[   47.883687][    C0]  ? regulator_has_full_constraints+0x9/0x20
[   47.884227][    C0]  ? __pfx_x86_late_time_init+0x10/0x10
[   47.884724][    C0]  start_kernel+0x3f4/0x4d0
[   47.885130][    C0]  x86_64_start_reservations+0x18/0x30
[   47.885614][    C0]  x86_64_start_kernel+0x13c/0x1a0
[   47.886074][    C0]  common_startup_64+0x13e/0x158
[   47.886515][    C0]  </TASK>
[   47.886790][    C0] Modules linked in:
[   47.887137][    C0] ---[ end trace 0000000000000000 ]---

Drop a datagram that does not fit in an empty NTB and count it in
tx_dropped.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_ncm.c |    8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1034,6 +1034,14 @@ static struct sk_buff *ncm_wrap_ntb(stru
 			put_unaligned_le32(crc, crc_pos);
 		}
 
+		if (ALIGN(ALIGN(opts->nth_size, div) + rem + skb->len,
+			  ndp_align) + opts->ndp_size + 2 * dgram_idx_len >
+		    max_size) {
+			skb->dev->stats.tx_dropped++;
+			dev_kfree_skb_any(skb);
+			return NULL;
+		}
+
 		/* If the new skb is too big for the current NCM NTB then
 		 * set the current stored skb to be sent now and clear it
 		 * ready for new data.
