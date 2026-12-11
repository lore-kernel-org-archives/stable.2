Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000417;
	b=LEysKnxkPSkLMODzx3V0dEqyqtlg1Tfl5UtmMFNfZa1Wb7N5qIdVGxvBXzfI0/pUDFHk
	 1MzNXePXDJDxPwcW33hHMPrGRND1VErewTIFgOIxU88C+MhVeQ2ShY+FW0NOOHK7saHVL
	 W1Qa9+ycT6Zjji2NQCqTE/3GzyfqzphvAunPJ+2N3o9/gQQSBqJNPFVrBLglqZ5mouPF2
	 9WCMq2M/Uf2gDPxnLAZatvwpcM/5JeTlnBTjS7eHioONpuOHrfVO5hD3SN2gq3BUnpl2c
	 dtwkDH1bUKi5yyCrE+kGubash+75V/uk+zuLbgX9DvBPidZY9j2phyU2z0ftn5d0TXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
	b=HVPatnRTWourt6vgr7PJ7c6FpKnxgn025zwn69aUfJVuKYruyvo8Zdqfpibc8xjjz6s8
	 aiyNXSY1r2WF9DyH81XKoSxiBYpru8PRON5NqbXRkB+DIDPVeO/SmZh49u6KTKdwFfTbh
	 jI1/lrF7xA21aNrRfrNQWvEv33SisMAVxtQwyB7s5lRdHQZMym7CL1zJZlDa/qfHyem8Y
	 +Sl0p8jFO1Mc7GWYN+KKJF1wnwINyS/01r4HTYkieR8eOtJRA4gkiZEhSRCJeknWHcAcd
	 TzrTvbx2atzZdAfkKBT/kWlKA85mJCiUKRT8C2jn9HrTSAd5lCa/Z3yLtJnF2GVC6ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B01606A68D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B01606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=HmoM6rML
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso493842f8f.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:46:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000415; x=1797605215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=HmoM6rMLiD80ogKlVfi/H3tqLdCBZBDKgjarPsrWPREOdcc5U2MYKsFAqSRbZwdxrL
         bDsQFnvDRh/JAip58cC331uoTNj/09ManT+wbzhxdF03XJqAftXiSwVNiDWua3ND4xGk
         5K0YglkkYR4cdpLWmEjpRctZMffo93qUr4fbtvfjH3V6PEIh3Brj1oWX8rAIPmV1g73n
         dwbH2ioMIvLIdwOAX83H5qRAtaSxyxCNiP56sOqz8HM2uGwVQ2xCd/StqvhMr2Ydv6zn
         7HfenuAqTv7JN5VuKj5X6wp1ChnINLc8A4mu16VikhBnMRG1xRV0pUQvKC0WRRBTFn9c
         5RuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000415; x=1797605215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=USMHMJyqVIti5A+CycrKJEJE3MNIryOq8tiOQe3nMJk=;
        b=xvg4+3qjo+H5EmqpS59+Is4FTBsHS60X6kWl5/hARsFY6mhqTsWNI0cBH6wm/d/Tlq
         NHaZpPz29Ff55+6JAz8ExrTlvprL6j5b9XEBWrhrbj/ZTdBovBjwXDaI3YAvjal9Xw1I
         yFtu0RvfMRVlpdVfsKtoso8nMRxbslMWSs7erhoRKiAv2A5YBRWq299dQm82MDFt6Ye8
         d9EX+7BA5pkayz250Gs+3CC8eBNcvFDmEOH/NiUdl2UyCKkSp0qDGmci+uOmGRZ9pMVm
         v+cPVM0VRId373vICat0vHbb8gG5mgplOsuPZXznELYiWF1VykLgPbvi9WFp73if3JHI
         Jk7w==
X-Forwarded-Encrypted: i=1; AL+hErHDqrU72nbsk2wwOg/68K2M1pM1tS/fZ3oRUt7GLiZ/0ahZwi36lyx8G7P5OxdhtxSbaTa4E8Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEZFkh9qRLrBtM3uUy3P/wTg1PBm10knP3Yfrh16iON9ZaMUvc
	htFNbcIrzv3gJrwtb4iKUEz/c13p1HF6Q7Q7UfyI5BO8rKarifTUaEv3H6byEB2mNEI=
