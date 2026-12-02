Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207674;
	b=VPlFAj4BFbYoQ8reCVl9M9/vaG9YwhBDKqxdDzsGfKf1scSkAuMPXjUlh6IDiqGilkWO
	 mnxIe8nfdwUG2mfFfWnOKfsnZK788aoE1jYd2YKClP3HbaktUBZJzWL0x07sx9+cyT221
	 qvLHSkvk/enxdipc//djkkSTuu362yohKWUc6YDIu4c3odls12UoqomApgqOQVvtzlvVw
	 nAHApw85B81dmRsgp8j/1z8GGUHeFW7GmCN9vZxX0w8vos1R0msxzNvp5W0m1Oi7LeuYH
	 ZoydVtMINHo6u0+JwLirEGWWk3pYlYVm8/4zx1IyeDVE3SkKGadP2w1TkwZC8M3Dzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 To:Cc:Subject:In-Reply-To:References:From:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
	b=G4LrEXqsFIV/j0i+qODDPWRFRxUhYl/7l22xQPwquPFgInJMK9abDdwJxlOjyJmXu9z1
	 i2rHbiy4e+sViLP2ILHZQ8PVYbgA9tcCgipl4cm/e11uZrIkJ81REunq6bj6OmfBUB9sa
	 kwtnzhONaffUIRAYkS6iFTc1TFL73zzSxsK9BajOr+4aEqNwF8ABkKX3XEcSs5+lxsTT4
	 c+ImZCtslxRXt6YgGISQHnDARXYRs0BkWlJmSBqL0EkFQUd54+1hJms0ejvRwe3YJEg3U
	 RdlV7eEsaWrWE4ok1o13om8Xp3Cg/ZBAANbkqVGQnwtV/9DEEPngrJyTrUCpA41Scvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946D0606A32E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 10:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 946D0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m+vJKqKf
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1552684f8f.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 02:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207673; x=1796812473; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=m+vJKqKfvgDZ5HnTuhtyxjfvFlC2nG7OBvpKXBY39eZJxmdOI46kzmUi2tTa6P29k1
         HvVJRf8bnYAh+FHEcr0+PTJGUIo/l2RApTA12emGS/xFM6eLRg4/xPkzka8LpDxwFX60
         LrEZnHbUMNPUlYt14m0bGSNv0zfkAJmR4nsbo29qtE3VpMCqO3PZ2DpL1v3u/N67qas8
         ROrY+BlVekAMF9X3fdYFs7B8gjfR2VgxUc/KqHXrIet4YVQXbhJMCGORHsywXi/yKbp8
         8IP8k7vI2sKDYoB3Mcis7dtKXZaXchX56JgXzctjFnsLTXu2KRAWcCDXOs65O7E1zwR+
         BKaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207673; x=1796812473;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :from:references:in-reply-to:subject:cc:to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6mP5PT1/54ajMNgM4b2s2/DYSkAzObgL05ZO9rfxS9Q=;
        b=XqryMOMwObWF/ph6xmPBuZFgiEBiyOBVI5VKk5xoNVF1MFvUc8aamo0K/6B4vYpvlM
         cFitE5lrAPdIIC4QXQYvZje/tARuYb1JNET2XPtqNgq97JoPJKo/S3+8eojQSEsRQxyC
         czMA0TsCBs0OBrA9SqVb4pGIy0iw7eL67/TX3BJAUQtfPjkYIn/zHbiegwDZ+ECt2pDw
         d7xTsVrNscgI5oXzNRVOLmEbN8SpUuhNuLt4DE68GmKlh628xnKcZcqKfiBECT0OLyIv
         6yII3PF0kt3pl2lTNgpgypGwllnWAHJgBlPhKJRDTy0FRIFz1P1GMNqT/8tfVAc8VCs3
         GYYg==
X-Forwarded-Encrypted: i=1; AL+hErGCDPn03aNM/6s9c0tLMe14j1Om5TNYqzBPxH74YwmHtGSjmxo59Ivrq+SlW6/WdtsA4HEfyTs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BWmO3oD098tPp2S5IZkdWg0fy5TD5xRj8JPzJYNgBGstuFuKr
	tCVk/SX/bWeTEo7fLtCxA1qZju6mhFePhsswhcHLwEKA1/XkvAPFTM9+
