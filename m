Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426221;
	b=FUV2wokWqRA7ADd7q56Qi4qh1oP3T9jb2Q+/dJaBHWAg1vQ0O1Y2qwYUs01SgzNdxrSt
	 r+1sU7nZJhMAux7R0q92OWTe6JZi0W5Zb5XKk2AfWEauYUT33iQsLr3Au23obnHHbFINk
	 oCl1Aa5vKuKVcfraKkXV++T3zK1iLOFDWntEuR54FMxvT3HgvEBsxhii2aUVm4dp6Fhb8
	 2i7RnlTJu2j9EDPPJkkW9qV+EajxRsIkQMGNI10jN0MK7KfFbM1yzM9qtHdSE2jQcLGnU
	 2viUoNykM6EyirXl5Gu8SxsYk5HR0MmBKKJa2tyLnkidCF/5BqcO0XepO7oueJPQBuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426221;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pVFOWhmc71SvXT9ftemLfvDYeypLPnhSskjErhVeQQI=;
	b=NdOtx5w9s1wic2H+rwcI8QrCtAr871EJdGe2OHscp7zxanExT9bFHHFIdzoIc54ZBXSR
	 byvuhd4xnXWuqinKVJ0RX2rAeIC1U46ReSfe40/153zvfb8XJupyU23GPLxId1yT5q8OP
	 Z5m4Hw7/rbakEiSbvtcSlHkNrYl5h/h01JqNfml+Cn9nXubgsFepzzdvfSEYKG1JMM1BG
	 6eNd4LgTi7YrZAIl3Qr+glGL9pSW3zWMxLPkNCFfPxMB1rneli6TiqpYjgOvUJHcIX1LK
	 7GUhKrBEdfTn2Z+28taUSMu6Pa4+NMl2RMMYgQEGH9k52zbyiN8rhQrP0TKaHoTdzww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esDYuokF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B13606A320;
	Wed, 16 Dec 2026 13:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=esDYuokF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA831F01566;
	Wed, 16 Dec 2026 13:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426221;
	bh=pVFOWhmc71SvXT9ftemLfvDYeypLPnhSskjErhVeQQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=esDYuokFHCZz4Px701VqFQBH1PNz/BaVjmrWxdEfpkOLceXzm3LqYmdDWm7JR33EK
	 jOGR07AxI4eXLQu0w7F+UK36bUjrc/8PGewoPrpyr7gxtSkKhnX28k2NU4ooJQi9z3
	 98rP8F+uo+z5nQbrUNsFcFXL83SmgwevYvF86r7I=
Date: Wed, 16 Dec 2026 14:01:10 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Gabriel Almada <gabriel.lmd@gmail.com>
Cc: stable@vger.kernel.org, maulik.shah@oss.qualcomm.com, tglx@kernel.org,
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org
Subject: Re: Backport request for 7.3.y: irqchip/qcom-pdc: Add purwa
 compatible for PDC secondary mode
Message-ID: <2026121658-absurd-worsening-15fd@gregkh>
References: <CAOusNrNLQxxgqWK96_ckiu0VYmAogPWtVo9cYQZqvLT6an=zkQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOusNrNLQxxgqWK96_ckiu0VYmAogPWtVo9cYQZqvLT6an=zkQ@mail.gmail.com>

On Wed, Dec 16, 2026 at 09:30:25AM -0300, Gabriel Almada wrote:
> Hi,
> 
> I would like to ask whether this commit could be considered for 7.3.y:
> 
> 086eac130a94 ("irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode")
> 
> It is the driver half of Maulik Shah's series "purwa: Drop the Hamoa
> PDC workaround from purwa". The devicetree half of that series went
> into 7.3.6 because it carries a Fixes tag:
> 
> 13ca1c0b7d8a ("arm64: dts: qcom: purwa: Drop the Hamoa workaround for PDC")
> 
> With only that half applied, purwa.dtsi declares "qcom,x1p42100-pdc",
> but qcom-pdc.c in 7.3.y only switches the PDC to pass through mode
> when the compatible is "qcom,x1e80100-pdc". On X1P42100 the PDC stays
> in the secondary mode that the Windows firmware sets, and level
> interrupts routed through it never clear.
> 
> I see this on a Lenovo IdeaPad Slim 3 15Q8X10 (83N3, X1-26-100) with
> 7.3.8. The three hid-over-i2c interrupts (TLMM 19, 51 and 67 for
> touchpad, touchscreen and keyboard) fire about 480 times per second
> each. The touchpad is erratic, the log fills with "i2c_hid_get_input:
> incomplete report" and suspend is aborted by those interrupts. Before
> 7.3.6 purwa.dtsi used the X1E80100 compatible, so the driver did run
> that code.
> 
> With 086eac130a94 applied on top of 7.3.8 the three counters stay at 1
> after boot and do not increase. I checked that over 11 boots and have
> used that kernel daily since 10 December. The commit applies cleanly
> to 7.3.8 and 7.3.9.

Now queued up, thanks.

greg k-h
