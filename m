Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235806;
	b=mDjkgpmb/SdlofSa34TI/jkyHDUDIOFigV2grzXNOsygCvY6NXfredIQPU++sFGKT/ee
	 ImBLJXbx0/WnzvVBubJDhbd5w66SuNPPOj/Hg0vQbo1tJ9qUOLgnyviI4wr6SgACWRd4V
	 pG0Bn2sTiI2KUWmBGfvzQwG7hBvkr4vXs5grrs58/0+fTf+9qDKvH9kWzk+gycL8ZWSo/
	 m43j7p0YfzCFnpvM9HDE5Cj+ydfjJYRgCLBwxSGc04cRKkkmTIVzHg20QgTs5MgAe7/ce
	 km0lwL898Yg1kRrQGFcO1pIhnJuW0SOvMmNCRn4dg0e/LA8Yr8wFg9Mk1cTUrKelsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
	b=oOorpV5prAgA5o+RxOp81m2uwIYo4dChKps2qankOxZEhM+cal/5YnxZB93RDmsla9X+
	 GRcdMfWKRB+Ctxzn+xCzK34RiKt12GQ9aIsDqSjmVlk9DBSicfYZw76dJuitKNGBRvKil
	 zScamC+0CBOaVWBFjbKg3VTXuG78guBIlhPj7rER6BxO79bCQR1780IQrlq4vCGwZqnr0
	 FDRA6bl8697/BBWIzcT8DFLqAgSFgk/x11UyjxYKw+LaXlm3yRmOdlat1khIrvgWDeoEJ
	 RrlAD5FVhfopJ2LPe7gK7WBK7GKUg/Rm65xU7E/rGqrKkYnWc7jmsu1MnCXBcOB8TpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B3D606A322
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 21:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avhoK2mq
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so3610080c88.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235805; x=1798840605; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=avhoK2mqTEcrG0ByU2aDKEIaG3Dx4l/1CvxQFW1zytVEJeb2Yoy0pPbqVAZogVadaW
         Im1n2K1KJsqhQ9JwbD0uwliCaYswk2R/MjSC0IImnfvd0qBMiRfTEz+kGx/KM5hwuWuX
         pOyeW44Rjfq9idGmcHlSu/4dltmK1M+EXJIoMknh1RidgQOVevNSddgVfaFkZKMEa3Pc
         YkLCJgoXDw1xZ1J31JEoT8lUznzO5sJUzWK85ByYlKi2LQWdkOKA8yugEdXM+aaeftWi
         p+CKS0ssmdUV4hkuIluaqh3242Z12YtCtvsnBV1pBhrLkSiWzQepfm6i8iNA7bHN2RSL
         wefQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235805; x=1798840605;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEaEb5KoFofY6Sn2rZNGPPIhIyiGQ1Ay7j+a17IN6uA=;
        b=JaE9EC6NIX1E9MtqGOs5peLc8d2MIbtkQd/ZcAvHtn0PhFwyf7q8V7uLlO/WvBkGqi
         lbyj/Zl7VJp5BDcf+wJ78y1LiLZ7KWxnUcAGqzyF54o3kPKprnIVXEHBrZJRcv7Y4EcU
         gmgiFJ4IaKNAiI9o+QgFuXD95wijpa68sKgyEVo3/4v7b3DFQXbMecOKMebtxhKXtTbA
         7sl+WvY0MPST3r9smOE35edudtP4N0FbpRmwdo9CLdFnj9dkRIRAA3iibTnN7i+0OWGT
         /OOIAJhFnexYod9/OgEbesYV5ngAV3qar8hrMlOoLHFTDbZg6XC5uniqjZRVVoZAvdn2
         fIWw==
X-Forwarded-Encrypted: i=1; AL+hErH+xV5Mwl5PdZ90/+fpKSmZdE6KTgzyep+wSBl9cmN9qq12Wig0euUlLgEqBq+uGB68J8Rc/mY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwgkJy7JatEEyCDRrEKCu8DiHOZ+g+JjCSifsWAWoqYRbGLbrk
	dUl5EC5v0kSGfcLO07Ppbf/92c4T4izTr3/BxjhXbygvvU29cW1oznLG
