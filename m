Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166051;
	b=QjF4tKZ/uzToYLYmK85TL8ZstPO3omfMrutwhHE6UjrX0JORqk+hHhwNMrxJ5Wse6jCD
	 dTCfSuvx+7WOeU+OPM6WeVSJHUGlx/n3WUkoTgnqTBx5yUqK9fzz1vGi70K1PKoeFbY+M
	 K8Al8d+D0BQbbK41HTXQud6ccKS3/Di68yqlvEdQFiTb2VGCiEP6uSCmzWD4wRw1Bz36F
	 cgDXldGDeRX2q8kP3S4ic6FK6f8R06efqFkJ/I8qM0/LwHEtefVMPsuECRDO/aY19YsgI
	 217jHAErpcXodG1JiaAv2/ZcZgNCNSuIIg/+nqmp9IyCD03qtfve80D3kdsMsvv8DKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
	b=e1Uzf5F7OvUrYNl4hpXdetF7LGayoouRtlHkR1NVB5CT8G3uvo1XaWrhSc6aIPfYCzcl
	 OxIkh812UPASfndA/GjHHfIlwr9MoWHZIMcM3dInTvQ8wRwZNTk5vBioHYt3yiVQ9xzAK
	 eR2rvk7nSevDF9DhJcuJeFS5bYE1VFDvtqmCLyDiteM2miQPDBC3YssVxA2Un2BWYwIOb
	 fAWadPIY7+bZYK8pqtQUax9Cy6cR0H6EGNFi/1x3cBiZXke37JOmw+tyGwFiec7q6HPme
	 Q96mFr7kxXfVyN3aGf61vJB5P3VEH2Hj+i4gfXXR5GELax9tARFtJI3E87jQRegDoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C2E606A687
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C2E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUI+TKCI
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso4216950c88.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166050; x=1797770850; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=JUI+TKCIWhZ8Oy8qGJKbtVowfUSqtn2/LTSyZIrMDEdZkEJ+RlOK5s/OGvSpNIIsRX
         6rh2IflpNJW6lZ35VFrzNGP3H4PKJdlaTCePBOWn0QacUO+8bCGGuT8ACaYDFq6ETUpP
         D1/cNY4mdsWBgZZNBOuH7Kbk60ejiWRmcduO0fljUJ1GaN+zGo72V7R9Godg2L8nt0Pp
         /1wniYJCGj1pUVtP6RkJEUYe46KLkaVq077ZgVEi5M3Zs4o5i57weDbhnEJU2I20jyPk
         x8ElwatTG+fGgmn2lcaiTNsmQZjSGD4v3EBZQJSDHDsw0Czid2shvRxQfqByUwVF0acz
         k5fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166050; x=1797770850;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaCvLXnLRH/tfowufKcfq+dcaoDVcxDzvz5XKp5f8W8=;
        b=M6f8Q2ihN0PPePQKZF/AjFnr8rMDFFoYYUapwr4miqxFF+Y5jRiSrU4DhnD/5i5Dkx
         JCvFUFl1xCA5+l6fzFo0HcMuq3yoBtmnkpzMUgSFgTruAaj2MGhm309M8w0k/GTQls8s
         nOUIP9CSosRGRDtpzCWaBT2mnp9hL8oz5l4kf6f0VBUFyIbRDTVgFytU5XiMuEQa3FY+
         zOBlHV+9zxdS1RJf9fB3svvk5lts0TRwNFUoYyciN+0XgFFWZnhjgeS7+AbzpjFOS5uY
         bh+MAwDmNyKWtMM/NV2EqC+3pIpSPzN+rdxTFPKTCzpf+0jD/auUMlut52WGLwpF5AsV
         4WDQ==
X-Forwarded-Encrypted: i=1; AL+hErFGVzkEEyLHOSLTMBIcJr2VJnZXaT5InFkS2bmFRO/jDTNG4awTNZZSd76/CVa/FlDQby1UUJ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L+K6yNFI/kiitJlKih8O9hryzRZgK0fEXtSX8Rts6f1ixlRtO
	y5FdTYSj1GIZNlDyA0wRUZ4a6k1FX1GiDk1MsB1CzGWdDB4gU0Oygw+D
X-Gm-Gg: AZFdTZdz4NWBJf8JOAB+vUll2dfP+kPyO1STiVDh7OJgAasUE8vr1OOsoYgpxIt1cs0
	63S+6wG6FyfX1V1O4q4Wt7ADSMZb8Ov/FrQiPULfr6NA4vvri1DODzbb6VinRr5d61K6GQF3xRR
	B1kcL18gdE1Dplr23IhZYSF4T6FLJDqmc3h4ex89hTVf2UO+t/7BjN5Iv1veAYKa8qeykzCbEZT
	Y/UfAyJruHuP+PBdbSvneHLes26WyUYCgBK55IrSTRhXttWc6QWbnZEorbv3Z97ezVw78SBtSlU
	+LLeBNKXSmxeoJYeJzn3N93POwA6qHzgu4xW6Ju7hmooVsbWSOBdOA0rHN/s2n0OiqELPnvp70l
	v95Iio/fzgNMqZEkA7XgQKNpnmDM8TLDQ4Jbh7l9Xmji2KkhdBD/LhspfKWyj6tL9V6etiUym/Q
	R6nm0W1gO48Gbwkmy1scbEp92IG21IZg2GJghgIpRHcCxUUVPY8Gc5L6OaF7Ycp0rIrYxcCoko5
	qa5sVhlVVWKpdvdVHxbuPQ38bmuCr/cVvey3Jpi/MtHfdvYxtbd6F6iiDsqUgnImdcDpkDxlX1i
	+xIScE4unHkj4Htd4JCsMXzIoSKq1wzmxKKwAp7FyY/P61mQOkWr9l+W1j6z5pKiLOb6U3onjVz
	yAYSivfuItMkyMResPYs2ovqejEKwEMo7+Gg=
X-Received: by 2002:a05:7022:92a:b0:1b3:b4cf:8f18 with SMTP id a92af1059eb24-1b621c1c62cmr5391060c88.41.1797166049894;
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:29 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH v5 2/3] usb: typec: ucsi: gaokun: Validate port updates before acknowledging them
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.9488254643265236358@gmail.com>
In-Reply-To: <179708174100.96393.11764144456235713079.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-3-getfeus@gmail.com>
 <179708174100.96393.11764144456235713079.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

The fallback passes the zero-based index of the port whose connector
change triggered it. It should only consume an update for that port.
The USB event path passes GAOKUN_UCSI_ANY_PORT and takes the first
set bit. I agree that expected_port_idx would be clearer than expected.

> As I said before, I hardly remember the hardware behavior. Is there
> a way we can observe the usb event with null updt bit?

I checked the I2C traces from my November tests on the MateBook E Go.
In 20 sequences where the same IRQ thread read event 0x22 and then
immediately read the EC registers (0xd3), port_updt was 0x01 ten times
and 0x02 ten times. I haven't observed a zero mask in that path.

My commit message was too strong in saying that the EC needs a zero
ACK. I was preserving the driver's handling of a successful read with
an empty mask while avoiding the shift by a negative port ID. I have
no evidence that the firmware requires that ACK. In v5 we skip the
ACK on a read error or an empty fallback read.

Best regards,
Lee Youngjoon
