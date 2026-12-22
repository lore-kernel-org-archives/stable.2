Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958337;
	b=xy6HGviaRt83QjsdaB5jgFi8CUGydj+2DOHmMBiU76Dl7zfIoHrSup3kqstwRF4z7gAs
	 hHHcUik3AtknDbIyp96mjg3ihIaTmt0A93hc51uWkN1LKMn0vP4s9h0uRSSihA64J0JNy
	 h6/hHOqPN+loodtxroq8QQ/2iMP1LEa4OeGlin1y+4dyk3jvNh/bK381rqikjVQyoZvXb
	 5dHbpmpNkUu68cMbstKwwQL90inO8KLTLaEsYGIj/sUfPqQupOyf2JzNgMg2jbN2z8Vfw
	 Isk0Snt/Q9LpkzGKPVbMeVdn0VC6EQEh9OSdZwp89q7u5sIEOqWDvH+trz7cRQ3Bc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
	b=VSLx8BuBnmfmVJqq9GD6F30T7s1afyBKH7U/M8fOihVb/Ny5U2/vBTrb8gXFTiMqrmOP
	 9ciie0McQOQC7vWctamE4I8PLmqza/gsyPfZfXcHOBIIXxx9vLiGgvaIIC3nFb8PQVgCE
	 J8yR//ErddCqNb6Qol3YObnDR+FQCaGPZ4wnE4USdaHIlHsxrKby1skYYvTOJY2lQqnrh
	 MS+NBV0qZreWQLcBtYCWCoQLksNkK5+A4elh1O8zozDQWta3ZWuWUDW+zGKjtR7/fIqQm
	 TTrtzjvsmoIz7aoqQ/i2ovEZxhJeJ9NQWSJQWzF8/vCyfdJoCQxEneHJ3Q9Coj75Ssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767A1606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vz+P6x3y
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so652997a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958337; x=1798563137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=vz+P6x3yUYo+Tc07vwFWJrYobfNtIY4JOwmbnXnjM/arjBy3m5/e6pMoRYpDghx+0u
         LFQ1t0lbDzmyi5iD9j0dQrNcq2AdYadMh24OxHOHVFCf2BKvp/BpxAjPkXqj8lzUqZzw
         cFarHJ+N2Q71kKVrbc/QmtqhNdrhx69NAtEZ2cw0VOhFtICtHwvWCHnf74PFIHoAgURI
         P1zC8uPmYXNsOc19ED3tdLDraq2KIpArwVqePEz54eHuYdy9iVGs8tUG+BgqpFR4WisG
         1MwXCnEjOud2fFCIx5p5ciLxy1B5FdpD6p0j5wnR7sHoWFX73v1PshorxDpPhUWophkc
         stMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958337; x=1798563137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgrxTVtuvSeE9X9uQO7/m+dyQ09ovDW+GYvsd1Vii/c=;
        b=tN1Q6aHpq8CEqJIwSzCsbfVQfYarGjEgbCE5OB+EWdBTXNiuNHRVRIIFTU069/5PwN
         Nd8cz4dbyAjlwpRQmOqj5NlPBDOk89uo7LmAPXm5C7hSTiOOycEcF4yZlA0nTCe8ptY/
         fypQhpP1gbz5Y2i/MeM6Ybl5Rln/ASPeiXHPXVQT3k6Hb0qbv/IUWfaWuN1PrYYxgk9C
         glksEhpNnV7T3l8aplAMz2QATwE5wVKBLPVlavm/N1RUTdA8eWdLnCdkcGHa0z5u/Udh
         crPkdsLB5mvGgpxa2/G2PM+gcqtm225U0z+HiLtwaxAK2ctDC/KsXaEiNFyy+QOXA4TC
         p0aQ==
X-Forwarded-Encrypted: i=1; AL+hErFQ38Bm03bbQpaw61ILq1T2sYB5OpSHOofcgHxXyTi9jYci3HgrktI1FFT6GHSL0gdOXLXGryc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHEP8oPD1Buq/xwii0l6MxuNfv9KLpYye4Rxh3PK/ZCjoih9MA
	s/kQbwTzwddVMzIzB+DJrD7ufWOP8oV5MK9plWK48wGiUpCRaowxyYM5
