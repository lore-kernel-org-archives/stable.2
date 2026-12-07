Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680085;
	b=Ow6cmZ5EkAhKccH8R670yiFh7zmY5HbmUzNQaDWWxrPtJC+2LNd+yCEojVfo38tSM9us
	 7B7/qM/mYwIcowBUam6M6SKLSQcjLuGiQFvZAABFumySIcg8QgWtAVc8z11RqHfod4g3q
	 +4/TqCotlieFeKcIkeAVO/2DiL101CgMs1H9RCLJsOH2I25md6Og2+XP67rQROAZZEanS
	 Z3nlqe6vSxqOyZ6fgrWv1Zd0mUk9BZH9JWf7hsydA5JcF5ncywNVzXE4K1ubxB9WaMzQ/
	 nVrZFUz+C7j4d1Qgk7y675I7O04tX1wUEEsrv/9UHy3qyZzmGhaYKxLvUm5Ut6sbJFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
	b=GFhkt/TtK/RBfbT/dgqoaHNTvR+MAPmpoeVt4UqzOHAG+QAku8HWvKLsrSNmLl4hNaFD
	 ISNLnJtAUtDGBj0i8+hEssENyDJiDZE8ma+J0I1zJuqw6FtVK/kkckivltZU1x0VwyKSU
	 kbr/zRxpVu48iOZtGDa26e9gZXaQU8lRPq4pSEhfDlZ/nBRYe152WIoAt3Sfixr+uXzKB
	 EwBRt9qqZIHhHg/VPZvulo1N0vZQmrkf3Lhsw826S8zS/OLGcWRhcy+8biNtTzGgeUxMl
	 0ddVMvOrinVM73S2ZUWPb7IMPeKOYZFs03Jny36Fj3E8vTVAxRPcIKeEL0TvmViIUlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B99606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY7XOhNV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3943505f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680084; x=1797284884; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=eY7XOhNVzhiduscDjptIpk52FiJO/qwU0LmlGLzTW1wRk2GPonpR2OISxr3Pf+HGM/
         XFGBALPgbtNlq0fkYkavea4pUEUNk9kpDiCzKyis3Qg435vYdvXGpKsC1Vj7wi4v8GVO
         skflgrPyjqIEa7YgpIBQWvEZqvAPuOf38cMpaFGMXemktinquLVRDf3/vgB/v54DeK6L
         5wYHUntK2dm+PGWVaAbyMPtzfnIL0CnqMJbq+7Agzsd0C9AYziSZR4O4bN+5Lvc/6KSw
         0Jz5ajLH+gOIeww8v0p844sFSyU3f1GylW6LP1xMWoeYLb+V21zOgkqGMnky/VlhazI8
         Nyxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680084; x=1797284884;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=39jF48mh66FpMc99MdK0wITGmtU2QGG81ENFjZRUDms=;
        b=EcFGmefqgDP5BKQuTjX0aZHYkjFtcGt8uu6F9qQxk+HKwbJMgGOM5S0yYiqXyesvDB
         M3Okdyh98SxbDhYuM0MxT+08Vk/pq87iD4Px4virLupdB5Xslbay/b2ygt8CeXUjREf0
         erTfVqNLrR/48JpMR7QUnEhLqmdlClezKaBWBs1K7PbhX50Z80f+1Kuk5R6bSeWwz+n+
         01PdxPXNBfdCWHvw9gsMPVHBeoOSoYL0YJpkBmHJYn0SWjjzjXtjXDPm5SuwW3kGcusG
         XvoeomtNRNbtK49jcPx1Y+StjYnuBrV8/AkwNFwtefgXv+zyxTVyGSjmAk5Z3F3uyft9
         R53Q==
X-Forwarded-Encrypted: i=1; AL+hErEVaAWd4C/A69FVYRVH72gx6+Ibr9tnIB9ShcdBSWb6l1he+NOMYhl3oKN5OSH9Vb+U1fCASKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoa8o257MDwr6RONkHvlG5GXF280ev25N1M66EwXga9MwVQk0H
	Bt61+4jjK5pTM0xhwc5aBjRKxL1VBDe3W2nwPaIuPRjxfVK2mCY4niXG
