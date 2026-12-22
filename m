Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874027;
	b=nUkV05tNHTmte97EuvR1TfCu9jJ50ZefHNPDHzJwRqkEWiF5GIHEpWgLsrOUMKuXU5bt
	 SHg1eFLDODrk7+VCS3t8E3GSWqLjr5yCETVn0Lb7Nu0ya4D9mS4/MwddEUZRrLbpsTN0V
	 HgnkonmIsCWg4ND/kaaXgJ1cExSNO0x2OFH2bcUqNbMxTv4hB7i1nGRIaYClyZfLers6d
	 g6YTJarjkOVGaf01wE/kz4ne7H3okuw+lLIfhj7QSYlMOBgmQ9ToowfnQYw53E/WSNbD7
	 QSHhkWJMA3ig9NYmFs9k1V6dUYbVxQre5nYE0Zxs6+MXlWhIiaMYxWsnllEA2/o/skA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874027;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
	b=HXSpJaFBzX0JCa8BlCU+DaYGbFzkLA7v6/xGKTrwY53VfL9Lj5amjZDGSfSJgVqZ3k2r
	 gl5aNA25k8NudWLhZ4oA82Lxo+qrxpHE+NYqURcrC6O9LqgzZ0u6rXF8/SDKA2m9asF7E
	 /QT1lHePeMBFym4TTPaQ4aBgyMyOsZgBXYUSMcjFsb5DddEQElY614JOAn6vX/SVdpBg5
	 w1l09ZuVXlVbDdX8rRYDWc/elBk6wMZYsVIEPXBhwOJtNBbT4PUHyCfWOFxlhr2MIvVXH
	 OX5jTcpwHlq2ls6PpGcghaN4lKKPYUtYoy+6Y/2J2jAzKjXV+aop8PYaEZU4+Ft4FMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P+C61Inl;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB75B60D8AF2
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:27:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB75B60D8AF2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=P+C61Inl
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-38aa42d64daso3395010eec.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:27:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874026; x=1798478826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
        b=K3Xc5e722GA1TS/EpBz9bX/g7t8L4Cj+hZxnw7U60fJlXmj2XDu2aprgQGbzBldG34
         AcEUfZxj42MdaGu2B8O+vk37fCOOki+w3kXiWZh2p9M6vXYAMJwcK4GHVIjFOJLPKD/w
         TJYv8wjf80DbSFM+r1ACHsI/Bdq5iZ3OHQwcT45e2kthL1YPQq/KaV/YqxzfQy1rgRGY
         +COXx6Cg0EPprLjHYE7OGJ8qmGsNB3/cCELGmb0Vp7ZU19kdarSmDeNfwMKX1abe6OKm
         6uLFEVJOXjTrPd1POwuxoD0uhfIQtrou223387dTl5i9F25fp4B53dum8wLuKIpAvzfj
         TIag==
X-Forwarded-Encrypted: i=1; AL+hErGwgNRIM5xI244iLxL3+Sc+QNNqcTaS4AoL54eG3Mu3WllX22r48TMm7luw6HpxaBPn2DdF9sw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9NowCxAUDvTgH4oq7URMG47DhgSHB2t4Y1jzuAoIVWs2EIitA
	WQbCQj78g0cfZ3BOAgbKNPhQPbvcrKt51W517YYD8aw98Tjzr+9LYXPFYLFN3qfZiJKPiHa5VMl
	rnI+2DfqITJ8pCHli553k2C2uNi/BFgOJ7zldDwRw0rDDJFRUCQns/uOwVqEhKb0D8rksprJBB+
	PjUysnrGskPudUk0cKe7leQxj50T1wYWcR41iPnsYpb5k09ghvwqVeMqSfeXDG+dlmrpgoTan78
	C6UwgbSWs+q8Q==
