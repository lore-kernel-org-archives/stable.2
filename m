Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.2.82.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512809;
	b=Z0VCtwpPqMXijqGOumrbX1JaE+tu+Xk1yAYO2F24LCD5bNy+fetM5yrNxx16NVBQ1O8j
	 XJ6lJlMZCOM7Q7Q8DKt2crEyzSuAQzx2dyuaz0QHtzc1XNXkdeXpGuuINmy1qa5RRNx2U
	 VZRPemEzSge2JIUiV+oEmg7OvcpCit2rbb9y23uQZiOXGKRWDObk4ybSxBEciW4mcRGDA
	 koBGQ1zE+uZ3Rj0nkpR0k5Nbep7anP6N6sE7ttQE9GsT1NiLHsQwgN1G9W1h0jZGbB7vk
	 uLbj21VrvQySCyHsH5D/I2pJsK1pPQNziOp3uPin7THzOCXVlnh4GRXGB2DNM+O/1Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512809;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 References;
	bh=O33SX3F2Cw4jO2di7stWx8hw+Jpdrwr2XhWlqzrCufE=;
	b=2K6O0P87sKftwYMjYg0NoZvD3E3B48tBqLgImjK65YHFuyFmVJpzqdMzUKjAsJ+8A1P7
	 kNRwCCAaM50WDszzabLE2gLqO6OTR1e1QfmVqiJMsTNa9THnW1HcNMaNlQmYY7NCJr7oa
	 jJFV1emec+mwDphRL72/hxm6Z2jnkxgW1Jtq0KWvhpTbGOEBZPvaKBcNcu20AWeFGvMNK
	 T0okOq1L0u3fSsivsiuZSfjkjKuq26ujhK8yzphBHNkMpFwsWAvRxzR7mg+IR/8q7aUNS
	 +Xk9X8wzzo1ovdGyujcV5t9FHf+KVL9VaVgztnw1qeKEc7Z0Sg+vIuB7yfTQ1NNJ2Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.pl;
	spf=pass smtp.mailfrom=yahoo.pl;
	dkim=pass header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=jsQOvMkJ;
	arc=none smtp.remote-ip=34.2.82.16