X-Gm-Gg: AZFdTZe5zEeFfE4XSQmAjpNvZVSyEl4859l+oy5i3n5kaR1zMtAtWIr18/iUZwIZPHu
	xrJvQBDkIdDtZ92x6Vb/kGGkzZ0O/b/GvvXimlqQKDZArTkIiRq5kkr7mhaNWXevxHiXkC+j+In
	5d27kmSzNknblzwTGYKVPZfhzUtVUmu0PJrh0FyWFxwpEjvZnPioCwBvmD3OHVy5r5CUw/cMPD9
	7UQ4Fh5ahV9zUhA/9C+7RzC5NBQkgnTNGKCS+OHb3F7CuITDWY6iFqY/m9Je2fygu6KJ8MJ/NZL
	QIuurGAK0KCHfXw4ppyQ6ONDkbdWiNdzIApqCg592Sh/eXz6+bWgSgXpUfnv4w+RqEoM1EC25vJ
	bufEITY1i15Z9JQOcJem8z9dGwn6ibXLTGpk9Ge1QCuVcXsgkP9EDFNOaeJnKLmeuFEj+ThcUPo
	9NUrj9ZdnP+HpuDxKe+3USvldRq6rzTQfIRL+YzUZcbY164LwV/Eu6QyfFtceyq5E860cskRExS
	GqENodBgnRAjg2tv9yuOJIPNjX06jPMjpw7ugJQcDfkcyaJ2xJfXvTPpRdDOxsF0m/OVaE/UjtR
	+TMyasUZT7fu7kcwt91EdFDyiGE/5tfiSoUvJg7B0iAYS7RpjNehTYtvx3WcFegKagSg+yKsa6P
	lrVeoUEH1rLIBJaBdfVO0h+VSci+NnevnkJlNDQ==
X-Received: by 2002:a05:701b:4518:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1c9b8c29e89mr12695182c88.19.1798235804119;
        Fri, 25 Dec 2026 13:56:44 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm59777685c88.3.2026.12.25.13.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:43 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 2/4] scsi: target: core: Reject WRITE SAME and UNMAP without a data-out buffer
Date: Fri, 25 Dec 2026 18:55:37 -0300
Message-ID: <ded9d2f6-2725-425f-8bf4-6f202cd6a2d6@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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
Content-Transfer-Encoding: 8bit

WRITE SAME without NDOB transfers one logical block from the initiator,
and target_cmd_size_check() only rejects a wrong transfer length when the
fabric driver reports DMA_TO_DEVICE. A WRITE SAME sent with no data-out
buffer (DMA_NONE) or with a data-in one (DMA_FROM_DEVICE) is accepted.
With UNMAP=1, sbc_execute_write_same_unmap() then discards the range
without looking at the data; with UNMAP=0, the backend replicates the
zero-filled buffer that core allocated for the data-in transfer.

Such a command also passes a Write Exclusive reservation as a read: the
non-holder check lets DMA_FROM_DEVICE commands through for registered and
unregistered non-holders. Reproduced on an iSCSI fileio LUN with
emulate_tpws=1, initiator A holding a Write Exclusive reservation over a
range it has written: from initiator B, registered or not, WRITE SAME(16)
and WRITE SAME(10) with UNMAP=1 and a 512-byte data-in buffer, and
WRITE SAME(16) with UNMAP=0 likewise, complete with GOOD and A reads the
range back as zeros.

Reject a WRITE SAME whose data direction is not DMA_TO_DEVICE with
INVALID FIELD IN COMMAND INFORMATION UNIT, the sense that
commit 5024fac61bb1 ("scsi: target: core: Reject emulated data-in commands with a data-out buffer")
uses for the opposite mismatch. A WRITE SAME without UNMAP and without a
data buffer is already refused by the iblock and fileio backends, with
INVALID FIELD IN CDB.

UNMAP has the same gap for its parameter list. Sent with a non-zero
PARAMETER LIST LENGTH and no data-out buffer, it reaches
sbc_execute_unmap() with a data length of zero and completes with GOOD
without unmapping anything. Sent with a data-in buffer, the parameter
list is parsed from that buffer. Core zeroes the data-in buffer of a
non-data command before execution, and over tcm_loop such an UNMAP
unmapped nothing, but pages that a fabric passes through (vhost-scsi)
can be rewritten by their owner after that. Require DMA_TO_DEVICE for a
non-empty UNMAP parameter list as well. Both checks run while the CDB is
parsed, before core allocates or clears a data buffer for the command.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_sbc.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32..c8443134d3 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,18 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB the initiator sends one logical block of data-out.
+	 * Reject a WRITE SAME that has no data-out buffer or presents it as
+	 * data-in: the UNMAP path below never looks at the data, so it would
+	 * discard blocks for a command that was not sent as a write, and the
+	 * write path would replicate a buffer that the initiator never filled.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE) {
+		pr_warn_ratelimited("WRITE SAME without a data-out buffer\n");
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+	}
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
@@ -1041,6 +1053,14 @@ sbc_parse_cdb(struct se_cmd *cmd, struct exec_cmd_ops *ops)
 			return TCM_UNSUPPORTED_SCSI_OPCODE;
 		}
 		size = get_unaligned_be16(&cdb[7]);
+		/*
+		 * A parameter list must come from the initiator.  Check before
+		 * core sets up or clears a data buffer for the command.
+		 */
+		if (size && cmd->data_direction != DMA_TO_DEVICE) {
+			pr_warn_ratelimited("UNMAP without a data-out buffer\n");
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
+		}
 		cmd->execute_cmd = sbc_execute_unmap;
 		break;
 	case WRITE_SAME_16:
-- 
2.55.0

