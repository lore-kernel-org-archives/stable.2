Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862555;
	b=EJ2isJoYRyUjCLBrdZWmfNFtcctsBwPO1ZGoaUsFD2Cr7OhyKhsMjyIf/iY3b0LKbhOH
	 MsJKXVdl8LJ7II99a10v4ZB26XWfGqSJ/kTtDh+xhtOAyM8TEp8+oWtlHqpEgYx+a/EMc
	 4fDD+MiClhX8/Q3W9NDy3ds1aHkczo0GxoAlmqsD0OI4rdAgpLpiJsZglvk/ZJRm5TcGq
	 xRGgA1rhqJWrt6blsre/mPd9bplJ8IL8Ecrm8FOJrrQUubq3Kig5obJtSXs5GsexO6Ko6
	 AMRbNdcYfK9mplMwPBn3Mnlgd8Lpw3axpFGAeXPKMiKs32pd4Wr9TvifPFxl9ReEzqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
	b=rs8VJ4d/jQE01iCVl+tmeq6Y9WRmtJBrxXXl/zY+rEeTpmCSaqajMYg4FW4S9p+xxfiD
	 Vi5w9Ib1ft1McSdzPi42G6yVesnZrMoKjeoQwMBMtb4WXjEkyarmb27c/5/ScgjDSsmoO
	 GkfvAQgv3Dsoyeq+P3FK69uLW45+f5ZVgO9mfIWGlGkjPPTxTJEQC1j/4fk6w50DAr5Ln
	 /3J9dwT7xLDfnW/D0OQEAxuOCfEZulYwK5rYCei2PVJbGjlB/0EJwjgX3QW0A/bGzagM1
	 FMungZpmK8uD7kpqrUv6+59MXw13rNjf+9HgSMsz0o8A2UvhQhG1OXuSYK7J8s6G8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDGqGORo;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35A1606A681
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35A1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fDGqGORo
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8633b750a19so697121a34.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862553; x=1797467353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=fDGqGORoDMCedUw+F7hfhOzyTvdMkyTmXI2//OAN2wGDK/61cGT/mpNLgkQWpgP4t3
         /nPchSULyGyszBjvL5E4wSCF0Gr1UvgqoDq8w+bWgNmwHQ7fILlOF09BnaHbM6O3AnUp
         zC3ZmFxcZTxRpHsS1q2fWlCChdd0nZLBIR3ZCoYxL/U679AHVjCREZQjBWUSgXnBcQht
         kNhHDr5NJb/hJgdZEF66XA27Ob28gn2lAVAnrC/3+PodHT/Beg2KFb/WUx02HYZachOg
         pQNKopMA2lEwP+r9HQDRuKRdPsAtTpfKGlez5g5iUk+uWaVim7eV9q0IP2PRcg4fWGrD
         rM1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862553; x=1797467353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHaQBVWuMc6F+7mKE3Wp8sTaGeO1WcNCd8NrECvD5u0=;
        b=QmvHvFoXMnCdQrkHbmcDxL1BmCQS2gj8ITZSARkP47pkIKcMHlI+VbuXi9Uq1Bwtri
         kGvHApmn5FG/9vTbUfXq6ESxjbs4geh5zvFj6T09kfJxOZXz+9Sf6WTgU9jd6Y/IK7Sc
         3oEYi4ADkMlduRb/8kfwzjPt7oos+616eXIXKEs2kAQ5U/08gPDRjMRQG3yxBpz0TJ6b
         u/it4LbuANTV7SBMHo0awr+lHne1dhIhP9SveTFZ4EGjGIjNeaZMa+61y4ScYYkvdwQK
         4r5lz6XCQ/N4Kdlu9Z4wyaBmb3mlkzb4QL9KK0uIdz0hscdkCvQkz+Sc7yi0KwoxCI++
         IyJg==
