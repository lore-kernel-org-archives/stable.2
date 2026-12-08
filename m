Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796745521;
	b=ghMyFUV6jkNavh/HzCcWHSamSRC45cJ3VScvUmdyI6e/q4gwnLwAmfJjbwriyt1eLFnm
	 mbNFkeHmD4lbxcwNyuBZoKL2ChYv+W5lnmNUSrvoxKGMSjj2aahVI9plcWnWHW929yiwG
	 Dunl17vOpp4Zx3RRVEmAfC6DBZgNL/kL3MD++w8dAkwA0j1hqPGBejXeZGUtXX35SZKUI
	 /1mKh4OLwrvKECxxFVz3otILwpcovPHwA7JM7XJOJATzi0xMsFw9rtJRlPhpLen0+IfsK
	 wz/wPlOAEWG4ukESHikuZu9B+oXTo3N1XqOoOBgeB+UH55zo57nK8ejPFubT1zARPTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745521;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=QV6AkCPOensgeZkMGldGz+LRXM4UKse94bpsKoaVv/s=;
	b=pxHXUXm92NuuwA3UWAQUQwuyuRRyOBZNq7NqZohPlZ34R9w3DYS2I/lmvBQnkt8+PciO
	 pdyg275/8Pn3qBgOXD8jIAFB+cx4fwVJ6qWSgE5B4h0i7dQXHSPp/EcrhYFINX62J2YDK
	 gAGQLX0yblPEf8i6e0ZWdJrjUzWjG3TjBrIqsKuPgXK6OBie1YREKO09KYgObg+gt4fv5
	 dOrOW0tnYgO2jFD3VfsZmxFhURV8AnhvBmKlHk1CSK7rRRTGX7rJ/TjGGJOFBcunKOtUC
	 WuvIphq00NMnb/t4cpvc+PVutYuGCy2MmhpsqIRiuSLry+NDVTxeWKyvcMx+Sckn6iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fffITwwn;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iXMr42bS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.168
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B692606A31D;
	Tue,  8 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B692606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fffITwwn;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=iXMr42bS
ARC-Seal: i=1; a=rsa-sha256; t=1796745506; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=pmzGSQnxAPal4yWkI84U8ZQo1W+nrYCoJ69DuVWXBig5X7AL+/S1u3nfC7mvI4KBxR
    N6pQEaD/lhi58yFB8QQ5tPlWZSQKMTX6G/WlfHObA3LAK6Y7lAic/MlKehuyyCKuo4v0
    fUsAUkBeQY6AnD2LfGP5UA3fnhL6/XiA4CDOCkgXxzEoNgSB8uglIY1NpaFsCZilFPv4
    lL4vzlS1DKhzQuCjw9Ojc3MT10PMACFlu3sRBm+7qeeY9zfVdppGQaFneElWiX1JKEPo
    pgq9BAlhItdw8Wg4+52pgKWZTwmC79MxgyUjy7FAiHPDGF02aC7xbDtSILXCItKpOyO5
    X6cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745506;
    s=strato-dkim-0002; d=strato.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QV6AkCPOensgeZkMGldGz+LRXM4UKse94bpsKoaVv/s=;
    b=dFZuGzUOLKJcx5PCppiCnrD21tWtpJBmYjFWMBhZeS2RlxJVBg1eWmIhKi/EJgPUr1
    6pQQnfelDuDDbLstxb1Yz2ImyLsh82pW3XC9UhRzX2goh49bhk/0hlibq4O+/T1fZvAz
    O01j3piFLl4JSgA5qkiP6z+qtHPxWqLK38LAfmwjgPAnRx6sUIwVpr7/VDJQQmLyABqW
    qUEPBmLkfyWlHIRyHMVCtNEyD/s2CrmWw8liErIMguLah5gJY40Zgfr4P/FFfMEDdXVO
    I+AYcEenNfABgiK8C0c6KWOrqQ16klUdX8u/IPVZ+M3exYAjMyzvyjMrYxLn7E0OSW5X
    +zlA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796745506;
    s=strato-dkim-0002; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QV6AkCPOensgeZkMGldGz+LRXM4UKse94bpsKoaVv/s=;
    b=fffITwwnHlaH8iP1ZkI0alZM1J2FCXgxyhqbwfLQlODakZ9pBRwfwnJBhniKmJJkKy
    /6ctwglLap7wCj7SS0wGmZKio3I6QwvN1qI8yVuDdnjm3ApFLTksya6io4UVgCXehHIB
    VOe1P4ZapipZGnwyhGSmDlQXdzEvGJtho2Eeh/iUAqMZlDA+XlxwcyF9GpUSgPy5tDlW
    pnjTzWFvEvB2z9jX8v1k3VhiIthVmj8/giLOuqZHpvsOgEbdl2nCoNcE2n5Kt00mkqIS
    FeY2tsqwREM2ebCTEqeIt38pHkUFnzFWgSRYj4QYWGmlMc3hYeQhpZcXJD/7CO8BQryg
    8hvA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796745506;
    s=strato-dkim-0003; d=goldelico.com;
    h=Message-ID:Date:Subject:Cc:To:From:Cc:Date:From:Subject:Sender;
    bh=QV6AkCPOensgeZkMGldGz+LRXM4UKse94bpsKoaVv/s=;
    b=iXMr42bSgi7S9s0U2ATobn4C0/pi/9i8ubvDEbBswTAjqtSmcvHLNbY6huDIgIiVmv
    qBv/SfZ5iHBZ/np4abCg==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrT0JpZy8iNhzIDQiLvrZQQRMqiU3GIDqhyrsPf"
Received: from iMac.fritz.box
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22B8FwQ3uB
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 8 Dec 2026 16:58:26 +0100 (CET)
From: "H. Nikolaus Schaller" <hns@goldelico.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	letux-kernel@openphoenux.org,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: ingenic: jz4780: fix the CGU gate bit for JZ4780_CLK_SMB2
Date: Tue,  8 Dec 2026 16:58:25 +0100
Message-ID: <29a4e27e5efbfd835f9f35ea68d00a5e74ce2a8d.1796745505.git.hns@goldelico.com>
X-Mailer: git-send-email 2.56.0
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
Content-Type: text/plain; charset="us-ascii"

It is bit 25 in CLKGR instead of duplicating bit 24 (responsible for UHC).

Fixes: 29136ad58164c ("clk: ingenic: add JZ4780 CGU support")
Cc: stable@vger.kernel.org
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
---
 drivers/clk/ingenic/jz4780-cgu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/ingenic/jz4780-cgu.c b/drivers/clk/ingenic/jz4780-cgu.c
index 1e88aef7ac0f3..d90734951ee1b 100644
--- a/drivers/clk/ingenic/jz4780-cgu.c
+++ b/drivers/clk/ingenic/jz4780-cgu.c
@@ -673,7 +673,7 @@ static const struct ingenic_cgu_clk_info jz4780_cgu_clocks[] = {
 	[JZ4780_CLK_SMB2] = {
 		"smb2", CGU_CLK_GATE,
 		.parents = { JZ4780_CLK_PCLK, -1, -1, -1 },
-		.gate = { CGU_REG_CLKGR0, 24 },
+		.gate = { CGU_REG_CLKGR0, 25 },
 	},
 
 	[JZ4780_CLK_CIM] = {
-- 
2.56.0

