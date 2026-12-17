Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534749;
	b=eTHOdNY8ikF3LxyoyzlTl5ZphWyrfsnyrXngUem3uHj75AWkwdvDuwAg+pEySNrSHgJH
	 Wq+NlckNkUQ61xSAVl1EZ6xjQYLDBaa9/+hs7mS0EWgmQm9wtBX1Qtmgdcq0sHfkULzNy
	 nf5XdDaJOOETk4VqKeWRvQZ6a9uAUNu8o8Gf+dwcwPUjAGIXs8WBEkFGwgTt3B3I8a8Zv
	 Qcydv4Da8UAfxxc4kP+bA24iK+ZEOulF8C9jn3sB6SnVXYsY0kn19zLMXDSkzE0WKJzFJ
	 doVRRDyZ/4QTaHeWzbfRaE16+UsF5/kt+w0tddJ2K3NnezJwpr1IwXjWtEDr2VDDf2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534749;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=lWBM1I9TRrmhRkiojnDGEAYVMTfWtJyFmXnwX3FJ3zA=;
	b=siIxnUM1CCnjkr8V7/2hoi1BgshjnUf4a5qDJySnollIT5FKuQm6hzSfQ4v/xeqz4Whe
	 ENs+8BpWgLVxfKNpfxWu0kVAyxvKIKtcJhdh1QUtenwxJxc79deh6i0vJLFm5TC9lbvUe
	 1Hmy+5640zOBDiXRaXlg1QqGIfeUFo05RPG5zZl+VEX1TEqJGjA8GLXziTZAdQWtSyQnU
	 3n9DFpjFHhKB5zsXoBa7BC/9xfHDQ50oAzoYCzcg8fV/jt0AsV4HIACk3LCN9jUoY/Htc
	 vhTv6US9HgBLw3yssV4jOEZX+3Lf6gCWp3P0lRd3aPRgRXTPy66Ejf6eyfHrPXs94Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=SI6W4Kwk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51E0606A31D;
	Thu, 17 Dec 2026 19:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=SI6W4Kwk
ARC-Seal: i=1; a=rsa-sha256; t=1797534722; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=HNveZzQG9GTa95rqL2h6vc0C7dTBXwMvD0De6KJ1JGVl+F3Et/eXE/WSfsRDtPmc+WJohlmv4jkdUBLKFG+cuFB/7ssLzVPX3vPsk4ErH38EC3aXi358KoFUrxuYEbZ+zMRuU4ZRQRbqx5JmqZytKk9S3G8O0ZElctxxG61KYZM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797534722; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lWBM1I9TRrmhRkiojnDGEAYVMTfWtJyFmXnwX3FJ3zA=; 
	b=K0hODTIvlNbcWcG4tTGjFmp8U4O9Tq4Z6RMVVSbiKoAEff3k46ZeYLEwRUE4XZ+BWVKq6ydWeaNYAAEi9LA8w1lK6E+YsU4bqckeczb1okYaedbK2/zdSlxKgKSVf9NfKS+lo30pRQUOuCn9ZZSqYsasf9oulzlIUmGsNqAWuPs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=SI6W4Kwk/ciq4PRoYtA9M0bDQGVSxBNXOgsQC7tjx4F7uB44XOnUUDOxvFvVU8MmvclTxm5fbF3fE+sni2EadtFRxqxJCOHAvFn7me6ePjQ/xp41bjRN1PXt3mbkibKIiVPHgV1jbQCwdT11a7XUTG/lTwpER29eahaepvjRRIDKlveMIAHgCvTrCTxSY8Qt0HJhzRN20QEGa7fF2V/fu8rQ+CMG/J4WD6yryCbrZFaG4Avko8stP3BBWgwDSAhOaHOq+h0bioPXj2JIWBEg8mn2t1fgKw3nBwUwYC4KGu87L4L0mI0y2CGr7fD6/sQVjbLxVqT8lOhLa8B5+fljJw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=lWBM1I9TRrmhRkiojnDGEAYVMTfWtJyFmXnwX3FJ3zA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179753472019045.645942745571915;
	Thu, 17 Dec 2026 11:12:00 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v2 0/6] platform/x86: lenovo-wmi-other: Improve fan
 reporting and add simulated PWM control
Date: Fri, 18 Dec 2026 03:11:20 +0800
Message-Id: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WNQQ6CMBBFr0Jm7Zi2qQ248h6GBaUDjJGWtAgaw
 t0FXLl8yfvvL5AoMiW4ZgtEmjhx8BuoUwZ1V/mWkN3GUDVkzIUsPueesak8DnOPNrdSi6Kwwij
 YJkOkht9H7l7+OL3sg+pxb+xGx2kM8XP8TXL3QAllpJL6Pz1JFGi1M86oXErrbjH49twHgnJd1
 y+vshOHuQAAAA==
X-Change-ID: afe665eb-lwmi-fan-pwm-b8b14099b062
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Gabriele <rocchiagabriele@proton.me>, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-106ec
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
Changes in v2:
- Update documentaion and commit message (thanks Sashiko)
- Only warn about "fan tuning disabled due to missing RPM constraint"
  when fan tuning would be enabled if the RPM constraint existed (ditto)
- Link to v1: https://patch.msgid.link/20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe

---
Rong Zhang (3):
      platform/x86: lenovo-wmi-other: Reject bogus RPM constraint
      platform/x86: lenovo-wmi-other: Repeat HWMON channels with designated initializer
      platform/x86: lenovo-wmi-other: Simulate HWMON PWM channels

Vladyslav Karpenko (3):
      platform/x86: lenovo-wmi-other: Don't hide zero-valued attributes
      platform/x86: lenovo-wmi-other: Return -EIO on invalid fan RPM
      platform/x86: lenovo-wmi-other: Expose fan sensors without Fan Test Data

 Documentation/wmi/devices/lenovo-wmi-other.rst |  24 ++
 drivers/platform/x86/lenovo/wmi-other.c        | 341 ++++++++++++++++++++-----
 2 files changed, 304 insertions(+), 61 deletions(-)
---
base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
change-id: afe665eb-lwmi-fan-pwm-b8b14099b062

Thanks,
Rong

