Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388639;
	b=yMG/Ktlax5NwxaPHhzbI9z91Y1th7NO80r1Xvwg2/+BLpi60ZAggODnxUhsuezEaTWvr
	 8ocIaxh5SkCATtOiSJLgUfpxQgWKC8NrEJGAPci8OzRJBEIrS6CKrQIcDiPaJvSRzjSkE
	 Y84DAvmgTns6L92Glo1ByYfTtNtmnnwM3vMGY6t4gz9wFmph7BwuflRY/rBZMeaodz72G
	 CD4JIjduQtRMGXtm6bsWNoi7QOKcDEZPth/0ZeU08zN9ZHalJfnmSR6P3AKGknjajRY53
	 odG8mdbC8x/zyQx+xI4uvWbqoHGB9K0Tl/wxeXaCzyLU5vZajMV4FXyjxvMNrnjUXiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
	b=KozJDSNUiSxGm6HPesmOMwca98WJ5snXVix5+zrHbBdPUwviuwZUcJHm8JmWyLLuDKaF
	 MRsWDAe4+APjGH2hRR412H5Uz9ff4n1z6Hzc8tNQ4ZxHa7eGFgCi2UCmlIiSwtPl3OIeO
	 gZSn35cSILOs/ItrwZ8LXplAjXicdfhDpYwW9E6MSuWNKEtjlZdzzV+Aac1srSvAlzhZ3
	 0Jn2mfL5Vwy3Rgp5mNIUH47O1BYSagn+dXEbYOJIgFYtZ3tDZj4ruHECXJv2HswzF6ubG
	 0ZqCpHvTL0pU6UJiIEPYeiZQcURIK9zhHUWj0nKs7h1rKl+cuEu1QCl+PJ4bo+YiYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9mnjkej;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4B7606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D4B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t9mnjkej
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so1161750a91.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 04:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388639; x=1796993439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
        b=t9mnjkejhbG1Ia3pOpEAaAXb16AZ6EqzVt6u3DOXuAkn+cDbHygZiA9IK5I7RTTUZg
         ACptcjXac6XDMwd0EmWhx9a7UuB+2HyOWOWKeoD+fsF1y7BQIIu6DedbA26hbruemlep
         Smx6Kxh5X+mduW46UfjoFOpJ66/WUAKCcbn/oc4ilFq+cvIhwfWNJ1OAgLSIGpwYDaOZ
         /GVfny7Mngbvn8ssYODKp8/sTSZXYo9PWiyI9l+VYIxvvowy9wd76LAddFTyWTG7GueD
         YtYCF+QVFaSgTMq7jTzJJ+Lej8+ilxCkgSPxldjzyKB+Xs3+76Fpbv1vff5wKlnU/7ro
         d8Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388639; x=1796993439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NZuKQhGQ2qX74dTM1uWkAu9VcNSuIEwr5AVI+j2zc7M=;
        b=z8/qbZ3T0s5cQqmsuqaTPiEFgdZtrfIag2RvUetdxAplVIo9MzwFNNLPHqBbk0AkRJ
         zGgUTr3rWogZpPvyp8RDMT5C6r4A6WE60UTOR/jwM813FhgdaF1tGbaIZBDBGDGtOHMx
         GtK3HntrunPkh5p698W2kLtjbTeJyeFrqVe5sLf0ZJg87I0y8zzZPmluomVSdYKNivLq
         Tc+Lf7b3Vy0VpuCV8N70beUh/MstwjpyJZJuN05m4YV3MVlhto5Fs5ElBVQqGYx3577z
         Xd1yA+WuA8I4NqIaP66wCQzDfMfnagIEclWNO9/dxkxfZ77ieK2Cel0M3AWWk1gpGrlE
         dwuQ==
X-Forwarded-Encrypted: i=1; AL+hErFl49myns0DT3e25/cYpz0YpaXlC9noPuU/Qa0cXe2UolGHhl9YSU/V65nj00O19jdn4nPLvpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdj6FOolwyJ6TyCaShKapIKT6Xrh21TISvDuY+67gv9N+Htq+y
	KmZpWRyYVkrM7hwtFMM+skrVGSnH3VPOasnLv22whwCCjxQFhdMAZ4ol
