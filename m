Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363815;
	b=0gzfzTEeXykwFTcjEBh0T/F9k1I4h1UBl9cGtYKWnDO9qQxMWWBp0PYkvVQm5ljFrIVj
	 H4WHjIf9cZhYuV90E2ui8xznrzYHnELKAfqHKuv7TGkmy1OyJ/pWvrRM60Ffm4koZss7c
	 RT0nFGHuqOPzj0ZGFKas5Xa2H6aqRiNwLB4gilPiyYhytp8uvEA/m8jaIPKLzwriaZI+l
	 YDjxJQRwYMVvaYFxApGQCLhDJFtid3hSIrDrbtTE1B4UiKCF7XP+0rQfSS2giegxGOWu7
	 N6mnK6J+x0SjoVH0b/MAdeZzGFDi5HcWi2TNGha3e8o7EvkIlDb+a7i8yc6mmYzFsRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363815;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	bh=XE15tpBhKIT+OcvfC3XFuzCTfHVeU5HTUh67QblJ8r8=;
	b=i0wEp8JjJStddkoQTvEey8HKjdoVxsNCCKRY+5eIE7qBKgfy89a3gm0SWYhagfsrX9R2
	 rb/eDOnezK+w+6bUYRxK0wlOdyAsMO40QjPXx/UcwzVYMiM8PoigF28e5x1xgjbpLA+fo
	 ofio7roaAebf9aZicakTnEN3AMY6gpqGrFITh1zMgNa7xJeLO7CgbQp5cXPV5XAUsAdzS
	 TXw1b1mR0bwwx390xa6KBx41h6OCszMtffir7okaViX4kAvcgCEJr1PHXqK394xsnVoqf
	 aUP6m8aDcaxXENxgJK37jtvEcInlhTKMFTbJAPpCgJbu6LzSZ+ETVP7J4zf4qAmVrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=uyaMhlKu;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36FF606A333;
	Fri,  4 Dec 2026 05:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B36FF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=uyaMhlKu
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B45ujAS32570692, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796363805; bh=XE15tpBhKIT+OcvfC3XFuzCTfHVeU5HTUh67QblJ8r8=;
	h=From:To:CC:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type;
	b=uyaMhlKuz6/f5jUZQcVwlHlvUyfs0+PdB1xRgtmmUMf39nmTYI6g4CHYrtanzbuPg
	 osTR8lmvY9mRTG2lQ+f3n/uUJ9qNPXMSRce0r5hIG9dNRvzkl8CQX8sCF3gWSqy+am
	 nT0IeGsaXB6XFmUvqFB9BWJ7ecekW07ZF94sWLjJONQ8xshF/3oAm5ndBLy2/UHX/U
	 DHqqm5uP6OHghUDiVlLpqFtOHwNNh8muilEekPrGET0yApVMV8O2ScwQHejvP7sbG5
	 iiTfy5uJwm/hp6MVSJYlNgICh3vvccOHlrBDiv9wqRiZoQiS7nyROW0/I6tg3ZjBBI
	 eaeohMdl5yPcw==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B45ujAS32570692
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 4 Dec 2026 13:56:45 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 13:56:44 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Fri, 4 Dec 2026 13:56:39 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Tanuj Sharma <ertanuj96@gmail.com>, <pkshih@realtek.com>
CC: <security@kernel.org>, <kvalo@kernel.org>,
	<linux-wireless@vger.kernel.org>, <stable@vger.kernel.org>,
	<gregkh@linuxfoundation.org>, Tanuj Sharma <ertanuj96@gmail.com>
Subject: Re: [PATCH v3] wifi: rtlwifi: fix P2P NoA bounds check using truncated length
In-Reply-To: <20261201073412.83583-1-ertanuj96@gmail.com>
References: <4999a75ee6e24db18c019bb6e5fcda6a@realtek.com> <20261201073412.83583-1-ertanuj96@gmail.com>
Message-ID: <45593de0-f010-48bb-a1ba-381184a7bf86@RTKEXHMBS06.realtek.com.tw>
Date: Fri, 4 Dec 2026 13:56:39 +0800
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

Tanuj Sharma <ertanuj96@gmail.com> wrote:

> Both rtl_p2p_noa_ie() and rtl_p2p_action_ie() parse P2P sub-elements
> whose length field is 16 bits (little-endian at bytes 1-2 of each
> sub-element header). The code reads the full 16-bit value into noa_len:
> 
>     noa_len = le16_to_cpu(*((__le16 *)&ie[1]));
> 
> but the bounds check only uses the low byte:
> 
>     if (ie + 3 + ie[1] > end)
> 
> When the high byte (ie[2]) is non-zero, the bounds check passes with a
> smaller value than the actual length, allowing the inner NOA descriptor
> loop to read up to 26 bytes past the validated region. Use noa_len in the
> bounds check to match the actual length used for parsing.
> 
> Additionally, the while loop condition 'ie + 1 < end' only guarantees
> ie[0] and ie[1] are readable, but the le16_to_cpu read accesses both
> ie[1] and ie[2]. Change the condition to 'ie + 2 < end' to ensure the
> full 3-byte sub-element header (attribute ID + 16-bit length) is
> accessible before reading.
> 
> Cc: stable@vger.kernel.org
> Fixes: 26634c4b1868 ("rtlwifi Modify existing bits to match vendor version 2013.02.07")
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> Acked-by: Ping-Ke Shih <pkshih@realtek.com>

1 patch(es) applied to rtw-next branch of rtw.git, thanks.

c60cfffd9c32 wifi: rtlwifi: fix P2P NoA bounds check using truncated length

---
https://github.com/pkshih/rtw.git

