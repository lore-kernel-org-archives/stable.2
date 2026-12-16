Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416005;
	b=T3WW6SNohqvoBR1Ub20Hh9t9hu1sk7rxayMIx9cq6n6vn0d4dAA292RzQRR7ie2Yemlv
	 WV3A+xSqEGcwWs/6KvDiWqyERijvIYQ+FvFkYO7oEcUKtNx2Hlqffi5X1206LIOIK/qmJ
	 jJIcmZeRldvEf839EqbOhRD8JWnLCZeXE3kLsmh34pBAEZ/97pyLbrB0YNe8W7WRwKYn0
	 MIj6dEdvmi1phZ18PS7a+pUVfXjY+/vYcaEyGtiY+b41QRdEyykFB8jin0XMNmXLlqOt+
	 K8PfnsmvcZ6DuBC4nEV/6Ysaq1y4eqPGRDkSRQ+4P7Ya1OG0VofLP0sFGvEfvc0bWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Developer-Signature:X-Developer-Key;
	bh=8ckUHt3qem1IGp+8IdsNGMpiHCBMx7vRCq6Eg7sIn7s=;
	b=e7LR+tWyrccWhL4JZGRhH371kV9o7c7LhOGYG6Dr5ewEgL6JToC0c8hQpLT9a85QGg0U
	 UEKPkIkD8kRI1bgMSIWUy1v5ygfbB2MBjsM3H6rl3rtGa4rD6ijqZ2iJmkcU8k9lvf+gq
	 WL8rbn8vHNlXLFyuxlTvmmzzVVuo/wH0XU9iB/dTdp1M7M1AV6E82NPKGKjSfBj7VdAgF
	 Ot21fq00kK7XWNXLNjHFO0NtOBCP1uqqmGvd/YZxby9trO+bJeyeciNbwNZDNhkzMgZFK
	 cWw2zqMT5vY0l+swwU9P1G9UOMDAZBkOCmrrILPEpa9NInQZ+REyuJzo0fx8OwNKXIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZ1fmBIf;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD520606CAEB
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD520606CAEB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZ1fmBIf
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39f43238fso1149395e87.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416003; x=1798020803; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ckUHt3qem1IGp+8IdsNGMpiHCBMx7vRCq6Eg7sIn7s=;
        b=yZ1fmBIfWCu7vAd+/NfJLi5vDw7LqQWjsVijTrAPQte2L+U4P/ss53PBUM7oh7Z1Ju
         p/JPdrMCEyjnCXme1qZjNqHQt0U3yTL6CIlUHGY7bsCbAAPpqEqtReQf4X7uds3966UM
         P0HVgvh+hsQLXbuvZl9tzBWjZeNZyCH1zkQwmfbwPQaGKODbhD0Y0i6L5OL73t1AN8Uf
         NL53MAwOgNOp0tWSgP0d7UXNwgcoFIxo1phxMzhBCbA//g1TAPR8XLJ4N+2OuIjyfOJH
         lw1tOcRCNdmtKUhbTt2GRRBeryONC8wec/lwbEQ5LARRo8q4RvuEVmong2k0fmiVmTYR
         4PAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416003; x=1798020803;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ckUHt3qem1IGp+8IdsNGMpiHCBMx7vRCq6Eg7sIn7s=;
        b=d1cAEN6K5zRPlD4jmOjELkX7atlxRFZGoz9QjdVzikZ526B+oQ7YOf7ha2dLUcQnBa
         9qEnOVhWJHSRL0e5iPqWJOTKH+cNps10IkB02nTcWU0e1kt31824bMbj1R0usSz7LAIx
         7TfMfSzYeT+dShcRPE5noj1MfonF+h/ZwbctgyiU3k/PlfYc16sqbDzP+TximEZCzFBr
         ON5z41hTGkXlFHnbmH+YHuFgHP2XpZiPPOEQy0Syv/vpUqW/VqcFCwmoF7n4wDIX4zTX
         P3mLSw+e+oHae1KbEntj8ke4UWknbm/cL4C3hjMJftT76H6ntaKoOSKzOrmLY9zi3mh3
         4aMA==
X-Gm-Message-State: AB4q+uGGXl6t+Ue0jnVK4ZAG5Q9Cdc1496Du/nWTAKqeHaCnKGp+QDfn
	6jpHGlZoQOxXP7w6rHX5u7fBnVuBxRAotVP8kTFsQMaXWqIi1CEby5vVEnbUK6JldnU=
