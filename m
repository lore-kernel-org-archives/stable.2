Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588707;
	b=t3jDIyPeP8hKIH7EiINLAk8JS4vUJinjms3/vNyxX+xj29GO47diknKf4nhmZrJ237vH
	 KhJWdXALsrFZCklWPUbN3prYlp3ylNrEOC8AC0mt5+RLCeFJ3C529lEwYXLzF40XdiCzW
	 g4kesnpyKvntVp6iNzkYZkfhUI4RQGAX0du22JI3OzPzYRQxy8zO3jcA+YlQ+2xzLgKj1
	 k8wp4odKGaeDlDIA0xbUlTVUDT+eKysqAYT7zvLBiupODLfQgThmpp9L2flMoFKlDy/aj
	 EU4OX6qlgLZ0mnBcS0Aoo3VTZokaKMnSdR13qL0i2/ML6dr/VHZfWnLwBeB8ENbWikA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
	b=RgX8mYZPOffqlv9JKRMd4kR9UArbd1gCtPErb+di+pGkBmBw2eH2Sa3mOknZ/f11tGak
	 /HBJdYAR58z0FGQGoMnYP6p2wzFQqoW9W3OrOMycjFhu03/UkoB05CV6F6vk8giNiD8Fj
	 05QIt7eAEd51AmRmV/7Kl7QwnLh4ZUiD5l31PyGxLKfdZtWezCrJXwFgm3931It+Myu9H
	 MJK0uST4VQ3gV7f9hdmG4WEfxn5sPHaDwzSfI42BKv0lvCen4BfntGN6gSLZbrI2Wz+NR
	 nL272dgw4jhmWBMsA8ZTsWCz/+tzFo9O+eXMCIG9gkARzgGlUYoRoJcpwNBxyjYsQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D203606A690
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D203606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aHxls7a4
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so1923749a12.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588705; x=1798193505; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=aHxls7a4zuSIVHz9xS5bjXfcPDArdXG9KxgertEvk8ZfBAjww1SDifl4FY1R6+TgN/
         SC/Cu7sfqvfhA0jWDFt8S15Zz/JuGF0/FzvoEhQ7TIAw8uVH9XunOdandF/8kL3hLS3F
         2e348dagj1qI3qRDEhDjwbuljNlKYUdwS0BRVSMnSq+CjUK5c12MNwXaqFJdN0HT/bSK
         QDtzJjsMfGHNIwmiprfIilTe++gU37g0Qp51NAL0v5Tdthdq7XJXMvz9AgyaDzZ9gnjd
         I906uZKQd0WAUzxdlOOFQSJbdgwdW7aor1hC1b15D2MQmQoXaYgH8VKP2jhNMPoneYfa
         2ZkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588705; x=1798193505;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d+xG9Bw9mN1i0Z5difGYYhlLTwPeiG95vRbeKjhf/8o=;
        b=0XuDMTn1pyAo2lp9etIbpz4uDEM6kOZCmvOLmvHU4YcImH6dAP/m/Jlz4qb7LP5zAs
         G569s25lTg4lmRqWDv3Amd7r5fE8q8tpVfhUK4QkAzj9R7N55CIQkZ7yZlZ17rWtQXEj
         do+QAn9vNIk72ioUEdrSK90BJ1IZGT0Ea8tfNvME0kt64QWTQ66w8B0B00EUkWEga6JN
         6RBHUrHLgZtf69vNDwmjoxWdMHQKC+f8p/TKTguEDPJuBg9x35P+qXB9KO2b8FRJ2ope
         0YhD5c4VqkNQhTtvgQKH1nCVjfztj91H22NJ5oA0IBTdx4z595o1ytwXTBWUk0ZS4WYv
         VYeg==
X-Forwarded-Encrypted: i=1; AL+hErFE6uICRkjCOySgLtFmya+cpFRQvg0pLZEAXLWYGJowM4aPknoCVPoW7LctCpoIV+axtm0dfM8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZOgI5ogsvhMUe4de4nKtRmNnz3uEKAIBT9IZmPVOwfEOs0Yvu
	er8ojSOB1V/SO6frAaLfgWkiTWfcWxvsZOxQxg5uKDirdRUeNXpUM1X/KBVQW1rD6aI=
