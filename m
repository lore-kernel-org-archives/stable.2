Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232128;
	b=WkxO/NnCWh6kCf2Yic7JCTVrpNvqsPPR0gdidRZPouHB7UoqYb9fCkmiSGxIR6GDe5dZ
	 TF6a2aZrXLQQ+r6y65ScMCahDcOD9xux1v9ATo1bhoGBbmNF3zuEGPJKqQWArTLjCmbeS
	 P/ZHJAek0mhyihVcntZE3bru2oXz2o8FgaYC6/qFGH30eTKS05LgRPLHRAMKL2dA7AKyy
	 kJ1epLMFe4eXBoTl6jpZCSBn73r+SFG3oyHJgYulG4XKVcWQSCEVgHxRuLzj6Q6ZiMSwS
	 5Yi1NK1PuywfbTFVJYwGF5ixgXbazIPeLy1qLUGU8uhX61GYa2afxEn26MHmXhjAA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
	b=NbxIrboy1oMHwT51SSQIIjoZjRjIjKr1heXbWIiDSJ91Jdi9WqDW6jxvWUiP2jBRyvPr
	 A6gPfDBQYbISkUxPWXS/Q7Cv0kIL7LgQQxVIUJhp5Eq99sd2/OnPEOVwQXxlZbeDvFXcj
	 yFO0zwuTt4jX6CNRiRVCYaJIv+h+/7Ud7qKCm2oycataVyiQ561JhDGDOy4xMbAKg7pep
	 7+IeUSPssct4WPH1hCD7Y7DXaHLw2XODA/V4FkF+mj0acGbX5R9XdCPBTbuuZjxgYPFBz
	 2H9KlXmTaqmAwaltE0W0S3xyQWaR6rsIOGFzxzTwQXFea4xSnZi/CBARWny4nRN6iHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InNx8BGn;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2398606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2398606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InNx8BGn
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1452000f8f.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232126; x=1797836926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
        b=InNx8BGnmpZ3KFIGXhm7DVceCGuABXgVXRApZ13S54fKl55l+MhZTmSfSaWkYUIyCo
         zdAf+6L1NKSm8s9kkL81JgJY+qRot7S1g53B6i5aKwFnxeSxz+bWT149RrETSV/DP+KB
         PGkePdgK2yPQggAiMEFQkTA7LHd/SMDQA6ifrpmmThSuumTbY3QQwm5nR09cXZUDeLl5
         +zDBFqyZg19OmSU2Q0lj/Ykv1gcjOeW+4J5pzpcabcqjpQ0SLMLeYlplBIMtOpwWuCWb
         lulkbyqFE0tQWqsOCfiqZjA+ryDkgndKeMu2dd9LKm5DcaZV9XnfLD3xMnYDL+/fimYP
         /rfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232126; x=1797836926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
        b=OkRc39uWMZ3MuXOa0uMj3IhHzpQhC+vdj00a3DSpm+89+VaZk/xfN6FUuaQ5Jg0zBF
         HfPn80AbgE43ukPrtFZJCzhZ3AQYHSiZ+VP7g99uI3JwtT0f7bltZk0IYDb06bL3MTDL
         J9v3Bwd8Pj6eyvLjNxyPjmz91ay6SYKtUNhXlYJ/qviOeMBUwIbysQBnWjN38Wf4Hevr
         VELxA8IYNNvoMoPwItZlmVnUCmoCOa0dUoASgwWFMDQ7lfvbOCsLFOvaY7bqdYV4hi5+
         Sud3Ci9Yyh/+VDn0ijgEQjZGi0p6cQ07JWTyt0x1KTtMP/luGrxcyuGaOW3v+c+AeN7b
         eZFg==
X-Forwarded-Encrypted: i=1; AL+hErEkKUx3ot0cif+HDXQoX3sQwicALKS1wWJe+3xXGUM4ySkkUIUtRbz6uNjaH+fkKgVPGVPUTEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uElmk6o1XiowJQBXY3aNE8G/r2GMUWXpUIorwN4i2r3GO+AonRf
	1wtpE4PPmZMhlrShWSnvFLTMWhM0sg0LAdAAWVmeJKrUx67cNBdNenFA
