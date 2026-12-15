Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375215;
	b=vkQ+xMcRD3UqE+Czouc7JrAd4G67xnW+P8X0kyI9DTp5EMqfRf3oLVqL64b5AtRMyeJ/
	 YSJkdRRLEd6L+/jzAGDHp3+8eRTSlR2AlLBvzf9EgJQsJmrDZJ2W29XfEoz6EqQzA/8MZ
	 lYv6IQN05/B8XiNHtljwDnCM1D9q7+PBUzQgoqD4izhTRpSDvCzfeIswJYWOkJNN9Jt99
	 I4XnNsERf8MMZOTDtkL2a4TYP/SaJ+Jq9dqENKlzuLAndtsQsv1PqwBPqNfOiRLu3nBM2
	 hBKd38QL7bxznXEbekmYcIoqW4CEYVosXGboAZfveU5wQm9HC8Metf5ITxe1HhXyGiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uVOC2ZziRFvp4gmxru2W0dT341ZJBIq06wwkD0ar5bw=;
	b=2Y1X7pRvxV/EaG10M5ubaPpNYIKul5RwWn/PSj5RRUsZ41Pzo8K5tUKkFBJegysbdQEW
	 jsA1w7QArU1PRt5mFE1GQD2frFpMZcye2ksOdB0IuyhrKnjRrNUEdfcyTEai6WfaJxU98
	 7WsmNHIQK5Z5WEfk/95+upLRO+H4vcrmEwn/RG7myrq/Wmu8M0Lq1+sCY9wV4xjU/wm+s
	 XXN8eZZ4WsV+LxLhI+pijgQgKxWBQMy08bVsI4tE73cWbgnuywHa8giPVOO+Q+KLEBtXW
	 uuC0TeKtQH6NIcQ5MH2ZCIKqDx6Nf9ZfgUI1UikOdG4ndoEWtzapA6fFZPI/QcGTQOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNfS2LQP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8661C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kNfS2LQP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC2F1F00936;
	Tue, 15 Dec 2026 22:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375215;
	bh=uVOC2ZziRFvp4gmxru2W0dT341ZJBIq06wwkD0ar5bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kNfS2LQPaxjKt4vMR/yBE8bisIoJFox5kLLkz0+QdavYr7G1jiH2JaTfEO25ZkrDd
	 KBFhasR0jp0bluCKWn0dq+YTakIBWQRIZvz3Zjc8VwoAI+sc3n7BEyuQlgbI5ylbBP
	 ai8MWmwsGTx1f638to25CJVgiFoC8S7KABzrt4ILJ19SpIgCEibOWZ6HN7k8wO5VXU
	 9+HOZxcHnORUZtz7BOgJj5Kr9xkOI5RzkUc8v8liyS1v8AOcPJbD25gHBumrwKJNz1
	 9Dqn1V20MWEk/uXYraNKTLl8mnaS4IOcnLvZrRh2zbhXHf0VCh0+UDnriT/u0fGPK1
	 1jSqV8l/uKicQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] drm/amd: Move dynamic PCIe switching quirks to X86_MATCH_* macros
Date: Tue, 15 Dec 2026 17:53:32 -0500
Message-ID: <20261215225303.3786847-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121542-skilled-roaming-8771@gregkh>
References: <2026121542-skilled-roaming-8771@gregkh>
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

From: Mario Limonciello <mario.limonciello@amd.com>

[ Upstream commit a57c68224d73901a6ebc1da8f96cb4f07bcb5bd8 ]

Use the X86_MATCH_VENDOR_FAM() and X86_MATCH_VENDOR_FAM_MODEL() macros
to make the quirks for dynamic speed switching more scalable.

Acked-by: Alex Deucher <alexander.deucher@amd.com>
Link: https://patch.msgid.link/20260713172431.1599801-1-mario.limonciello@amd.com
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 5ea445d4ac85 ("drm/amdgpu: add helper for determining removable devices (USB4, TB)")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 49 ++++++++++++----------
 1 file changed, 28 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 5241b89dab3cb..a7926a67bdeea 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -1864,37 +1864,44 @@ bool amdgpu_device_seamless_boot_supported(struct amdgpu_device *adev)
 	return amdgpu_ip_version(adev, DCE_HWIP, 0) >= IP_VERSION(3, 0, 0);
 }
 
-/*
- * Intel hosts such as Rocket Lake, Alder Lake, Raptor Lake and Sapphire Rapids
- * don't support dynamic speed switching. Until we have confirmation from Intel
- * that a specific host supports it, it's safer that we keep it disabled for all.
- *
- * https://edc.intel.com/content/www/us/en/design/products/platforms/details/raptor-lake-s/13th-generation-core-processors-datasheet-volume-1-of-2/005/pci-express-support/
- * https://gitlab.freedesktop.org/drm/amd/-/issues/2663
- */
-static bool amdgpu_device_pcie_dynamic_switching_supported(struct amdgpu_device *adev)
-{
 #if IS_ENABLED(CONFIG_X86)
-	struct cpuinfo_x86 *c = &cpu_data(0);
+static const struct x86_cpu_id amdgpu_pcie_dynamic_switching_quirks[] = {
+	/*
+	 * Intel hosts such as Rocket Lake, Alder Lake, Raptor Lake and Sapphire Rapids
+	 * don't support dynamic speed switching. Until we have confirmation from Intel
+	 * that a specific host supports it, it's safer that we keep it disabled for all.
+	 *
+	 * https://edc.intel.com/content/www/us/en/design/products/platforms/details/raptor-lake-s/13th-generation-core-processors-datasheet-volume-1-of-2/005/pci-express-support/
+	 * https://gitlab.freedesktop.org/drm/amd/-/issues/2663
+	 */
+	X86_MATCH_VENDOR_FAM(INTEL, X86_FAMILY_ANY, NULL),
+	/*
+	 * AMD Ryzen Pinnacle Ridge (Zen+, family 0x17 model 0x08) CPUs don't
+	 * support PCIe dynamic speed switching.
+	 * https://gitlab.freedesktop.org/drm/amd/-/work_items/5436
+	 */
+	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x17, 0x08, NULL),
+	{}
+};
 
+static bool amdgpu_device_pcie_dynamic_switching_supported(struct amdgpu_device *adev)
+{
 	/* eGPU change speeds based on USB4 fabric conditions */
 	if (dev_is_removable(adev->dev))
 		return true;
 
-	if (c->x86_vendor == X86_VENDOR_INTEL)
+	/* Hosts have problems with dynamic speed switching */
+	if (x86_match_cpu(amdgpu_pcie_dynamic_switching_quirks))
 		return false;
 
-	/*
-	 * AMD Ryzen Pinnacle Ridge (Zen+, family 0x17 model 0x08) CPUs don't
-	 * support PCIe dynamic speed switching.
-	 * https://gitlab.freedesktop.org/drm/amd/-/work_items/5436
-	 */
-	if (c->x86_vendor == X86_VENDOR_AMD && c->x86 == 0x17 &&
-	    c->x86_model == 0x08)
-		return false;
-#endif
 	return true;
 }
+#else
+static inline bool amdgpu_device_pcie_dynamic_switching_supported(struct amdgpu_device *adev)
+{
+	return true;
+}
+#endif
 
 static bool amdgpu_device_aspm_support_quirk(struct amdgpu_device *adev)
 {
-- 
2.53.0

