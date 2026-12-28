Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441619;
	b=dC+BrMws3XhKn/RIbsMvELl4xEWRopsOWj53rSxRQm0cK6nZxAHbjTqkMzUMS+75Om/C
	 zrj14Mqt549Fv1O2ZwsvT03IwtwEV336sO8JEVCU5lXUMsc+T50A6i6/B78IOHQboyKwO
	 gW/QdrxthwTHoNUSt62iXFEOh0cnmBm3Hy9ecoR/F3SGnFfTS+NM2I/hy4nohOESMDnKE
	 jwXkRImN16zJTKJcIhQ3fJpo3Y+nDVQDG2WodTDB19aSdEgkWcw1/9KS0qGlluwcldunS
	 +O4U80MiUJ++5DmyJAkZgYRMjUyDoXvRHi6rbOVN7Xn9YCQ63X2aPYPpg5+o2udO98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
	b=zQ1iyHCyVLTCXXvNfobWvf3JhGzWBagBU4MvKwVs+TIWd3qpCeB1GcEqNcKTZn5AaIpc
	 QcBPT5/Tzc80Y+5SASUD+tsAiTAyv2vO6nXjHnkCsL5sef3Q1AwXqsTYbuF0tDiKUa0Pm
	 fguZ6pcT9H5BzELvs/rFgjdpRJI4qGtarZXKkhFMv4+y64uJ1CMTNT3asjoIY2+ZnSz/y
	 6yv85ZTNDNdlo8hkqHE5y1my/HPd2RTdFVDPp7QmVr84shEdKp0P6VZi04b9DiqE6S3sk
	 32mJgWevFRdjR4fxbq9RifXCtqJoeaxZubrfB7zw/I0LOp73JQHIZzRp3XMLOwq0Usw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=habKCDdz;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA5B606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=habKCDdz
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so2067843a12.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441618; x=1799046418; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
        b=habKCDdz5C+sooHUNbz2Sj/iF5hV00QgihVQUbQgl/WV80+80tlcB7zq2QGK+Fc7uE
         XQHs6p6dlLtC+9LrOxlxJ3rmxcgZsMKnN/qKNgRn1O4gQ2O+Fc2XxheeBMgG2cQZZHSV
         P62G1/htRBkWcf+Gn2QNXqEZz16XxCR/2mVDTDT9njr0RGRh41HU+Ybs+pY7vj1fesfe
         OOw3Pn8FOnaZVaGzIGmVX02zdMT1wTtgJjSLVC06GygZr21tlbbNrhQ5PlWx13mkG9Ct
         Z3t/PJpb4GOFaYqvz2CEz419Ma4MybGvyeLdCZ9wmTvPgVYVLHdGkm9uZrVCyz+LFyna
         KLoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441618; x=1799046418;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3OPG7gNWMdiW1Kt1QTEIYr24XF1jO85sAEyl6zO9trM=;
        b=wPSybP5afNxftqZOpPMJPCaPhPQWuI1Dd1nJHr2vsSZQvlELhvLW8lxNUgk5LtLwtH
         Dzg/nBQZvUgVp+ErhM7fZ9cdvFfETVn8vQtVPuKPk4dZ4NyktJ76T+kL/xse80AP5AM4
         C5LzVxN1phKaziu1dJY9whlIk2hdnNcPV1+Jy+CN5YeY9YW23y/dbmRB6KUxTMRcjshV
         rZiGhvbK2/MXHVB0ShMq9cUf5/34fl77v/JdydQbHPDL6iBvP6qH7PM4H5Og6IZeDIVU
         HstKzFx7z6rtBudShycuhugzXDyiHhUwklGnNPCUBqk0Iq23LGhCL4SrO+uz/vw6IVv3
         ooyw==
X-Forwarded-Encrypted: i=1; AL+hErHSRc/vA4USxgo45hQeXb6CZCG7efcJsRmqXweeNZiy58O+c5xWItLRuzJ8HzO3pE79sVnpdkg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbzXn01wQky/Whm76Rg07iqLXDEq63Q5kRmyuPP1TfSdlTBkWT
	Vnr/uKnftS6IRgkCy2TKpkI94SeL+NUR7uZTZlLPaVyCR/OFnWcuDk9l
X-Gm-Gg: AZFdTZe+D/3tduHto5EdlbjGw+tlb5odnwxJvnAz/O98YTuHvHZrNNqPbAnLn34TUv2
	tyuU0afB2ynfgQHeZcOt9ptFFZnPRikElS8V1Mtn+u7BWsK4rU9JP/uQh95ZvFLGnGfE3YOBNrn
	lS32mv6k3x+e5khNd89sr+xNU5+FqM/bPGTJhdQREKpQol8d02YsjjWH0cY8jXP57MiEAlSvdsL
	gFIw/d7eEfDK6y6UvRtM2i7P3PC1I+jx6VPjl0R2VL9wS4XzFy2+iPjLkCqcCjCdU2RCCJMPSaf
	ndrooK/KysJwdFrha0NQCFjuBlei1rvn5C4SlPP6VKREoqdcP/SdK+BPFr8bKtwzL6r7iqbDQ55
	7smUQQogbRQIrQDVNOGkbbyBzoITAqjyXB8iOsPeps4dnxlKZ49WH0ptLq2DbU/O7vG739IqkqT
	7JnsiQHFtcTkx24D8vZJuPudqCJbCQ8h5e5B5Qz8Itd1/tokd0iExn1odPpIPC2qo6QfqCvfbSI
	sK6UB9398RN9+flZQ//izsBHsAadBBpLLVWWpiXPsVDYcoX3lgqiWxcpA0dqenDCZCmWg6sbAbE
	wBVLuPR2Y/fpnO8SsKQEX9SxJwfmWDXiTOEU
X-Received: by 2002:a05:6a20:748d:b0:3e0:d038:eb22 with SMTP id adf61e73a8af0-430dd31f0cdmr19012581637.17.1798441617546;
        Sun, 27 Dec 2026 23:06:57 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/3] wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
Date: Mon, 28 Dec 2026 15:06:34 +0800
Message-ID: <20261228070635.1922244-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228070635.1922244-1-0xbeac@gmail.com>
References: <20261228070635.1922244-1-0xbeac@gmail.com>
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

wanxl_rx_intr() validates the port index from an RX descriptor with
"(desc->stat & PACKET_PORT_MASK) > card->n_ports", even though valid
port indices are 0 through card->n_ports - 1.

When the port index equals card->n_ports, the check passes and indexes
card->ports[card->n_ports]. On 1-port and 2-port cards this reads past
the end of card->ports[]. During probe error unwind after a failed
register_hdlc_device(), it can also dereference the just-freed
port->dev pointer before wanxl_pci_remove_one() frees the IRQ.

Reject port indices >= card->n_ports in wanxl_rx_intr().

Found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
out-of-bounds RX port index path was verified by code inspection only.
Not tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index a1c6d2b..57816c3 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -193,7 +193,7 @@ static inline void wanxl_rx_intr(struct card *card)
 
 	while (desc = &card->status->rx_descs[card->rx_in],
 	       desc->stat != PACKET_EMPTY) {
-		if ((desc->stat & PACKET_PORT_MASK) > card->n_ports) {
+		if ((desc->stat & PACKET_PORT_MASK) >= card->n_ports) {
 			pr_crit("%s: received packet for nonexistent port\n",
 				pci_name(card->pdev));
 		} else {
-- 
2.53.0

