Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873980;
	b=PZhSblVq1kG7fiwT/GpvI4lVAqbvPqzn279tDAsZOHwxnjy/x0MlYo7sI1XsnTLbHTfU
	 2FqnCt5gAv9EcPdYrMwD7M/XCzMvv3YlmLoyFFEpio5raJvEiSzYaJLjy8CnNNQAouZvq
	 wLAW4cEPVAmnMSUd1DuxxPeXB9W5GmMznBsjDBIVQB4S8NfWp6vbdLCIBrEBrnv+6cHUU
	 1qU2raBWQ/QLU24mRGvJiFIn/2mqguOrvnxAI//aA38dRJP+1PvvvAl0xpqW+Q2CL7R05
	 SrMPmq9/kEehRapl/CBNTF4XVxIBB5U9gFg2oEKlfgMDfVnLBx3t395cs2xsNMNGKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873980;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
	b=uxbA1CK/0dxkcJIVdieMojtonuU9rvRjeg4r8oxjt1Egj4rZpOMP+UBFo+4Xrd97AYN5
	 2Lt+wNiC/uxX4wzMEoeZjXTWzYzVsxsGn1lo4o0J8NZOP7Ff7PzcUR9ueMaLkxjkGVIVJ
	 9L5IPqc4zad/23lozWsG0IswfY3v788Peox6jn8v+c2wWyp4L2N/GGo4tXQOdsBrmKl1I
	 G3mYKabrVAd/CRcSQYeC5rYvUWipOk2LczlzLWQ4WrEUQx0paXAW5nP9TsIDKSWwhKmFp
	 FY4xCB9jWmdqf4xa66DNsYI2PW4fHTct9afWZW521eIN3gC2eRIU5ZdWmpKXlBsLe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I8ICdsuP;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8759360D31D8
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8759360D31D8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=I8ICdsuP
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so337029a91.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873980; x=1798478780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
        b=OihypQpYczWX9Lc9Sj4aikCt3NIX7NEmS6yJljnQVfsTU4RvFwvu790R1pWmGi7t5R
         e4DdBTpWHUigmAXhSBIG0xDRgiO/qAp33JYuHy+aqjmRZ83xo6nf0ge9mA/KvIq8PWV9
         ap/Cuge1psH0JG6E4GdqGr3ANN09L5/khB0/VfbLH9s53Xcuh8EkCzUcKD8slWwKolnQ
         y868Bod+CFlfTl6Xr5GE89qqUNgZGlDi6+qxGbgHQyM9K3mhAUdhEcbqXEdGYWRU+uQx
         KQa+g+SM0z/VfHvX5Hkz9e2eQEccw6rkQi1hztb4qYs2Uws/SM9Fkxyi2BGH4zMhLVlu
         2Cfw==
X-Forwarded-Encrypted: i=1; AL+hErESJ4EviE1mvMQPwt/vov+9IgI/uSr/hd4IZ0mWOZ1KnfML8phxAWX2sQWIH31CO4LtkQg/eSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA67JkPoKOPpCTnLBIsDVnKSPumcjcMq8pQkTJY1uNy6WRLcVm
	wRcorwGgFHqhU86WQ9MeoAMbMeUKDYKw51k4dO8bu/Cn9AYU3ZctFTQkeuqvF2COusUu6aRUsuC
	MpJTJ2+h2/V1nF8mujYiUPRNTkduCiZ1M1GYtlBhRwUE4crnQiieSqgtZ6jc8CT3T5Ho3HS8bih
	gxX/14fO8CbioXojKG4zAhr/GlQvUTK/gaRaNQ/jzHdKhJMHPOKCBAC3kEGTF0sWXDYpEhhwD2z
	lVSbJbb1K0Tuw==
