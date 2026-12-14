Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271966;
	b=4vK1YY0odAn8ffFqW0MlHbPtiKwVqveoLziBu2DwNki7gjUOsvTrDAioZ9f9X6jUJ+Wg
	 VFs2MzxJGsopZi6H2x9Fv+xngUzavdAQhGZNm6GnQPqx3+JNfP8RF2XdRjsyZj8OaLYmX
	 9GDsUEh9rTZ+1GDiE6fhS9d2401J9Es18QQWCZSh3gOZTghgUEeHaxBdashbMQ2f+Z8m7
	 oaPVHP0kWhqYTaU0JIaBOvGsWESrI3LORqi+8iT58bheijOYyc4fQ3i/lNdBj+zTkc1e6
	 Qx2xn0XBAkSeCvAHD+SYS7s779vgluqwKx5iDWpP5ut0O3Wu+el22Y+IkqKS8eUgPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=9jmlA7FzyF07b4Y25MgnrCewE6nXQ6tk40SmzvTFnO8=;
	b=c8pYyd+O4hcHRfHE2PwehIxtRClUUQoNNjYdEuTZN/zuPFArIajhnPr1hgirQXOzpZG/
	 eaykjJq5YCduz1BucZBpKDlXBBAeOLyCwA5HL1RzlinAvHl8d0MAWApeN420yfwmRz9s7
	 85jkkYCqCeYThoJF/G2MbXDX1Y4UxHpzE6jYHS1MwGGHhGe7UsafHIGq5t3DjhzbV5Kaa
	 FR/rbcqUQwIyiW8CtlI7ykcbnqzECRuOgiczg8oPQ7ws7FB+ttiXpPbmI20EXteRGS2eF
	 TOpCPqCaycYGh9Jg2s7wANfGn7WhpynyVPGvhdCTL3m1AJ9SCUCPTdSW3WUgw16/QDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O31N4gxG;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396D1606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O31N4gxG
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71c17d920f9so2558850eaf.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271965; x=1797876765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9jmlA7FzyF07b4Y25MgnrCewE6nXQ6tk40SmzvTFnO8=;
        b=O31N4gxGoPNh2P44+PwDIjfuhRiVE+x1jaw6SNMLPpQlqZjm1c5aKMGHW3a+awa5ss
         rutUVQTHAI6CaCqd8zu3/5OIrrY0liyAVJxDag4bNwgJa7cWMI/k2rifb/WF56JDFpHP
         +6gXR11d9pGqGQspOFuSfplmEf3+SGZCq73oNj17PBDrdCOBuuKGicQNRLiMpn9VSssS
         8uLXP+O+lmkSmIgJ4yzgiPWIexnN1hYQVYBFtyUBILPG+iZRDmywDw221lcYWZepELML
         PZqhn5wnolsJzSDQ9pxKBD74JH9ZeHrSn7497VH+lOidovm12FGO27noB+JO/gjSiX51
         H9dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271965; x=1797876765;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9jmlA7FzyF07b4Y25MgnrCewE6nXQ6tk40SmzvTFnO8=;
        b=LaMVn6tPj9CFoYxGgGzlfEZD2eBVk5dD8vPxEsuUp51SvwkckutkfTHlnqghaP1Zvj
         iFbUCis+YylF/6Hrn1vlVbaxe63LbhzJu+haUlJtnRc3d7o6gMmKbFfH43w4W2jZrEr2
         jdbA1WxvanrMkYfw1DYtoDXbKFxPP0zKkA0mJPCH2Ejc5rL7RORV6pTrXenxlM5XRG+I
         Ox5gAQU9JTwU0H8hRCBcMkz9DFV6M16CPagVjal2YBL2/nd1zweGIfOI5ollGqRKAgVK
         Us4Il/oo4Tjm5Xuu93KAi0Yk0kJWb8OR2XlB2cG5ZNF0jTf6Tei9CU4apIKqqTfjswYR
         Wfng==