X-Gm-Gg: AZFdTZeX97APASAQSYl/+FfS3WrE/kZsMaMVFIPblXw7cb7kiB1bMr5Ws6rmzdG0DO+
	fRxkoI/lSK4QHY3lnfGXHnP5ZFVAawbd2CcOzgN/gO8f/3NFx27VNX+h3a8SGOpQWz5AtEzLgKJ
	FDZqz2uel573oiUTiodbZGHHLcCPNXsoLssUeiVXL4YaveZlMmhbGmE+8CnqGFjI9RtJGZtIV17
	PTtmUsECIIdRrQ+7SORHnZY+6dDTEU9tqU4N4Qv+KuHkCh0hru2rhyOef5PP2vmtloa33zfaV3/
	72NJ8G91AktrsdI9wMbCxDkVwbSvGI3swsSjEWiY54k2fF54VzGA5TAJLmPKFrKRtuLc9wzwLNy
	meNYE2yhjsxKrFAVgInHNfYVaabfqYF6mn5I+KjqSuOgHZSH1xhvER+Zo0gxaG1sVgk3m0k3b2I
	eY9pUYh6YJAcAjcJWk3Ie4cx75vOqo/GS6DUue4oDeZMdxEX/7aXsHMp457c1pgz4pcx9dMWTUW
	eBDK1Zym5mb1T0xoXUWJk18B0Hsue7OCb1IWKQSaQus5zql4eySJebJhvHihLM6I/6OyUFYiYI/
	ZgZpE/cxytBvcmxDZ8BmPqPFc2QnrvoumVNcq4YYvyk=
X-Received: by 2002:a17:90b:39ab:b0:3b3:fe38:d8d4 with SMTP id 98e67ed59e1d1-3b5cbcbc631mr3981104a91.34.1796388638550;
        Fri, 04 Dec 2026 04:50:38 -0800 (PST)
Received: from localhost.localdomain ([121.134.184.225])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de138818e7sm1459730b3a.54.2026.12.04.04.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:50:38 -0800 (PST)
From: Unsung Lee <unsung0317@gmail.com>
To: Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dan Williams <djbw@kernel.org>
Cc: Ira Weiny <iweiny@kernel.org>,
	Li Ming <ming.li@zohomail.com>,
	Richard Cheng <icheng@nvidia.com>,
	linux-cxl@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] cxl/memdev: Wait for a background Activate FW
Date: Fri,  4 Dec 2026 21:50:27 +0900
Message-Id: <20261204125028.540278-2-unsung0317@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204125028.540278-1-unsung0317@gmail.com>
References: <20261204125028.540278-1-unsung0317@gmail.com>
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

Activate FW may run as a background command. When the device starts it
that way, the mailbox driver polls for its completion poll_count times,
poll_interval_ms apart, as it does for Transfer FW. cxl_mem_activate_fw()
sets neither, so the poll loop does not run at all: the command fails
with -ETIMEDOUT right away ("timeout waiting for background (0 ms)"),
the firmware upload ends in an error, and the outcome of the activation
is never read, while the device carries on with it.

Poll for it the way cxl_fw_write() polls for Transfer FW, every second
for up to 30 seconds.

Fixes: 9521875bbe00 ("cxl: add a firmware update mechanism using the sysfs firmware loader")
Cc: stable@vger.kernel.org
Signed-off-by: Unsung Lee <unsung0317@gmail.com>
---
 drivers/cxl/core/memdev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cxl/core/memdev.c b/drivers/cxl/core/memdev.c
index 787988e92965..85edcced308d 100644
--- a/drivers/cxl/core/memdev.c
+++ b/drivers/cxl/core/memdev.c
@@ -953,6 +953,8 @@ static int cxl_mem_activate_fw(struct cxl_memdev_state *mds, int slot)
 		.opcode = CXL_MBOX_OP_ACTIVATE_FW,
 		.size_in = sizeof(activate),
 		.payload_in = &activate,
+		.poll_interval_ms = 1000,
+		.poll_count = 30,
 	};
 
 	/* Only offline activation supported for now */
-- 
2.34.1

