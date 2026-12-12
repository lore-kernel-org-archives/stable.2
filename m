Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080263;
	b=2zIBXmGXUM4mDLBcQ+5nmVRaGhIJRuK3TDUWklYdu9LEO1daGHP0RI9brR3yOBq8LzFC
	 Uu1b0bJ9fS7v9QisscMumD+0yBCWequQmQ/V/DWT2EhEXJULADV4r71GBvvB9Md15BB1j
	 0lDICL+LU0VnLNu8Do7dUMuIjjvtx8K6UQmRdiUcPiaUquQW7jeRRGCm6eINt1gPsL/h8
	 umN9osCJ9/KVsIkstjB5MIAPNH+lL9l2k3hzXHLqv7fgzg2hkyvRO7e+r5LoaGYIk54yF
	 g5Ut1oqdr5L8RBrtIFr1HszPZq7Nb61vMSI8vj6sDcbA5Mod7JEvEqHbnfyblL1H6AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080263;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Id5h8s2j1Xbd17Hf2nwSG5ElqUiAT607+OvweD7Z38Q=;
	b=osU5GgqOqaJRceptfVpd1W83TdX/JFiJKb3PJh7S980QWBM4UpUFJo/vjfSlJIOpNWff
	 gzZ6ivv2AyM82bNqP6sNZvOCQMYZnMve0n8sSRblEBCoOjxOvZZvd4mnXIBbx9DDmClVv
	 9WT319hQskCo79auF+h6XEcWE0OgQZK/iGlqEicLD6GeMsTaVMW3uDD9lcjtI5aP4YPQ1
	 nUpDvsuJzMCKKpc4Zm5DlLDyLR/a60i8W6FmPJASttI2qcZwGk0qrpetJZbBuJz6IyCzc
	 tCygpOiBZtee8a17upuZ5UdUgsjMCzpmjIPsYdEQe4TLLsnMp5N4Mo2bpndpuRekVpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxy7xopL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E2E606A31A;
	Sat, 12 Dec 2026 12:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxy7xopL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797080262;
	b=iOlG6atFLTH8tMK/ChDCoasIVNYp0axvE6V8KMmj9YLZz/ZXNP8H/je2VysAe+lyzHln
	 +pw4fM5TUd6vNxzYt+yvWkMV7nk0ErINrXDKxgRZcvLG4rgncXQ0c6J/tF6Hc7lE6MXgE
	 KoIip4jZlfk4x8N7uyESarhaoA+51wYfvkulfFI/8QwGMR93zUUBxyPPpxeEqafzmBInH
	 EXVE8YRaRPc8jfyCwnwxQVjuRTY45GP/D6K3c+cWW9dDysTX1ZoTyFBl6LzIgl+ieo2Zr
	 NUbnOVPUeroeJijbUra4Qt7ZrC9132eghcVzxHAlQD6qiNZMJq2lRkbCzYTN1kLUMvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797080262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Id5h8s2j1Xbd17Hf2nwSG5ElqUiAT607+OvweD7Z38Q=;
	b=ljYsLtjozWFZWO75Vm9IQZfp2Q1pxR7QbVyCo9SpTEV+gE2kmL91eo1IHe2yPRsRzMgj
	 fG2LVaNFullZUFUtQcX4M71vP0T/cmazgQ1uypiJ3vYEBxZtmO69x4UwUT9MEyNgp5adE
	 DL87fieRHRUR0v0zzr+ZZeDd2fbDjj3g2JRC8qluhOnTe+oHqhmY8zrgs+inOUdozDECt
	 B64VlIDvbtksxoCUDY3UTw83Tm6eg3mCbGTUP9tuagS1SDwxORlyc7AvCu6N5tXNGS59K
	 QdBhP37cZMKCCYzEmA13GGoKpAOpLcI6ju+2uDEODuBZcFABr01KWH9dhPmK9zRFuiQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB54E1F00936;
	Sat, 12 Dec 2026 12:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080262;
	bh=Id5h8s2j1Xbd17Hf2nwSG5ElqUiAT607+OvweD7Z38Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bxy7xopLdug7iq9l0uDiLLxg98W25VKDkVjRneSA5n9IZHy7tAzJe4H+epAI078/c
	 3azyUd8M7jP0TJY4IWbvTnSPbDwnSF+71vs13jP0zSeD3k+mO8ztPXWGrPX6Hs2o13
	 KOx7mgNbxqw/u+zVuCUfyKA44gmwH9yx2NFxd9dL6sdfQO0QDNKF48bTVBYq4vU+wl
	 A2Hom9KuHoFXlHAjXhT3FJTyRGcA4Q7AhslEKFwc5YQAJQCAdvbTsf+gEIq2fDd8Hz
	 yMuq7x23uxRsci+U0iTEgGfBJv5yUZDjCDRbtCkG2yJfYI9a9LXlKlPuKgMlgtCIGG
	 Ck/lXgUfP/i+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F73752E4F;
	Sat, 12 Dec 2026 12:57:41 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 12 Dec 2026 12:35:52 +0000
