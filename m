Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252527;
	b=zchGFSeqMAp82K5QtQSbPtLKjyguuYUHbbt0rrs0mXMWn81PPdwXEtXn+vc/wE5zQHSD
	 JqyPr3SMJPnX9MPOZv9NBJ+tfsNIn1Tvmf6/QJU4GLy3ZLFL8KqlwxARPVbPSGgBYS/JT
	 F4+NDCN2Z7K0vTho9/Z6ed6uZTq8Z3HrBccZ/1evvnxlB59TnFHMoJ07cJb5T1hhqVZoY
	 vBbZlb7ibsRM54dcgnDEaoV6ve1JDW0NaOAY0/5uyUWn7cTcNazVdDyh/PuoG+GyS00fR
	 0p0XRc9HFxeWumKMvG889Rmpe5OMUm9NuvTKpuk57ZDdzWS5bcqcSV4eYIeChH16/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
	b=cGWcgjHdwu/gL9hDg9u/bloVgOmnpcpBF+hNmXdkmPs6UQ/QOBmJvAJCuy4BGtq5X3VN
	 nbovEFHBwAF7IWc91ypPT6jRHq46kqi2VIggsoWzJAZUYGANb9FY5lqrrV1WKzoGfUaPo
	 1pac9Lf5olm6oFgyJDGMYHqN+b2HoXs/Fisaj1FAYFJfXtTwfG+4+4Bq1+EEv70AkZdTW
	 zlvgd6W1YuIbMEo2/YlD7uxpjxyAn8IqfWOPSPcs613tT6oLPfIL9BeWWyQFd6BaORTqg
	 07jUcEBM/CkGrVa/iC85fiZyKNcV1C/rUBmZdz72wF9KZaf5J11eGEcy/XiXQQkX85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=af59m3Kq;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE53606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 23:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE53606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=af59m3Kq
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862a19300b7so4523438a34.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 15:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796252525; x=1796857325; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
        b=af59m3Kqnrxa+gwDEb95I71Y0NDLTXFuthnk6HmVjU6u3t2vSmPRrHRPWs2e8Br/pj
         cMkm6JV7Ulyt3U6wS7KGzFZqyw9MMNFFzQ208mpwN3xfmTzCD1Qo8FlbkhxQesa9taKt
         OYvxSweW1IVed/XtMUcGnCnM/moLKDrr+b5LvhQ/T+JLrgZVAi5H4ZaMqlb0L20Xx1Kq
         2cvZjTqJbbiBlSRgz5/IY7/n548dIxiUg9IYPwXTeZBPBJSUtYBra09Wla/SoQiSDQDf
         oeQeIpFctY1UJ7FCGzHU81K1KI5tsdWYczIYI5bonW643+MP5QpHX4sN63P8+Ue9+pVQ
         wIxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252525; x=1796857325;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FMUd/RCo+zL3G+Kb5CiGUDeViPqp3t7Cd7qcpPZhoA0=;
        b=1CXtK8dCOnIK1ptpJGy97QQEfMuZpBmhB8DWub7o9HPeicHeAMfjRnq7ICGXmqYL10
         POztz+mQbUQY+1ewcE5gXVQmnd6iZy75kaLT03vVTKbdO/SxBBR3YYBsvnzU0JkMzydx
         SZAtvisDGeYFxEBXeY4LWkUJC2/EV4MSGiuEH0f5V4k4co0XDdOoeNdJ01zILcXzBaMd
         RPI33+qRURk309tYW0AAFOCeHomwUxqqNp+odXkpeVj2z18PhSJhcTXqXyhLMDvOhShZ
         5Xmc7EggoK3ljQGdlvNAyoeelwY4ZjQtHcZXMQK+11A5iEuZx2bnuG0rbvXrExM8nMS/
         wLaA==
X-Forwarded-Encrypted: i=1; AL+hErEhrW73qyWd+IRPjPzCaCCpJks0WzPGdUKJn8GI2CSOWUuEk7Dc/iKyPii4Qqh4KjP7AByoPqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z993TfZORi8spp6HzkhbNcKKvwO8oC6ogxa2EhyhVVo6dABvyis
	Dmzzrz5JB/IMQ14QpE+B3ck/q/JnWghCstTEHJgkhTCnFN7G6fL2PdIv2khvCwFZbY8=
X-Gm-Gg: AZFdTZcMaDQ7n8rP3epuoeX26BbzwXF91w5aRAAK4mjdRdGDfNNGHL30iMAZuIyzei3
	L9gtorm+KThFcE+4i2cW+5vhREYMWyniAeQ50Ir3LhYztFHMZ/8/R6jJh8ioRXqAm47cfkjcYnq
	/u1NuTyh0+vS9vAU7QlXqwbDwldN6b893sIKeKSf7a4wd5rAa6iy/SxnuyKLYfP0GyFPEYOqUXM
	ohl/82j76fNg8gIEsu4D9Yfe7tjisK9pjNzN1FDxdzGGyKOccTv241P/axNOeiGFi5cT98fCzBu
	R6r/Q270DT0UQDIF37FmFLQbxbbgCgszZilWGmbjulh51YEb+1qic19I04fVHN4mO2xk9WVowME
	2mBT6OwKMwlS3bLorLC9mqthq0UqQsDtUwaBcwUXcym5aBeKShz3H/gbH+BswE/FPKEA2tctj5h
	RmI7BMJMNQcdbilurat0Ukvgsa3CDa+QPiyZbPjyO+0xAOV+l59EH+6YIA3i2D4y6ZPp/8Zn9Zd
	lBMWOuhn5hIahVuR9BLCiE8S/nqdi+ouwfITc3zYh8n03ZyEZ+53nRKkNWzqC45dFMYabSlB7CK
	iwtc5x6xb3EOS5UE
