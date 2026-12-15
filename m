Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797317874;
	b=hCzlxyhnO48KuWqFecFuBHTt5Xxp68xzpENqEIMzteSPn4Y0giCpodNSJNzc3ztHRFcy
	 eNOsx355Tx0iy1jGLQtkeXOUamoHDTVfowoM6qWB7GZvLa+g6rmpR9GJQzBHpiHxXEpST
	 HKlv3ptREj4sD/54nPH2U/naUSuTwH6j3IYlOLgFocrMmOo43Ehy7PqFuwq0W+gArdfbJ
	 2NOMc2eXoRQc/uCMPDtJ4TSMsEH5daKpjduDEFet2v0RKhH6QO2FuLwsBiX7tcRuM7gJj
	 BuW9Dprdvq3wBUrEL/Pldo6oD0SPD2dav7AzF3itvFVZFy+G3EcZVI49D0dU/Vi1qqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317874;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=aPtLrOZgBOM8HequWIBFbc168n7JCDUx4Dz9kVAzf3M=;
	b=vGGOv726YaO6GWHrZoUsdWDZkWpSsOcgg9B5nyxC/KhvzWfppBgDwU+VFLSM6aMeruEX
	 bVyBy3BwlUwTBTA2QHnI9+nreWSuDGJA205otigavFxNVKzih7ZbNbl5i8Nb3xd6gLIV2
	 pro7Joyxo5zNy2tkbv/t1sK0jcCFJ1E1MG07UlcrU7NNEHRbLczNF5S8wS5Z8Mx8Hote6
	 2KWSStUxwWSO0b+Mmx3JCVnEpBBNkj2Gh7nWxwow6ojdi+jJCc8lrXEYKsa35B26FNfZj
	 UERHLKtiY0kiHeJZqv3ncbrke99S7Y3ONXTDFTwa9wSKwWaRtJH/T0I/1v+wntty15A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2We4dlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70FC8606A31D;
	Tue, 15 Dec 2026 06:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2We4dlj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797317874;
	b=Romj68QG+VtqHvQc+M8GAn38iOBmR+OZ2PY3gPTEuluRESHA7UEmKBOSk7N3A6Z8YwfX
	 XYY6WQR7bY/O/2FOx+0HLzMBWKG+bH/rlV/SdrC7mgd0BzIF90+Wg84bLD1AJvmeAOAGb
	 jqNIAtBCa065fy66j4kheJevchRx8X+/0xis3a2jpMCv/F6aHOiTLnxPEHyxDrmGvLO+L
	 s11fel+8GsmF7VICk/bsgBttKiaj8E9On2wZ4Q331gT29UYJWSwBOjk3ygeIzjPCbHXSk
	 dSr1AtRlK7q4icL75i+eIjl47nhE5gi0XHVonBLddOyAwtDCyYVsVZT/DO2xgOvYRGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797317874;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=aPtLrOZgBOM8HequWIBFbc168n7JCDUx4Dz9kVAzf3M=;
	b=UTLuNRVlPJgU3eeeOsR4Sso4mob6zeQPAzYeyvf7CXx4GqXsAIPs5J+HWd/isW1KZX54
	 A5yh/Il06Pi836SRISQkimO3IcM69rQgT05iKRX1gZsVeya+4uNodgnigYfTvot+HAemo
	 BHFKVwr/Q4T9vPim902hDfweNwr+4UYCow39sqeJaLjfXcdcCy4uzrGbq5aqks04GyxQJ
	 2lfQPMnOjv5JqGU380nupiTv8es4a8kQK9OEf1MyJ6ndNCP3W7vb7rMti6pTSMOZk9d5z
	 YCuS76mZfwlhU7lCpaNgls6Y3YWQOcf5UwmilEdmVp3HlFpULxcEbl8Vo8mYO9p5eAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CDCD1F00936;
	Tue, 15 Dec 2026 06:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797317874;
	bh=aPtLrOZgBOM8HequWIBFbc168n7JCDUx4Dz9kVAzf3M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=L2We4dljCw005ABLxrIU+0Ur4JEYiE6O7s/F2TgUAY+B0ALWm9C8/851d845/yldB
	 XtzNFIQ0ECG+1/eg3wOjNGatkf9OdkGhq8eiBErZRa791HFG0qYrTomJkdOAq/FOXf
	 d42uFSJgWdKkypDNoGjxFMcKpvolejhRdOR5VzopYsITAG4TGwRZzCQmZowhxuXrO1
	 T88XQKOb/rnhwFWf/Hlt5fukvbfo8b05wZ1N06g+s7sU7JMFvquBLFrojA9fTt1aab
	 KFMn8LifrbLFW3cTXW0zWNv+Y0S+Pj41V8Danzxklvb38SdC0/K7DieMfqZeujBkG5
	 JiBKMdO5q14ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D20D053FFF;
	Tue, 15 Dec 2026 06:57:52 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] usb: musb: sunxi: Fix unbinding and rebinding
