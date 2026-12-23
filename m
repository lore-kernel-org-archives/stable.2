Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020752;
	b=JmMIM3pokyIVKJlE1yGGRhYVC5lTgh0PiCCjBHZ+ao2NcJ5gaR6A/vsJC3gKXNr6gtwx
	 wkGbdogBYwtbQqtLttdpXTcBuOk9k/qL8itQrQ/KQbJ0e010yqDqFm9jWg3o76fK/ARbO
	 kIvGQoOnBRaolcJCEzQ0hSAGl6IS/o/drmWlQ6vaBngNLAnBlNLeSh/G0hAqTx1PdlnGp
	 E9z0/OExmblmiCEUoW1sXKJihEMlzReBFBUiqh4zutw4lhqAI6rIh0aCzWrIo50nuy+W1
	 zC5BCgc6Qs9Sx/Yl0frkF6u7y6BNeantqxuUZG5SqRNpWWmsO1SpNZxjc54vQ3WcOhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020752;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
	b=Bv20ypXaouSouVglAreRKOiPIPKDnBXDVGZ0F6ZI1DoTBKAP+LPKAFR/5mGNp379mxtG
	 Ft3XfgsAJ/2GuW5efncjKK3/rQQS4ZBC1B6Skj5R9+D5MSIF934fF+sa74+g/XistyGY3
	 3NDe7zPzfZoybAAFED8h7W4uUeyhKiZgiOYDuoZcUJMb0ujMJE684QTjFx9RJYwMcWePR
	 bVW0lXPZyIaEJbhOKRMXyUE8ppe+lV3D8EOMrJUw0zVaFW4wMFQl0dwoY+8uG4Aj89yBs
	 UFOn/eo9oomFOibWNYDEW29PfTdtkPQ5Nr7WPM8UUt4ey0FeOqHNHnBJ4fgLJWUDqRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Gp4g/gCg";
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1CA606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Gp4g/gCg
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1229335b3a.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020751; x=1798625551;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
        b=1Z8k5v1zExterRfo3C/NyGCsJeG2ZrQSVjdm2wbuZ4AiS52HUqMmO5/63PjaKBlLn9
         x5U5AJ+MgcZ7EDF0zYoRDNMyhkgsGWs2Mii8J0tYzdHTYvn+aRBWo65kLcEzRcWLIuQ+
         cl4ZOuNU6XyxAxKjwNIlFm6D/TWhwxONmHsQu7S1TiEbTrm5ic55q7BTWuYHJHcx9hPb
         5reIRHtM0IZwbw4sJUPlkgxlcB1a3ZY4YQSeca+XgNJUSxIun7oSwkxJ+b5qlo7T1a80
         ZFeQVAlZizpOzjG1dmydwnX4j4HT3Ze6LoDN2aZbSHHBN6C5nPH8NRBAVRG1/eLMILo0
         x0BQ==
X-Forwarded-Encrypted: i=1; AL+hErFWNsIQeSB14D/ho5sUbiQiJt+1ZqhQhkJqsykX8/tWlRuVxruzNr2l8vWnLmB9wUD71czTI9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkaad15G9REM7u95hoHhb3peDrum+JJQTHQDXo1o27H1o+TBNV
	luxPdIpuovz8pspw2+6LAY2LPVJVvJuUeAKWc79OXhtXViGng73x3dJg0SYDmqD1SPlHWQgzvwc
	X+4MjBq58q4zswJGUp9AxeelvyMvlKxTUpJ3RRbjcda1JemYmSebu1h69nE86GWTepEQwV2ANFZ
	OBzUaEHW9QcE9GWV5eUFRe/8PFrl/+W58ndlET0TuOEj5CTrP02P6Uh/SYlZusoMI0ZggZzjxOf
	KTvdaA8usIG5g==
X-Gm-Gg: AZFdTZdtpjDoGQpYVrHpX/LdKs/NnCpOUXziQcuv0745adJAN74XbcWZlQSA6rKgiKa
	MITuZ7yyg0RPGkcw9Yc9FLrYVIeQZf1bhn72ri4z8qLL4E9ziX+CML55+9GfBBR46Fmehvw3nTG
	A8AaebIl0WEXB/LOP1bpD9RjRv8vlb8zzSi6Gz0xwW35ul2oojnuLAOYRkreNDLDXTnmS4XpHzd
	wL5Xdm80hZvoqW2XewcvTj5M5MMe1yq9LAHl3TQpS3ItAlvLspN1L8kCRI8kezt0YzpyIEfXgHe
	oPKZOdZnIg0WS3hqD38nDUiCL1M9kJ256ao+vO7XMgfSjNCjZ4XlRGDa0Nrt0DpzbihFHvyRDZV
	YbhwaRfoEvfcn6sgElv+OL/mEly364J01jKp6lfdwaaBLiqK5jDIQ23SOCdaeUB0ZExL2T2LZNh
	zDG/OjDylLrc0r7hz4HOX78ttdC4jLRpz+F8FGNJzUS2PB6x83uU4=
X-Received: by 2002:a17:90b:48c7:b0:3b8:adaf:3cbd with SMTP id 98e67ed59e1d1-3bbbb7d40cbmr2866164a91.37.1798020751336;
        Wed, 23 Dec 2026 02:12:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bbe7c506b3sm867246a91.7.2026.12.23.02.12.31
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so17838005ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020750; x=1798625550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZ2xp1+adX/D1twmfOIkDwIR7Bo6kjrUW22NdKP8n40=;
        b=Gp4g/gCgsdCFPIT0esWJ+Q9SK8h/6h6pqMSBmb+MeDLgey9Dexnf7qZWToUMVF8rKH
         /FB5Esjix9Rl3LriV5xWy+5pTC9zVxtdiO6fBH0K8KtBbdL6NEbwEfBIA5XidGsEELVg
         F19ZQQPDMnoH5cySgvkyEANlLekqi+duei6sM=
X-Forwarded-Encrypted: i=1; AL+hErH33cqWt95L1z59GCa88Oh+nuU9lzhardMvRAyGN3Fl12jfdRD5XQ+XGNhQYHYjRRz5AnpfOyg=@vger.kernel.org
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr30781275ad.8.1798020749881;
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
X-Received: by 2002:a17:903:41c1:b0:2e6:f3ed:a551 with SMTP id d9443c01a7336-2f77213cc78mr30781125ad.8.1798020749419;
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:29 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/12] scsi: megaraid_sas: clamp firmware sense length before copying to sense_buffer
Date: Wed, 23 Dec 2026 23:52:09 +0530
Message-ID: <20261223182216.16251-6-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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

Firmware-reported sense data is copied into the SCSI sense buffer
using the firmware-supplied length without clamping it to the buffer
size, so an oversized length overflows the buffer.

Clamp the copy length to the sense buffer size. The length lives in
DMA memory the device can change, so read it once with READ_ONCE() so
the clamped value is the one used for the copy.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Read hdr->sense_len once with READ_ONCE() so the clamped value is
   the one used by memcpy().

 drivers/scsi/megaraid/megaraid_sas_base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 7b5e3f196116..bc5366a06d77 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -3704,7 +3704,8 @@ megasas_complete_cmd(struct megasas_instance *instance, struct megasas_cmd *cmd,
 				memset(cmd->scmd->sense_buffer, 0,
 				       SCSI_SENSE_BUFFERSIZE);
 				memcpy(cmd->scmd->sense_buffer, cmd->sense,
-				       hdr->sense_len);
+				       min_t(u8, READ_ONCE(hdr->sense_len),
+					     SCSI_SENSE_BUFFERSIZE));
 			}
 
 			break;
-- 
2.52.1