X-Received: by 2002:a05:6830:4c0b:b0:862:b2c2:9abb with SMTP id 46e09a7af769-863157a6e65mr41843660a34.15.1796252525187;
        Wed, 02 Dec 2026 15:02:05 -0800 (PST)
Received: from [127.0.1.1] ([2a09:bac6:947f:1cd2::2df:b8])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863c11a7b3esm8409370a34.13.2026.12.02.15.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:02:03 -0800 (PST)
From: Frederick Lawler <fred@cloudflare.com>
Date: Wed, 02 Dec 2026 17:01:46 -0600
Subject: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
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
Message-Id: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MSwqAMAwFryJZG7DFD3gVcWHbqFlYS6tSKN7d4
 GZgGN4rkCgyJRirApEeTnx6EVVXYPfFb4TsxEE3ulcCZEuYXcCVM94hXZGWA62yujNN1w7GgUx
 DJOn/7QSeLpjf9wPlTRz8awAAAA==
X-Change-ID: 20261202-ice-xdp-fix-upstream-c1c25b0547bd
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Michal Kubiak <michal.kubiak@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org, 
 Frederick Lawler <fred@cloudflare.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3106; i=fred@cloudflare.com;
 h=from:subject:message-id; bh=fSQ6mfWMWoTnPAwLrrhfloCu4Zvfiwo8McND+fqM5k4=;
 b=owEBbQKS/ZANAwAKAasltHYDktNtAcsmYgBrEKNp6BsIBjW5fwXTFH8Nq5d99W4mVvORSyfmV
 ikbL8KRvG+JAjMEAAEKAB0WIQTLNBqMVmu1PHvjOe2rJbR2A5LTbQUCaxCjaQAKCRCrJbR2A5LT
 bRF4D/0W5NDcIrOot6DsUvZvHEW7H+6tdR5ZDuzEmm1K2dR/02+2NueAahHK8hVSkDOfIXqHA9H
 mFW++E52tMbSIETR6tpm/3VUdiMq1VGt6fBJIoBbghtLu4lYY53H3KiyP9xN/XFrH60WSYEOT7c
 tNN6vVSJQqfvFSYAu79XIMD4dVUujfpe+xUARN6zxF2F86gc4GO0GIfztp5wi+ZRsJooO5CMetU
 ZjelBwCxV6ggKfvH3gyz8vUO/YoPaH5vz6HWkbGQ3ED+8LkmfIRd+YSAR5a+Z+hmMOD2vrnoi5q
 aJy3aCXgXSu/QIQOnZG4Gg1oFe0J4frSNT7M/OKrvwA8y8tNHU/dIdGve54WuG5bo706r7WOwY6
 WWZ7GF4W9UhaHqiaQoWpGZVw8jJzwEkFEJeLOjIGadImMY3dxRaUoXj+wCOKU2xnESUftuGkhA4
 eZ65r8e3dxL8r/lZJQf+So7yNzUXwWSEvBUuMLU+VfXBjP5nf67ELJM7AgvBdcDkOa+8XOUe1Q8
 t57VJbBlzlSLl+hWrtvqPzsU5etg3XXw2WrpkoZ+mf7fqu2GAZ2YeiASAbyuaXhIkEn+4GRNiU/
 s9wphV5UnoLWyKO/u6U0GO21W8k4el4kTtK55J+mbDsubyvU9Ci16SDzK+JjetlZiQ9FeDmMwVC
 fZ7jke9mkT1wiig==
X-Developer-Key: i=fred@cloudflare.com; a=openpgp;
 fpr=CB341A8C566BB53C7BE339EDAB25B4760392D36D

In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
NULL when it cannot allocate an skb head. ICE currently clears
xdp->data before checking for that failure, then passes the buffer to
libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
find and recycle the page-pool buffer, so the NULL pointer can cause
a page fault instead.

Leave xdp->data intact on the failure path so the helper can recycle
the buffer; it clears the pointer afterward. On success, clear the
pointer only after the skb has taken ownership of the buffer.

Observed on a real machine. Patch not yet tested on a real machine.

BUG: unable to handle page fault for address: ffc0e085fa000010
PGD 0
Oops: Oops: 0000 [#1] SMP NOPTI
RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
PKRU: 55555554
Call Trace:
 <TASK>
 ice_napi_poll+0xd6f/0xf10 [ice]
 __napi_poll+0xbf/0x200
 bpf_trampoline_6442499332+0x79/0x123
 __napi_poll+0x5/0x200
 net_rx_action+0x325/0x7c0
 handle_softirqs+0xd3/0x270
 run_ksoftirqd+0x25/0x30
 smpboot_thread_fn+0xf3/0x220
 kthread+0xfd/0x240
 ret_from_fork+0x12e/0x190
 ret_from_fork_asm+0x1a/0x30
 </TASK>

Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Frederick Lawler <fred@cloudflare.com>
---
 drivers/net/ethernet/intel/ice/ice_txrx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index 35a480a1e172..a4b7d772e21e 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -1041,7 +1041,6 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 
 construct_skb:
 		skb = xdp_build_skb_from_buff(&xdp->base);
-		xdp->data = NULL;
 
 		/* exit if we failed to retrieve a buffer */
 		if (!skb) {
@@ -1050,6 +1049,8 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
 			continue;
 		}
 
+		xdp->data = NULL;
+
 		vlan_tci = ice_get_vlan_tci(rx_desc);
 
 		/* probably a little skewed due to removing CRC */

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-ice-xdp-fix-upstream-c1c25b0547bd

Best regards,
-- 
Frederick Lawler <fred@cloudflare.com>