X-Gm-Gg: AZFdTZdOA7FuiVQXPrYr7gr/wZhjiYv9gfJz0EcqZEgqk+2o7xN/4YQf6wBco/bCNNH
	I68Y7SlmV1nrNId+c51Y8ZpX1+e3/A04hpPYR1V0yybvykfLhTHYup24SS9Mj6wfz7lntOmj0yF
	342pO4FqPYEPyv6M6RWliYfeQ76zHlVmOxF1IpQypA8avidasbkQ+ZuxR/OKDQdWD1PxUoHBtAh
	ADj+syDs5kBnawEnDrBrX0Jz232qHYYKkb87HtJTQtqBLZba/ppR3Q/4lIff3X8r3YNQxBbUq8d
	hpA24SxnNkW97cQX65//+Gg0CC+VQRdfuX2Phd5OPOReNwIQAfiPjz1Jvjl1pFl5jpg4L1VxDBY
	WIw4aJSF/A8bCVHSaruuqWt37VZE71nWGpCk3rerT+cLpx3kXHr8Z2RqsaZaLC5Bs6wOtwrOlGI
	Inhh9PedOzBpA3cq0GYi8hmyMpH2GeNL8lYZ1viOeYe7DQ+Ez7DJtgt1LmJOUq590azvTL1R29e
	qrSeUibB6CdLMrU+W9gTGPq4cL04JIW6zCphLMOZAsskx6iEXmxFNG2e7WaW7RFidgptBvHtifo
	Y9Hjuy2Nb0T2s578P31AnWhfc00cFVqA00dBpAu2+cAzcdCUVsp8gbno2gDIwEyTbn6zMdbZ7RJ
	wWf+3rPTAPzQ/yOES3w==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a61 with SMTP id 5b1f17b1804b1-4bbdb7730b9mr7156465e9.22.1796207672426;
        Wed, 02 Dec 2026 02:34:32 -0800 (PST)
Received: from [192.168.1.86] (93-51-0-189.ip298.fastwebnet.it. [93.51.0.189])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1454688125e9.13.2026.12.02.02.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:31 -0800 (PST)
To: Andreas Haerter <ah@foundata.com>, Gris Ge <cnfourt@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 stable@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>,
 Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
 Devin Wittmayer <lucid_duck@justthetip.ca>,
 Stella Liu <yu-ching.liu@mediatek.com>, Leon Yen <leon.yen@mediatek.com>,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
In-Reply-To: <20261106055710.222567-1-ah@foundata.com>
References: <20261025140123.12056-1-cnfourt@gmail.com>
 <20261106055710.222567-1-ah@foundata.com>
From: Mattia Rombi <mattyro96@gmail.com>
Date: Wed, 02 Dec 2026 11:34:30 +0100
Message-ID: <179620767096.34185.3417221790955648382@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Nov 06, 2026 at 05:57 UTC, Andreas Haerter wrote:
> It has happened once. Two earlier channel switches on this machine
> completed normally, and the log does not show what tore the context
> down.

I hit the same oops in normal use on a ThinkPad with MT7925 (14c3:7925),
running Bazzite's 7.3.5-ogc3.1.fc45 kernel (tainted G S OE; its
mt7925_csa_work() disassembles to the upstream v7.3.5 code):

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Workqueue: phy0 mt7925_csa_work [mt7925_common]
  RIP: 0010:mt7925_csa_work+0x83/0x160 [mt7925_common]
  RAX: 0000000000000000 RCX: 0000000000000fa0

In my log a disconnect falls in the middle of a channel switch, and a
second switch follows the reconnect:

  10:27:28.49 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5500 (80 MHz)
  10:27:30.08 CTRL-EVENT-DISCONNECTED reason=3 locally_generated=1
  10:27:32.84 CTRL-EVENT-CONNECTED, same BSS on 5500 MHz
  10:27:34.12 CTRL-EVENT-STARTED-CHANNEL-SWITCH freq=5180 (80 MHz)
  10:27:34.24 oops

The aftermath was the same as yours: WiFi never came back, the reboot
hung on services that ignored SIGKILL, and the machine needed a forced
power-off.

I have no reproducer and have not run the patch, so no Tested-by.

Thanks,
Mattia Rombi
