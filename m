Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874007;
	b=19ZWMPHSqYn2SG2nnQqJjVL6lV/95lQW/yWbHD9ojCsjjYGZYDV9FQB3GC8DiaS5zwsq
	 PRy5Yw3vAm8AL6/OuewDMPujdFvftI7L9nM7h0vZDuYzhFLqTaY2E7dhFYaRySJEt3Kl/
	 Zf42XGcHuC+lf7qaxUNBpngzEIquiYo9E5dwTByzD+9z5k1zdynKOyaftgKrjuZBdrTB0
	 FNHzobJDMo55QfhKuXbPj1nX/SqMqmRW9XCegMb+lX6CjV808WnZYaATQmHPFR7wAIlP0
	 DJu/TUaj4KO/P501fUkUZRAzJt+xmZbiuULPObPXzHfVuCMTIhwO3oFika27+bbuAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874007;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
	b=Vo4FEFlXtaJKEk4A94Vv2TTkVcuUtBwSGY7ucWi5DwpCGWEgqi40TKlATz2Ufkf8gTdA
	 /OKNgq8fZFKVwVeS4xvNYvOfDkgq+mrOFjwrW/KX7zOKlLbaeU6zjPbEWXoEGjHYU+nCS
	 iHk7lPa4sVHrvV29B0+eYrad8fAZnk5+nlGSMceBjYO6pyvcMxznRSsCHECL3ghdB2x7U
	 lzcQz6iH/V+1mXbCt2oQxyq57X0n2ugXBe931pUm3In16vO4/chtaOPRDNrT8Jojit5/T
	 a0nW5tl/+YL4/z6uxtclPVx92zy9cB5ApXF0DzLKdTE8K1H/bRKjf9tr9UcaOPCQe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dZlOHwJc;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9B460D70CD
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB9B460D70CD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dZlOHwJc
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-9a3703e7e96so670723241.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874006; x=1798478806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
        b=WdqUXWs+dUOdRNwTf87fL2BYxK3ztU+FQTsP6xfoyFRsZFTknbWiyhRTOkU9uOGJJ/
         ZAY5GqbPUsx3Hza82sd9MVYKrsMf5GoiYba0iLx+tEczeWmzqNzIRjS7XorL0YZCcq6p
         J9FLDl+64LvEJc1n4sSs0SZp7+6Vn0ubMPCjFBHb7MWKsEGys4YTsQWIYV2IHCk6pETQ
         ErwCpFdd18/griiVfzJAePz0rkS62vV+CKs0HxQkKgnPXoOvvkgvFmfY0yIpOHbqtSTg
         gtCs2FIixT/22Q59V1/LTahSPRC/96kxTFHBAoHGuHDmb1HyObYqqUZ3l2KUCn3Nn5GV
         o1Rw==
X-Forwarded-Encrypted: i=1; AL+hErF5NJn8+8pwdbt+g/y21+/R0Y7D4PX5n1dY7P+3iq7FKtFBcAWWp5DsnAPyC5E13UiXmp3jIio=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaUazWUdi7GqZyX3sHs9YthlkhTXWlso4LduQ5SYD7WMbTAg4+
	067lFrIN7s0mlReGAt3RIROn6GH1pwOJr0Xza3hbikRQjv2aBhQKRU67eSXeNVZjXEGbX5CdcwK
	XmwljR+r5wwRDLuQ6Nzk/lKYgJIXp3ylZwSFfFFRF5sPQVarTrv8gdyjnEaG9Izuwx/Wc0lg9y0
	Tsn9JzASn+zv6DhZCuoDMyupZ8C2Gq3ElW9OjJmp7HgaO/cPCSDL2c0GIFpC+QOARCf8/hfjGRO
	QJ3kgRjOQj2EA==