X-Gm-Gg: AZFdTZcG92f1Om+yNW1uCAwOCM/JqAl30lIrw/oNDcv/Ha0jAX2Yzx72ktwQxsrDn8Q
	AGNJ9lln0yM/eVlw7knrNGGscFVcAtq1bMovkeBtLfPxG2dIOxFVedXR7rx8Viy/5sgBVxThYO6
	0J+FmtuoTCd75FN87Gpz83dI90e51vcTboKF7NmgJUnW/l8pVMOpxeLtqe4Q186J2tlCFBmHBoy
	20vzp6gy1iF9VefoZtXLBOs8krH/Bzzjjn3lL0sZuM6Mtr90iVV9eqF51mMILkXbjBozSvDEM5D
	A0VDe9TDx/xq9CbL+Mka46sQIb3ilUeihMZDLURqEt8U8AW9I1jo06N36gKmoR49uGphXX1FOXA
	bh7uWE6GPxMykQgwfh3e/tg7DBO13FanWCY8NxB0aXMmv901X1wPvDzHAV9mUOH+NQTXdoBJM4e
	0GmSMFc8j0Cdm9LorpXKjpK0/ZVIYvXNK8oIi7BJZE1PzhzxpxksMNUG//oVUACE41OzDstGgmr
	Y/2uXMVighmio4Mb8b9PG/UtKA4LVXQ3cnF6mN8HQ5JIer4vJPzSrJG8/nSXbt7DWc0VuyqutE3
	jc7DgF6VaHM6Wzxe5gojjKmowTe1fwQFrCNPNBXg5aipCm4gR+vGXpJF9tglIEcv6ZNSdqJnp2h
	RXuttXuWkBow2mRUq3nGKstk8VnLOdRObHyHCTaA=
X-Received: by 2002:a05:6402:c4c8:20b0:6b8:7803:30ad with SMTP id 4fb4d7f45d1cf-6cb35d3f3efmr2072459a12.16.1797588705220;
        Fri, 18 Dec 2026 02:11:45 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:44 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH RESEND v2 0/3] phy: samsung-ufs: fix gs101 OOB read and use
 counted config tables
Date: Fri, 18 Dec 2026 10:11:37 +0000
Message-Id: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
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
Content-Transfer-Encoding: 8bit
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

Booting a gs101 platform with generic KASAN enabled triggers a
global-out-of-bounds read during UFS PHY calibration because
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel.

This series starts with the minimal fix suitable for backporting to
stable kernels, followed by two hardening patches to prevent missing
sentinels and out-of-bounds config table accesses in the future:

- Fix the global-out-of-bounds read on gs101 by adding the missing
  END_UFS_PHY_CFG terminator (tagged for stable).
- Embed the per-SoC config pointer arrays in struct
  samsung_ufs_phy_drvdata with fixed bounds and move them to .rodata.
- Replace END_UFS_PHY_CFG sentinel iteration with ARRAY_SIZE()-counted
  tables annotated with __counted_by_ptr().

On arm64 (non-debug build), the two refactor patches shrink
phy-exynos-ufs.o by 144 bytes overall (.text -160, .data -176,
.rodata +192).

Note that exynosautov9_ufs_phy.wait_for_cdr is never called (before or
after this series), because exynosautov9 defines neither a
CFG_POST_PWR_HS table nor hibern8 tables - this series preserves the
existing wait_for_cdr behaviour.

Tested on Pixel 6 (gs101) with generic KASAN and UBSAN_BOUNDS enabled,
including UFS hibern8 enter/exit cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- commit message typo in patch 3/3
- rebase onto next-20261208
- collect tags
- Link to v1: https://lore.kernel.org/r/20261127-gs101-ufs-phy-oob-v1-0-144b0e04c3a8@linaro.org

---
André Draszik (3):
      phy: samsung: gs101-ufs: terminate pre_pwr_hs config
      phy: samsung-ufs: embed cfgs arrays in drvdata
      phy: samsung-ufs: use counted config tables

 drivers/phy/samsung/phy-exynos7-ufs.c        | 17 ++++------
 drivers/phy/samsung/phy-exynosautov9-ufs.c   | 14 +++-----
 drivers/phy/samsung/phy-exynosautov920-ufs.c | 25 +++++++--------
 drivers/phy/samsung/phy-fsd-ufs.c            | 23 ++++++-------
 drivers/phy/samsung/phy-gs101-ufs.c          | 26 ++++++---------
 drivers/phy/samsung/phy-samsung-ufs.c        | 48 ++++++++++++++--------------
 drivers/phy/samsung/phy-samsung-ufs.h        | 26 ++++++++++++---
 7 files changed, 87 insertions(+), 92 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261125-gs101-ufs-phy-oob-80303a651f4b

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

