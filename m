Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446141;
	b=BfqYEbwKRoSbt3/BZBxFMV+FwubXVnkePkOYzhIK3j2haDgJuV6c94VX6eoZlXs20g50
	 XB5uEJt0U0w3nipc5PMyTd8jGrkDTc3jkLo+ix8UMKdq8vxXok6zg73cohH26QmPq8xS/
	 W11MINK6FOjS2LCSzyJuXB8w2ppYP0RKly9YwfgSjNG1mQpo2OIsYGOQEy5ffFQnp//eG
	 hW8g+kT4f0epTd3WGF3dxkp7tv+KUve+J7SSZvW5WSk8g4E07wX1lk/gBlL96s9+4JUG4
	 ZRIgSh4c7jwORRK2Er2A2qYa3Z+HUrE9LGRVsMCbxwER9ngV25AgF5I7yaUmIOFFAOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
	b=if2B5+6XRnTDZte5Uc2GNZOM4aFUZg+YV1hWrzRIjKUMypf1HdclJL/rdp4fXBCLSTDQ
	 outdBT0E5iMe0/jWJXS0xH8qxpVWsRCUPQSmdkFrlZ3O/GymXEqZdUZclQqzzcX879h+t
	 vjKEsdcNavvd5A7/0uRUTXhoK/RCGeOlPh0iwDBFr+zx3KCO+X/ecku3ouozvMvD/tBVt
	 wD1PtINVTbc/4kYhgcvSKLZaklUVw4M6wI31AoK1KtEjq/pQXllbXX3mtV/3F49p8o4Jp
	 5V4PoWH+DNUoRpy1TDTPsO7L6WMperkCkXzSOdOQasZnbEfcBq5yAVO0SKESMzDLYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFbAinNs;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8572F606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8572F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFbAinNs
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so6092441a12.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798446139; x=1799050939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
        b=XFbAinNseB9N8N8yzB7yJOhrQ+3M10NdNr8+sD0Lvs6W8Bg1ZbwjF3quTTd9vWVrzR
         HEyvc6V94PJ7Nf7oBieYxj8r10CBCcP3ZG9DOWvu2RzncvTKMokdAeDX8Z+aOwWHRSSr
         wql9ha50gEtItruYMdHKoVnlGWGL/kEReYea6zYhdgDgdSkCcBCJotQj3YATCQQOibF9
         aW6CNYg8Nd/bwQJKpwgQN+/Qx7oJTf7xLMJN9HaNnMHDrheYGa65Y6edQGm26fiuCZPW
         4FUmapIhBEmn1uxJ6MWMUPn+hOmGgjnj3CWNOjRduccABLkL9/X7iBIhn6bM1XGBVTrQ
         0YTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798446139; x=1799050939;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ScX54oVt4emcgQCvWfUWA3drVhX+FeYfyuaiHVMs4V4=;
        b=jmVCnOsuyF01/xFncb3LEVbP/Yo21qIVvWkKnv1C3CZ8rxSDKZGgsJ/H2GszBYpskW
         MRM+2LRXL1LVhITLza36q9KUaW4lP7SWxea8U/W6iRRX4HVTAbirjThfNHI3CWucW/r4
         j/S48ykRhPihBNe0PoyPSXkr9QpcTEh8o1sTgsOXoKEtbTjodlHnCUx4zCOEoVlMmuKs
         ES1hQM/l0BIvL8umhWL+5I/OM/yjTRYoXb1mPfW0dTU80OZcP3HTzMYaiogIRXiA5ctI
         P9ujW8XggtDVmq4vqZjAU82s25SG8YWJV+0cjt+iEO6Ooe2ZA/SKxugSQBIFcUZ2dB1h
         I1GA==
X-Forwarded-Encrypted: i=1; AL+hErHY6+pA389IZGYFW5iy8k8oCvNR2j1aBJmqjge/2ciR2wa4rMCaCNkuC+I5qO1DWAHZGF9/NRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPVAQ2T69/uH5Tg3v9tpj1JYj2WwPydlm2NqS58hkhNyYBs6p1
	OHswHlsIAKU0xVZEorvB/Kw2+k+A+Q/xduJIHgqzgvSQFyVd/c8LIq+Z
