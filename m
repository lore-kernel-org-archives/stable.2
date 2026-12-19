Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686445;
	b=mxucYg9cecCOZt9dbgjg4DFpc5owVG3CFKgrIjdHzyYqXYihf+tKTXc927dbXZ87GVnM
	 vD9uwQ8yNCgld7cAwdJQ6M431XljUozsqHTffu/SqQYXzALbkZzsZIX1+8OLhCWNTiaRp
	 BLjvR7exKczCfzU9TkjtHvXktdkXWd4r+F+jah+eerBnmKfrg3f/D+TMExnCy0VCTkKjl
	 hARbvB0POJan37jIcIWKck25lvGw8N035JiuNuBKqUgW71oMu9I+uqGnhY5wyopIG7fvg
	 EScC/rb9+FVW4eWxmZvPB6eivhZSvcYdkHAUZ9BcEOX/4QrZpZBbo1YLQn5hR3p1Bbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
	b=5By5COksjS0lxgg/gpzpuu+QMlRosai1++gVvHlaoFrl1OSUvHlECpXjZt/giehb5u/s
	 Y1V2wSPutJbAJBbE24kF4nlyXaFjY66rfr5/Q5FckTBCNJ7E2VuFPK2G4ohdSGhlEopNt
	 FrZumWsDGW0Nz55cGFHOp6Vh+nv7unUMgGzuTFHY8bL4K/SEt23qySWKiAYN0gPB4Holo
	 6m3BNd/Ew0uO8dJ73UeOYaPvcE+5lWt0aG65YemtsgyjWdO+WBNjY/JcTiSZFVGZuWeQh
	 ZPKOMUWWTpbeIFipSMtouyV5CjpzegccoHggSP9JUipeDdHoi6bYUqQgVL49NBtb7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Buotd/61";
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AD1606A680
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7AD1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Buotd/61
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef831928so1501211a12.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686444; x=1798291244; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=Buotd/61HnQHzl8NyFyBWIS9zc01gwnTTvMvQIBh7wjlibZIn4/leEelBI4F4zawIQ
         7RTFtr8GMJbLPHt3LiFPiX8I4nQhfQi3By3hB2LRU+ajOLmrTFo8xU315qtNN5ngWlSF
         wHhOFgkWiP330o+Y5od5ASTcl4JK1Fn4tAPuSqJGNeBYwAbdGGZZY0THC4IyhzDFHybY
         qM3wVYPa0+kBdgQ47sQjYyliMtsFUSW+ByJFpmaTJSGNNAvhwQt9AFFacXMsMdeIEnPu
         1VoLu8DwP45Wvu16LiDF7xrOvKWAUNtJEZLbRHVLvPznpCR8UJRnhxsnwDOZv/0CygYC
         aqdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686444; x=1798291244;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWnFCX91KvwFpU9rq54p3G9pL2jU0z5mW/kWPk3an5Q=;
        b=NaQ6/uQDdD3hLJHvTt8od0s8qDS7BFT9r/XecJr84XUjFVA8yd75FKUOosunz6ukwX
         cB+CARi8Z5k8i1ID8s1aNksA9EufhxbhlQ+ZIOmssuGSSicci3EqAI0Oc8khd4Wuhh0g
         eC7QijyhRQ9gXOMdweyw5oeSrwTKpK5DqA1vnXhqC6EMhvZY59xGjWnYW0VmQQmj2OYp
         3gQYreIajQrpt/75j8w8oAH4/SEk4IqxpsexsrBp1AOx13YFWho3ZAa2X51ycRVE9CkC
         8Ddh2kRHGXKt1CToPSsHTnvPmgJca/pW+87DB1ZTOBFjdSsyCmiQ1EZf7HaJGLIs58v2
         tF+w==
X-Forwarded-Encrypted: i=1; AL+hErEo9ZmoueBkxAUddiL7DvtogtevpVFG7jXy8yaDldkzn29VMJgWVhpUv3f3U/B0g6HMeBNtSwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxVXdpsEtQnrOBB9g18RvRAPpby/cHoMxT4GtfOICfNaz78hHf
	YQ+CrDlQn6NNYoMfw2FrXiXiD0Hv7lvOPwpBNbCKSQSi2W+n4r/yvPTE
X-Gm-Gg: AZFdTZeR2mVovpcGe8OQpicvmJ++VsJzRlinV42rrGvAiv9AtZcXH5rA1ipO+NZCipz
	N4o9Nn+J3sm+I3+77Ls6WvO1gbJQ23TuwsTPyDtTfu7tYbmmK3Vs/qCUYpt8LV3nu5IkLvWIMcv
	Q7PFnoCl9T4pZMz/0oAQveP4MgJTzbeMvkYedF8xVx8Dbllxxx3jBb3mGUQ66j6Aama/s4EmzSW
	wBXJjRDHNmrjlAHRPsGAwNgO6VMeFb1dBqOxeUUZhTO9LEMD8yopHvcmlFlCz231xpyvCL9701t
	y9cn2RjDipcem8/D5OqftIX+9m0kKU8nNOD4KSUjLC6/OwES8nIyjq2kEEfaQ0a6KI3H1ktvKyO
	rBSIySoBrh6+Gpkz7SE4B87FnjF6MGDeufT5YBTFqrFfhUbTeqNljwB0LEOAl8JOvJky9IbbJBD
	jRc3eGu0tTYFMLGbUv95pKhDfzTi5WT44Ts6tJwJ/L/I5/m0bbWsfEK7WWnt3/yP6F39/qO9GbN
	0tbCZYd7g9813RAXZvJglNjZZkQNUAVonrfK4VL2iQ8DxdmkqFqcWOWBdnTdEuhmQEa4RfoOHW5
	4wnCpKwhXX5QirsT8kajetLHB4hFeZSjfOZGt2WeiKdsh2Fr/wD9hJ8H85g=
X-Received: by 2002:a05:6a21:ed0d:b0:42a:36fe:7377 with SMTP id adf61e73a8af0-42cd19959c9mr1524007637.27.1797686443941;
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34aec5sm1540019a12.22.2026.12.19.05.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:43 -0800 (PST)
From: l1za0.sec@gmail.com
To: deller@gmx.de
Cc: zenghongling@kylinos.cn,
	kees@kernel.org,
	linux-omap@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fbdev: omapfb: account each mmap only once
Date: Sat, 19 Dec 2026 21:20:35 +0800
Message-Id: <20261219132035.2168821-1-l1za0.sec@gmail.com>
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

The region is already pinned before vm_iomap_memory(). The second
increment on success is never balanced by VMA close, leaving the region
permanently busy. Remove the duplicate increment.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7958e67375aa ("fbdev: omap2: fix use-after-free in omapfb_mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
--- a/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
+++ b/drivers/video/fbdev/omap2/omapfb/omapfb-main.c
@@ -1119,9 +1119,6 @@
 	if (r)
 		goto error;
 
-	/* vm_ops.open won't be called for mmap itself. */
-	atomic_inc(&rg->map_count);
-
 	omapfb_put_mem_region(rg);
 
 	return 0;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
