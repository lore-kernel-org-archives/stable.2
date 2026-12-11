Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014656;
	b=1CGRmu2mwESeZ2vVa/I1SyU1xVMW8aW6UWviwiAYuyeQ6GRdoWBRb+Jo4qVojj4A+EXI
	 Ei1uNpYd6ctmb0Ge0EPYB8nEb6NddOEfuTPr5mLUzG7yIfZv9T0nkYrcDErleNjueDXpq
	 bmHwlPD2vojrJlqiHtT9cqKIpRWFBxufgEl6ylmqLsjO8xcSOQ9nHK8viQdBujVUVGT/b
	 bpp246pv+eR9A6858v9SgdGB9/BwekNsSeUJcfhbakS8tbVndyDxlZwmRaoEd7gEA3+2t
	 XKCs7yWUrTccGcJ5PR5YaoN/1I+w2Ldaw0GLU8bv16D2cEFiG+YRb1AxXDqDhj4NTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aCluzJDEGasUXrG+eytsz6SRFWeCBQHd7B+06Njr6yM=;
	b=io2eZLpXsQAOgVDFwxpHrxMKoE7/JBlDCW13mfMlm77nCrmuNXLrvduFRC0mzN2lO9db
	 uiHgeBNB4ENAkv/rmLlGNpaIuZREkeuNh0IIwknScv5oRtTfeLuN5xMeE+Hsiz/6Q5sZ5
	 NaOyAph/3F+043swOZLUhK3Ye7kPi3KZyIvQCIdVv8lqG71KN8V/6ovuZ9bSWdaOP2I9I
	 xl5ZbeL189FJaxY7qXwrugQmXC+vb5zCuQ/n0bZ6gRFeBqZEtdwm3Md232nqU94FEAldD
	 heMmwvRhJ+p2ihVjeP3+JTMKwx/g6bCvL1HhrdhDSBOACv1P9FsXXCne4+7UZgvhRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD4Zt7fb;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D05606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 18:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD4Zt7fb
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2335678c88.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014655; x=1797619455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aCluzJDEGasUXrG+eytsz6SRFWeCBQHd7B+06Njr6yM=;
        b=BD4Zt7fb9B4T11HAMoOfyfJYgxRfsqaKyDFZeUmQfAGx6I+a3eu8XpFY4o7T9K4Ch7
         TdxnqpdcuJEjvtUHH2cRXhLoB9GGCN2QOyfLjO7hb/58Z1WwtACsaBXiYyHTQRYrbTqf
         N/cqsvbuSOHre7ZWQW3RgJGZmLgboq1DUDXyg8+g8MhY/3gnEfINP2L8l1YCAzEC4sKS
         OvBH3Vz1mr6MDEC6in3uQoSZoXGJhpVffYTYzDQ9YQ+GFTBEgj9ADNHRZVQFU8LopFCZ
         sA8Dm/BJNSXAIGbKMOsaLxwdTqWixDPPdGe3z4KB2WZu2j0fwomUdobkYymngkW8VKzu
         bIJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014655; x=1797619455;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aCluzJDEGasUXrG+eytsz6SRFWeCBQHd7B+06Njr6yM=;
        b=qupgpP20YnoDla4lt95thbVwegGhBNsLc6yf14TEEiwznUzkB3PlHeeBaHSxr1mcC9
         alo94lWgh1eiIv1/DR+Ign+GwSOEpXMMzIleQOEfNCPy6IZ0VAh9n8oKqrdXqtve8GPh
         jBXHEB7gsPw5+JqUkom24Bz9JCzz41mXW5xgzrIRkbfE+3RKdFmORjWEoLKSpygm9QCe
         Kt91hIlfmgj/gK5arK7A1q6KXUVK0AvMdlY9cCgTrvdk0AzEhzza5WOnjJmUl5PXwreJ
         Fh+hBZbR9MI4+qwsIV3a9lLZBD+rpjoWnxxFqIw0f/BtzXLpOJtlRWsOjKJ5RfWxsBYo
         VvIQ==