X-Gm-Gg: AZFdTZdRoaz4jM557d2lk7S1oH+ElXMz57wVyFOebfzBAU6gIClhtmFS1q9Uy/+t2xo
	eBin0GpcaJUa2zPoIwlxAjrP7OXTsxjExBPmBNGI7EWxyJRLo3AFkbITYij/nalrcbZlRgEbjVU
	mEumg1T4MC+J/GLiTKoQeUSaEYl6SlgVvdYlrJU5/j0re3lRR2C043VrB1+/1LIXk2wWSYkhGyb
	+TQ/Uc926GBa2KdLQmwmCLnhXMTWsPKUE/7ITZbN8WTMJ8EjkSBdwd2xQxulXSAydfrXtpKEO6G
	+3Xd6gWYrWMg6GyUtq/KWwXUT/S2estH+IG8QwyQGB8nV87v8zZHjqiq+EGNJrPsgjOmjvgmSq5
	kB7oLAp2V9hZMzJmRBKtKfgQdRajaZdBLguriY60OxGndz0Ho3nKmDA166eO4Qlfkx/phj3huSU
	Yw1Mb4kPrjvEN/COi06kAuwtdangb8tj4NBcALu+GKmFik0zzW5yI=
X-Received: by 2002:a05:7300:b54b:b0:38a:468a:3b4e with SMTP id 5a478bee46e88-38a9cfe8bedmr11789295eec.9.1797874025718;
        Mon, 21 Dec 2026 09:27:05 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a31a689sm394956eec.11.2026.12.21.09.26.58
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:05 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso2358249c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874017; x=1798478817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdSYKb89Yrkql562Dgm9JHFr05qoOrPfiQiEcIFHhOo=;
        b=P+C61InlGrJk/gY2zSbrdnpCjcnfz28uOw0vS1e9MHmY9N+CYF6YiF11K2K7ADIslw
         ABOuF7a7W2nSqfiY6xG1I3TbqjB7Mv3/gHrNLthhp/FKAAiFBoRgykMYsrMDY0dByUFr
         ca9ojJ1siPwDtnGrk/kKmWxLr8XDwhGuA+P1Q=
X-Forwarded-Encrypted: i=1; AL+hErFBW5iGoGLlJHB9SWyOSw9ksIq8SPPNooih3tcbYslsHUzwU3DGv/ZKzyQ4GvZ3U7bI5A9TXYo=@vger.kernel.org
X-Received: by 2002:a05:7022:b04b:20b0:1b7:89dd:56da with SMTP id a92af1059eb24-1c1c351a988mr7127515c88.24.1797874016995;
        Mon, 21 Dec 2026 09:26:56 -0800 (PST)
X-Received: by 2002:a05:7022:b04b:20b0:1b7:89dd:56da with SMTP id a92af1059eb24-1c1c351a988mr7127473c88.24.1797874016159;
        Mon, 21 Dec 2026 09:26:56 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:55 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 09/12] scsi: megaraid_sas: avoid can_queue underflow when firmware reports zero commands
Date: Tue, 22 Dec 2026 07:04:57 +0530
Message-ID: <20261222013500.1464892-10-sweeti.vandure@broadcom.com>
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

A firmware-reported command count is decremented without checking for
zero first, so a zero report underflows the count and drives an
oversized allocation.

Fall back to a safe default when firmware reports zero.

Fixes: 308ec459bc19 ("megaraid_sas: Dual queue depth support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_fusion.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/megaraid/megaraid_sas_fusion.c
index 056cbe50e19e..d22ee2efb293 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
@@ -356,6 +356,22 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		ldio_threshold =
 			(instance->instancet->read_fw_status_reg(instance) & 0x00FFFF) - MEGASAS_FUSION_IOCTL_CMDS;
 
+	/*
+	 * cur_max_fw_cmds is derived from firmware-writable MMIO registers
+	 * (outbound_scratch_pad_2 / the FW status register). If firmware
+	 * reports 0 in both, the unguarded "cur_max_fw_cmds - 1" below
+	 * underflows this u16 to 0xFFFF, which then sizes cmd_list and
+	 * host->can_queue. Fall back to the same conservative depth already
+	 * used for kdump kernels rather than propagating an underflowed
+	 * value.
+	 */
+	if (!cur_max_fw_cmds) {
+		dev_err(&instance->pdev->dev,
+			"Firmware reports zero max commands; falling back to %u\n",
+			MEGASAS_KDUMP_QUEUE_DEPTH);
+		cur_max_fw_cmds = MEGASAS_KDUMP_QUEUE_DEPTH;
+	}
+
 	dev_info(&instance->pdev->dev,
 		 "Current firmware supports maximum commands: %d\t LDIO threshold: %d\n",
 		 cur_max_fw_cmds, ldio_threshold);