X-Gm-Gg: AZFdTZdhfiJlpC2dX4U7CREGi6XxHlmTXWLSnu3sNhki0Hr3bRe24HkGT9gh7crVNGw
	D61fZF04PyVCUvrl8P0L3txfGOkvPQmo/EUkbB+HiXZb3HE7mbwoMptPjUPjeACtp78DPgj+qxc
	1Vorv2suio/qfYpkRsySKt7IFpblZatgrBgriYEFtjZCe3F9PIWFqqpZ+tywg11p1y4t6rBEZxQ
	zkE4+RmDQ2SfmTkh1b1c9BWP3JRl9axaxRNHPx+5TpLlW8zRW55leqEWTF6U6sPNMBThvAQKvZk
	gdW4AhBvGc6sCE0wKlAOq5rxUfxeg32pfC3aVEsTE+luWkxSKBlf9MJoXZ0DfYJS803IhLa2hDv
	ynAc15bjTVOzcNDt2oi9vgTanyhL5QsTvh5xpePFw9ZGkmhrhwq4d4tWfpxwzCAM1Bi6C0Xp1ny
	mHVxqevx2P0j69i/2sksfJk4+gRyMLVKGgY3WUTItHwRU6dAGcysucYiTgxVu/cMdRsgdnW3Gxx
	BINtlZpEeCOg62cZn6pWUjYiIq+NjHn/HmSf2L3oYV4/emEodpMyiI5F2S23pIiCRSJVHwvjcnp
	qaq27soGv8i0Wht65UMkMSgfhSpmX61LaqTWBPd0c5y0yX3Fr8m3C18N3u6xBH79YOTSQU37G6k
	j1wEjt6J+hLfSfC/6ZuJ+1A==
X-Received: by 2002:a05:6512:1253:b0:5c3:9ce8:2269 with SMTP id 2adb3069b0e04-5c54bff6d48mr835426e87.50.1797416002646;
        Wed, 16 Dec 2026 02:13:22 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540440ec4sm1097585e87.79.2026.12.16.02.13.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:13:22 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Date: Wed, 16 Dec 2026 13:03:23 +0300
Message-ID: <179741540336.39.15153752601397117839.sx8650-6-1-stable@gmail.com>
In-Reply-To: <2026121636-untoasted-fringe-fc5d@gregkh>
References: <2026121636-untoasted-fringe-fc5d@gregkh>
Subject: [PATCH 6.1.y] Input: sx8654 - check SX8650 status read errors
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797415403; l=1671;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=9caXsjw4oa+OdQ+xFwqzcyxDDxqM9qfgVFWplDQtwlg=;
 b=QPXqrp09yaCQ4vwUp/PLUb+6YzY2IHe+y3OWIDsczdgJP71mrp1tcpOvL4EDc7Cmkz2WJsYPO
 VNqRODpPeqwD/NFhcBHjstokcmgnTo31JGZ/45qOHNybuPAtKZNMiot
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=

commit 55909e337adf86980e616ee1f284751f50959663 upstream.

Keep the signed return value of i2c_smbus_read_byte_data and reject
errors before testing CONVIRQ. Truncating an errno to u8 can set the
conversion-pending bit; for example, -EIO becomes 0xfb and causes a
channel read and potentially a touch report after the failed status
read.

Keep the explicit IRQ lock flags used by this stable branch.
The upstream driver uses a scoped lock instead.

Fixes: 43df039c6d92 ("Input: sx8654 - add sx8650 support")
Cc: stable@vger.kernel.org
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Link: https://patch.msgid.link/20261123-b4-sx8650-fixes-v1-2-b82a881b971d@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/touchscreen/sx8654.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/sx8654.c b/drivers/input/touchscreen/sx8654.c
index de85e57b2486..6a1cd43e413d 100644
--- a/drivers/input/touchscreen/sx8654.c
+++ b/drivers/input/touchscreen/sx8654.c
@@ -129,9 +129,8 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 {
 	struct sx8654 *ts = handle;
 	struct device *dev = &ts->client->dev;
-	int len, i;
+	int len, i, stat;
 	unsigned long flags;
-	u8 stat;
 	u16 x, y;
 	u16 ch;
 	u16 chdata;
@@ -142,6 +141,9 @@ static irqreturn_t sx8650_irq(int irq, void *handle)
 	stat = i2c_smbus_read_byte_data(ts->client, CMD_READ_REGISTER
 						    | I2C_REG_SX8650_STAT);
 
+	if (stat < 0)
+		return IRQ_HANDLED;
+
 	if (!(stat & SX8650_STAT_CONVIRQ)) {
 		dev_dbg(dev, "%s ignore stat [0x%02x]", __func__, stat);
 		return IRQ_HANDLED;