X-Gm-Message-State: APuU4Z9W7JuGPQO5RUjy6lR1AC2ILTrWs6A7M/1orvFnydijTBjPvMWL
	RnoHUCqR0w7u0rk/nHjN+5AtpNdpp99un6st2EzXgVrxCmvlvAIIajESt7lZXg==
X-Gm-Gg: AZFdTZfObGkjP+KwbhxKU1MWVfsCRbc+W/LQNucTTIYy22lFE5+MAMwqY1LtJxGLvBf
	cCgiQknOdGSZ2dU0/wATN/oxweSBBH3NpPjGzSSApdKpG+zwnsQDwocQVUPls6WaPKl44MnpuxD
	deY81F8lLq/FMkmQmUU8KXTWnnvx78grvwQT3nJhI/9Ymz6Hd/BAnHSHlTc0HvkVUgH4GCriydr
	aj4p4s1OzXPGrUTZFxBhTWJMg1io8fWMHO2pmvf0MHFYVlEYwza6SI7+leDQGs2iG+UjxuNfrkB
	dk1w05eU3cfX3D/6q7R4d0WuOtW99w32o1W1UxlvnTr0lel32IVCfrFNaUjrIWucWTCRUkvKT2z
	Ffa1/mc7iVu2zahjFuf7SM2MHit8Wcq/F4mZojQYg9RK7SW/Ho7sNl5C2FyGOmOrRXPwkUrfliv
	ox/QyJ2HIFiEN9A4ApOaQHMVgMyXCwAS2hK7nHDaCR9ar4o6L0vQlUsV8+W9BF2vMg9na8STfI7
	5FX9/THBP89YskXiSIowJsSxirLTbh+MuxitAqqt7EO/QCPIjH8z7AUR62ZKTvQaxPSTiohYJSI
	L66KSrROUDdxKg==
X-Received: by 2002:a05:701a:cc8b:20b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1b614d7c928mr2853516c88.13.1797014654827;
        Fri, 11 Dec 2026 10:44:14 -0800 (PST)
