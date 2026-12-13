Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797182041;
	b=EYdF5a6LKb/zeGF5AgKgamJORQOMs7tB7VaA4jRmHQpLz/Nk6MQTEgWzC70N6yif9ijc
	 R40RYs3jN4IudPt9FRjGY8X/2/WwwGqqCYr/qrddlqkuLbWOnv7WwAevsiSIOLwJFPY6q
	 ZtEoLWxHfnYEYm9as3O0OWuSQdhh5k9guGbAPIqzeqmdM/BWUZxPcTWafSmfWlnF8Z9Ok
	 mF8JlfEk2d3uPmisaQyaBpRKoE+7UdYv4J10fiENAr1UuM4Flabx9DuGNLTWCNQlFDWM5
	 SdTfLEGHXHST92fscWw7D4wQWLIni590kLAkqxrukFdg363dFnocS9SqpOtiIicd40A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182041;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=tP/xoZYkPDqwV5Fe4ZsImabMjVmLVuOn32UjRjXB2K0=;
	b=h2iD6LxmDCzn5KcfoVwg/rInaA8lV7+aWdm1msKIDjYmaZMfYMV7wLPigzUPEmHKvAm7
	 JJUfx7363MUM7jaFkUcphvPdD7tlrVDEboqg9JBOcU4ojfrci2Q4ftY+hZ5AtFGwyJfWG
	 emm3rL98YHva4vh+IFU7SGQE6l9tYQVuXCHXwYoW4h0bj34HsRheEm9DXU04gPpX7EZDu
	 BYRNlcb1Y9eZwzXD6//dEm4bwV1SNQH3WzF/paHgnUfxUiOco3GhuE2VL2u5TGlSfdsjA
	 G/fDyr/yV+AEf41gnFzHzHV/Vk3+5chpZ8iHSEl8PM+NjeT9JnX10P/4/oGeek/Pglw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YxHixvbu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65727606A31D;
	Sun, 13 Dec 2026 17:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65727606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=YxHixvbu
ARC-Seal: i=1; a=rsa-sha256; t=1797182009; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MCHSzZS+LAdu+jIKhRZu9MsFBzOl95UBhSkYm9KFHzU1HlYX982P6oEtIKrO6u45dFeA7Zj6ZMsZgHSQne+3UnpBxT5ByoaFZgQOJy7E0eiK8MKM0IfT3uJr5zp1w9srXHIm1lu5udy+kP007txJt/Ruq3pKV3zBSQkUohMKpww=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797182009; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tP/xoZYkPDqwV5Fe4ZsImabMjVmLVuOn32UjRjXB2K0=; 
	b=Nnv+q+Zuci5WgQaOOqNj6JmobUxJAzNpBaIK6mV9O/4cRbiSx6tXLQrvqTM9Nl8lxC1o37jI9iDE3VdgbJnApplZ7NPaYu+el4gI/eBvlvwuGenacTJ5eddDWfcxRCWJGJG4RHmVfp8fSsSnNuVd3HaHLsOSoiTkpJoZ3ZPTob8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=YxHixvbuQHwvgmU3tORSWxnjRW1FQ+lRovmkhbjpGLtNXXGqUvxLVuvb99d6N//GkFFMLYDINavUixT4gm00b80SC1e7ocyNi1BKaFxLeqbajt/CbmHDjb8aBaoyaGtgGAt1rsXfAmou5J5pbG0bOSqdZXZVyZKvpIDBqWLIluHuZ6fDCg8rCacGXgHpIMrm2r1qWEjGXh8BWJKXMdTLO5TmDnpMjgMoHjq20oBYX0OJ0PSPL1O735CiJfpwLbPpD3s0F7ZMc2Eo0n4yReVDAoCYLLFt05IE3SRP65OapcuQWJy86uLGur/gBzql0WMy3ySNz6rx6+HIH6zoQHYJIw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=tP/xoZYkPDqwV5Fe4ZsImabMjVmLVuOn32UjRjXB2K0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797182007517402.69046604186303;
	Sun, 13 Dec 2026 09:13:27 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting
 and add simulated PWM control
