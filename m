Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272026;
	b=Llj7mJSYNNyptNW3fTEUhtbx5rWu8qwWGls4aHx6m5mOG2Fcbe084SNXkTZFRzNUNDT5
	 7QFtSHoPL/9iOP+qcuhrCE+sUcbiyI72pWzS4W/nZxcRTfxUCssv9FQGHI5vC9ODdjqP8
	 HfPKq2vp8N1KoKuUb4QPHpoHnOOL0/K7ERXsQYn6Orla1HtIIW7Xjm2EMLklN904qMiSP
	 PVX2OpilJhkAXwpujg7GI/f9f2hD+HDeXjpS/8mc1hirle77z2+mRBtHcIimkjP9ld3W+
	 Dxkvne4uhxls21ucPAgfdn33f1rfXLlu6x3n7/A26oxepsLqQ0npnAm/cY/x7H7L+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
	b=en9jYQTTjpH6kV9d/cRCPqGgf+YPdso234HBSf+NZJJQcJahC7VvlhbThTUNIlGg/UhO
	 6UmKeRmU8BaD/GvK63StreWXyc76wyhzXcMVQA75bgkyXLnDjeiWLRv8n+JvZBY3YMVVg
	 EmdCAf7DzIP2sBX4TJvmOHcq/XbMOUvD4082HjKF9feUvkA6l/F9O8r5q2sQsdEFQZxcg
	 uPOVHjH+0XamOKXw7qcbLVfg3rQ9fYU0z8DMbOgdIj8XkPqsIbjcrHggL1HFwrTvnxvLw
	 Q/DmEQveBWDhk2RbvPSsWhmHUh1cb6ZSTKsGepeXLlBg4SZXvUwmbHuVYmDfBm2KO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AB8YjGMA;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F90E606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F90E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AB8YjGMA
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4dab94dc3e7so4316778b6e.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272025; x=1797876825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
        b=AB8YjGMAgubrwd/9h7p1gDeA6VCQFUO6BNWESiGFBIikSrKRFKb3f2iTNUSbjcddTT
         4HRCvpE06KJIkkF9ZegAPGqoVNeq753xu1lMlozmMOkuurZfODgocQ5yDWZOUnzWlbJP
         TtO6VQByxFAUegN1pvCzHb+oUB2ZbN9wn42J8KmP3F3pAx8JBdpyIbg+npty7A6WdJfA
         DlUfUjGoIbJ4iyTF+CO0yRukjZrDUnHFuXX2GNL/waVyIXsNNPZ5+h6aLNNhb6sJHF4O
         vr+CUCsJ/0g+zrwvWdtpzneKqcKYGQ3U5Aduy9XMT8n76MRcQNTRDFwnicvw+s4vRLv+
         WmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272025; x=1797876825;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
        b=Vq0DdKvj5DGs7XMSk3oXj2Vm5tzmLF2Q88WYld3lU0d/OeNodagBaea3fWJZHL0hHF
         Tqk6Ec3Iw37tSI2eog8avOF60q1RcOkZcYRGjmTFaVPTdtnvFOqxIs85EFE4+dPsHqll
         uN2u8mJqQYM8CbL6HJ3SziuJiJXE6GRh8k67J+D0vN0Nqe2GFTM5ljqRMaeKnT0sRUdB
         n+19VZjZ/X+cqLsr8CVHei1uL0hjEtUU1T5W69VExA2I+TPbQD6+FQJo9lgXdvzzePK/
         i4qRsqSwStgVoRnZUu/f0xbBhbudIyQiBOJlb4pEtKuPRcu760P3f3v9owrAxIxPBK+7
         HgtQ==
X-Forwarded-Encrypted: i=1; AL+hErEvWojfIne5m1yMIDAiFD2Gw3XpBRlj1HoAkICn9OHGUD4P2hp/30Vv04dOcrfMzGnSYXI+nPk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SzKmRsEfiWgAgWP3dRz9WOFw9k53ty+4XIOqpbFkpmE/rjBB3
	zGmmevcnV3EACUrqSHcKtjQngXWxBYBuCnUZnyioc0LQP6E66YWmaynADoQlPGujG7AGrAcyPQW
	aqkvPL8Dznw==
X-Received: from oicul2-n2.prod.google.com ([2002:a05:6809:682:20b0:4f7:c2e1:73f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c1b9:b0:576:1161:cfeb
 with SMTP id 5614622812f47-57fedd1e135mr8394591b6e.66.1797272024888; Mon, 14
 Dec 2026 10:13:44 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:42 -0800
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
Message-ID: <20261214181342.532912-1-irogers@google.com>
Subject: [PATCH] scsi: bfa: Fix FDMI BIOS version attribute length calculation
From: Ian Rogers <irogers@google.com>
To: Anil Gurumurthy <anil.gurumurthy@qlogic.com>, 
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In bfa_fcs_lport_fdmi_build_rhba_pyld(), the `FDMI_HBA_ATTRIB_BIOS_VER`
block computes `templen = fc_roundup(attr->len, sizeof(u32));` before
`attr->len` has been assigned (the buffer is zero-initialized, so
`attr->len` is 0). As a result, `templen` is overwritten with 0,
encoding `attr->len` as 4 instead of 68 and under-counting the returned
RHBA payload length by 64 bytes.

Pass `templen` rather than `attr->len` to fc_roundup(), matching all the
other FDMI attribute blocks in the same function.

Fixes: d7cbc3044f2b ("[SCSI] bfa: FDMI enhancements")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by code inspection while auditing GCC 15.2 -Warray-bounds=2 on
bfa_fcs_lport.c; Gemini helped audit the function and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
calling bfa_fcs_lport_fdmi_build_rhba_pyld() with retry_cnt=0: before
the patch, FDMI_HBA_ATTRIB_BIOS_VER encoded attr->len=4 (64 bytes
truncated); after the patch, it encodes attr->len=68 cleanly.

 drivers/scsi/bfa/bfa_fcs_lport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/bfa/bfa_fcs_lport.c b/drivers/scsi/bfa/bfa_fcs_lport.c
index 8c9d423129c0..21f04bf3d537 100644
--- a/drivers/scsi/bfa/bfa_fcs_lport.c
+++ b/drivers/scsi/bfa/bfa_fcs_lport.c
@@ -2093,7 +2093,7 @@ bfa_fcs_lport_fdmi_build_rhba_pyld(struct bfa_fcs_lport_fdmi_s *fdmi, u8 *pyld)
 		attr->type = cpu_to_be16(FDMI_HBA_ATTRIB_BIOS_VER);
 		templen = sizeof(fcs_hba_attr->bios_ver);
 		memcpy(attr->value, &fcs_hba_attr->bios_ver, templen);
-		templen = fc_roundup(attr->len, sizeof(u32));
+		templen = fc_roundup(templen, sizeof(u32));
 		curr_ptr += sizeof(attr->type) + sizeof(templen) + templen;
 		len += templen;
 		count++;
-- 
2.56.1.987.g2ec0ab4260-goog