Received: from servicios.casa.lan ([2800:810:5e9:113::ae2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b620489401sm153835c88.3.2026.12.11.10.44.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:44:14 -0800 (PST)
From: =?UTF-8?q?Alfredo=20Pe=C3=B1a?= <arpena@gmail.com>
To: arpena@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH] media: siano: smsdvb-debugfs: use scnprintf() instead of sysfs_emit_at()
Date: Fri, 11 Dec 2026 15:44:00 -0300
Message-ID: <20261211184400.360632-1-arpena@gmail.com>
X-Mailer: git-send-email 2.53.0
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

smsdvb_print_*_stats() format the statistics into debug_data->stats_data,
a char[PAGE_SIZE] member of struct smsdvb_debugfs. That buffer sits behind
a kref and a spinlock, so it is not page aligned, and it is not a sysfs
attribute buffer either. sysfs_emit_at() requires a page-aligned buffer
and warns otherwise, so every statistics update from the tuner triggers:

  WARNING: fs/sysfs/file.c:785 at sysfs_emit_at+0x61/0xd0
  Call Trace:
   smsdvb_print_isdb_stats_ex+0x3c5/0x670 [smsdvb]
   smsdvb_update_isdbt_stats_ex+0x30/0x880 [smsdvb]
   smsdvb_onresponse+0x2cc/0x740 [smsdvb]
   smscore_onresponse+0x8f/0x530 [smsmdtv]
   smsusb_onresponse+0xae/0x1a0 [smsusb]

This floods the kernel log (more than 10000 matching lines in one boot
here) and taints the kernel.

Go back to scnprintf(buf + n, PAGE_SIZE - n, ...), which the file used
before the conversion. Wrapped lines are re-aligned and the few lines
that became longer than 100 columns are wrapped.

Tested on a Siano 187f:0600 ISDB-T USB tuner with Ubuntu 7.0.0-48-generic,
building this file out of tree against that kernel: two dvbv5-scan runs
gave no warnings and found the same services as the stock module. The
formatted debugfs output itself was not inspected, because kernel lockdown
prevents opening the stats file on that machine.

Fixes: 2f7d0c94396e ("media: siano: Convert to use sysfs_emit_at() API")
Cc: stable@vger.kernel.org
Signed-off-by: Alfredo Peña <arpena@gmail.com>
---
 drivers/media/common/siano/smsdvb-debugfs.c | 251 +++++++++++---------
 1 file changed, 134 insertions(+), 117 deletions(-)

diff --git a/drivers/media/common/siano/smsdvb-debugfs.c b/drivers/media/common/siano/smsdvb-debugfs.c
index c482777e1c60..7e4e819150aa 100644
--- a/drivers/media/common/siano/smsdvb-debugfs.c
+++ b/drivers/media/common/siano/smsdvb-debugfs.c
@@ -45,48 +45,52 @@ static void smsdvb_print_dvb_stats(struct smsdvb_debugfs *debug_data,
 
 	buf = debug_data->stats_data;
 
-	n += sysfs_emit_at(buf, n, "is_rf_locked = %d\n", p->is_rf_locked);
-	n += sysfs_emit_at(buf, n, "is_demod_locked = %d\n", p->is_demod_locked);
-	n += sysfs_emit_at(buf, n, "is_external_lna_on = %d\n", p->is_external_lna_on);
-	n += sysfs_emit_at(buf, n, "SNR = %d\n", p->SNR);
-	n += sysfs_emit_at(buf, n, "ber = %d\n", p->ber);
-	n += sysfs_emit_at(buf, n, "FIB_CRC = %d\n", p->FIB_CRC);
-	n += sysfs_emit_at(buf, n, "ts_per = %d\n", p->ts_per);
-	n += sysfs_emit_at(buf, n, "MFER = %d\n", p->MFER);
-	n += sysfs_emit_at(buf, n, "RSSI = %d\n", p->RSSI);
-	n += sysfs_emit_at(buf, n, "in_band_pwr = %d\n", p->in_band_pwr);
-	n += sysfs_emit_at(buf, n, "carrier_offset = %d\n", p->carrier_offset);
-	n += sysfs_emit_at(buf, n, "modem_state = %d\n", p->modem_state);
-	n += sysfs_emit_at(buf, n, "frequency = %d\n", p->frequency);
-	n += sysfs_emit_at(buf, n, "bandwidth = %d\n", p->bandwidth);
-	n += sysfs_emit_at(buf, n, "transmission_mode = %d\n", p->transmission_mode);
-	n += sysfs_emit_at(buf, n, "modem_state = %d\n", p->modem_state);
-	n += sysfs_emit_at(buf, n, "guard_interval = %d\n", p->guard_interval);
-	n += sysfs_emit_at(buf, n, "code_rate = %d\n", p->code_rate);
-	n += sysfs_emit_at(buf, n, "lp_code_rate = %d\n", p->lp_code_rate);
-	n += sysfs_emit_at(buf, n, "hierarchy = %d\n", p->hierarchy);
-	n += sysfs_emit_at(buf, n, "constellation = %d\n", p->constellation);
-	n += sysfs_emit_at(buf, n, "burst_size = %d\n", p->burst_size);
-	n += sysfs_emit_at(buf, n, "burst_duration = %d\n", p->burst_duration);
-	n += sysfs_emit_at(buf, n, "burst_cycle_time = %d\n", p->burst_cycle_time);
-	n += sysfs_emit_at(buf, n, "calc_burst_cycle_time = %d\n", p->calc_burst_cycle_time);
-	n += sysfs_emit_at(buf, n, "num_of_rows = %d\n", p->num_of_rows);
-	n += sysfs_emit_at(buf, n, "num_of_padd_cols = %d\n", p->num_of_padd_cols);
-	n += sysfs_emit_at(buf, n, "num_of_punct_cols = %d\n", p->num_of_punct_cols);
-	n += sysfs_emit_at(buf, n, "error_ts_packets = %d\n", p->error_ts_packets);
-	n += sysfs_emit_at(buf, n, "total_ts_packets = %d\n", p->total_ts_packets);
-	n += sysfs_emit_at(buf, n, "num_of_valid_mpe_tlbs = %d\n", p->num_of_valid_mpe_tlbs);
-	n += sysfs_emit_at(buf, n, "num_of_invalid_mpe_tlbs = %d\n", p->num_of_invalid_mpe_tlbs);
-	n += sysfs_emit_at(buf, n, "num_of_corrected_mpe_tlbs = %d\n",
-			   p->num_of_corrected_mpe_tlbs);
-	n += sysfs_emit_at(buf, n, "ber_error_count = %d\n", p->ber_error_count);
-	n += sysfs_emit_at(buf, n, "ber_bit_count = %d\n", p->ber_bit_count);
-	n += sysfs_emit_at(buf, n, "sms_to_host_tx_errors = %d\n", p->sms_to_host_tx_errors);
-	n += sysfs_emit_at(buf, n, "pre_ber = %d\n", p->pre_ber);
-	n += sysfs_emit_at(buf, n, "cell_id = %d\n", p->cell_id);
-	n += sysfs_emit_at(buf, n, "dvbh_srv_ind_hp = %d\n", p->dvbh_srv_ind_hp);
-	n += sysfs_emit_at(buf, n, "dvbh_srv_ind_lp = %d\n", p->dvbh_srv_ind_lp);
-	n += sysfs_emit_at(buf, n, "num_mpe_received = %d\n", p->num_mpe_received);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_rf_locked = %d\n", p->is_rf_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_demod_locked = %d\n", p->is_demod_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_external_lna_on = %d\n", p->is_external_lna_on);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "SNR = %d\n", p->SNR);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "ber = %d\n", p->ber);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "FIB_CRC = %d\n", p->FIB_CRC);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "ts_per = %d\n", p->ts_per);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "MFER = %d\n", p->MFER);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "RSSI = %d\n", p->RSSI);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "in_band_pwr = %d\n", p->in_band_pwr);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "carrier_offset = %d\n", p->carrier_offset);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "modem_state = %d\n", p->modem_state);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "frequency = %d\n", p->frequency);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "bandwidth = %d\n", p->bandwidth);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "transmission_mode = %d\n", p->transmission_mode);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "modem_state = %d\n", p->modem_state);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "guard_interval = %d\n", p->guard_interval);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "code_rate = %d\n", p->code_rate);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "lp_code_rate = %d\n", p->lp_code_rate);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "hierarchy = %d\n", p->hierarchy);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "constellation = %d\n", p->constellation);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "burst_size = %d\n", p->burst_size);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "burst_duration = %d\n", p->burst_duration);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "burst_cycle_time = %d\n", p->burst_cycle_time);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "calc_burst_cycle_time = %d\n",
+		       p->calc_burst_cycle_time);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_rows = %d\n", p->num_of_rows);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_padd_cols = %d\n", p->num_of_padd_cols);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_punct_cols = %d\n", p->num_of_punct_cols);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "error_ts_packets = %d\n", p->error_ts_packets);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "total_ts_packets = %d\n", p->total_ts_packets);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_valid_mpe_tlbs = %d\n",
+		       p->num_of_valid_mpe_tlbs);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_invalid_mpe_tlbs = %d\n",
+		       p->num_of_invalid_mpe_tlbs);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_corrected_mpe_tlbs = %d\n",
+		       p->num_of_corrected_mpe_tlbs);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "ber_error_count = %d\n", p->ber_error_count);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "ber_bit_count = %d\n", p->ber_bit_count);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "sms_to_host_tx_errors = %d\n",
+		       p->sms_to_host_tx_errors);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "pre_ber = %d\n", p->pre_ber);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "cell_id = %d\n", p->cell_id);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "dvbh_srv_ind_hp = %d\n", p->dvbh_srv_ind_hp);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "dvbh_srv_ind_lp = %d\n", p->dvbh_srv_ind_lp);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_mpe_received = %d\n", p->num_mpe_received);
 
 	debug_data->stats_count = n;
 	spin_unlock(&debug_data->lock);