X-Gm-Gg: AZFdTZfqPAdzdySQ+OCZ5hBTR5g2mpbwmO0nXYEmuMR2mW4Y/MZxFzJIV/zJ+7AtnNq
	CitHQHvk4RbvgNBR1FZ7aWDej5g6JXFmPz33oL6NXa7xRpr2d4enoGXJyE6ofc+39bTyyaFd3Eb
	d0FJ7W7NyQQ/2O+0QDRLTU63GJOf4Rg5pjiPMsHsxSEUjTAYxrRTa/uv8LxN6foZ5KYzE9e2i47
	UFN4xpKmNnPRnUsDJYFLR1TGr8si8mNJAA0RJAnWKbrNcfHrZ7rHZ8gxu5RDPgYZnLT+j9xI361
	SaFmuDJvX0vE9ZqVfQSa5cDNerzAzewghE9+FDdI7SuaepthdEGtbAv6i4AnCBs/E6adZzwkFCb
	cpQhcxWHO/fXuCnfH5D4FMW7YxnAgKMGOw6VeNMQmI6eCZNU/ryxEjzAGhgUe2dzzbbna6eolAf
	KD0s2873t65cu0ciyXyVGqJ5C0F25JGgeM/sCsOoHShICTx0XdRNuxDHbs613lcbS7tIsc+8Z7C
	AntsPdxk3WabkW+2bxmW4Ki3s0tGvVeP4vHLVvy5qgN0+oDjju8YyRxY32ImJW1AW2+mLkFQxei
	bisnAeTR+rdinAuBObw/fsY20NOHo/MdYYuHYrMVQ3Z2CdCPdBrq312v/k+6MKPt8Lbx7Mcx
X-Received: by 2002:a5d:5885:0:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e4e884b32amr8852611f8f.53.1797232126088;
        Sun, 13 Dec 2026 23:08:46 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm8035385f8f.58.2026.12.13.23.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:45 -0800 (PST)
From: zzz4android@gmail.com
To: Sathya Prakash <sathya.prakash@broadcom.com>
Cc: Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	Eric Moore <eric.moore@lsi.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] scsi: message: fusion: Fix out-of-bounds access in mpt_sas_log_info()
Date: Mon, 14 Dec 2026 12:08:43 +0500
Message-ID: <20261214070843.4643-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Peter Zmanovsky <zzz4android@gmail.com>

mpt_sas_log_info() uses the 4-bit originator field of the IOCLogInfo
word as an index into originator_str[].  The array holds three entries,
matching the defined originator values 0 (IOP), 1 (PL) and 2 (IR), but
the field itself spans 0-15, so values 3-15 index past the end of the
array.

The guard that is meant to reject unknown originators is inverted:

	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) &&
	    (sas_loginfo.dw.originator < ARRAY_SIZE(originator_str)))
		return;

It returns only when both conditions hold, which is precisely the case
in which the index is already known to be in range.  Every unsafe
combination instead falls through to:

	originator_desc = originator_str[sas_loginfo.dw.originator];

On the realistic path the first operand is false anyway, because the
only caller invokes this function when ioc->bus_type is SAS, so the
guard never fires at all.  The default: arm of the following switch
does return on an unknown originator, but it runs only after the
out-of-bounds element has been read.

That read is not a harmless stray string pointer: an out-of-bounds
char * is loaded from .data.rel.ro and then handed to printk() with
%s, so a reply frame carrying an undefined originator can fault the
kernel or expose adjacent kernel memory through the log.

Fix the condition to OR the two failure cases and to use >=, so the
function returns for a non-SAS bus type or for any originator outside
the array.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 466544d8898f ("[SCSI] fusion SAS support (mptsas driver) updates")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/message/fusion/mptbase.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/message/fusion/mptbase.c b/drivers/message/fusion/mptbase.c
index 9b3ba2df71c7..2977b19daff9 100644
--- a/drivers/message/fusion/mptbase.c
+++ b/drivers/message/fusion/mptbase.c
@@ -8076,8 +8076,8 @@ mpt_sas_log_info(MPT_ADAPTER *ioc, u32 log_info, u8 cb_idx)
 	char *sub_code_desc = NULL;
 
 	sas_loginfo.loginfo = log_info;
-	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) &&
-	    (sas_loginfo.dw.originator < ARRAY_SIZE(originator_str)))
+	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) ||
+	    (sas_loginfo.dw.originator >= ARRAY_SIZE(originator_str)))
 		return;
 
 	originator_desc = originator_str[sas_loginfo.dw.originator];
-- 
2.43.0