X-Gm-Gg: AZFdTZdnrH+INbUYH4w+lBYpdcgJcMFLGRxYIiRZibdp3XwQr+t4kn9l3YxeQVFkWdi
	4TmFCBSE0KjPiaedDDejVgRAkGswHskC7O4CJ18DH75UKhQ7sWM7dwqycb8KHcjeI4KXXVendeJ
	MmD8kdPqjvsl9zaNwi506ap5Gjb7ZZXSq+RhTTW7LzLdDmdGF+zVHmjxE8t7MKFwbGUobJN2tY4
	AXvKomoUdAhEjACWM7Z5Nq3T3nmzHp+SFS/ZJDMpUZNG4tv5nFoc56iQkk9bjwIGQeOexGLbYiG
	j0tywmvrZn5WzdzIFouuk5NJzoVQqHwRbgXmCHwFtxyzOMj57FvvR8SW0Oq2ViM3ZuyhKz2/XnG
	kaeZmijpZSld8XZ8Ejvf3+CSgOODUWdupwLZDaJZqfj+8hWnce910+lqij98d8I7xWiBlsSbPiG
	xO0B0Iy+DzisaaMh/Euvano3oU47diyhH6P0i98nhfhb5Jhar2ZxM=
X-Received: by 2002:a05:6102:4193:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7dd9093c58amr3037482137.31.1797874005747;
        Mon, 21 Dec 2026 09:26:45 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-9246ef32fa2sm884026d6.37.2026.12.21.09.26.45
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:45 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b608b74904so4368433c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874004; x=1798478804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMZiaot+ASrGBe/HOmefIxOAHwIziUzpqwSXw9Jqr6Y=;
        b=dZlOHwJcZHLW0wWNKPoqQ78ClY6djHttJJigVK+HUwh0XolDelcGCpQ35Y/MeSn3nU
         FUHZ6N6fRNry0rQooDBTT/P3Js/1LQH6NwOj1rUG74qQoOCCvw5aS5a6I8Ce7EN9C+0Q
         FDn3x5tlnb5kwkZfnL+zNayhMIGQx4pQFsSvs=
X-Forwarded-Encrypted: i=1; AL+hErEtDvIwr1QeSDTtCnmw77j6d9oCNQfOb8PpQ0aSW9LjQZ52Nh4AV+yjqCe5t9ys3i0VW29lvqg=@vger.kernel.org
X-Received: by 2002:a05:701a:6956:10b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1c1502dc597mr6875559c88.24.1797874004447;
        Mon, 21 Dec 2026 09:26:44 -0800 (PST)
X-Received: by 2002:a05:701a:6956:10b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1c1502dc597mr6875523c88.24.1797874003807;
        Mon, 21 Dec 2026 09:26:43 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:43 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 07/12] scsi: megaraid_sas: fix memory leak of aen_event on cancelled hotplug work
Date: Tue, 22 Dec 2026 07:04:55 +0530
Message-ID: <20261222013500.1464892-8-sweeti.vandure@broadcom.com>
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

A pending hotplug event is cancelled on suspend/detach, but the event
is only freed by the work function itself, which never runs if the
cancel succeeds. This leaks the event.

Free it when the cancel actually stops the pending work.

Fixes: 7e8a75f4dfbf ("[SCSI] megaraid_sas: Add the support for updating the OS after adding/removing the devices from FW")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 387eabe875a1..ffc7933ba65e 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7799,8 +7799,10 @@ megasas_suspend(struct device *dev)
 	/* cancel the delayed work if this work still in queue */
 	if (instance->ev != NULL) {
 		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
+
 		instance->ev = NULL;
+		if (cancel_delayed_work_sync(&ev->hotplug_work))
+			kfree(ev);
 	}
 
 	tasklet_kill(&instance->isr_tasklet);
@@ -8038,8 +8040,10 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	/* cancel the delayed work if this work still in queue*/
 	if (instance->ev != NULL) {
 		struct megasas_aen_event *ev = instance->ev;
-		cancel_delayed_work_sync(&ev->hotplug_work);
+
 		instance->ev = NULL;
+		if (cancel_delayed_work_sync(&ev->hotplug_work))
+			kfree(ev);
 	}
 
 	/* cancel all wait events */