X-Gm-Gg: AZFdTZfL+0MrZI2lfpVedrsj7lABkHnN8hC6w413PBvI5cXI+pkKYhUJSyHyB6FUxZJ
	YAegRymY6rWsyn0dhXp7228SL9BOxj1HqszTiYOkowoGAFVeBhlN7gu77M9VAKifjdg9kZMK+In
	YWuL2GhV10uE2n1xNB+eRg++nz1zWdLg/VFeZdaksOwAjl0UP7owAcR/IHHEe50cIA0RG9R9eAM
	PGm6CIWdzfN7GViyeeWehy9J2ZLmIgEdutX72QNbuXNnW8c0OliBaxQxr4zpH+b0oDLl5VLNfwC
	/6DgtE5efImFuE8ifgFOQB/s+C91ugpyu96wpHT4hL2BGvGlmb35LyyUP5+/XQzTXmKYMw757zN
	bM3yYpIr3c7XbYNu9ym7xCDu6Ujw/YSY2ercYxlKaZUz6eXF/Sw6qfKoH21iiPdcqWk+Xvm3llX
	6+LoqBJFUfmA+aP1DIsCFF98iB6mwdwNs4PRwkvpMw0ly8iZKO72uRQeX7+1/R7Rvpk6133wi/x
	GIMWRgBus/B6/l9EigRjIPJ2gC9XlxgLJvSGDlTMtKfiAsFqCNFDbXYbWHIv4IzjSmM5g9Rwa9O
	LaO+m2ObjeqQ8zGWGqU65BFENYdU7SnhGPvLgYW5bwLl7NpThyW4Fl+iOBsBSa7dQ09S4JSEqA=
	=
X-Received: by 2002:a5d:6f1b:0:b0:4a9:760f:1832 with SMTP id ffacd0b85a97d-4d1ec16d4abmr23251802f8f.45.1796680083670;
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace05sm29207381f8f.12.2026.12.07.13.47.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:48:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:47:57 +0300
Subject: [PATCH v2] clk: mediatek: Fix memory leak in
 mtk_clk_register_mux()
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
Message-Id: <20261208-clk-mtk-mux-leak-v2-1-94586f36f797@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNzQ6CMBCEX4Xs2Zp2BamcfA/DodYFVv5MCwRDe
 HcLxpOHOXzJzDcLeHJMHrJoAUcTe+67AHiIwFamK0nwIzCgxLNCmQrb1KIdQsZZNGRqcTESUcp
 Ep4mEMHs5Knjelbf8y368P8kOm2drVOyH3r33z0ltvZ9e/+snJVT4IB3rOMFToa9la7g52r6Ff
 F3XD8xvEETCAAAA
X-Change-ID: 20261207-clk-mtk-mux-leak-9a0220058750
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

When a mux uses the hardware voter ops but the hardware voter regmap is
missing (e.g. the "mediatek,hardware-voter" phandle is absent from the
device tree), mtk_clk_register_mux() returns an error without freeing
the mtk_clk_mux structure allocated earlier.

Free clk_mux on this error path.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The same leak in mtk_clk_register_gate() is already fixed in
linux-next by commit 187ab4ed5c13 ("clk: mediatek: Fix memory leak in
mtk_clk_register_gate()"); this is the matching fix for muxes.

Build-tested only (arm64, W=1); the error path was not hit at runtime.
---
Changes in v2:
- Add the missing Signed-off-by (sorry for that).
- Link to v1: https://patch.msgid.link/20261208-clk-mtk-mux-leak-v1-1-9ae8484523f8@gmail.com
---
 drivers/clk/mediatek/clk-mux.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..d4c23a8ec510 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -290,10 +290,12 @@ static struct clk_hw *mtk_clk_register_mux(struct device *dev,
 	init.parent_names = mux->parent_names;
 	init.num_parents = mux->num_parents;
 	init.ops = mux->ops;
-	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv)
+	if (mtk_clk_mux_uses_hwv(init.ops) && !regmap_hwv) {
+		kfree(clk_mux);
 		return dev_err_ptr_probe(
 			dev, -ENXIO,
 			"regmap not found for hardware voter clocks\n");
+	}
 
 	clk_mux->regmap = regmap;
 	clk_mux->regmap_hwv = regmap_hwv;

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-mux-leak-9a0220058750

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