Date: Mon, 14 Dec 2026 01:12:50 +0800
Message-Id: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8pcS0VDMz09Qk3Zzy3EzdtMQ83YLyXN0kiyRDEwNLyyQDMyMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loAt7B1RXAAAAA=
X-Change-ID: afe665eb-lwmi-fan-pwm-b8b14099b062
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

Fan monitoring and tuning through lenovo-wmi-other is of limited use in
practice. Fan channels are hidden unless the firmware provides
LENOVO_FAN_TEST_DATA, even on devices that advertise working RPM
attributes in LENOVO_CAPABILITY_DATA_00 and return live values. The RPM
constraints from Fan Test Data are consumed as-is, so meaningless values
produce nonsensical fanX_min/fanX_max and confusing tuning behavior.
Some firmware uses U32_MAX to signal that a reading is invalid, which
the driver reports as a real RPM. Finally, the only tuning interface is
fanX_target, which common fan control tools do not support, and its
0=auto ABI is somewhat confusing.

This series fixes these problems and adds simulated pwmX/pwmX_enable
channels, so that standard userspace fan control tools can drive the
fans. pwmX is linearly mapped onto the fan's RPM range, and pwmX_enable
provides the usual full-speed/manual/auto modes.

Patch 1 fixes visibility of firmware attributes that are reported as
supported but return 0 at probe time. Visibility is decided once from a
runtime value, so attributes such as gpu_nv_cpu_boost are currently
hidden forever depending on the active thermal profile. Prefer a mode
that returns a non-zero value to keep the existing behavior, and fall
back to a zero-returning mode only when capdata01 reports full
VALID|GET|SET support and a valid zero-based range.

Patches 2 and 3 harden RPM handling: Fan Test Data is sanity-checked
and rounded to the RPM divisor before it is used or reported, and
readings above the maximum representable RPM are turned into -EIO
instead of being passed through to userspace.

Patch 4 keeps fan RPM telemetry available on devices without Fan Test
Data: readable channels are probed once at registration and exposed
read-only, while channels absent from a delivered Fan Test Data list
remain hidden by default so dummy fans stay hidden.

Patch 5 is a mechanical cleanup that replaces the open-coded HWMON
channel arrays with a helper macro based on a designated range
initializer. Patch 6 builds on it to add the PWM channels.

The PWM interface was requested in [1]. Patch 1 and the fan reporting
fixes (patches 3 and 4) were picked from Vladyslav Karpenko's series
[2][3], with commit messages and documentation reworked. The rest is
new in this series.

Reported-by: Gabriele <rocchiagabriele@proton.me>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221347 [1]
Link: https://msgid.link/20261212-fix-lenovo-wmi-other-ro-fans-v2-0-99106e414897@gmail.com [2]
Link: https://msgid.link/20261212-fix-lenovo-wmi-other-zero-valued-attr-v2-1-ff2ea7bdb8ab@gmail.com [3]
Signed-off-by: Rong Zhang <i@rong.moe>
---
Rong Zhang (3):
      platform/x86: lenovo-wmi-other: Reject bogus RPM constraint
      platform/x86: lenovo-wmi-other: Repeat HWMON channels with designated initializer
      platform/x86: lenovo-wmi-other: Simulate HWMON PWM channels

Vladyslav Karpenko (3):
      platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
      platform/x86: lenovo-wmi-other: Return -EIO on invalid fan RPM
      platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data

 Documentation/wmi/devices/lenovo-wmi-other.rst |  18 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 340 ++++++++++++++++++++-----
 2 files changed, 297 insertions(+), 61 deletions(-)
---
base-commit: 98cb5733b2254ada642ae2f42d83d790c9625018
change-id: afe665eb-lwmi-fan-pwm-b8b14099b062

Thanks,
Rong

