Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873996;
	b=ggz7yfE8GbLWSTn+Tfv4kcagTdj0bjj7CAu2HLsvKPFlBuJMSFcenRSfJ6ADUtVt5M+B
	 rltV7lI5htQEpa0KlvRr3/0iQisvOD8GhHBMFYHqRbpjzzFy5NvSbBjAv6pTD30YowJhr
	 LZg753oRPakrYmcUTVSGfIk6dcJcPm+WBdOXbWcuPxiK+yKc6SOmuTVBv2ZtPTG7uF4UA
	 j3xivurqzmRRjYVigOok3FHJyJ/oewK3Rb0dkFNpfCyrZwJbth8edD8nT2VEOVqCO6GGk
	 Uai8nyJhLfcjvWq0dRzxSmg+8TzjuhvgKyN5f/sxIvQIWUF0c5HJUDFx+qM3KEHziyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873996;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
	b=3wVsFWqd8gQfy1EiCziyVxwqihHoBa12umUz1iYKD7OIcj7kLQjvBR50M1qIlKOl8FRT
	 GjyZ9NVKdpAB/gXXgkpoCEF80cixsQrSsPV281ZaAzIkVR/SipDlft/XsE1Ho2YSS3XZ7
	 hOT3Rt0fyin72dLnFfnJsPwxt7SJTad/G6/X7F+ahZ73rezUSzul6L0awlp/Wc0hN/gac
	 4zlaDQgvl5aDolY67pvhbo5tGddqUSNdqAxTVv6koG+G7JJSr4uLz2LIvJMyeIe5caEJd
	 cIsDHbeycldnRiaxrin0CVeKnz2iLMZGOd4GPtc4TObGF7MLZ4o8AYWvSAjkESvKOXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UfxXoGEh;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D176074FB2
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D176074FB2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UfxXoGEh
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2327908a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873996; x=1798478796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
        b=1MDjlVjkvWwyZFifGf7ce2X5so/MnMudRN2EHWCey34YRmB7iG+4EebGQ1jqNZo0eb
         Xs/+6l/083VOKULZC9ECtsNZNXKwrMWieRJ27q/nKRiIYECJ+XspxyjQ5gdD46OAErt9
         pklY79jlKL61BNofRREnBK3QF6UacNnsMioFjmypujq91h/gJLizQEK8OdGEexNowwyb
         W5is18Z/4UGElkKjb6nEsAwFnnHwFciSl84QqhTSY0eOC+TSMbzo9r0h79XrS7zlE4Br
         J4eQj4J5smYj2w3WwQvhvjG0tvDhhY7fLeY5wBZwAflEuK1SC2nAnsr7GYGPcWF/pr8w
         BlUA==
X-Forwarded-Encrypted: i=1; AL+hErH4gAs1iGeeMsPJ8uYIJffx5rqeHnCyAKdsl6OPzd50BjsXFvyf1FE1NMtlJsHJca4AEIYehPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz6jZucTD2QOyHHWqmMkGWrgrxZWQ9OiVDJHM1pYsNGi/9vSyA
	fkPr/v5K5ZM+IaJxgQUWtJeQFU7EKRqkLjabMIBkdrmAtp4zDUZONaWiERewGGAYwQDuR3nDeM9
	huUKb1tahncrfwfKuO2ZVHzVVmPasOQPMiSxjEuGayNipfjJSGjgXalOLypTEWIjRTi4dUboOAM
	qUkoMzKfHF9cm0hqX18OWMgCD5fUNytq8yWmWOzXgwwdXsZbsfzBZwWr9jtKt+i2/PywM9MsFv5
	mpKEkoZOlupBQ==
X-Gm-Gg: AZFdTZeNDPZIv5eHC9ShmxAIBmZQEADxICbRADq3k7amqRwh4m4OTgYUXBjAV94eFqV
	StFkJoxxzzyRZ4fpsJ5CMIZrAphnlPqh3dzBQiJVvFrERKCxhIUga3KAit5VwzXG/osf9aH9MMD
	ZHoKQnyy/LepfO967m/KgeDIuK53PE0uh8cpRNSoyafoqZRhnM1+OEq+1fINU1/Mp/WKBHkVnSL
	/fFsJ38vdrxWuHyLsFz4jnO/siZYGsBendrkEsEtxTBZOcynZ5cRHcF//o4CPYhSit2n9LTsja8
	hNTP8bg9SP2ZiOsj8ep60R6jDUEfMl3SfyUwj41Vr752qdH6jeGoU0Vg66FNsKObP4fZgFTSbsF
	Sbsd7iUv3NTWmRb0gXfxi3RunOXlhYUy6Pcwq7kFveNsPJfaNRoFZXNZBJlX74gdmjX1sDnsIai
	YlDBf+kkIl32rt971wj/XfkujWCnLIdCmJb3LYF+xCv0f/b948YQI=
X-Received: by 2002:a17:90b:2791:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b9b3c1a43dmr5417108a91.42.1797873995646;
        Mon, 21 Dec 2026 09:26:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98c58a283sm2520578a91.2.2026.12.21.09.26.35
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1c68ac7feddso3458195c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873994; x=1798478794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tENBOM24CWWQ2g14MZ2khrzA/UyglSZ2Ko5Xako2KeI=;
        b=UfxXoGEhvgxTEqwlCqBhZWaUBRGKtplVyPhZjbSr7y9pnbi4y0Z3NXMrKwdhmvGbIE
         1N0+f73VcOB6Y1l8L4PX6Fzzb3S4/q9fyJMZAMHbLK2/AE6j2yx4djWC02H3ZIu/k2nO
         sRni/GTQbG4ncg5t5i50B0Wbl+Xtusv9fUZKo=
X-Forwarded-Encrypted: i=1; AL+hErGzj0KGWVZD+JlQFB3p7nXxZskrW0iovq3+mnf8rATA68bL5RgxlVapVSaCyppSui5bI2SILoY=@vger.kernel.org
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7570091c88.7.1797873993742;
        Mon, 21 Dec 2026 09:26:33 -0800 (PST)
X-Received: by 2002:a05:701a:814d:10b0:1bb:388e:31be with SMTP id a92af1059eb24-1c14e5f568bmr7570052c88.7.1797873993088;
        Mon, 21 Dec 2026 09:26:33 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:32 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 05/12] scsi: megaraid_sas: clamp firmware sense length before copying to sense_buffer
Date: Tue, 22 Dec 2026 07:04:53 +0530
Message-ID: <20261222013500.1464892-6-sweeti.vandure@broadcom.com>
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

Firmware-reported sense data is copied into the SCSI sense buffer
using the firmware-supplied length without clamping it to the buffer
size, so an oversized length overflows the buffer.

Clamp the copy length to the sense buffer size.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 17fbfacd68db..387eabe875a1 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -3690,7 +3690,8 @@ megasas_complete_cmd(struct megasas_instance *instance, struct megasas_cmd *cmd,
 				memset(cmd->scmd->sense_buffer, 0,
 				       SCSI_SENSE_BUFFERSIZE);
 				memcpy(cmd->scmd->sense_buffer, cmd->sense,
-				       hdr->sense_len);
+				       min_t(u8, hdr->sense_len,
+					     SCSI_SENSE_BUFFERSIZE));
 			}
 
 			break;
