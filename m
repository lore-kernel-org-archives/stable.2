Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015526;
	b=LvXc3C06r+ZBrqfWKGT8jEVT++KcuGtZZq6UzpQA6WPDq6dAjgQRBpLTbSCVZ30J4B5i
	 0boqEEgHm4as7H56k278wK6yyaXoP7Lwis21agEXLnAD4VLyLfjwwhPeY56+O4pNPwsY+
	 QB2pkFqinKC2viAZF8U5qW9bAvgP9oZ1Rp72anudHrQhaAPQsI4yC1GNqN5zyM/AJ99ct
	 oks9aemd8q7jcW+2rvowYdvutKeRKpoEixGBBeVv2kARrARIT3CIJ0S+jhAYG67Et3dge
	 uDrAKwlRd61a15dHOu7F99K9vreiqJkQ+oCgQc/nu3ewaN+tL67BkqgnDAONbLyjnDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015526;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WIRvBgEUsrVT0+7q5zcpS2kcVDG7RLILkuFOIoNkhLo=;
	b=4YtTO5LNRdHqkWQCT/Gz/MgGaH24uBwDPa/5bOsf0PaLyRKLGSZOpLs2Q8eIaMPd79xG
	 0WPXeIJ+AbLdNdjI2iAMIaS0LsSeFma8UpVeXFm1MqdtrcYkgI6ClW6kVLzzxTC31d5Z4
	 RcYFeJ9ynoq719l2po+ez1PJTIBF04io3n4Wod6mfIpLHNKoFfczCmroVyyuT+Hq9CHXH
	 wA3Ihe+KeWALDX/JVHI27HE643hbBbG28fLTZ/Bx2leYA1FyciddrcYu5Bg3nJ28+T5Iq
	 BtmAmXDdbQsWxyxDz+YIeFpKLpgRVwyODpTDkwzs5RF9WB5VsS3MGnNSzMvUQUUep4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hkZXswes;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7AB606A333;
	Wed, 23 Dec 2026 08:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hkZXswes
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:f043:7ab6:32e9:2cc3])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id D946660137;
	Wed, 23 Dec 2026 09:45:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798015524;
	bh=vmbMuZuIj5cC+d18EnTKXpo7FQGGLV9VBgt2DpdNjKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hkZXswesPirtNhnCqrqk/SFzETHE+F9h4c0lFe7+V0UxsOPW2OQQWSaPbwt1+TDB/
	 bLp6wCmRhuQV0NF2jmztLbrYEMLom8iTq7TAMJaIy0jES/kY6Q3Lnya66uvAM1ArDE
	 ukMZQL5u4l/MtJDZ7QzvvoRxfHeGFkWovPryXL/GZ4t7rzcHo/3yIe8YuV74XDYPL0
	 7gV8aYsehqKxpKBvmJyDU3UJuOp+Q0DIq8f5dR+m8C17xxZHF1Qs0RkMPjnwPy6Spe
	 CFuF7VeLtcCNHPab+NWAdkRYh/6OOPUJzVk28Xe7PWefu5+3KNJLJwnAE0P0aKcWf4
	 LmTvmk5Y6fFuQ==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: s.grosjean@peak-system.fr,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	stable@vger.kernel.org,
	kuba@kernel.org
Subject: Re: [PATCH v12 12/15] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Wed, 23 Dec 2026 09:44:13 +0100
Message-ID: <20261223084415.23738-4-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179765423306.3144.18362314987263772076@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-12-adc1da3ca7b8@peak-system.fr> <179765423306.3144.18362314987263772076@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19/12/2026 05:23, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] can: peak_usb: ethtool EEPROM ops fabricate 0 and omit -ENODEV
>   on disconnect

This is the point already reported on v11 [1] and v12 [2], and answered
in those threads. It predates this series: before this patch, the same
disconnect window returned 0 with uninitialized stack bytes as the
channel ID. This patch only removes the stack leak. Checking
PCAN_USB_STATE_CONNECTED in peak_usb_get_eeprom() and
peak_usb_set_eeprom() under RTNL and returning -ENODEV, as
peak_usb_ndo_open() does, is the fix I have in mind for the read and
write paths of all the adapters. It will come as a separate patch, not
in this series. Not changed.

[1] https://lore.kernel.org/r/179748354760.3144.406026677583472250@kernel.org
[2] https://lore.kernel.org/r/sashiko-outbox-275473@kernel.org

Thanks,
Stéphane
