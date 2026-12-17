Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534817;
	b=AznXnSbEVp2M8GT4Gxs8pP94Cj5eiZQWCvqvUDd0Zeyjio4ivrQ5webyoc0of8oBsSDW
	 AGDvHgWXbKEIk7ApNHuJGSMcvXIrXAJeZYRrh6HBeMUO+x85XrtKwZFf4rvoMHzCyEYaX
	 kldIaQtQy6Uwl/s1bE2VFRb5+xejLpfa0Ga9uJGlWvNVzDirKXmjOFVPbnYpYdvFhxffz
	 kW4Cc7/n5VfX5w2bCawQ8ADnvw2cWnezs5Vb93E1D30wq9iXjdCl0hOaVUXzi/pFmB+ey
	 wmKpvgP1rsreW9oPiY4wUGT3ki0Jbc5m4EaVHzRlMyGzc705o3ug86V/0OSEEjDwfDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534817;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=RLFQ7KcXjBl0KP1xTCA+dQm+JmVT0zGdbsFyKJFRcGM=;
	b=SFqNdF100yRJCNeONWpd7dOtEF2pfr7eZh5vzzkTStHDDmw6eBESem764DtdMtqtmJlR
	 0o8kRpTRB+0LMtTCpyU/4nyQ7YP/O52IqU20wiVAj2D5zLmwBeMlQRQRtwwN0w+B8z11/
	 TuxmkoQ9TNXNDsXIroXM/9p7t3s/m6eyhvmDAfUnTa+nxA3TzTCB9X2KSjnInWc5Iyd05
	 kJ6svLNNXwyt863t+nhLR3Bu9mb9jn4XCfs5IhlquwAC89Flc5XEZoFVYAKhULeJ0bn1y
	 kaCv73zj82q1GEsOxeTu++Lr2GK1gn/bCVMzx7wCd4fkEsQPOMSStBtL7Z2lKQyLinQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bCA1ctJX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B666606A336;
	Thu, 17 Dec 2026 19:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B666606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bCA1ctJX
ARC-Seal: i=1; a=rsa-sha256; t=1797534734; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=MkKKZIweuyc1iwTNfRU5NRjv2kJsjGshmKVgUPEdQmwYFUB4y4YWlzdryCsTBfSJIk8wLQhRPhARbBPEAV4j9jyvY8Bbjk32Lc7YPPnS5nzhH7NcTosU/U7scy69Hzq92wVVDBnYI8PdqHV5kZsbhR2aJSGDZMbsRJQf5o4HYao=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797534734; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=RLFQ7KcXjBl0KP1xTCA+dQm+JmVT0zGdbsFyKJFRcGM=; 
	b=Cm8wWelIqqlJmPVRaOGprJSi6FzYW8cJs/oFjORHwhGaWrXcbJ0aGfcxEp+SKvazJ+EKhFzC1QIt1E9fVYI0Yp7vRUC+js8Zho3kgd3Um9NnheVWGRAarokNgVc4t4Wf+62s4Aw8WfFaoKEw0OKnNPmgkwxSP8EDflEp9wiYi94=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=bCA1ctJX/r2ALEcrP4oxThu0f09xLlWEmmvTQLST+iSmtVG4Xkffo1D7E1MQK3O3iiLudd5bXN91p0A8qampPkLV3ZOraha5wWrCxg5kJ4qlBShV5lXUGaR/XVS8qotdRNpHxMh7JGeP2xHG5EBsdh3fUMgRCNNE+wrKSCssDWXdq5ouOS8e3EqIA9EPUcHNnyjvc8yPfxm6sCf71rFsPNNMm5zRovP0hxa73Ob0QDU6RNwB3cCztUeod65hkenjiR0gECwxxfpnHL75YN8jyHkR2J55FVtw1HpFuoMAXb9ycNhlMe5qQDmaRDl2b5h/7qejjyWk+W64oj5jPSYkUg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=RLFQ7KcXjBl0KP1xTCA+dQm+JmVT0zGdbsFyKJFRcGM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797534732246229.64355791456808;
	Thu, 17 Dec 2026 11:12:12 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Fri, 18 Dec 2026 03:11:23 +0800
Subject: [PATCH v2 3/6] platform/x86: lenovo-wmi-other: Return -EIO on
 invalid fan RPM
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
Message-Id: <20261218-lwmi-fan-pwm-v2-3-f2546bdfa010@rong.moe>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
In-Reply-To: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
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

From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>

Some Lenovo firmware returns U32_MAX (0xffffffff) from GetFeatureValue()
to signal an unavailable or invalid fan RPM reading. Meanwhile,
most EC firmware uses 1-byte fields to represent (RPM / LWMI_FAN_DIV),
and any value larger than (0xff * LWMI_FAN_DIV) is technically
impossible (no cooling fan can spin that fast anyway).

Currently lwmi_om_fan_get_set() passes that value straight through, so
fanX_input reports nonsense RPM instead of failing.

Reject any value larger than LWMI_FAN_RPM_MAX by returning -EIO from
lwmi_om_fan_get_set().

Fixes: 51ed34282f63 ("platform/x86: lenovo-wmi-other: Add HWMON for fan reporting/tuning")
Cc: stable@vger.kernel.org
Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v1:
- Picked from https://msgid.link/20261212-fix-lenovo-wmi-other-ro-fans-v2-1-99106e414897@gmail.com
- Reject any value larger than (0xff * 100) instead of only the ones
  equal to 0xffffffff
- Massage commit message
- Drop my Reviewed-by tag in favor of Co-developed-by

Changes in original v2:
- Split the U32_MAX -> -EIO check into a separate preceding patch and
  label it with LWMI_FAN_RPM_INVALID (Rong Zhang)
- Pick up Reviewed-by from Rong Zhang
---
 drivers/platform/x86/lenovo/wmi-other.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
index 87f314bf42f3..ff8f2a7b6419 100644
--- a/drivers/platform/x86/lenovo/wmi-other.c
+++ b/drivers/platform/x86/lenovo/wmi-other.c
@@ -283,6 +283,8 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
 		return err;
 
 	if (!set) {
+		if (retval > LWMI_FAN_RPM_MAX)
+			return -EIO;
 		*val = retval;
 		return 0;
 	}

-- 
2.55.0