@@ -107,49 +111,56 @@ static void smsdvb_print_isdb_stats(struct smsdvb_debugfs *debug_data,
 
 	buf = debug_data->stats_data;
 
-	n += sysfs_emit_at(buf, n, "statistics_type = %d\t", p->statistics_type);
-	n += sysfs_emit_at(buf, n, "full_size = %d\n", p->full_size);
-
-	n += sysfs_emit_at(buf, n, "is_rf_locked = %d\t\t", p->is_rf_locked);
-	n += sysfs_emit_at(buf, n, "is_demod_locked = %d\t", p->is_demod_locked);
-	n += sysfs_emit_at(buf, n, "is_external_lna_on = %d\n", p->is_external_lna_on);
-	n += sysfs_emit_at(buf, n, "SNR = %d dB\t\t", p->SNR);
-	n += sysfs_emit_at(buf, n, "RSSI = %d dBm\t\t", p->RSSI);
-	n += sysfs_emit_at(buf, n, "in_band_pwr = %d dBm\n", p->in_band_pwr);
-	n += sysfs_emit_at(buf, n, "carrier_offset = %d\t", p->carrier_offset);
-	n += sysfs_emit_at(buf, n, "bandwidth = %d\t\t", p->bandwidth);
-	n += sysfs_emit_at(buf, n, "frequency = %d Hz\n", p->frequency);
-	n += sysfs_emit_at(buf, n, "transmission_mode = %d\t", p->transmission_mode);
-	n += sysfs_emit_at(buf, n, "modem_state = %d\t\t", p->modem_state);
-	n += sysfs_emit_at(buf, n, "guard_interval = %d\n", p->guard_interval);
-	n += sysfs_emit_at(buf, n, "system_type = %d\t\t", p->system_type);
-	n += sysfs_emit_at(buf, n, "partial_reception = %d\t", p->partial_reception);
-	n += sysfs_emit_at(buf, n, "num_of_layers = %d\n", p->num_of_layers);
-	n += sysfs_emit_at(buf, n, "sms_to_host_tx_errors = %d\n", p->sms_to_host_tx_errors);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "statistics_type = %d\t", p->statistics_type);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "full_size = %d\n", p->full_size);
+
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_rf_locked = %d\t\t", p->is_rf_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_demod_locked = %d\t", p->is_demod_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_external_lna_on = %d\n", p->is_external_lna_on);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "SNR = %d dB\t\t", p->SNR);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "RSSI = %d dBm\t\t", p->RSSI);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "in_band_pwr = %d dBm\n", p->in_band_pwr);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "carrier_offset = %d\t", p->carrier_offset);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "bandwidth = %d\t\t", p->bandwidth);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "frequency = %d Hz\n", p->frequency);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "transmission_mode = %d\t", p->transmission_mode);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "modem_state = %d\t\t", p->modem_state);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "guard_interval = %d\n", p->guard_interval);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "system_type = %d\t\t", p->system_type);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "partial_reception = %d\t", p->partial_reception);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_layers = %d\n", p->num_of_layers);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "sms_to_host_tx_errors = %d\n",
+		       p->sms_to_host_tx_errors);
 
 	for (i = 0; i < 3; i++) {
 		if (p->layer_info[i].number_of_segments < 1 ||
 		    p->layer_info[i].number_of_segments > 13)
 			continue;
 
-		n += sysfs_emit_at(buf, n, "\nLayer %d\n", i);
-		n += sysfs_emit_at(buf, n, "\tcode_rate = %d\t", p->layer_info[i].code_rate);
-		n += sysfs_emit_at(buf, n, "constellation = %d\n", p->layer_info[i].constellation);
-		n += sysfs_emit_at(buf, n, "\tber = %-5d\t", p->layer_info[i].ber);
-		n += sysfs_emit_at(buf, n, "\tber_error_count = %-5d\t",
-				   p->layer_info[i].ber_error_count);
-		n += sysfs_emit_at(buf, n, "ber_bit_count = %-5d\n",
-				   p->layer_info[i].ber_bit_count);
-		n += sysfs_emit_at(buf, n, "\tpre_ber = %-5d\t", p->layer_info[i].pre_ber);
-		n += sysfs_emit_at(buf, n, "\tts_per = %-5d\n", p->layer_info[i].ts_per);
-		n += sysfs_emit_at(buf, n, "\terror_ts_packets = %-5d\t",
-				   p->layer_info[i].error_ts_packets);
-		n += sysfs_emit_at(buf, n, "total_ts_packets = %-5d\t",
-				   p->layer_info[i].total_ts_packets);
-		n += sysfs_emit_at(buf, n, "ti_ldepth_i = %d\n", p->layer_info[i].ti_ldepth_i);
-		n += sysfs_emit_at(buf, n, "\tnumber_of_segments = %d\t",
-				   p->layer_info[i].number_of_segments);
-		n += sysfs_emit_at(buf, n, "tmcc_errors = %d\n", p->layer_info[i].tmcc_errors);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\nLayer %d\n", i);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tcode_rate = %d\t",
+			       p->layer_info[i].code_rate);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "constellation = %d\n",
+			       p->layer_info[i].constellation);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tber = %-5d\t", p->layer_info[i].ber);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tber_error_count = %-5d\t",
+			       p->layer_info[i].ber_error_count);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "ber_bit_count = %-5d\n",
+			       p->layer_info[i].ber_bit_count);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tpre_ber = %-5d\t",
+			       p->layer_info[i].pre_ber);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tts_per = %-5d\n",
+			       p->layer_info[i].ts_per);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\terror_ts_packets = %-5d\t",
+			       p->layer_info[i].error_ts_packets);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "total_ts_packets = %-5d\t",
+			       p->layer_info[i].total_ts_packets);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "ti_ldepth_i = %d\n",
+			       p->layer_info[i].ti_ldepth_i);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tnumber_of_segments = %d\t",
+			       p->layer_info[i].number_of_segments);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "tmcc_errors = %d\n",
+			       p->layer_info[i].tmcc_errors);
 	}
 
 	debug_data->stats_count = n;