X-Gm-Gg: AZFdTZcMcKM7XdDeG0lzLcNJJmtSFhomVwvOFXZL/AqTJBRXLNNQYBtxrbcSr3p3N1N
	SH9dPbHmXxKYuxt5j+qPDzWAXU/C7TH6hErcLGOYk2z3/pd9CD2A6QcPfF/WB/xc+MhZ9K4fFgb
	m5UTYSc0TtyEF5XwWOKBAnf33YZYy76Ybu/4GU3zXXazQUyvD5JghoRQjCloN0Vk79x7jkWuZV6
	a5VMhufLIKyNOSyxgKuxYMCmGhv4WNQ+Asz3nuAyQkBemmLxdhI+0KfkgLjoRJAmH7QKBTTUkX9
	AVjJxh/HLnyZNV4yofWE+IIr/IAXX2/jJlUwGVDnIa69iqObRVZLQZVONPlQtBbjWozIiXS93eC
	PwPfa61K8cDzhmNYcOLrcQj0S2E2znftS7SWT8dZbIwZiiuuY6SbztrHNFjgTlaISVjF8PIYSFI
	ek7tJG+SBM5UBrB+bJf3Wi7ScFzv5CKiLZA7JA78JJmOvtrBN+UzuELe2yHRhQ6Lp9BrWM9oky7
	9ZRSwC+ASBayLZrdMZXhaOyQSKvn5Hy2ZKTZjxDAiGrDGSlEs1eRoEdl+A8Z3ZabstHsnVcl1+f
	M/6sWwYnp4mrEbAZPu/bO2LS+X0JqRC8OxR4EjLeQP4XQ5GJyf21+0hB7yJ5Cfzr53Wn8KFK5LN
	HqwOAC6DlKLd9ZESJ
X-Received: by 2002:a05:6a20:7344:b0:42e:d66b:b1dd with SMTP id adf61e73a8af0-430dce38d75mr2760463637.18.1797958336858;
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:16 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 4/4] platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and kek_store()
Date: Tue, 22 Dec 2026 22:20:40 +0530
Message-ID: <20261222165040.276740-5-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

sk_store() and kek_store() keep a temporary copy of the key in a global
pointer, but nothing stops two writes from running at the same time. So
one write can free the key while the other is still reading it, and a key
can also be leaked.

Each copy is only needed during one write, so keep it in a local variable
and drop the global pointers. For a single write, the data sent to the
BIOS is the same.

Fixes: b2715aa2e135 ("platform/x86: hp-bioscfg: spmobj-attributes")
Cc: stable@vger.kernel.org
Reported-by: Zhenwen Liang <zhenwenliang@google.com>
Closes: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 --
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 33 +++++--------------
 2 files changed, 8 insertions(+), 27 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
index 8a3e21c7d483..d6251bb739bb 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.h
@@ -196,8 +196,6 @@ struct password_data {
 struct secure_platform_data {
 	struct kobject *attr_name_kobj;
 	u8 attribute_name[MAX_BUFF_SIZE];
-	u8 *endorsement_key;
-	u8 *signing_key;
 	u8 *auth_token;
 	bool is_enabled;
 	u32 mechanism;
diff --git a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
index 09d92369a056..7d5274e518e9 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/spmobj-attributes.c
@@ -237,14 +237,14 @@ static ssize_t sk_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.signing_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.signing_key)
+	u8 *signing_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!signing_key)
 		return -ENOMEM;
 
 	/* submit signing key payload */
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_SK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.signing_key,
+				   signing_key,
 				   length, 0);
 
 	if (!ret) {
@@ -252,9 +252,6 @@ static ssize_t sk_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -272,15 +269,13 @@ static ssize_t kek_store(struct kobject *kobj,
 		length--;
 
 	/* allocate space and copy current signing key */
-	bioscfg_drv.spm_data.endorsement_key = kmemdup(buf, length, GFP_KERNEL);
-	if (!bioscfg_drv.spm_data.endorsement_key) {
-		ret = -ENOMEM;
-		goto exit_kek;
-	}
+	u8 *endorsement_key __free(kfree) = kmemdup(buf, length, GFP_KERNEL);
+	if (!endorsement_key)
+		return -ENOMEM;
 
 	ret = hp_wmi_perform_query(HPWMI_SECUREPLATFORM_SET_KEK,
 				   HPWMI_SECUREPLATFORM,
-				   (void *)bioscfg_drv.spm_data.endorsement_key,
+				   endorsement_key,
 				   length, 0);
 
 	if (!ret) {
@@ -288,10 +283,6 @@ static ssize_t kek_store(struct kobject *kobj,
 		hp_set_reboot_and_signal_event();
 	}
 
-exit_kek:
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
 	return ret ? ret : count;
 }
 
@@ -347,13 +338,7 @@ static const struct attribute_group secure_platform_attr_group = {
 
 void hp_exit_secure_platform_attributes(void)
 {
-	/* remove secure platform sysfs entry and free key data*/
-
-	kfree(bioscfg_drv.spm_data.endorsement_key);
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-
-	kfree(bioscfg_drv.spm_data.signing_key);
-	bioscfg_drv.spm_data.signing_key = NULL;
+	/* remove secure platform sysfs entry */
 
 	if (bioscfg_drv.spm_data.attr_name_kobj)
 		sysfs_remove_group(bioscfg_drv.spm_data.attr_name_kobj,
@@ -376,8 +361,6 @@ int hp_populate_secure_platform_data(struct kobject *attr_name_kobj)
 	bioscfg_drv.pending_reboot = false;
 	update_spm_state();
 
-	bioscfg_drv.spm_data.endorsement_key = NULL;
-	bioscfg_drv.spm_data.signing_key = NULL;
 	bioscfg_drv.spm_data.auth_token = NULL;
 
 	ret = sysfs_create_group(attr_name_kobj, &secure_platform_attr_group);
-- 
2.56.1

