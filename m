Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668504;
	b=n+/ORn2O+y+8xKKHH7lYR+97aN/xoBcTYxlHAy5oHDTrSLYHUQ9t60bTWI14QaKITtUs
	 8XgU3kFLO01eTcOC1A3QKQLRtODqKURzsVFYnkFu1gAG9LUHThfiK0MJpvL6DJ5Ze5CFq
	 dolHBvKWiaWYSTUOwCLVh3FFHV3gm2jnUxlH+addoKC6BscOvjPB1cxShLHdH3jVY/ELr
	 /WTbUNKvGdHpE1QhYcd5iPmrMmQj7qcb4bluMOpRTR25e4AoeI3NIltjc3sLo7LvchglJ
	 3V48KsYcNKjWKhihDKUARuiyNcA6pkXb5HoV/51sCcwqtwtr9pdJ4zbdclvA9ZyETfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
	b=fjv4ZXd1uR86LQZZtxo0cSbzg4hVAQBVspDx5V/+UyMDqKGFCJZnrF2f8Q8XTkFQtniV
	 WWcQd8q2jQSuM63H2QyITY2z/Yp5bvKQnTYQv6R2pnTS+yCHa/jARnPds5yfUmLaysTzu
	 yu0ZrqBtLtNdl5SB5jTUELiYAz/CH3l+u3kpgVWweNWO2xgNJjuaefyaIW2r38RPnlzoP
	 ZT+UgLkdDRQvQZTBnLDsvLxaIrttY0FtJtEhyyxHUXOMiVluObtT/AuDEMI/93OM6qJIK
	 bu//v8WLmY7EWTgTOn7XhC3AOD1ltTkH48moF/HHj4ZKFIX16l+7DgXlfSt4Ovjr5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7813606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7813606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdiCgsky
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f547c20a19so20747565ad.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668503; x=1798273303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=TdiCgsky6QY0s0RKTvSIzc2odpeweCXnrHCKRfMc4HO3hnRTYF9mg5Hadp9/iW/+va
         xDEUxOUYjkCNPU77YVD2HcWKO+D0kIFA12+dbo2AHR86jckxfn3a/eQZSEJqBzGN58G+
         V2RQlWy12UfWCkRi+NtshmYBVQX4BrkJt2I16xQp4xRYuT20h0jMV8UEJMx94r//wYI/
         M9B+atKEP59XI6lLBhbQwwVELIERc9CSSRCE1K3mfsuDnBja+X3s+5viHsyqpNq3vZ1e
         KPex31YA7MIKcrFdIbjjmEdszq+83uWBq4CrYw73qoSK2s8y+HqIy6MDNd/MJLzt1/ZT
         f94Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668503; x=1798273303;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp6StsfPPEgxkEHa04q+U1DPfRi1vi+x8ekKM4mKE8Q=;
        b=gYhcE5oNIW1YrZlWHeXXwfOZ41ehnTrqwMz0r2qDHQn7PjKx1Hk1Wrxk1ram0CCukU
         uoGUEIt87vUq0WCiV+plG9QQWPtyUltiyYAGRn0KwADrM9NdgfFkvVEy3N6bgr+SM+8Q
         JVQ3iGwU8q2XuNoJbKJwcZXDN5w3L/oAx7pVqQFVf8iuzBDCLF6iitbUaDr1L+gd3zwq
         MDrXxwP9DfsErcVU89WBp6n2Opv/t2z/dEEsEv6TDsU8lL8nIm/0ezPbMHOudVoqt/RA
         MxtNBWCC3Fcy1oNsTi951rJ8NkekjJIT+CnFhcZgpE+V2UcKi0MyM4V7W7q7sKrk5Z9U
         gvSg==
X-Forwarded-Encrypted: i=1; AL+hErFaJ6UuzCxQPOLlUGvLbUndWGlGINVMVyV/4DVL5u5kmB8iQv8i2ZXl7dA/1XL8Afvq73kGUUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uExgBGp9OjPDayi4fwPi3lxGgddS+L1VTGC5O5X1wvAgn4Q0pJf
	VYqLMR+o4Xj9c6lfBOELNX/IXzkGzFMXKpPtGtXWTVnRDoZQBHBGqWP6
X-Gm-Gg: AZFdTZcSI8dQ6zTlMFH+UZYGqPh3kG4lFHZTugeJiwQvIlHuzzPSJwmCunKbLkoAOZu
	xr5hj7Gs8Nd5bge0i0oJlyhW/0+0mCLXQjDRGkkaWkl/4yElofqAokxF5YMKdUfpjGqRozQL8D9
	Qz4KRqwPGmwtbREsPnNp8gzyn8UH6dyuwGGj1SP9kHUhPSZZkRf2cBUHLm0TbfMzbXVe99juVLs
	teDgmcHKThyRr7Kavlluk7/xRQwu5QesDhXPUSOQAHHBVRiOzwCzU5kZqgcr9fZEqA9EsUEm+4V
	TZByQLMPmAEEAvUuE/mSHX0rl31+mlccb3MWZTdVUXOL2cnQYG1m7KvraXP+sXxOo1SlcC8YQZE
	MCbgd2WghyEHLU/tw72wy5D6VMr8um6zWgwBFlXnMLyFPscEhhtVxntXGz4MqpPmGrfa/kgiv2A
	ri1N77MwSGVvXo5uCBXtW9we3M9U7yddi+T5cws/iWVVvzPJNHmCRXCFBJOFDTcB+c4O5Bvlh9S
	KmS0vWaDM628ox7QSgruA62bL2US37wo/TmF9T6g29S5EmV3lvecMV0DTXwPSfcY6FueF1BwBf8
	EVN21z78ezKWCG5b6/2GyJyNE7d/N/KYpi88DdZAz8dnDASYTDQqbK2To1Q=
X-Received: by 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr8452145ad.38.1797668502940;
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm6967465ad.55.2026.12.19.00.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:21:42 -0800 (PST)
From: l1za0.sec@gmail.com
To: srinivas.pandruvada@linux.intel.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86: ISST: validate CLOS only when setting association
Date: Sat, 19 Dec 2026 16:21:19 +0800
Message-Id: <20261219082119.729292-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The CLOS field is output for get-association requests. Checking its
incoming value rejects callers that leave the output field uninitialized.
Restrict this validation to set requests.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clos id")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
--- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
@@ -762,7 +762,7 @@
 		if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
 			return -EFAULT;
 
-		if (clos_assoc.clos > SST_MAX_CLOS)
+		if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
 			return -EINVAL;
 
 		if (clos_assoc.socket_id >= topology_max_packages())

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