X-Forwarded-Encrypted: i=1; AL+hErH4HtyxqpeqnT9kIQx56NY8/pYWgBfQrTHU5tiNo92fqBMpGLEZF9Jw41V3HiuFLIfadfy3KA8=@vger.kernel.org
X-Gm-Message-State: APuU4Z82SIeyf7I8TMqwdATvtRRpZVZviljiII5d4tE4cxiIT3ueqEHD
	WgiXM1jpoI3GmiWrqmwxzya080ZICcXtUBF29azPu/yYpAargUngjcvqmguxaP6M4r7rgp6sniK
	5kTxQvBgKSQ==
X-Received: from otu9-n1.prod.google.com ([2002:a05:6830:65c9:10b0:864:4e6:2840])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:16a4:b0:71c:2189:a83
 with SMTP id 006d021491bc7-71c62364c0dmr6957560eaf.31.1797271964885; Mon, 14
 Dec 2026 10:12:44 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:39 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181239.526934-1-irogers@google.com>
Subject: [PATCH wireless] wifi: nxpwifi: Fix out-of-bounds read in nxpwifi_get_coalesce_pkt_type()
From: Ian Rogers <irogers@google.com>
To: Jeff Chen <jeff.chen_1@nxp.com>, Johannes Berg <johannes@sipsolutions.net>
Cc: Francesco Dolcini <francesco@dolcini.it>, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

nxpwifi_fill_coalesce_rule_info() allocates a 5-byte stack buffer
`u8 byte_seq[NXPWIFI_COALESCE_MAX_BYTESEQ + 1]` (where
`NXPWIFI_COALESCE_MAX_BYTESEQ` is 4): bytes 0..3 hold the coalesce
pattern bytes and byte 4 holds `valid_byte_cnt` (0..4).

nxpwifi_get_coalesce_pkt_type() passes `byte_seq` to
is_broadcast_ether_addr(), which reads 6 bytes (ETH_ALEN) =E2=80=94 perform=
ing
a 1-byte out-of-bounds stack read past `byte_seq[4]` =E2=80=94 and can neve=
r
return true because `byte_seq[4]` is at most 4 rather than 0xff.

Compare the 4 pattern bytes against `\xff\xff\xff\xff` and check
`byte_seq[NXPWIFI_COALESCE_MAX_BYTESEQ] =3D=3D 4`, matching the multicast
checks right below it and the original mwifiex implementation.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=3D2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling nxpwifi_fill_coalesce_rule_info() with a 4-byte 0xff broadcast
pattern: before the patch, KASAN reported a stack-out-of-bounds Read of
size 2 at offset 36 in the 5-byte stack object 'byte_seq' and the call
failed with -EOPNOTSUPP (pkt_type=3D0); after the patch, it returns 0 with
pkt_type=3DPACKET_TYPE_BROADCAST and zero KASAN/UBSAN errors.

 drivers/net/wireless/nxp/nxpwifi/cfg80211.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c b/drivers/net/wire=
less/nxp/nxpwifi/cfg80211.c
index e42f0f9b61dd..61a4bf1e6c14 100644
--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -2970,7 +2970,8 @@ static int nxpwifi_get_coalesce_pkt_type(u8 *byte_seq=
)
 	if ((byte_seq[0] & 0x01) &&
 	    byte_seq[NXPWIFI_COALESCE_MAX_BYTESEQ] =3D=3D 1)
 		return PACKET_TYPE_UNICAST;
-	else if (is_broadcast_ether_addr(byte_seq))
+	else if (!memcmp(byte_seq, "\xff\xff\xff\xff", 4) &&
+		 byte_seq[NXPWIFI_COALESCE_MAX_BYTESEQ] =3D=3D 4)
 		return PACKET_TYPE_BROADCAST;
 	else if ((!memcmp(byte_seq, "\x33\x33", 2) &&
 		  byte_seq[NXPWIFI_COALESCE_MAX_BYTESEQ] =3D=3D 2) ||
--=20
2.56.1.987.g2ec0ab4260-goog

