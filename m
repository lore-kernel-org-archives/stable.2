Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167644;
	b=1Kpr/3caX7Qk40JpI/1YibpOc0miJwgZ2TzFOHM/iNlRTcr3AGbaL7bBUqgIjFLO+Xht
	 1IBuEqUE27u43cSoo2GHJ37PR+cUl4A5E5Az0jWvXXB1v4a96h3hsLFdGio0/Jq0qt+D6
	 GVsXrdUexiBMFzRjEb5Lkbqi3fMTAa2S+XPwEEyMhhqL8kwI/tnUbNuzbM1W2NMIoHkMp
	 B/TEuSpOAXbaV4TH7kmKk0P0+IpIAhS78q3a5g/qTcPOfwMkubE2Jk5ApSuim4vHLE8tV
	 G/97bY6YCLZ8R9z3eBlkM6pjOfCWX/ClaTP2eeG+T4z4BK+FseBqE7C9YgiOu7wamng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WPmKPfv5Hktq1+p7L6x9E7s7kdis6jys/Cs6tpd1flQ=;
	b=2VyiSF+YgFr7zsCNFflTYB6buQNUlMHzKeSFdRj9+XN95YahfELw3j5DDTyITeZrBVUo
	 HVNGISYHK9a8xHM5cCu6leTxf7pVzxgu+mkgXk8YKw2FAkcYolQ7bdkiesbjoMZVu5cUv
	 BwgyOIos6KAyjTdyIwk3AGcjBw3iPXg5a7pF8v09VllnF45asu+WUSChi6ybiuvvY2Xzt
	 3sMltwx2Tp1XuZ83VJ/pSHibt8ZAhbyaG32Cv+yEiTOvY9ixb1UfziWFikalBVV+V2BcO
	 Z4wrnHn+dh06wf5foemLAMgVWnakcr4ll+EU369oKmI41E/9QwSI1nIOBlxxZcDmzzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l12m4/KV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FCB606A322;
	Tue,  1 Dec 2026 23:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l12m4/KV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27291F00898;
	Tue,  1 Dec 2026 23:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167644;
	bh=WPmKPfv5Hktq1+p7L6x9E7s7kdis6jys/Cs6tpd1flQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l12m4/KVzSKfAtzm+LG4nbShTIUjrhCQAzS9tSJctD6Khxms6hgUe7FfNGI89CUXV
	 AVxakHwXwF5LAVvbJ6rYMWhNW1VaKqwVk9IIx1MnMXmj8KV8upyKO1sJmLlR0qUnLV
	 6tmzEiKIL6UHYbZbVDHZklBuxSD8vR7Mt4FTvWtBEy+CeGqmXHF2iHtd70ghHtgBas
	 4GM4aAu1nuqQELVRmPC85tjVGk2rV0D2ibe51pX0XP96CoAtazRE6vKU0RYQpEU83z
	 /7vREhRnBUGXKMtgsl2wZ6IZy7fqkjrOJttZE1j1EX9XdJBKfOp57sp9URCf722T18
	 WCzg+zLxtOVsQ==
From: srini@kernel.org
To: gregkh@linuxfoundation.org
Cc: linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	stable@vger.kernel.org,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 08/10] nvmem: imx-ocotp-scu: assign nvmem_cell_info::raw_len
Date: Tue,  1 Dec 2026 23:26:55 +0000
Message-ID: <20261201232657.537736-9-srini@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201232657.537736-1-srini@kernel.org>
References: <20261201232657.537736-1-srini@kernel.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

Avoid getting error messages at startup like the following on i.MX8QXP,
i.MX8QM and i.MX8DXL, printed once for each MAC address cell:

nvmem imx-scu-ocotp0: cell mac raw len 6 unaligned to nvmem word size 4

The same was already done for imx-ocotp and imx-ocotp-ele by commit
48b5163c9575 ("nvmem: imx: assign nvmem_cell_info::raw_len"), but the
SCU based driver was not covered.

This shouldn't cause any functional change as this alignment would
otherwise be done in nvmem_cell_info_to_nvmem_cell_entry_nodup().

Fixes: 13bcd440f2ff ("nvmem: core: verify cell's raw_len")
Cc: stable@vger.kernel.org
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
---
 drivers/nvmem/imx-ocotp-scu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/nvmem/imx-ocotp-scu.c b/drivers/nvmem/imx-ocotp-scu.c
index 20312fba22d2..80f78bcf3841 100644
--- a/drivers/nvmem/imx-ocotp-scu.c
+++ b/drivers/nvmem/imx-ocotp-scu.c
@@ -218,6 +218,12 @@ static int imx_scu_ocotp_write(void *context, unsigned int offset,
 	return res.a0;
 }
 
+static void imx_scu_ocotp_fixup_dt_cell_info(struct nvmem_device *nvmem,
+					     struct nvmem_cell_info *cell)
+{
+	cell->raw_len = round_up(cell->bytes, 4);
+}
+
 static struct nvmem_config imx_scu_ocotp_nvmem_config = {
 	.name = "imx-scu-ocotp",
 	.add_legacy_fixed_of_cells = true,
@@ -227,6 +233,7 @@ static struct nvmem_config imx_scu_ocotp_nvmem_config = {
 	.owner = THIS_MODULE,
 	.reg_read = imx_scu_ocotp_read,
 	.reg_write = imx_scu_ocotp_write,
+	.fixup_dt_cell_info = imx_scu_ocotp_fixup_dt_cell_info,
 };
 
 static const struct of_device_id imx_scu_ocotp_dt_ids[] = {
-- 
2.53.0

