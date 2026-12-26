Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798259711;
	b=P0klyChzsGIoMFzUWKKB3akC97yoKMnoBCUlEeqG4pH41urnQWDUhjVGYj7QJUoMJtFi
	 Pjs5n5/UnUzTO7WZgHrP1wnq1Us/hTtzmoEljVb6Shb0GsbiJfFZ5Y5+ZCsI2k7DhZm+9
	 lnyhmROUiWVTULWaK4tUtxhnHKQKBpzKPIjQbJ9csbU1HifCC2wGVDqkYBZ7PXunqvyWU
	 /wrffmVlMkwvjhCgNnz9SvWkp8ZjxXjBz1psm7qYi/wy3hPn+eRwCoS+9VdF+Gofzy258
	 hWnKoBn7xzLgMA2drS0b5bpwNTyCisIRs8dxXvnUsBR1bOTttiYu1qwT80MHl3SN4Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798259711;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:Sender:Date:X-OQ-MSGID:
	 From:To:Cc:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=g7+dof3Fhj7GchbSskjUTpdjEMb4fE3PqC65VcmK5gs=;
	b=mnbRNLIG7e6dOApNox91g5ma7j24ZD0YkZc7I1CET+LOEu8S6npNOS8LGPQdFp1T3WCx
	 JA6dkmrYSp0eTsJhfNAidkL8kSNX52x3oWl7Pnuuxpf1RZzZEpYe63qNlLYP1vzV23VNF
	 5k97vjkvZYKRdK/OeqVzvl0VB8htJ1mFieXL9tfYd1LT6djBgi5X+qX8jm0EeQwaFs7EN
	 MVK0U8QSrRnN8YqO1EHsoKzDVvn1zk5lxcSq46/LIXLaERAWjSb3N11P4ozpgpxv1NfpI
	 IfsWHgcqqZTvUQXr89krJo6xsv1kKEzNKxHGy/SBuNEDs9NkxaCJm/k/gC3MXnFMeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Zxg+wVQk;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29760606A31A;
	Sat, 26 Dec 2026 04:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29760606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=Zxg+wVQk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798259699;
	bh=g7+dof3Fhj7GchbSskjUTpdjEMb4fE3PqC65VcmK5gs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Zxg+wVQkO+g5zV2+u8W8elPp+VZMobPEyVxf4HzXTS4aLfvTsipJqsJp0/UHvNko0
	 dV9f1cuOH+iwDR3so2/8NbLGK60vT8CZWwQsZnhXotCu2673cwy3YTGLh1RVgm3qwQ
	 nS7HMUxCySea/kJjWIjjLVYZEvrZVJmHDsZwNSd0=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 86EA3041; Sat, 26 Dec 2026 12:33:46 +0800
X-QQ-mid: xmsmtpt1798259626tw8n6kl5j
Message-ID: <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5Q0zt4vu2FmvheN2gZo/E8TVnQIuv0sMjyGKAK5asn7+9fjim7O
	 JsLG7DguX/V74PoR5HJAmIQbGZjzPcGbWjo+wq8z9ZMWesCR2+5pkf74gTdMZiSRSF3/4hF2LYkq
	 3eFCrq8TQy8Xy46MbcO5qklZ8Po6RypsPK714iKTB/soObEsEigCRObaSEKVCIsqDme/tNtz1HNV
	 Ns+hbjs9zW6e54x8zzNUlC9c33FaGQtK4XL00Loi2tFGNCjavL+EjpRUTedjlLO5XvisS6GAGdHp
	 BOX0YXXqm2zXCwnA5ls969ncynOfsrdHpQbDKPGAwvaWl896r+rz26ubViva/M3CPJc32DeexgtA
	 CgPt6BjGfwFayH3WS+kSGhpDCwNH8Kv4Zt3hx0uCZx1mMqZX+R6366p1LayhDUQL0GhhWRbbvhIc
	 Ue7cHPc2gF1luqjHxqzT3vByEJhkmGjbgzop14HuEgA9J5gTipEcM65+mVItNPmNSe0VTctuUOt0
	 EADdfLcYyCIceubZ+CmnnoDwJUzHSZetQ3eNsaaioh+Z2n1GWr5ta1JLk4UQvQz2r2ydV0uirzGi
	 iyAr81BQAQ6ydQsTzSxfYee7Z+kCoizj2xidOIHAFvBZK+PzIB9zQBylKjBpcvjdJkxxixE1RsLB
	 1+FDnfq9ossuCCIGT3ckX5qaDBceJ28EzAEXGtUUV18s/ON1qok/nK6BNpl1MKVSi96Rgt77x/sD
	 5JGGRwnPCpbnIU94Yp95zA1FyfMqd4BTaj9qMZpnFrySVtbvMTjc1pXTZFsqlKim7q789XKp9HzL
	 1McICBpduYl+TOXjM9gNBGaWOc0g3finBzzz+LpDDqf4iik3JATfLH4zL2fglv0I9vbEpC39fWpv
	 SlQo08EBEtmq2O2TIyL/eRUxcrJk27/4G2MufpUnQ35uPKN0HyUIQymYzUUJDZYNBKnSwGpszDqg
	 i8ofPW6VHjxQl5m5/CpT1VrlNP0TqOPbgT/mBpFAQkhhAaz2aMSLmPF0+IzL2ocTanb4B/BtLxN+
	 NnQu2xZZF1cN7sxARMIdCi8fzU+QTNPU2dnUwt2NH2mH+7fdj4TwI/fhUBPJ9aQNCW81b6yzPQ7Y
	 oak17Rj8NkWDjZCLRAh2UFfjaHHA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
Sender: pnut@vip.qq.com
Date: Sat, 26 Dec 2026 12:33:46 +0800
X-OQ-MSGID: <d05772805adafbcbb56e9c8d60649ffc@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, Alexey Charkov <alchark@flipper.net>, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
In-Reply-To: <ay8B7eWYmNs_wHuF@saturn>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, Dec 26, 2026 at 12:59:14AM +0100, Sebastian Reichel wrote:
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
>
> FWIW the unintended bypass for unused-regulator cleanup means that
> this might uncover some bugs, see e.g.:
>
> https://lore.kernel.org/linux-rockchip/20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net/
>
> It might be a good idea to explicitly not backport it to stable
> for that reason.

Hi Sebastian,

Thanks for the review and the pointer to the RK3576 HDMI supplies case.
That makes complete sense -- now that regulator_late_cleanup() can
actually disable unused RK806 LDOs, backporting to stable risks exposing
boards with missing DT supply references.

Mark, would you prefer a v2 dropping Cc: stable@vger.kernel.org (with
Sebastian's Reviewed-by added), or would you rather drop the Cc: stable
tag when applying?

Best regards,
Ruiqi