Received: from sonic.asd.mail.yahoo.com (sonic-euwe1-0017.asd.mail.yahoo.com [34.2.82.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB5D606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.pl header.i=@yahoo.pl header.a=rsa-sha256 header.s=s2048 header.b=jsQOvMkJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.pl; s=s2048; t=1796512806; bh=O33SX3F2Cw4jO2di7stWx8hw+Jpdrwr2XhWlqzrCufE=; h=From:Date:Subject:Content-Type:To:Cc:References:From:Subject:Reply-To:Content-Type; b=jsQOvMkJfM4kdfzP2wq1fC8ttye7fzmV7wCxJiwKiwYoVQoZHGCDZEJSJK6uauvorAZYjEtYEZhMxyVI+Jqu5+whYNbYtQBJbVuS9V3tn9rs62f9EbsAu7YUytEjcxILXidlU9Ncdm2x8f0E/WqoJbKLASfaOSSfT+8Y+q+0yjn0PfM7EOSx72MrFmu65bWFrNV3b7BcrzMtf4YiFT3jtmEfwRawrVSFkKSbLl52Dz9ChfonFilApLh2wBGF5n44RLW/9qlcfjNJOAuwKcEbvRA/QuCM91CjAoPLw0gJSU/8tTCI3B2lRH6pRDKPuXrT4XyzYZGqMFcB6zDdAs65ww==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796512806; bh=s3z5gGC/+zZmuI6DzMr0S0NYZsdpyHux60+JkhECtYK=; h=X-Sonic-MF:From:Date:Subject:To:From:Subject; b=f+vesob7fqNEeytydyODHcu4KSw/Apm5+KM89pp2UFDCTiseLRrAFSkWoqDtGRfJ9i4WHTHQ9+h7kgCkxrQunaCvNwa6/LtQad7PSOkf6aKP+MxymgnIQa/bRcIA++2m7kqfKELSP/xYQa1lXa6BBnwk7fDBv5MDYIrUVUohYeRYlgPDm2/oTTUxZPipX+0cLCoZ2/8KPUT1uQ+4wHpUggeZvydqa2WLpc52nBwuJ8CPTGb2xbzvxjalMHyFmCOuB5i6nM5Ou0L/QAUCUeOHMYgoTZ81unHd5EGWbqfjzwes3FEL87eXlOt8qq4mvQTnf7O/GZK3mwKVEiMolMJVQw==
X-YMail-OSG: HB9V.NcVM1l3NZHvtJpUzBofxt8.LHfWLmqKlR3.zNAfnR0U5OTV4TaeW6zHO0T
 Y1cQFiPmfOVYdXUsc_Md3MVIoCv8Phf5_CQuEEpeSpisDBzM3VzIImlcAL.y.tgAU2ZmmUz6Lr4U
 mI9gqAZnz_RQFghDcD7yluyGZ1GvQt8.ug8_OKRGQdTNaEBj3Csnw1b2J5ULsYY9WJV8Sj7V8Q3c
 1BjcUzW.xgOeC3Uq3NOCkeZjf8jN_iwKA7y2o0Wia1srx8kMFVNL7g4J4Dcq8sqVBGoNaw.dSvIv
 NKHqwKCjBxd5whDD8RH6n5jQR6YnguI6Cx3ktw2mRytXQvJWl76OTDC2hs4P_nvOXXUCRPuRtpis
 LC8UcbtOyBnQgaZbscWBRNpx7hCxF23pCGRgIqriMuQdlaXRCEqsp58wyHeqRNNlpNLgj7PdfESe
 2_DqDROgR_dPA_797y6_AWIz7By58gcF9tdz53Eh1V_feTR2p9rBPTLPXxnKxmAo3wXMLdxGm_SV
 O.OoQmTC5pDY30eqE65E_KgBWv4AfltkrTwn9o1UAzgsLnHPIMc1tEAOgsJGwaLicYOYpJhgtNpE
 9FbGC7IyFSdkisTd0qfx9tvbxr0yM1VUE3s4eZDYZyfN1bwUsd4z7d_8JzXymSQUExpgIpTSB.1a
 VHut8w285_qCa63fjMSgHeQCvXGMFuoFyIdOr9lMY6So5x1ENA2qrlVhfxHY5Zir9XElTO0FT6KP
 F3aC3X9O_cM.SIyCW2sabRjHlALoVA6nzT.BoXyvsG7LEbAyR6EmOHQCI6b87tWH5Lt9bHk6IsSD
 tr4Baauf2EUJaEz8j5Y24F5LqHow.reBqE9lEGWxkRh1ITBio2kvq9uxn_Afvdmdc6UCyAxoJBNX
 2tbi17__3XVlifVGCTzUclVg3OdDjH2KX63XW.WuL2bbSoE3bWMgb5biJvhB3FdvEjy.L3jc04il
 9Jp_UAigQkFO0nMTAlgumv4FahNG9_1m90G9K08AWKKRUTdmBT5gY_xQFa9Kq_hzoU6B.Mn0azzY
 tsBJlRxCkeRhWW15KpYGYbGGy9AJimZV53mY62x11wnT5Fz4aVkGSLuOGZzDF_JA0xVp4vS3E2_8
 aro1PsVjEnpKaWSStTrI2cYqKh71PbOtoHs1PDgH7ILAknbqDScZh7wwSREsG09CoXaEerMhTELq
 jLZqYsjp1DPZiLbyiFPMsk9lIknvbVygH2Mv2k.YeK_kdUEbOpbKGvmWnDU2t27FA5XMlS2yTW8x
 SqCw5T0eUJXo9pCAsYEyCDE44Y1Vtv.43PcxxrZU2rFiGCIBNHZoqEM5GuO6xI3KcNYRFJogPCF9
 z9y6S1aE9dqeq6_ApKQ0P6vqKO8of74.Pdd4TzmURw27dG.sreXnTCNe9rP6JA742p_F.WRRF5pO
 OF8FtNK3My8e..HEZ48Vq7lAqoIgsUdFsbEeslmW8e_.EBPcXqfW2mL8_OaZgjnm3MOyBokuvfVl
 QksqkhK1NpFYhmq9xs2JhPRFW7owDXw9yCIMJweqHuYNn7tpUPZcevRXjcDOnRW9gjxxhfMoXZYV
 HPC1uCyBquCfrYC8ek3NhRz1.JeP7GKKTT31uz0RoNZUuN0lyNarfynoiAvDQq2wQp.j0nAfJf88
 fVo6y43CaGu9vzstmUYMlsqRMGWdYtXXsCYN2IhQfXehYksDVzUeGWl2NqAdYYEvg6EzbgT.5oKK
 AOa7jasmtZEkSaxnWVjHKY2nQvx.E7BjigKDWoF65E_J_v3XfdhQjt4_5ylwZPOFkeaQqwCMW_c8
 irWek5Umdl41c3wFVBmU1Dusz_sug1lD8A4L.erucB86ee_RNa5gPs1djUfKQUtYRX8ottCWOrRY
 gEUTUg02h_4yRFTewoIwCmVA8MXlT.0y93Z5monZ0B1LPCAuvjVOeW1LzZ1Su1Vf.q.TJRcZ.Qq7
 jCZOXy4ednoKdXcWTlzH6lF8KBQtbi9LhnKgM48XCZ5Opj7bfLAucMNp01rze8ICW_JvNyXLjGUg
 wvXFAA88FnU1vLlAPYfROWewgjk8FRbNIsUiF1OKZYKr8
X-Sonic-MF: <tomasz.unger@yahoo.pl>
X-Sonic-ID: ef8e87f2-ac47-4c55-a6a9-50134ea62d8e
Received: from sonic.gate.mail.ne1.yahoo.com by mail-asdoutdeli-p-cin-euwe1-prod-sonicconsumer-svc-101 with HTTP; Sat, 5 Dec 2026 23:20:06 +0000
Received: from dip93.lsn.ir2.yahoo.com ([87.248.99.102])
          by hello (SMTP) with SMTP ID 6a4be35f22516e81450d62fc8b985929;
          Sat, 05 Dec 2026 23:20:05 +0000 (UTC)
From: Tomasz Unger <tomasz.unger@yahoo.pl>
Date: Sun, 06 Dec 2026 00:20:04 +0100
Subject: [PATCH] greybus: gb-beagleplay: Validate received frame lengths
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
Message-Id: <20261206-gb-beagleplay-rx-frame-len-v1-1-141a2ef60955@yahoo.pl>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBAF0Ks0s3YSICmpXsW4APqLYxAbUFPT9
 O5FXb7NW6miCCqdupUK3lLlkRv0oaNwdTmCZWwmo4zVRlmOnj1cTJiT+3BZeCruDk7I3A9GDcH
 C9fpILZgLJll++fnyd335G8LzO9K27b6509p+AAAA
X-Change-ID: 20261206-gb-beagleplay-rx-frame-len-58208c6ea519
To: Ayush Singh <ayushdevel1325@gmail.com>, Johan Hovold <johan@kernel.org>, 
 Alex Elder <elder@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Ayush Singh <ayush@beagleboard.org>, greybus-dev@lists.linaro.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Tomasz Unger <tomasz.unger@yahoo.pl>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796512804; l=4028;
 i=tomasz.unger@yahoo.pl; s=20260311; h=from:subject:message-id;
 bh=qSCzKZayQkomw1Eu67N8KN7zTxdBJ+q8pJDAI0o2z0U=;
 b=SjwhmyVeMxtdJxJ8ARpMem8q++59nZKg/NuQJq9PqOOIGbLNQ56tNq+9Jx0hCYdX7wAc7l+jR
 1YsoXj7l5BUAx/SbLcGVnFmZy+gzurK4VGu9bF5UTFV4FAU9Y/ds/nH
X-Developer-Key: i=tomasz.unger@yahoo.pl; a=ed25519;
 pk=EPPsO91uz/0J2cTQ6ol+dgxYaieEc9dKSXWUb51n46c=
References: <20261206-gb-beagleplay-rx-frame-len-v1-1-141a2ef60955.ref@yahoo.pl>

hdlc_rx_greybus_frame() passes the size field of the received Greybus
header to greybus_data_rcvd() without comparing it with the number of
bytes actually received. A frame that carries only a header but claims
a larger message makes the Greybus core copy up to 1024 bytes out of
the 259 byte receive buffer:

  BUG: KASAN: slab-out-of-bounds in gb_connection_recv+0x1b0/0x1188 [greybus]
  Read of size 1024 at addr ffff0000127e0171 by task kworker/u8:0/13

hdlc_rx_frame() also computes the payload length as rx_buffer_len - 4
without checking that the frame has at least four bytes. For a shorter
frame the length wraps and the header is parsed from stale buffer
contents.

Drop HDLC frames shorter than address, control and CRC, Greybus frames
shorter than the cport id and operation header, and messages whose size
field is smaller than the header or larger than the received payload.

Fixes: ec558bbfea67 ("greybus: Add BeaglePlay Linux Driver")
Fixes: 08b3485540d9 ("greybus: gb-beagleplay: Remove use of pad bytes")
Cc: stable@vger.kernel.org
Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>
---
Reproduced in QEMU (virt, arm64, KASAN) with a ti,cc1352p7 node on the
PL011 and a script on the host side of the UART playing the CC1352: a
frame with a 10 byte Greybus payload and hdr.size = 1024 gives the
report quoted in the commit message. With this patch the frame is
dropped and KASAN stays quiet. A 3 byte frame and frames with hdr.size
0 and 7 are dropped as well, a header-only message is still accepted.

Verified on a BeaglePlay with the same frames. The CC1352 firmware does
not send malformed frames, so they were fed to gb_tty_receive() through
a test-only debugfs hook. A kprobe on greybus_data_rcvd() shows
len=1024 for the 10 byte payload without this patch and no call with
it. SVC pings answered by the real CC1352 keep working.

An AI coding assistant (Claude) helped find the bug and draft the fix;
the change was tested as described above.
---
 drivers/greybus/gb-beagleplay.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/greybus/gb-beagleplay.c b/drivers/greybus/gb-beagleplay.c
index 13cbd8c5e9d4..e703e5e482aa 100644
--- a/drivers/greybus/gb-beagleplay.c
+++ b/drivers/greybus/gb-beagleplay.c
@@ -204,8 +204,23 @@ struct cc1352_bootloader_crc32_cmd_data {
 static void hdlc_rx_greybus_frame(struct gb_beagleplay *bg, u8 *buf, u16 len)
 {
 	struct hdlc_greybus_frame *gb_frame = (struct hdlc_greybus_frame *)buf;
-	u16 cport_id = le16_to_cpu(gb_frame->cport);
-	u16 gb_msg_len = le16_to_cpu(gb_frame->hdr.size);
+	u16 cport_id, gb_msg_len;
+
+	if (len < sizeof(*gb_frame)) {
+		dev_warn_ratelimited(&bg->sd->dev, "Greybus frame too short: %u bytes\n", len);
+		return;
+	}
+
+	cport_id = le16_to_cpu(gb_frame->cport);
+	gb_msg_len = le16_to_cpu(gb_frame->hdr.size);
+
+	if (gb_msg_len < sizeof(gb_frame->hdr) ||
+	    gb_msg_len > len - sizeof(gb_frame->cport)) {
+		dev_warn_ratelimited(&bg->sd->dev,
+				     "Invalid Greybus message size %u in %u byte frame\n",
+				     gb_msg_len, len);
+		return;
+	}
 
 	dev_dbg(&bg->sd->dev, "Greybus Operation %u type %X cport %u status %u received",
 		gb_frame->hdr.operation_id, gb_frame->hdr.type, cport_id, gb_frame->hdr.result);
@@ -428,6 +443,13 @@ static void hdlc_rx_frame(struct gb_beagleplay *bg)
 	u8 ctrl, *buf;
 	u8 address = bg->rx_buffer[0];
 
+	/* address, control and two CRC bytes */
+	if (bg->rx_buffer_len < 4) {
+		dev_warn_ratelimited(&bg->sd->dev, "HDLC frame too short: %u bytes\n",
+				     bg->rx_buffer_len);
+		return;
+	}
+
 	crc = crc_ccitt(0xffff, bg->rx_buffer, bg->rx_buffer_len);
 	if (crc != 0xf0b8) {
 		dev_warn_ratelimited(&bg->sd->dev, "CRC failed from %02x: 0x%04x", address, crc);

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261206-gb-beagleplay-rx-frame-len-58208c6ea519

Best regards,
--  
Tomasz Unger <tomasz.unger@yahoo.pl>

