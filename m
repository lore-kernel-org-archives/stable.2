Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904821;
	b=D7U7bIa80ARJLknby0gMtzcPMbskyQtm00nSw84g6dWbY8prdKVFrLWTGwfC5PHItaac
	 yJY/3Ap4DUupwQDZskHP3+4VgBoHOPALjnprWYfAnOt+cHyZZxfpQ2G3hAOrg0D4qnTej
	 SCwrc8plY5ViYnmdzBV58pEefD/AuHpaNXgXb6+TQ0K5V7C5aIGEqeBHgjxHluBxJkS7V
	 w1tDlOpvS5clBQ58vz9NdNmN5ops2isuf+s4f63MqFaH9i9+7QjNpH6cxmMGqjwqZYByZ
	 IXhg7JZAy6bboXbn6CeIXsdExhDKpBkrbGDXGZYErFGI+rOTnlSKbA07fXBptfqLubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904821;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=Y5X1NSwPMMtz1ldYTjFhrehaHJLNfQ4ZAFCBIldbfAc=;
	b=NijquOmdz77NZkrf7I0d/m5DCoBl9eDsSqns4IHeBsT+3jpPLJGY9oSGZDfb0zy7IHpK
	 +xLFQQ1Gr5auS1rI5gi75q1BLF3mOnmYQZwF1F9htLF0L/wYXEtP+NX0OwNmjpeF6sQJg
	 jVvQxxLNLQ+Cwb9bczZNFEqrZRk/GVKtQ7/r+h7jfjHsRLCVobR8K48PD91Pd/E+GgagG
	 m8Z5I6Bhg7oN+a7AHKYUrdK7SPmZ1wp7Gd7x+Aytag5DM8aKKreEkXeofTlhLMpEFVWxN
	 RYofrXH7jnurGkPlZ6BEvELBIDSEf4XdjzJwEQ87VX60D8YOiUBx6VwBDMdTdsg84Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HdiiOllr;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B8E606A336;
	Tue, 22 Dec 2026 02:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B8E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=HdiiOllr
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM20HWd81306355, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797904817; bh=Y5X1NSwPMMtz1ldYTjFhrehaHJLNfQ4ZAFCBIldbfAc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=HdiiOllrIt/Ss+Xk63bFAQry2Gud9g5g6E0cROTRIxqp9MBx1D+cXPsqbPJKzqLKN
	 kP06mc6PGua45RcRkZwEO1klCIEYVdleJyKKg9c3kW9ksawT7HpFrJkI+Byj+TCPf7
	 vowZIDtJ0JgCABXEXLUGs8lafc8nDSW6zKem1VOf66d6jEv+91Pr+WXP/t96WBk+2M
	 M3lk+PHiAo0igjHRGaVI9u+A3A/YuuopZgJFSbM4FC2fLcSuikklX5+Rp+sxzQiFG8
	 KwXwCiVdLuMDsLQHsr1ye/uq+WyjPPhksDXt6bKwTMZmVnlIFET5zFGMQclYXxZEZy
	 0At52AfLqBNxQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM20HWd81306355
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 10:00:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 10:00:17 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 10:00:17 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Yuansheng Yang <0xbeac@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH wireless] wifi: rtw88: pci: free IRQ before tearing down
 NAPI and MMIO
Thread-Topic: [PATCH wireless] wifi: rtw88: pci: free IRQ before tearing down
 NAPI and MMIO
Thread-Index: AQHdkWXQY4jCm7THHk2s1tA2228I1LdoTH+Q
Date: Tue, 22 Dec 2026 02:00:17 +0000
Message-ID: <4bc4fcd5eaa9460cab6f48a1816f96ec@realtek.com>
References: <20261221161029.557164-1-0xbeac@gmail.com>
In-Reply-To: <20261221161029.557164-1-0xbeac@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Yuansheng Yang <0xbeac@gmail.com> wrote:
> rtw_pci_remove() frees the PCI IRQ only after calling
> rtw_pci_napi_deinit(), rtw_pci_destroy(), and rtw_pci_declaim().
> Because the interrupt is registered with IRQF_SHARED and the top-half
> handler unconditionally wakes the threaded handler, an interrupt firing
> during removal runs rtw_pci_interrupt_threadfn() after BAR2 MMIO has
> been unmapped and NAPI/DMA resources have been released:
>=20
>   BUG: unable to handle page fault
>   rtw_pci_read32
>   rtw_pci_interrupt_threadfn
>   irq_thread_fn
>   irq_thread
>=20
> Move rtw_pci_free_irq() right after rtw_pci_disable_interrupt() and
> before rtw_pci_napi_deinit().
>=20
> Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>