X-Gm-Gg: AZFdTZetygXbT2MzAbMprP0INxlehvIXeHng9icfhtCzy+i5mD5PRLnUmGBj7KBRzkU
	M+dk/Zt4ODaYe7SMZG8hpWzTzebpsB44kkI4sIgXyAlXkiA+XQoi9k7wXEPA8eGnQo5ML4PkAu7
	1c3z7Q3PntX1mA1qOolB79DgklglRNa80Tql+AGuqB2DHSqSBLc8hz+BZOCCfoPJTyXk7eAKH8w
	FC5ohy4pkZF2EymP9L14KoeHbFLNBRblTOQXPCkkOk2S8nB3WJWNRv5KptSGAFO1w3bFlUSFngO
	zUWJIRvmBJ0/r75ZJofvOVA4KZEgYp4LjGC+l/6Hh1PZvBYYa8w9fwcrsuMCfx+wxTEyn8FvhJx
	taFmU8U/hKpIv5DYuvWPr/uzOA/Z8R3gWMzUYPFj5Ldrg7zoL4ujlNzmzr4EIrn4C85hqmYNk9s
	PblaKf1jpw7R+ebbOhWsWjAYqx6InDRJ1GwHfc56KXWooBu7wMuEWHUuK+4ioOkv2xPPyxUGH4u
	b6cX3FPHpYi1L7wl5ZBP6UaCvt1lpgP94BxoeUJAG4x15kQP1n+Cd6cxPL28yMbnpZeSeXu0kMv
	YrS1VX9gJY12VhvyDfM/2aayty3hxB3R74MYewvlahv8fvg3VgDdfKIm35ulHa+Nihoz3N3pbfQ
	emyXNAheNGBZ90DMe6NXznNoZFPF28fLXEA==
X-Received: by 2002:a05:6000:24c7:b0:4a8:12d3:c0b2 with SMTP id ffacd0b85a97d-4e33ea6bff1mr5254136f8f.23.1797000415210;
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:54 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:52 +0100
Subject: [PATCH 2/5] drbd: reject an out-of-range offset when decoding a
 compressed bitmap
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-2-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yehyeong Lee <yhlee@isslab.korea.ac.kr>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

recv_bm_rle_bits() decodes a run-length-encoded bitmap from the peer and
accumulates the bit position s across the runs.  The bound was only
applied where bits are actually set: a clear run advanced s with no check
at all, so a peer could leave c->bit_offset past the end of the bitmap
once the bitstream ran out mid-sequence.  receive_bitmap() then carries
that offset into the next packet, where the plain-bitmap path computes
c->bm_words - c->word_offset, underflows it, and hands the result to
drbd_bm_merge_lel(), which only WARN_ON()s an out-of-range word offset
before reaching bm_word_to_page_idx() and its BUG_ON().

Check each run against the remaining bitmap before advancing s.  A single
VLI code decodes to a run length of up to about 2^56, so checking after
the loop would leave s free to move far out of range (and in principle to
wrap) in the middle of the sequence; bounding every run instead keeps
s <= c->bm_bits as an invariant, which also means c->bm_bits - s cannot
underflow.  The set-run bound becomes redundant once that holds --
e >= c->bm_bits is exactly rl > c->bm_bits - s -- so drop it rather than
leave a check that can no longer fire.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Suggested-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 37ede990e714..c6185f563dde 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4538,12 +4538,19 @@ recv_bm_rle_bits(struct drbd_peer_device *peer_device,
 		if (bits <= 0)
 			return -EIO;
 
+		/*
+		 * A single run can be up to about 2^56, so check it before
+		 * advancing s: that keeps s <= c->bm_bits throughout and
+		 * leaves no way for s to wrap in the middle of the loop.
+		 */
+		if (rl > c->bm_bits - s) {
+			drbd_err(peer_device, "bitmap overflow (s:%lu rl:%llu) while decoding bm RLE packet\n",
+				 s, (unsigned long long)rl);
+			return -EIO;
+		}
+
 		if (toggle) {
 			e = s + rl -1;
-			if (e >= c->bm_bits) {
-				drbd_err(peer_device, "bitmap overflow (e:%lu) while decoding bm RLE packet\n", e);
-				return -EIO;
-			}
 			_drbd_bm_set_bits(peer_device->device, s, e);
 		}
 

-- 
2.56.0

