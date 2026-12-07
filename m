Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671209;
	b=O7uNAcBFgDib+NLG77ZCAEbSCAnfeIFC2SsLil4nM66kNr1a8wE0j29IprWkMacG0BQx
	 yFVc0cqhjq8lKyQRQRRV3hpSx+Z7PyIjVVSxpdyCJM/wAIqhObapGk5bYmtFRHEQ8Lsch
	 EXEVnBl5HtY5s5wSOQ+u1kldB8uXGW4H235UiXWsfv6VXK6zoX4LGnQWngPYmm2UPBHQ2
	 jVqARHgdPw7F1PNMCQjwySMFXVbE5vvYX7AuEsNdkfLNL0Rr+UJVVd/XqwAiFRHXX5MWX
	 GRqLlAQU62BZs2EVu3RnZYzq3/vXyJNM6eYe5pi8+OrhYPw9FsCeYuH5vhqcHJCluow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Xi5WX8AQRSKN4jpLfI2W9WIOoF5CCyKHXhr0ijw/MKI=;
	b=nVJKj8qjr3VXSR+lS2vAJPKSSDDWkzYb6saunaAbun+OzYflYtnbQs6OrGEMo6rrqzKu
	 Yh7x/i2VXJ3kZqG5zja6LKuI/AWdXnNmdEYHRJFhuTtXiFMQZ0tXt2O7WZslbTgmAfSSw
	 CNTB3NL7izq4eDpN2v4/+QnIGpgmJhIJXA6UPjW/lhTYl3MeSIUMCJXkl3J5lp/4z4JS6
	 o2FZGLWLd/mZRYhKFQ2t9q+Nm+iz7Ukm3eJ+kIpbAlk0A7f8LXe+OHu7AiyPl76eC24mQ
	 IjKYIZu9dENyf1c31ySwqvN6og3xGPZmfT8MMSUeiHx1v74kQRIdDZLs8yedCdmkbfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6QpUQu6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84C5606A31D;
	Mon,  7 Dec 2026 19:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6QpUQu6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07DAC1F00936;
	Mon,  7 Dec 2026 19:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671209;
	bh=Xi5WX8AQRSKN4jpLfI2W9WIOoF5CCyKHXhr0ijw/MKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g6QpUQu63R99QjI/a/zm+iMicoUsgq+Q8LW3sYZvGedeSiJ2W4s2So6M2Sfpv3i88
	 wInKezVTjgFCzCqGO+GqaraJZqwAC/wz7FJeVKeV61qA+0XLBdDEH7eXRtzbSah1y5
	 Z0toW1v8duk0lk4lxn/KUr4HMcEN5lWythg4PnGdy8AgbqqsuzxDijAZm8lrzmDHm7
	 Go9Sz0VoeSHwEUNGi06f17W6AcWEVE8CPvZb3UZieX/7rEk6ye3AGwjC/nL3E9cZfc
	 2PCSkAElyrLm07arzxyzPVSPQ56XfSoS9ph2VQv4sSUyL/2aviPEfgczRA0/94dKrr
	 2fcyS0Jba0Gow==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/14] EDAC/versalnet: Fix bit shifts and 64-bit arithmetic in convert_to_physical()
Date: Mon,  7 Dec 2026 19:17:21 +0000
Message-ID: <20261207191843.1919506-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261207191843.1919506-1-lee@kernel.org>
References: <20261207191843.1919506-1-lee@kernel.org>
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

convert_to_physical() contains several address decoding bugs:
- The ADEC8 row4 bit omits row >>= MC5_EACHBIT before decoding ADEC9.
- pinf.col is shifted before extracting col_bit_0 and uses 32-bit
  (pinf.col & 1) shifts instead of BIT(0).
- The bank-group bits erroneously read pinf.bank instead of pinf.group.
- high_mem_base, ilcmem_base, blk, rsh_req_addr, and ilc_base_ctrl_add
  perform 32-bit arithmetic that truncates physical addresses above 4 GiB.

