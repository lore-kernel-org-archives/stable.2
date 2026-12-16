Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401489;
	b=XS5Z4Sw9n6pOHkdTxqsiOGcrKZMckuWOux9yMEEDUbPUzNKDPBnfrAfEayh22anmEIRh
	 2QKxLOWh+HlU3WCZa7Wtnm/jdwwnoV/GnXM86xmrikKMkbMxV4ZJVrTZsSQEnUkRcGI/U
	 LV9hmLUO8w10NjgyWOxYAF7n6jOIxBzml1pRfkXGATRAKb3rVzkyt225h1Lx5QFpgJVqi
	 FBs7fXiPZRf16Re5wlSGzMXIt1yLfflspur110gte6f4oYIby4NV+uKN/wMoPStDHJuPD
	 D15QOOE8zAgW1ZyatvMyy7p/mYy8cQcHuakuJC05sZmn8wdpgaMm5tplm7DTSChzTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
	b=EgVjYVlLgr4+nXdS59vGlQfyeeZl4yFelcRytDcfD+NuUmRqb7cN1jXEkc97N3wvZ9NN
	 Fa/d/eqT2RAXMMStkZNlj9VUTzHXaXUfl7DLdWpYbgHBC0v407kF6V/P/5bcZULSi2Q0a
	 mgfwwx27MuaXTc32zPFMJNXDnYPwgbbZ1VF0/B7Kl3eOKOsF4KprdgIO9zgJ59baKXxIn
	 ajI4CdRZ3erlyE+Fp13U0d2twKrEKT6/aJ5qpjy6BurLioyFbIQ/brizZRVKj8OYyMCnG
	 YLxZ0YmfBgVTlVMCoDe1IKeRZHSSA7fIUlMx9FwSRiqNYWwnDXlcd0X2uLpcabwVH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A703D606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A703D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b589050416so2088487c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401488; x=1798006288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=PRWDqmkiMXYeUjdG8SPMfgQrtjwDFDeLZNpEoKSVPLlwtJZxejX+5aWG636F0WzJUs
         H9jVRo0kvV9HjOhRRrqbUua6SmYvsZSwZnzIpOkm1q1QGdOXvFSfD03+CR4LDYxbjMWB
         0rIKRS9K/3m/Vl+6lC+MULFOw/JCZ5yWeibQwUN7ix7Ybl8LzKVOnEFcaotfwUbgjonf
         7yaboQvi2lzYwdrDUWKyaPpbG0GRGTgfvcC4IeN4FaSDbUEw0uNh7hwLYT+tb4z6tZfo
         tGzsx3cWljvFBrGTBiQeP3LLV8dRgD4gCySbbqxiKKnqAa7gzyRIC4iMsydjLYKGiaHj
         kCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401488; x=1798006288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=hwbHsRHKsVZ9HbuuyljPf3XCFPfXq/ZOm8c0ZuVc01MFSd29Q08Tvq4dWva/Gx6T5c
         K60fyNrT2zoeUzZqTj8vQnSIPgOCG4KfsUouWE+BsDh04HuUsCaA4FnQ2t1uiey5lnhE
         Oet+9BkOpNp/ZTHwt6l2vX/ZyDJubsamt50yNRVzBuVEGRYjdWs5lQQvmp59GadgwwD7
         V4nDtoB/vIgywpltF8MWhuuUtzpiImWV7h1LE1SA1Q9yG8raXry1aKYOshbg1PwJaNfU
         Jp0xyqKJrA4AA+yLPOIN7DgvTPdg4kcESB1MX432S4CTnVqv0vG1zhnT6e1qgrxGUrbw
         Wcew==
X-Forwarded-Encrypted: i=1; AL+hErHnFu28Yls0qMaHIM02ub5MueWe/QDIy4yi5ByUwzOyhsDWObe7B40zf4fHDfKzmzgJASzBnsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpDu/xKgv59sgBwk95qYYdp/tkeL60FKIQBirDnZQc1dz5QNKO
	z5wStGJjAGVPp79SraJHNsuHvhq1Adbkkd7yHiSKFuNSkwa9K23K9p5Q
X-Gm-Gg: AZFdTZdyean+3tB2TNqAICQDy33HsYfoKf3iZV8FIAZ4e/xyjciei8iLKprYeY3JPMz
	PtTvplZ0qneRZzP8GHGSpLJIs6ipaIDTTBq8oBOJ7NiQwv/L2tcanf8KXDDAImzKfGC6QxAhYgZ
	dVgdUBP9qS4qwN4PFHA8rHQw00Tl9qCqEY32XELydbiHv8QsgZASc8e+aElVuIMCM/3RoQ2B8TD
	tnexVEIxh6FyXjCW6oX7icD4hhVwgQjAHzvl7Rcx0vRZ2t9xoWUEa04soIAYLEq2q1F54Tn+JhW
	qQ15LdhUkJIkxPEy11RoOV1nIpoh9P2tvdsP+mgMFFL24OXU5QuzcI02/wy9/vRE0tfj91CFW4r
	49d7vhhJNvl87gex0vwFJFdKlYgid0hjD+tts64EtES46MIRAi8TGSfpO2BMIBN9X7koEzhgBBW
	yrLIFCqO19wvoYjv4Pg7K2aU9J/rDwEjSEJ1FENIcGfGVWG5nXdFqp6DKNDu4l8BkKdO4vRiM5A
	q4jtpT21e8pHn9uBXIrS93ncAI4BWbdbcmMp1Cgx4NwcYZKKJwtYD0oUBPP9q+qlQa8EMAXNsXW
	/giJd9H4mPuQ/z83SBDf7i3TIglaMI2mADSj7zfWYUT+hRAL25AvLm+4+1zGLJlQzgOZUcqIhuC
	rwKHvlQ==
X-Received: by 2002:a05:7022:295:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b8eee7be5emr1107636c88.32.1797401487735;
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Date: Wed, 16 Dec 2026 03:11:02 -0300
Message-ID: <20261216061103.2950294-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment whose offset or length is not a
multiple of 8 and make the host read or write past the end of a
scatterlist entry, or spin forever in the block layer if the LUN sits on
a disk with PI support.

Reject PI segments whose offset or length is not a multiple of the tuple
size. Valid PI, made of whole tuples at aligned addresses, is not
affected.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport needs only that rename.
Tested that way on 7.3.8. On 6.12.y the hunk also needs its context
adjusted by hand.

 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a..9c756a6ea 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject segments that split one.
+		 */
+		if (is_prot &&
+		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