X-Forwarded-Encrypted: i=1; AL+hErGl490gIJZNgX70OZKCgTYhuGPJyl/DplD3uPGwoeR97zvR7X1sQleeyuJQfE9uXGLloGSXVMw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kc0Utl2qstTWC1X9MkvnOqeaSYmxSYIybYPQAgj86kkUa+9lw
	bql8KLTguGV2BjPoUA/wnYwqz9oxF314K6hSFrSl8DABwgnAxt1Skqo8
X-Gm-Gg: AZFdTZeybXNHTOOB2HemK1tCbRuL48D95kV8i78KOX70vakzCONixFMO+CSwrMdWsVf
	DAHr9tIV0jNNeDR6EBfbS20l0F9MLZlt0czDGXT4K8pGgMu3jQEwY2rFCo6fIZOnn0c8KLcEPV7
	xC5ER6tWKfbFhPZl/cywLqVwzsPMgfiN9HlOwOflH6Wr8XR3Kx7rHHE8RUJebs0nme1ARX5o21s
	aZQ0HtwaMTXxjYnLJE7W3+/PiMm/uCYxm2Wkz/aop9dMkVd4d9lP41jpnsXrRy6+I+U8Pi8azc/
	N0wnnZD6eiL4Pa5RKjr3ANk+GHPsTzOo7aNFIV+ohoiqRRy08rlMtLZKuiOnW4+HbHr88WrjAOH
	7enEGgZj0GyqnKuDbg0urhLMdOevF6x3i8dMyws30DinPwU42RX7/U2HQoOqdqqhSbFaPje6wqM
	UsKM+Zbo9pOcM4jG2E7+ZESgBrOE6R4Z+CbRoFaIY9ZlURi0L1WODItqeQ8kkjo2EchgoWyz4BU
	/JDN1OvumbhReQur/WGk9ZHORFR50oE5MMo/vNwKST8jOHyTDmHrEC+YujLzTRldJCxtTEsHqXk
	aKlPpm8yqQZ0BwJJeWTB+q/Reao0kngbB/Par0B59PTCBE3U8M8tcX/cD7dQ4FhWb9ufGMmxrMx
	h9sonnogCzUszrCHHDZ+NIR22o5JAEoegsW4MVU6lwND6wFU15BDJwvBM9b5hY7ezESS4joB3Ae
	4FFR4CZWcJIoipRD+6rpJ9ga4qq8G7pZGKOzE2mYUCBJYD2R2rejWhe5c=
X-Received: by 2002:a05:6808:199f:b0:571:846e:6f09 with SMTP id 5614622812f47-57f93e6bab5mr3877790b6e.10.1796862553604;
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f7fb6959a5sm572096fac.1.2026.12.09.16.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:29:13 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 17:29:05 -0700
Subject: [PATCH v7 2/5] mtd: concat: keep the ECC statistics of every
 member read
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v7-2-8ea7696705cc@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on a concatenated NAND device can return success after an
uncorrectable ECC error, and can under-report corrected bitflips.
concat_read_oob() passes the caller's statistics to every member it
reads, and each member's mtd_read_oob() clears them first. When one
mtd_read_oob() call on the concatenated device spans two members, only
the last member's counts survive. MEMREAD derives its final status from
those counts, so an uncorrectable error in the first member is lost
once a later chunk of the request reads cleanly.

Give each member call its own statistics and add them to the caller's.

Fixes: 65394169bdae ("mtd: track maximum number of bitflips for each read request")
Fixes: 7bea60569277 ("mtd: add ECC error accounting for each read request")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index d409b3580a48..ee3e266498a5 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -280,6 +280,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -288,10 +289,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 		concat_limit_ops(subdev, from, &devops);
 
+		/* Each member's mtd_read_oob() clears the statistics it is given */
+		if (ops->stats)
+			devops.stats = &stats;
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
 
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
+		}
+
 		/* Save information about bitflips! */
 		if (unlikely(err)) {
 			if (mtd_is_eccerr(err)) {

-- 
2.53.0