Fix the missing row shift, column shift ordering and width, bank-group
field reference, and 64-bit address arithmetic.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Closes: https://sashiko.dev/#/bug/linux-05ec2cd2-952d-4749-bfbb-b2f069cbce9c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/edac/versalnet_edac.c | 36 ++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 9ac4747ed3ce..0ae896eff719 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -271,7 +271,8 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 					 union ecc_error_info pinf,
 					 int controller, int *error_data)
 {
-	u32 row, blk, rsh_req_addr, interleave, ilc_base_ctrl_add, ilc_himem_en, reg, offset;
+	u32 row, interleave, ilc_himem_en, reg, offset;
+	u64 blk, rsh_req_addr, ilc_base_ctrl_add;
 	u64 high_mem_base, high_mem_offset, low_mem_offset, ilcmem_base;
 	unsigned long err_addr = 0, addr;
 	union row_col_mapping cols;
@@ -318,6 +319,7 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	err_addr |= (row & BIT(0)) << rows.row3;
 	row >>= MC5_EACHBIT;
 	err_addr |= (row & BIT(0)) << rows.row4;
+	row >>= MC5_EACHBIT;
 
 	reg = error_data[ADEC9];
 	rows.i = reg;
@@ -330,31 +332,31 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	row >>= MC5_EACHBIT;
 
 	col_bit_0 = FIELD_GET(MASK_24, error_data[ADEC9]);
+	err_addr |= (pinf.col & BIT(0)) << col_bit_0;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << col_bit_0;
 
 	cols.i = error_data[ADEC10];
-	err_addr |= (pinf.col & 1) << cols.col1;
+	err_addr |= (pinf.col & BIT(0)) << cols.col1;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col2;
+	err_addr |= (pinf.col & BIT(0)) << cols.col2;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col3;
+	err_addr |= (pinf.col & BIT(0)) << cols.col3;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col4;
+	err_addr |= (pinf.col & BIT(0)) << cols.col4;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col5;
+	err_addr |= (pinf.col & BIT(0)) << cols.col5;
 	pinf.col >>= 1;
 
 	cols.i = error_data[ADEC11];
-	err_addr |= (pinf.col & 1) << cols.col1;
+	err_addr |= (pinf.col & BIT(0)) << cols.col1;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col2;
+	err_addr |= (pinf.col & BIT(0)) << cols.col2;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col3;
+	err_addr |= (pinf.col & BIT(0)) << cols.col3;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col4;
+	err_addr |= (pinf.col & BIT(0)) << cols.col4;
 	pinf.col >>= 1;
-	err_addr |= (pinf.col & 1) << cols.col5;
+	err_addr |= (pinf.col & BIT(0)) << cols.col5;
 	pinf.col >>= 1;
 
 	reg = error_data[ADEC12];
@@ -363,11 +365,11 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	err_addr |= (pinf.bank & BIT(0)) << FIELD_GET(MC5_BANK1_MASK, reg);
 	pinf.bank >>= MC5_EACHBIT;
 
-	err_addr |= (pinf.bank & BIT(0)) << FIELD_GET(MC5_GRP_0_MASK, reg);
+	err_addr |= (pinf.group & BIT(0)) << FIELD_GET(MC5_GRP_0_MASK, reg);
 	pinf.group >>= MC5_EACHBIT;
-	err_addr |= (pinf.bank & BIT(0)) << FIELD_GET(MC5_GRP_1_MASK, reg);
+	err_addr |= (pinf.group & BIT(0)) << FIELD_GET(MC5_GRP_1_MASK, reg);
 	pinf.group >>= MC5_EACHBIT;
-	err_addr |= (pinf.bank & BIT(0)) << FIELD_GET(MASK_24, reg);
+	err_addr |= (pinf.group & BIT(0)) << FIELD_GET(MASK_24, reg);
 	pinf.group >>= MC5_EACHBIT;
 
 	reg = error_data[ADEC4];
@@ -386,14 +388,14 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
 	err_addr |= (pinf.lrank & BIT(0)) << FIELD_GET(MASK_24, reg);
 	pinf.lrank >>= MC5_EACHBIT;
 
-	high_mem_base = (priv->adec[ADEC2 + offset] & MC5_MEM_MASK) * MC5_HIMEM_BASE;
+	high_mem_base = (u64)(priv->adec[ADEC2 + offset] & MC5_MEM_MASK) * MC5_HIMEM_BASE;
 	interleave = priv->adec[ADEC13 + offset] & MC5_INTERLEAVE_SEL;
 
 	high_mem_offset = priv->adec[ADEC3 + offset] & MC5_MEM_MASK;
 	low_mem_offset = priv->adec[ADEC1 + offset] & MC5_MEM_MASK;
 	reg = priv->adec[ADEC14 + offset];
 	ilc_himem_en = !!(reg & MC5_ILC_HIMEM_EN);
-	ilcmem_base = (reg & MC5_ILC_MEM) * SZ_1M;
+	ilcmem_base = (u64)(reg & MC5_ILC_MEM) * SZ_1M;
 	if (ilc_himem_en)
 		ilc_base_ctrl_add = ilcmem_base - high_mem_offset;
 	else
-- 
2.56.1.915.g69d5ec7298-goog