X-Gm-Gg: AZFdTZdAd+76HW5p6lKQkmarfo+SA7+TGqDBrc0K3YFbmkbIMhJ+hRnc07kv2lINerV
	1xzHR8O7xt70Yd2VzTbCSiDkJ5ky0XT6KPYo643NQKMFxDNUztd/p/0RU4rSaY3ephEtGDclKuD
	tLoxyw1A8uQGN+6RTxaFaR/IUdEDmxI9Qko365XkKYcRxMBLdfr20A2qoyUQdl+vGIXoaObq9L0
	vR0os2MEl1JYijGA+o3d9OvTOkZWfDI6hCVP9SIYg9A+HOTjBQIb6TekPxlnP+ke7iKdQqpfykQ
	00zzC254NGKjaZeu6cwY7W3QtOw0BRJL/XZv9SkA5OSf4mDJewrGhQLxnhQ05RtQx/9PRUYkvkr
	xOINN2ZEXI2IJC4h5AeBBZdvkb4Oe0PpP/OLFodM0+omHEw2xA5sqR5/FNQvice+yf8U/EpKE2P
	n/Hl9NlYEYaNzQIpNLlc34hEX8WRZRHAJmDDZJjteoc8vtqKsefHfM+AUk3LU1728buQxtxdKT6
	70d4pQWOmZcflSbWgFO4hRXZVVZCm2iXQS+girjlEV+XgD5crnbSguhW+yTanCnXm/VNjQ49B6o
	4PRhROo9hYiA1vV6JgQxxH/pwT8D4r+ifUG8mvn0qE7UEZzXQVjlTkSeUaeSvw+jxy2SYaZoF1S
	+uaQ62Ofk3b4O/pGazCBU54uEu9X7863jUG0mCYDPe7JIsVwlA/6fxj16HnwqDN5OTtDjlvYnTc
	mls9W81APBBmtKCkcFgQH7InKpGnBS3uACFxdvr6dVVYCfM5gldYPpWyvzTNE/rYLOLHSBRw==
X-Received: by 2002:a05:6402:2b92:b0:6d6:61fa:c69f with SMTP id 4fb4d7f45d1cf-6d661fac8d1mr5545439a12.43.1798446138798;
        Mon, 28 Dec 2026 00:22:18 -0800 (PST)
Received: from localhost.localdomain (77-164-255-33.fixed.kpn.net. [77.164.255.33])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d6bf6e00e6sm3550489a12.15.2026.12.28.00.22.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:22:18 -0800 (PST)
From: Caner Kocak <canerotellie@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: =?UTF-8?q?Ali=20Ahmet=20Memi=C5=9F?= <aliamemis@disroot.org>,
	linux-bluetooth@vger.kernel.org,
	Caner Kocak <canerotellie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth] Bluetooth: ISO: zero trailing byte in iso_sock_getname
Date: Mon, 28 Dec 2026 09:22:17 +0100
Message-Id: <20261228082217.47488-1-canerotellie@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Commit 884cf2cc957d ("Bluetooth: ISO: zero the sockaddr before returning
it in getname") added memset() calls for struct sockaddr_iso and
sa->iso_bc, but left one trailing byte uninitialized on broadcast peers.

struct sockaddr_iso is 10 bytes (sa_family_t, bdaddr_t, __u8, plus 1 byte
of trailing alignment padding), while struct sockaddr_iso_bc is 40 bytes
with 1-byte alignment. Because the flexible array member iso_bc[] starts
at offset 9, overlapping the trailing pad byte, the two clears cover
[0, 10) and [9, 49) -- 49 bytes in total -- while iso_sock_getname()
still returns sizeof(struct sockaddr_iso) + sizeof(struct sockaddr_iso_bc)
= 50. When automatic stack initialization is disabled, byte 49 of the
stack sockaddr_storage in do_getsockname() is copied uninitialized to
user space on BIS_LINK/PA_LINK getpeername() calls.

Clear the full returned span through offset 49 while keeping the 50-byte
returned length unchanged to preserve UAPI ABI.

Fixes: 884cf2cc957d ("Bluetooth: ISO: zero the sockaddr before returning it in getname")
Cc: stable@vger.kernel.org
Signed-off-by: Caner Kocak <canerotellie@gmail.com>
---
Tested in AArch64 QEMU (BlueZ 5.88 emulator; nonblocking BTPROTO_ISO
SOCK_SEQPACKET broadcast connect() followed by getpeername() as
uid=1000 with no capabilities, returning 50 bytes):
- CONFIG_INIT_STACK_NONE=y: byte 49 = 0x7c unpatched, 0x00 patched.
- CONFIG_INIT_STACK_ALL_PATTERN=y: byte 49 = 0xfe unpatched, 0x00 patched.

Build-tested with W=1 and CONFIG_FORTIFY_SOURCE=y on arm64.

 net/bluetooth/iso.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/bluetooth/iso.c b/net/bluetooth/iso.c
index b77f62c395e9..020e62ec0788 100644
--- a/net/bluetooth/iso.c
+++ b/net/bluetooth/iso.c
@@ -1761,7 +1761,9 @@ static int iso_sock_getname(struct socket *sock, struct sockaddr *addr,
 		sa->iso_bdaddr_type = iso_pi(sk)->dst_type;
 
 		if (hcon && (hcon->type == BIS_LINK || hcon->type == PA_LINK)) {
-			memset(sa->iso_bc, 0, sizeof(struct sockaddr_iso_bc));
+			memset(sa->iso_bc, 0,
+			       sizeof(*sa) + sizeof(struct sockaddr_iso_bc) -
+			       offsetof(struct sockaddr_iso, iso_bc));
 			sa->iso_bc->bc_sid = iso_pi(sk)->bc_sid;
 			sa->iso_bc->bc_num_bis = iso_pi(sk)->bc_num_bis;
 			memcpy(sa->iso_bc->bc_bis, iso_pi(sk)->bc_bis,
-- 
2.39.5 (Apple Git-154)