Subject: [PATCH 6.18.y] hwmon: (pmbus/core) honor vrm_version in
 pmbus_data2reg_vid()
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
Message-Id: <20261212-pmbus-618-v1-1-61745785de37@certik.com>
X-B4-Tracking: v=1; b=H4sIAKg/HWsC/z2NSw7CMAwFr1J5jUvjRShcBbHIx6VBkFRxi0BV7
 04CEssZPc1bQTgHFjg1K2R+BgkpFlC7Btxo4pUx+MJAHWlFinB62EVQqx65G5zXZLw7HqDsp8x
 DeH1bZ9Ct6ts3XH5eFntjN9dQXVojjDab6MaqhKOfU7pj9fv/AWzbB5/Ip3afAAAA
X-Change-ID: 20261212-pmbus-618-e0fcd62adc97
To: stable@vger.kernel.org
Cc: Abdurrahman Hussain <abdurrahman@nexthop.ai>, 
 Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797078952; l=3209;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=53FiTDcTtOR737F1zUGJBfABmfYLRY64urDO7Bv3hmQ=;
 b=asIhaB8xw2gnNFT4daE5Mnd+Rlnm7HJikWebtIl00ndeRNHw+KxqICw82OQl2Wv858U59ap3S
 e4sPW8yxA06BzoD+XmunhOZdg5Daqu8YcdlQsJSqzJl+9wyWOlILCE0
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Abdurrahman Hussain <abdurrahman@nexthop.ai>

commit 828cd614e2af053ca5e1d6da767bbd8a1b5cabfb upstream.

pmbus_data2reg_vid() hardcoded the VR11 encoding regardless of the
vrm_version configured by the driver, while pmbus_reg2data_vid()
already switched on it. Any driver that selects a non-VR11 VID mode
and exposes a regulator (or hwmon vout setter) sent dangerously
wrong codes to PMBUS_VOUT_COMMAND -- e.g. an nvidia195mv part asked
for 200 mV got the VR11 clamp to 500 mV encoded as 0xB2, which the
chip interprets as 1080 mV.

Mirror pmbus_reg2data_vid() so writes round-trip with reads.

Signed-off-by: Abdurrahman Hussain <abdurrahman@nexthop.ai>
Assisted-by: Claude:claude-opus-4-7 [Claude Code]
Link: https://lore.kernel.org/r/20260620-pmbus-data2reg-vid-v1-1-5518030432c4@nexthop.ai
Fixes: 068c227056b92 ("hwmon: (pmbus) Add support for VR12")
Fixes: d4977c083aeb2 ("hwmon: (pmbus) Add support for Intel VID protocol VR13")
Fixes: 9d72340b6ade9 ("hwmon: (pmbus/core) Add support for Intel IMVP9 and AMD 6.25mV modes")
Fixes: 969a4ec86ca5f ("hwmon: (pmbus/core) Add support for NVIDIA nvidia195mv mode")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ adapted to 6.18.y: omit the unsupported nvidia195mv encoding ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y doesn't have the nvidia195mv VID mode, so that case is left
out; the other encodings are upstream's.

Tested on v6.18.67: allmodconfig W=1 build of
drivers/hwmon/pmbus/pmbus_core.o, base vs patched, no new warnings.
Boots under QEMU/KVM; no PMBus device was present, so the VID
conversion itself is build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/hwmon/pmbus/pmbus_core.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/pmbus/pmbus_core.c b/drivers/hwmon/pmbus/pmbus_core.c
index acab5fdf108e7..033742dce4740 100644
--- a/drivers/hwmon/pmbus/pmbus_core.c
+++ b/drivers/hwmon/pmbus/pmbus_core.c
@@ -1090,9 +1090,24 @@ static u16 pmbus_data2reg_direct(struct pmbus_data *data,
 static u16 pmbus_data2reg_vid(struct pmbus_data *data,
 			      struct pmbus_sensor *sensor, s64 val)
 {
-	val = clamp_val(val, 500, 1600);
-
-	return 2 + DIV_ROUND_CLOSEST_ULL((1600LL - val) * 100LL, 625);
+	switch (data->info->vrm_version[sensor->page]) {
+	case vr12:
+		val = clamp_val(val, 250, 1520);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 250, 5);
+	case vr13:
+		val = clamp_val(val, 500, 3040);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 500, 10);
+	case imvp9:
+		val = clamp_val(val, 200, 2740);
+		return 1 + DIV_ROUND_CLOSEST_ULL(val - 200, 10);
+	case amd625mv:
+		val = clamp_val(val, 200, 1550);
+		return DIV_ROUND_CLOSEST_ULL((1550LL - val) * 100LL, 625);
+	case vr11:
+	default:
+		val = clamp_val(val, 500, 1600);
+		return 2 + DIV_ROUND_CLOSEST_ULL((1600LL - val) * 100LL, 625);
+	}
 }
 
 static u16 pmbus_data2reg(struct pmbus_data *data,

---
base-commit: 18432203ad73e7a43af5a25973d8c8f0746a8121
change-id: 20261212-pmbus-618-e0fcd62adc97

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