@@ -171,50 +182,56 @@ static void smsdvb_print_isdb_stats_ex(struct smsdvb_debugfs *debug_data,
 
 	buf = debug_data->stats_data;
 
-	n += sysfs_emit_at(buf, n, "statistics_type = %d\t", p->statistics_type);
-	n += sysfs_emit_at(buf, n, "full_size = %d\n", p->full_size);
-
-	n += sysfs_emit_at(buf, n, "is_rf_locked = %d\t\t", p->is_rf_locked);
-	n += sysfs_emit_at(buf, n, "is_demod_locked = %d\t", p->is_demod_locked);
-	n += sysfs_emit_at(buf, n, "is_external_lna_on = %d\n", p->is_external_lna_on);
-	n += sysfs_emit_at(buf, n, "SNR = %d dB\t\t", p->SNR);
-	n += sysfs_emit_at(buf, n, "RSSI = %d dBm\t\t", p->RSSI);
-	n += sysfs_emit_at(buf, n, "in_band_pwr = %d dBm\n", p->in_band_pwr);
-	n += sysfs_emit_at(buf, n, "carrier_offset = %d\t", p->carrier_offset);
-	n += sysfs_emit_at(buf, n, "bandwidth = %d\t\t", p->bandwidth);
-	n += sysfs_emit_at(buf, n, "frequency = %d Hz\n", p->frequency);
-	n += sysfs_emit_at(buf, n, "transmission_mode = %d\t", p->transmission_mode);
-	n += sysfs_emit_at(buf, n, "modem_state = %d\t\t", p->modem_state);
-	n += sysfs_emit_at(buf, n, "guard_interval = %d\n", p->guard_interval);
-	n += sysfs_emit_at(buf, n, "system_type = %d\t\t", p->system_type);
-	n += sysfs_emit_at(buf, n, "partial_reception = %d\t", p->partial_reception);
-	n += sysfs_emit_at(buf, n, "num_of_layers = %d\n", p->num_of_layers);
-	n += sysfs_emit_at(buf, n, "segment_number = %d\t", p->segment_number);
-	n += sysfs_emit_at(buf, n, "tune_bw = %d\n", p->tune_bw);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "statistics_type = %d\t", p->statistics_type);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "full_size = %d\n", p->full_size);
+
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_rf_locked = %d\t\t", p->is_rf_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_demod_locked = %d\t", p->is_demod_locked);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "is_external_lna_on = %d\n", p->is_external_lna_on);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "SNR = %d dB\t\t", p->SNR);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "RSSI = %d dBm\t\t", p->RSSI);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "in_band_pwr = %d dBm\n", p->in_band_pwr);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "carrier_offset = %d\t", p->carrier_offset);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "bandwidth = %d\t\t", p->bandwidth);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "frequency = %d Hz\n", p->frequency);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "transmission_mode = %d\t", p->transmission_mode);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "modem_state = %d\t\t", p->modem_state);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "guard_interval = %d\n", p->guard_interval);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "system_type = %d\t\t", p->system_type);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "partial_reception = %d\t", p->partial_reception);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "num_of_layers = %d\n", p->num_of_layers);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "segment_number = %d\t", p->segment_number);
+	n += scnprintf(buf + n, PAGE_SIZE - n, "tune_bw = %d\n", p->tune_bw);
 
 	for (i = 0; i < 3; i++) {
 		if (p->layer_info[i].number_of_segments < 1 ||
 		    p->layer_info[i].number_of_segments > 13)
 			continue;
 
-		n += sysfs_emit_at(buf, n, "\nLayer %d\n", i);
-		n += sysfs_emit_at(buf, n, "\tcode_rate = %d\t", p->layer_info[i].code_rate);
-		n += sysfs_emit_at(buf, n, "constellation = %d\n", p->layer_info[i].constellation);
-		n += sysfs_emit_at(buf, n, "\tber = %-5d\t", p->layer_info[i].ber);
-		n += sysfs_emit_at(buf, n, "\tber_error_count = %-5d\t",
-				   p->layer_info[i].ber_error_count);
-		n += sysfs_emit_at(buf, n, "ber_bit_count = %-5d\n",
-				   p->layer_info[i].ber_bit_count);
-		n += sysfs_emit_at(buf, n, "\tpre_ber = %-5d\t", p->layer_info[i].pre_ber);
-		n += sysfs_emit_at(buf, n, "\tts_per = %-5d\n", p->layer_info[i].ts_per);
-		n += sysfs_emit_at(buf, n, "\terror_ts_packets = %-5d\t",
-				   p->layer_info[i].error_ts_packets);
-		n += sysfs_emit_at(buf, n, "total_ts_packets = %-5d\t",
-				   p->layer_info[i].total_ts_packets);
-		n += sysfs_emit_at(buf, n, "ti_ldepth_i = %d\n", p->layer_info[i].ti_ldepth_i);
-		n += sysfs_emit_at(buf, n, "\tnumber_of_segments = %d\t",
-				   p->layer_info[i].number_of_segments);
-		n += sysfs_emit_at(buf, n, "tmcc_errors = %d\n", p->layer_info[i].tmcc_errors);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\nLayer %d\n", i);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tcode_rate = %d\t",
+			       p->layer_info[i].code_rate);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "constellation = %d\n",
+			       p->layer_info[i].constellation);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tber = %-5d\t", p->layer_info[i].ber);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tber_error_count = %-5d\t",
+			       p->layer_info[i].ber_error_count);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "ber_bit_count = %-5d\n",
+			       p->layer_info[i].ber_bit_count);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tpre_ber = %-5d\t",
+			       p->layer_info[i].pre_ber);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tts_per = %-5d\n",
+			       p->layer_info[i].ts_per);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\terror_ts_packets = %-5d\t",
+			       p->layer_info[i].error_ts_packets);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "total_ts_packets = %-5d\t",
+			       p->layer_info[i].total_ts_packets);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "ti_ldepth_i = %d\n",
+			       p->layer_info[i].ti_ldepth_i);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "\tnumber_of_segments = %d\t",
+			       p->layer_info[i].number_of_segments);
+		n += scnprintf(buf + n, PAGE_SIZE - n, "tmcc_errors = %d\n",
+			       p->layer_info[i].tmcc_errors);
 	}
 
 
-- 
2.53.0

