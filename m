Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874034;
	b=WHVfYzasJmh1R+IQxwx5ezlLUc+/BLFCLvKpVBgAUVOCOYMb69Y6lXl/NEvAwJ8osNbS
	 PirmbIy5ApwjslChF+5RzUHl2kTpxihpeh75uDPVVPCRSrqnfrIb8Z3qnWcnDD/VuuQ1h
	 7OekuhEJKdznBg3VRMhIE9WSJOqyewcfeiv7Hccpa5svzEaOdhWyRns+qKd2qlkQo36in
	 +cmtHbdqHooJTsfh+png5us5RaW4WMfgwo+/zjdY2YfSduXK8uRlJ8aN3nxUS38StdrvW
	 8N1xFN1TejpHYojkeE0ds8vyZeph9YbJQP2JtVtnZ7aV1YJZkGsw5JipMEiNQAyDCyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874034;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
	b=dFDIjFsc6kakTbBIhaV6Qd4jB2BClgA9X3H5SAi+DM6BOB/LyKjMUBim3r7hXpEE5XpO
	 IsYz9KZPn2OgQwVvCJ45bW5Ii7h5zzV23D/R9NZsWShEbFBOwO063+MoMMh//dLjbWYzk
	 ob0zVE7ZeHZ9gbjmBHn/oN2Rpg6H4rfWc9E9oxlMLNi20KHI9Q0E3+IHDNt1k19t/gyai
	 hW5w39Wvrdg/qe2ND+JIAYCr7NdJ2moxe/sB6ZXyCzfXKtpILNnlY233yW3yQc4q0bf5o
	 LAudy31FpBLAElhjNbPzvXS/tCbO6UkN/Yo6Y3bMrD8HY8wrhH9UpzupPgEowplQTLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UEOcbC+k;
	arc=none smtp.remote-ip=209.85.216.97
