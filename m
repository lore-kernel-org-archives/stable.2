Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527865;
	b=5KrvIodTSlp/SSNwjAOpcu7zdOr9Ofuv2S40uUOJwy7gvVGNdZMZftf1Mh6j6E8StbN5
	 HSV+f6IsqPJdarLfe4yv/PwaBv5vf02p/IQsFEoP0Sm8wcE31xXeHyAzRHNiibuUo7mX0
	 zkbnyeM6A6GfR+JoTu6nel10Pqzwr6htn86ekTsCm/Durg69wE2HnH2POWmu8hNTUguQX
	 rQi+1Z/7UEt4UikXkikaQtwaa0FtTLyAGylVJDde+kigzVpLkmVJRVrcaPXPEAg1S2WWL
	 leNPC/xt5G/qQTA+txL4OtBOXzD/uZjjI3T3qFzSCtycXie17YvhFOfe/aWXdfv8Z1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527865;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Message-ID:Date:MIME-Version:Content-Type;
	bh=RTsSWI8KIr485riM/wO06D20ueVLY4fO2juYYBtmgWE=;
	b=i73wC82J/RYiktzdpgA44SXd6U1HUCXCabA7QnPALVWokO8QBTOKXE3f9YQPwoB5GUaP
	 3awcMm90DrT0WBajMjQflXJzKcDMdTr3fZ3UPK5X5Uv/qJUH5r3UhtW5euhwZP3RTX6hF
	 XZOrTkYsytMrjLevZQSm6ONaWl+euhp9RiEhVbBgs2c8+UHwQBvRDKP4iQ8nNp5+OPIWv
	 NC9yjz5VJJrLLu3WGIweHIuECBH9Xau48FKXvAYDxuUvyH9zVE+1zPDbxj3/vAXIuB5CJ
	 ICtM46gN/i72GPuBExTpmCGWI3S60iI9EWNFJX9GQrKBXDscZf2oQ57nxwL6rLC6sSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EzXENwIE;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97B5606A31F;
	Sun,  6 Dec 2026 03:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EzXENwIE
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B63UYkR44059186, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796527834; bh=RTsSWI8KIr485riM/wO06D20ueVLY4fO2juYYBtmgWE=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=EzXENwIEDJ384B+w3w6oh+ubXxtKVKvpoj1oIL9WKighSVhY5ft+vTt57Ksemmu4U
	 FhvWwhaSUP7cKKUyP3KJCjYonisKE1HbC9Jjvjf5+qmfFB/lBEIf8exoZT8Pva7kRj
	 /uDuoYDQLGx6aYGmAV5BHzL+A6ERpWSg9tFm0jJsUItCLkEN0YXRD9/9EMeejkPTFq
	 7QnUYmM2LEZavt/bBU23XwCYXe8D1ECvp8qcutvR99H0eVZHQvODlR8/WPhQ8/Csqb
	 al1TcbofmgxWZlXMfF7ZpKNDMb7WW46caAIgpKo3I3HkrImO4HxcjEOVqUFlcR8h+k
	 /3SaY9jn8QyBA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B63UYkR44059186
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 11:30:34 +0800
Received: from RTKEXHMBS01.realtek.com.tw (172.21.6.40) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:30:35 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS01.realtek.com.tw (172.21.6.40) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 11:30:34 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Sun, 6 Dec 2026 11:30:29 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Wanhui Fu <fuwh1120@163.com>, <pkshih@realtek.com>, <sgruszka@redhat.com>,
	<yhchuang@realtek.com>, <briannorris@chromium.org>, <kvalo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, Wanhui Fu <fuwh1120@163.com>,
	<stable@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: Free the H2C skb if PCI TX fails
In-Reply-To: <20261205141310.2678619-1-fuwh1120@163.com>
References: <20261205141310.2678619-1-fuwh1120@163.com>
Message-ID: <c5275df4-b712-4af3-ab1b-7115938b53ef@RTKEXHMBS06.realtek.com.tw>
Date: Sun, 6 Dec 2026 11:30:29 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Wanhui Fu <fuwh1120@163.com> wrote:

> rtw_tx_write_data_h2c_get() allocates an skb before calling
> rtw_pci_tx_write_data(). If the ring is full or the mapping
> fails, rtw_pci_tx_write_data() returns without queuing the
> skb, causing a memory leak.
> 
> Free the skb if rtw_pci_tx_write_data() fails.
> 
> Found it by self-developed static analysis tool and compile-
> test passed.
> 
> Fixes: e3037485c68e ("rtw88: new Realtek 802.11ac driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

38484734f73b wifi: rtw88: Free the H2C skb if PCI TX fails

---
https://github.com/pkshih/rtw.git

