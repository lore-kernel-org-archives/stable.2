Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202196;
	b=38jkEiW/9DuASgDaqOLDNn7n5Kqi3RW4E2+uG4hHfK0LiqdJ7cSQ22P+ovBac8AdZuv8
	 k/E2HCXGv2KvMsU2lzd5bEsJvKsjQRdm+OsSigb3Dn+nJaDmQl/3BdgwnjS/Shk/0ubbg
	 ZBeUfSSBNg3oeXKnu2TCB5XredaqzMiZ9dWMYMDzkCftmVLjgd9EiAfEW1yULiZlOqKlH
	 feln87sZpzFcEvQUFERXlEHQX/wz5ON+d+6FjKh39CQpK85gB16XiPCZ+RU9Ih1OdfIoB
	 SjD/Ih5nCvbHSm92SFOG6TMyGrYT6+ErO7b8VP8Yhy7KGjOf8yxU3k0eEJX6CISRYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	b=1Nj6drbImCwIr58GPufNZbEvVPKLaGsiT20ait/h0dIfdH19IW5ReTLX217gCQri4ekO
	 Tdn4nWrzEU7L0TokLaB6284tvvLTb2N1MdtJ8GrybMpJaParthBCH9WsP4HCN7wCmCGTF
	 24g8wAtO9V83PsSJ2zaknxnemFfYelYujmkQzTCq97kJC1cfmD6odHcsseO7ltL+/PwU7
	 A9bp7HpRzpkmCxvJa3G2O22bfPtyO0DmyOkMxHu7++Nokxq+hbuNXBk86o6dR7NyiM6v/
	 vqWAzXGo52rqbW9kwoHH5ZTfg/24sLF1lMrl3v+V9UGmc+1vgCUUugy3FjS3dyTSkNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AA0606A337
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82AA0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AF4F23F691
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 09:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796202190;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=BboVaRoLR0nWkyRM00ME+koNBPi/se8QvmL+MMVLYNW0r0fiyBA2yLSlCgK3hmByY
	 RZ/WwOkBIlpI+zN6wenR0F155xNcnw3XBpHw6X4a/uTNB/COEfP40WXgeyI0qpANSO
	 cpfUhg7jPs15VE3TdlkFM8lunlub9VopaoMWokkKtPgg1xos66GEyW1bj8JCKfmJdg
	 Gj5GqCUzBK2GLwGTuYu3QQiqWmM3MXpqsA3bAPAL//AfvBeBynWQIMGRAdxRP+XwVw
	 etepv0b1du3NU27NhybwsxgSJ1bi3QwVCjg8b5WDIDA0gh0ev3rjImpKeCHwJqIj5J
	 DvxFe51p70tQd3DT8Yi3/UK3nzUDVAjid6Ab2BEk8OzFjuKLlqtkTfzubNb8S/MJpa
	 R7SklaxyCwLyIggYxoPgy5UNyQHlqRX7/qXdB8YhpkKJ4X/TVS73jrlM7v2m88uuO5
	 SvBJwSoluwWbL2TbOpzZxU5Vj+GBQlRi44nF2EKkmQJtnQg+MfOHQobGXjgHBkC3bC
	 Kyy5U65OZtkSWkRrVhLb9LzsXArSdlNziFZZQf6daSepOQn2YQberGhWn27QhvfujO
	 IC2quAqQpj+AejOFn1IikufE/rXRSO2WAUiiy1KYYCYwyeeIxMwqkUrTVBB+uTsyXl
	 COOza/Zvl/Q69NbYtA5uhk5U=
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so107380215e9.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202190; x=1796806990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
        b=XyyQ29isjy376nz9xGpf+wkkRciNJ0oVO4cC6oagTb7A0EmpftLMJJKrN63umlHk3T
         2BWkUhmhC78fkvKuP/LUscY8/ke8HY0mmqdVJiQYSe6wIVov5GjTFGIxiOVm36NUdWp/
         UEUbYM368cHEdID+A6YloRBsBg6Gk62dKiSHkOqcU9vt40kwMYBQPYQo9fDoEuckV8ko
         kbmeJcWs3HIfnrM4/BT+GssKT/4GncuWcQRSaySLAysmRsQS3kcRDZsJWBE1o50UcIPz
         sTvb+58qlZBJz7FcKD7z2iRbjehEaAHaB73XQdr6V7nUF78JESc04jL5mmandmMQWgQv
         cl0A==
X-Forwarded-Encrypted: i=1; AL+hErE6+gjwfl0WBpNOUHfm/Bn6EQN6lhjvWiQBmBW7ty1x+1GqVWP2hvvZ9ZIqUUJTi0Gwz2sFl9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tdUVMcRwXoZu/n77j6EMidZ/Y8JIpp6hLlXf7FDu2Ji3moqQI
	t8ifTjzMeEo8II3mXe17G5+MOCIqEznnuUbIGhaAl9yN4TPc52kQjD/OSzf4SJP5eRiMt6SQRWl
	3K7eDjfHR7fmS4OQLNGz4UZUcrDkDM64GuA3JfoXYecoAjT+MtCmyPYZwBApj8o1gQRS0ysBu7j
	DfQH+raCis