X-Gm-Gg: AZFdTZeuVIfnAqsk5MBDLbpw3HsJXhZUvczK90ZtMgeCPN2rR9CbZX21KpZGoKacWoU
	DDXuytV5s/sj8VBwDr2lkw/DhNNs8htIe7u1x//QC60FbmSyWdsCJe99GqU78ab9HAj2D4zcoRy
	DB5xQG4TCAdRrdC3/xCfZdDOFppoCvwQrCG//J6oaHqk8wd8XccWmdQxaUBgz7YXtKgpqwIzAw4
	IIqOJIaDL9j+tPGxTRXc7wEf44SyZwRTT2eLYw1VKK35uFIr+ykt5ZBd6LEdlAO/brNN3RCRnmK
	cwq+xpniLKuT4toZYrfgVbAm5roZNUwjoqGH8Bd4ikAEy9QuXhVQowVQuP98tV0pFSNdJWAb2XK
	Z2tWHcbRiIwMDNfBokZ0ZQQ/kRqWuekTfjyujpviNdXeLA+F/oWEYiaNwiuC7aPithSzbb75IMD
	XAxAR52JPI7tbXlxEf7u0E24M56SBoSL8b4zSrZdy7XUyZJxFwGOo=
X-Received: by 2002:a17:90a:d2c7:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9b3878ae2mr5366305a91.8.1797873979885;
        Mon, 21 Dec 2026 09:26:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c56ecf7sm3465962a91.5.2026.12.21.09.26.19
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:19 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c04a487203so8456608c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873978; x=1798478778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jyr+0JTljx6LUYnHAtIx5hN/exce7gMjo5bprX6IDT0=;
        b=I8ICdsuPLcBzvu26O4zxSdURdSGGsROngffRVm/gAG6xejA+HPap3Yn97P1QdlbYP8
         iEEcZR9UkG/iKLGNMc0tkok2jMo2PvLYszstUVB9Yo6VaW65GLu2ob6gexlFxS13lBXx
         qC0ipKcI1c+SXSEV43ERc+TqjH5iHeoLRdI9c=
X-Forwarded-Encrypted: i=1; AL+hErHgcbQ6IFYrTKqIvs5tzZOlCBczS2fzrYF/3Y2/jU/f7NPfHIoBA7NI31DEN5HkgEwUKJU0ok0=@vger.kernel.org
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7569213c88.7.1797873977953;
        Mon, 21 Dec 2026 09:26:17 -0800 (PST)
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7569170c88.7.1797873977263;
        Mon, 21 Dec 2026 09:26:17 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:16 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 02/12] scsi: megaraid_sas: validate sgl_off against frame size in megasas_mgmt_fw_ioctl
Date: Tue, 22 Dec 2026 07:04:50 +0530
Message-ID: <20261222013500.1464892-3-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The user-supplied SGL offset is used to locate the SGE array inside a
fixed-size command frame without checking it against the frame size,
so a crafted offset can write past the end of the frame.

Validate the offset and SGE count against the frame size before use.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 75972a16097c..ed5c58d33e05 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8282,6 +8282,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	void *sense_ptr;
 	u32 opcode = 0;
 	int ret = DCMD_SUCCESS;
+	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
 
@@ -8302,6 +8303,26 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 		return -ENOTSUPP;
 	}
 
+	/*
+	 * ioc->sgl_off is user controlled and is added to cmd->frame (a
+	 * fixed instance->mfi_frame_size byte DMA pool object) to compute
+	 * kern_sge{32,64}[]. Without validating it against the frame size
+	 * and the number of SGEs that will be written, a malicious offset
+	 * lets the SGE population loop below write past cmd->frame into
+	 * an adjacent DMA pool allocation.
+	 */
+	sge_sz = instance->consistent_mask_64bit ?
+		 sizeof(struct megasas_sge64) : sizeof(struct megasas_sge32);
+	sge_bytes = ioc->sge_count * sge_sz;
+	if (ioc->sgl_off > instance->mfi_frame_size ||
+	    sge_bytes > instance->mfi_frame_size - ioc->sgl_off) {
+		dev_err(&instance->pdev->dev,
+			"Invalid sgl_off %u (sge_count %u, sge_sz %u) for frame size %u\n",
+			ioc->sgl_off, ioc->sge_count, sge_sz,
+			instance->mfi_frame_size);
+		return -EINVAL;
+	}
+
 	cmd = megasas_get_cmd(instance);
 	if (!cmd) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "Failed to get a cmd packet\n");