Received: from mail-pj1-f97.google.com (mail-pj1-f97.google.com [209.85.216.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F214A608EA92
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F214A608EA92
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=UEOcbC+k
Received: by mail-pj1-f97.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso527835a91.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:27:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874033; x=1798478833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
        b=dJR4DF+3VVZRDxxRZh/jCwG6XXK2tnPyM2rgoRxllXiTXZLWhvvqFc0dbmQjvMU7go
         LmgYShqr3Tor/JCZJezIWzaSJmIyJ2a61FLW06t4DtFoemPRU8xijNRK00ayVO12dtUh
         IsC9EW3qlZcZ8/X/FaKY28YT3NJ3joVFTWtex7aIM3Mo3SklR1I8yGkp6OiATwhgHpy8
         6d9rYNM+PtV5RPFIDi+T0qeNSMYOiG7Z7feZncr4NMEyTbq+BLFewSnRXNquX6dIsduB
         AOuEu/1kqbMT02fJ5duJ5ZN/Ig3M4Qsz7oDthWcKcsqBkTHiAoqonHLgBM5+g5shEq8C
         +vlQ==
X-Forwarded-Encrypted: i=1; AL+hErG60epghiCungJCH0OoexjCP7vMFvROpX9CPPzTrF9e6nmvgxKp93cT1m69BPf6LWA+s9m4sgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHf6deXFGaLXiYU/oYOL4JYCaEwtVtKO8rzxREoZjLA18+fA7sC
	EVuNm6+aUFyKYNOi/kI+O4q/8gN8t7IVq/JBoC+jyilVXf7SUM0FXn94YL+MYoh7GyL91vfFnaK
	ePxlk3pyGop6FZnpHjUO1N1j/YVf5YXftKaqeC4g32s9p0sE86DktocqRZJcdDo8lzslfNr6skq
	PehLGo7c1fPg8u5TXq4MRqaOPpfMswRw3y+Txr4gC9p43oGkLpmwt0aeXhx/SNETR9PL8C/Pi3y
	3GfVJDVgjGKUg==
X-Gm-Gg: AZFdTZcNQ75w8b5Y5oybR3LtnaNkZtAdWdwy96K8z+aszz01psbC1eNPgVZCkA0xfM4
	TM0hO65W/amk8XjjrDayBdXknJxBY/vHfOEpTGuIhSysjVo3VwXy+4NtlZ3awzPfNrtEMg8pqu4
	aCm4U0ybU5eS/7hY8oyCx514D0pUjTF4DAGbRQInUgu8d6zPhJ7MK9O4ebydApBTq+hjcGq5KxX
	j2BFDhqa4i8kKrAls1awD0RlMM9fyTnVZS2UJM/Nxxu/qJRKjbgTiQpwMHi5LE9E1ninMWgCgG4
	FrZOvvd5NBsgGQs0UDdqF9BwuHoF9tKPT18wN1/aCuOHqfRCXnVCe8f8CiRq+/d6WhDVpX/KaIi
	1Nnue8e5tncjOz0EVXE2ZOTfEHcAUxF7N/8VKwsnVbwv0YLZ3xAzOyxy9k+8Xi9PrHikYniO384
	RrRA8KbSK0+IPXiRuVBw8pwuKYc4Y0pUFDN1PTFGK3EaAtQg7ya2s=
X-Received: by 2002:a17:90a:d2c7:b0:3b9:8904:e355 with SMTP id 98e67ed59e1d1-3b9b3a8e645mr5346946a91.26.1797874033149;
        Mon, 21 Dec 2026 09:27:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9c8d51ac9sm1791569a91.4.2026.12.21.09.27.12
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1c04a487203so8458052c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874031; x=1798478831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OsJCy685KVwp+HcV2HNhR4USKkT8P6MDXqPDk2LZbH4=;
        b=UEOcbC+kt4tXCKo8UhBB8vjtO2kIL8jjL9AdpGEeo2HovgMRqODcxApChwhUgdEmp4
         6q57sT8C/yjFEFVVT17I8nwfazMW//cODDbyD0iPI9aEp2FW5s7xaoRtaWYLvzjZ0S3/
         1qCMRmMQPCRICFoGpkulmDiA8CVHisEaghvUY=
X-Forwarded-Encrypted: i=1; AL+hErHm25FXKE3eDeNTOfN7PgHrQ3DhHRflWFlHs7HDcMuyu/AgDIdZMxXoZM+A4CLeY9hRQI9ywNw=@vger.kernel.org
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c143d2edc0mr7561988c88.0.1797874031147;
        Mon, 21 Dec 2026 09:27:11 -0800 (PST)
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c143d2edc0mr7561951c88.0.1797874030477;
        Mon, 21 Dec 2026 09:27:10 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:27:09 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 12/12] scsi: megaraid_sas: validate host_device_list count before use as loop bound
Date: Tue, 22 Dec 2026 07:05:00 +0530
Message-ID: <20261222013500.1464892-13-sweeti.vandure@broadcom.com>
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

The host-device-list rescan loop uses a firmware-written count value
directly as a loop bound without byte-swapping it or checking it
against the buffer's actual capacity, so an out-of-range value drives
the loop past the end of the allocated list.

Byte-swap the count and reject the rescan if it exceeds the buffer's
capacity.

Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8499cc131387..2768395b88a6 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8905,6 +8905,7 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 	u16 pd_index = 0;
 	u16 ld_index = 0;
 	u16 channel = 0, id = 0;
+	u32 count;
 	struct Scsi_Host *host;
 	struct scsi_device *sdev1;
 	struct MR_HOST_DEVICE_LIST *targetid_list = NULL;
@@ -8914,7 +8915,23 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 
 	if (instance->enable_fw_dev_list) {
 		targetid_list = instance->host_device_list_buf;
-		for (i = 0; i < targetid_list->count; i++) {
+
+		/*
+		 * count is a firmware-written __le32 field in a DMA-coherent
+		 * buffer. Used raw as a loop bound it is never byte-swapped
+		 * and never checked against the buffer's actual capacity, so
+		 * a firmware-supplied out-of-range value drives the loop
+		 * below to read past host_device_list[].
+		 */
+		count = le32_to_cpu(targetid_list->count);
+		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
+			dev_warn(&instance->pdev->dev,
+				 "Invalid host_device_list count %u; skipping rescan\n",
+				 count);
+			return;
+		}
+
+		for (i = 0; i < count; i++) {
 			targetid_entry = &targetid_list->host_device_list[i];
 			if (targetid_entry->flags.u.bits.is_sys_pd) {
 				channel = le16_to_cpu(targetid_entry->target_id) /