X-Gm-Gg: AZFdTZdZ0ND0wWSB7zAv/RRvxPsUlY4QRb1l3vZRawZz7+wM+KViL+QXlNZn9Zdqi2R
	ASDZVLByRGCNxHSPcTm535NKj6wHMoHnondv9Y1aS0MIH5MVAuTup1hxMKTHMMFbQfwdISSF7Vx
	hn1qLKQVkVsI9vlcb/kdxFgRgfqJ0fKEGcOV7gm5GsM0bMNGdgCxy6GkdXhLhAMuEFuKDteX7fL
	a/FKIPXgq4vRR8IksYP1rWlmEEQChNaqWj6mEHLgIDWxnoD2QabGruNouqrdCzo9sGkwYKonv1w
	74dOazj06XHgs2D62ztWUD9mUeO71So9JDiRElw86V3L7YP8z23Ym/cYqd6kDVWRA3iP80D5Bw5
	MRT8FoolaYAgZ0WTrOWtOHYxTCn6zgkiY9IsDtbksAGWuK/O5DG19rFb6G1Ye0fbnzRfKH7meVW
	KD9hTP3mw0yYxHKFXO2BxaHcNuyRZvMgErbda2yrfoWSf1DmiFFA5shCUzpyHk9nm1HC+BDoXx
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901884f8f.46.1796202190066;
        Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901834f8f.46.1796202189588;
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
Received: from t-14 (2a01cb000883230047e89f5bb6ff8494.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:47e8:9f5b:b6ff:8494])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm51820139f8f.54.2026.12.02.01.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: bound section filter compare to the section buffer
Date: Wed,  2 Dec 2026 10:03:03 +0100
Message-ID: <20261202090305.3523178-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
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

dvb_dmx_swfilter_sectionfilter() always compares a fixed
DVB_DEMUX_MASK_MAX (18) bytes of the current section against the filter:

	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++)
		... feed->feed.sec.secbuf[i] ...

secbuf points at secbuf_base + secbufp, so the loop reads
secbuf_base[secbufp .. secbufp + 17]. The section-dump loop in
dvb_dmx_swfilter_section_copy_dump() only guards the section body
(secbufp + 2 < limit, seclen + secbufp <= limit, limit <=
DMX_MAX_SECFEED_SIZE), and a section can be as short as 3 bytes. It
therefore admits secbufp up to DMX_MAX_SECFEED_SIZE - 3 (4281) with a
valid 3-byte section, while nothing bounds the fixed-width compare
against the end of secbuf_base[DMX_MAX_SECFEED_SIZE].

With a 3-byte section placed at secbufp = 4281, the compare reads
secbuf_base[4284 .. 4298] -- 15 bytes past the buffer and into the
members that follow secbuf_base[] in struct dmx_section_feed. On x86_64
those 15 bytes are secbufp/seclen/tsfeedp (6 bytes), 6 bytes of padding,
and the low 3 bytes of the set() function pointer. The read stays inside
the vmalloc'd feed array, so it does not fault.

The bytes read are compared against section-match positions 3..17,
which dvb_dmxdev_filter_start() fills from bytes 1..15 of the userspace
filter. A local process that both feeds the stream and sets the filter
can therefore tell from section delivery whether those bytes match a
value of its choosing, including the low 24 bits of a dvb-core function
pointer (of which the low 12 are a fixed page offset).

Clamp the number of compared bytes to what is left in the buffer. For
every section with at least DVB_DEMUX_MASK_MAX bytes before the buffer
end the behaviour is unchanged. For a short section starting in the last
17 bytes of the buffer the filter positions past the clamp are no longer
compared (they previously ran against the adjacent bytes), so such a
section that was dropped on a spurious mismatch may now be delivered.

Found with AWP (https://github.com/canonical/awp).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
This was first sent to security@kernel.org, where it was judged not to
be a security issue and I was asked to handle it as a regular bug.

Compile-tested: drivers/media/dvb-core/dvb_demux.o builds clean against
base b6a9fa34ce41 (Linux 7.4-rc4) with CONFIG_DVB_CORE=y.

The out-of-bounds read was reproduced under clang AddressSanitizer on a
standalone user-space replica (the struct layout, the section-dump cursor
loop and the matcher), where secbuf_base[] is a separate allocation so the
index escape is caught: a 3-byte section at secbufp = 4281 faults one byte
past secbuf_base[] before the fix and is clean after, with the compare site
still covered. In the kernel the read runs past secbuf_base[] but stays
inside the vmalloc'd feed array, so KASAN would not flag it.

 drivers/media/dvb-core/dvb_demux.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/dvb_demux.c
index 290fc7961..498d88836 100644
--- a/drivers/media/dvb-core/dvb_demux.c
+++ b/drivers/media/dvb-core/dvb_demux.c
@@ -135,9 +135,16 @@ static int dvb_dmx_swfilter_sectionfilter(struct dvb_demux_feed *feed,
 					  struct dvb_demux_filter *f)
 {
 	u8 neq = 0;
-	int i;
+	int i, n;
+
+	/*
+	 * A short section can start near the end of secbuf_base[]; clamp the
+	 * fixed-width compare so it never reads past the buffer.
+	 */
+	n = min_t(int, DVB_DEMUX_MASK_MAX,
+		  DMX_MAX_SECFEED_SIZE - feed->feed.sec.secbufp);

-	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++) {
+	for (i = 0; i < n; i++) {
 		u8 xor = f->filter.filter_value[i] ^ feed->feed.sec.secbuf[i];

 		if (f->maskandmode[i] & xor)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--
2.53.0