Date: Tue, 15 Dec 2026 00:57:51 -0600
Message-Id: <20261215-musb-sunxi-unbind-v3-0-b3c338e97f5f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAO/kIGsC/33NTQ7CIBCG4asY1mKAIm1ceQ/jgr+2Yyw1UEhN0
 7sLdaEL4/JNvnlmQcF6sAGddgvyNkGA0eWo9juke+k6i8HkRowwQSkleIhB4RDdDDg6Bc5gJhU
 3xAila4Hy3cPbFubNvFzfHaK6WT0VqCx6CNPon9vTRMvun58oJtg0jB4b3mou+bkbJNwPehxQ8
 RP7CIzyXwLLgqxFpWxjjWjUt7Cu6wub19edBgEAAA==
X-Change-ID: 20261110-musb-sunxi-unbind-2ab4d0d6bc76
To: Bin Liu <b-liu@ti.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: regressions@lists.linux.dev, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Maxime Ripard <mripard@kernel.org>, 
 linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Rajan Yadav <rajanyadav0307@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797317872; l=2471;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=reb/vIwnol7deabFOorJDOWRyw/3Z4+2y8qSRkIiyKg=;
 b=mI1KZThMAlZ8nK3VyUn4Z7mHYk5O3vTm8dePi7hevK858T5iwM4EGq3HcjgJUEPtyVmHEYOx1
 DK3sT8WWd8DD4XKBBUcV1+6EnEBhY+QYma1xvum/9MzWGLSvHbUvEcM
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com

This series fixes three bugs in the sunxi musb glue:

1. Unbinding the glue gives a use-after-free in devm_usb_phy_release(),
   a regression since v6.12 (commit 498dbd9aea20). Patch 1 fixes it the
   same way as the mediatek fix, commit 9e849380e3f8 in usb-next.

2. After the musb-hdrc child is unbound and bound again, the PHY can be
   powered off a second time, because sunxi_musb_exit() leaves the
   PHY_ON flag set. Patch 2 fixes it. It comes before patch 3, because
   the bug can only happen once the child can be bound again.

3. Binding the musb-hdrc child again fails with -EEXIST, because the
   extcon notifier is not unregistered when the child unbinds. Patch 3
   fixes it.

Tested on a KickPi K5C (Allwinner A133) with KASAN: patches 1 and 3 on
v7.4-rc1, patch 2 on v7.4-rc7 with the whole series applied. Glue
unbind/bind was not tested on v7.4-rc7. Patches 2 and 3 were only
tested on top of patch 1.

Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v3:
- New patch 2, for the issue Sashiko reported on v2.
- Patch 3 (was 2/2): no code changes; one context line differs because
  of the new patch 2.
- Link to v2: https://patch.msgid.link/20261214-musb-sunxi-unbind-v2-0-a763be8ed68b@gmail.com

Changes in v2:
- Patch 2 (now patch 3): also cancel glue->work on the init error path
  (Sashiko).
- Rewrote the commit messages; moved the AI notes below the ---.
- Dropped the mediatek.c note; commit 9e849380e3f8 fixed it.
- Link to v1: https://patch.msgid.link/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com

I used Claude Code (Anthropic, Opus 5.5) on this series.
It found the causes of bugs 1 and 3, wrote the fixes and the tests,
and ran the error-path and v7.4-rc7 tests on my K5C. Sashiko found
bug 2. Claude also corrected the v3 messages and this cover letter.
I reviewed the code and ran the first v7.4-rc1 tests.

---
Rajan Yadav (3):
      usb: musb: sunxi: Unregister the generic PHY after dropping its reference
      usb: musb: sunxi: Clear the PHY_ON flag in sunxi_musb_exit()
      usb: musb: sunxi: Unregister the extcon notifier in sunxi_musb_exit()

 drivers/usb/musb/sunxi.c | 49 +++++++++++++++++++++++++++++++++++-------------
 1 file changed, 36 insertions(+), 13 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261110-musb-sunxi-unbind-2ab4d0d6bc76

Best regards,
--  
Rajan Yadav <rajanyadav0307@gmail.com>


