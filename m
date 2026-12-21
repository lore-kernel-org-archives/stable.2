Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870108;
	b=N2YRFxtCPJDP89TRiYmVeLbsxS7KXpuPy9sorJ4Azc7AYRjnlwZhlcq4NGfDOGXonXlJ
	 XD/MxEBXUcDUWiWaSNN3WP/FcRVLLfloWY2+tOAqUC64I64QqEEe491P268fTSbPm7gsB
	 mewszPaVqHJZsDgX20rZE9xVNPsri1pp4A+FVjWJCJB0sNMqE88hUuFRVWLu6wwFlFjab
	 NeO5HhsPlQ0Xoh4H1Ooj7xUEIfDD/Odtk5/C+1LyeRyTm5hFZpP00E1+y3WNu4KIznMyo
	 w7OceA6YEeWCAWIZHO4s+fwrHlfzBBC6ayn/rsQffAkinMTeOsFrQfVouMKLClEv/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=ZEp0vIvWyCN6XyXTuEYeIL0iH7vD4Eekn+1zsVCYPANo37gQnmpa9UnvHy8FiLVdx8TT
	 FFU1Q9m0iToCUFiNJeXWFQZvJdJPhnGI6us934G1Pc3AqNbEZbkS7JRRJN0NEYvY/yp6K
	 QHF53dZSTjI0VzfPJfWXwEfx2Gp8NixcU5VAUbd7pAJ5nWDjuj0twEN8Y0d9N1zLeYqVj
	 XOZ0WYfH8tqcHmof72TFbfPQjnmM8ifzXDRkv7rybAh9cK7jOHDvcc8nyCXnNpZzl5Pw4
	 NAyA715i1lQNwHFWaxFoiOnSh7MnaFtSWt1/gHz2D+f4HmsdCrNBJJWLv6wNisTtghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkVE8KCu;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2323F606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2323F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkVE8KCu
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952968a0784so173275985a.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870107; x=1798474907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=PkVE8KCu1r7IWNIpzGGcWJ06UKEnACYYEHh4drwAel2tGiCtPYMDviRoCA9l7qTUdp
         PWxE+SLtS/GWZK3QHNCjRKBwc7cy9ouc5f3BTEVYus46cMsOmPVHu8LU+a14Xsx4ix82
         9TGMkn0ewZI6kjSk/ICKeyFE0vgxEONXeW+Yc3gS/jeBFMsH97SjvI43g+s8gdLkKdC6
         kMkwBAqXfGdjfbICNKjstWDOWiitNzmcFFco3TJG+LxLqymWrXuZAaJ6O8gjNogyEr8m
         00RixTBt78Um1J//YVCCAtNIaj+EKoTKx3yG+rexmOUvUb7xVs37C1orA0kjly/4quVX
         OuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870107; x=1798474907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=uZ4gFBzTbwTYK7KfI0rL32nM7Yhvuua5QcMVFJq09TABFuJuZSLGRk9O9KPHCIiAfm
         1gAEWlUfLu7OzbVj4TicjPoz5eLPa72TLu/viH56pjluZ2QdmwtknLzvxjG2Qk43GayQ
         dH+3LJ6P+aH2mDFRPKUf/WkAQk+x6SRpnOdsGF/53+B7bMW11JA3uMXK6PAQP04hrcxU
         Bcb4zQs1OMhRahF7MzOpznJDaOxlNhu2MlsNLSAUiWLhxZOpG3vJFzjJiLM7/Um8WnvT
         +acvFH4sJqnM/nXAMh9/FiZyCcqEt99Xwb1HEKKd7S5GUqBaidzv0E3Yo99MKDhP+Ftf
         Pv4g==
X-Forwarded-Encrypted: i=1; AL+hErELrJUeShd9N/5+yhb2ucDW1ccPW0nyGFlnijh79f6zkBSyB02Mk616ltzcAg1zW4F9lHMloro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpLMfWcTpIOvFmyzLOk33/OQqVIn+jYsoTPHXD/kpVs0ZUeulJ
	Fd3RnQ3U9cWncw/xbPY6BHIQpEdfUXZp7JkBX4XL08c2mycFFARH/ERqC11h8Q==
X-Gm-Gg: AZFdTZfPHJfeIcUhgddT5yFjD2K+JtZpG/FmvhVjcTimbPJvMfVQKlBvg0NCGXKiP/y
	QA/yNJJntVpwSCZJMm5lTkDj93s01BbaA+fv59KgeNHtpWec1U4u29yPIl68ItcCORGSMzYjZuP
	yJFiW/ULgLzw4X5Q5Y8qXLNyyvB7MnIkKwKSgWY8ymhTi7kQdAmAnG78fWEA+ZUX+OoGNhSD3Px
	VFKAvFSi8SJBoKjVEgZINzwPQAsaDoM+YBmlvYwx5rQAxb9FB9wzd3Pcv5cr4H0tuQLqZ68Wu42
	jz42MhjXJF8vGqW81TZ6XDfxa/rubjOZuGmfUy8Zvb8xWWXNfC++LCpkX4RvnYwzLMaUfSd+23j
	sBNvpRgIPu7PTE11YYnPsG+bVbYaPrhJXIxvNre56Zwdg+YPZQDzboBXokZdEuXoY6KAxIQL7st
	ucMdWBaKgwh5EHTnSvaeTNHbdnJWqK/rJ6B9k5wRiu6kveoyAwrbdhCgRvyVqVJeH3ZSusvtetf
	FUF5W4QHI+Jje+zNPk2gN1Z472K4H3lMdYBhUD3b4eYfj87xfPeHHxhQOy9EdVk3B6cyEkekYwF
	YkhwxglepscVatHXagX7JSwtU9VATYDO7n0FUtt3qAuhmGYo9TGmnBvShGJnF3VDNpIfHEmGfUJ
	PwiaFecz1T7v3dt2BYy2MZ8NnecgxVg==
X-Received: by 2002:a05:620a:454a:b0:955:58a1:57f5 with SMTP id af79cd13be357-95558a15992mr230991385a.22.1797870106824;
        Mon, 21 Dec 2026 08:21:46 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e03c0ac9sm590998085a.43.2026.12.21.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:21:46 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] HSI: omap_ssi_core: disable runtime PM before removing the controller
Date: Mon, 21 Dec 2026 16:21:38 +0000
Message-ID: <20261221162140.9162-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012032.21172-1-gyf161023@gmail.com>
References: <20261221012032.21172-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
