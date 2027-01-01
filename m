Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799046;
	b=N39NNlY+pmHsIZCpt8G70vHx415Ap8Nr0N4HSjcN0ibJJXqpSKqyHkwMXDoO6lj68U16
	 3/f/SBCMazEwLri8Tz4ioWEMYgLh/+cohChUOoQBkS7KGKigKzGKdVipt3Ln7o5jz8Com
	 j+M+ZXYEQeYPTCqtZ5itaitKfz1BdpfWO9BEI2VtSbFOcfm32gVpLtJZbZPvw19RDOmu4
	 Tu5JIT8/K+UDD5SfOSd971xzruACwT9sg6XgcQKjpGVjk4nSNuVNW/6znnIzb4VVaybp5
	 8PD2xy2nO/UrSsTMBrZ4OKe8bkZI5sfsp466/vWFnyUOp237C6UlLNcnMPAqIb1OY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
	b=cibWXcD5TLwtRoLP9XklBzlKteEJDaipBPB0VZW/nno2xznNBG+rwF83ZAFMkTKe3Z9/
	 4mXwTjF/moGa1+CGVvs3V6buaExD1V0hnULUIrGU90oYxUg/0S3CeQpTr02SD2A8Devwc
	 jsXZQSGpWAL5tqP0+4S3b5P9wUqPhYpDqAWobLLkkPzCIW6VbF3IzYQBZ3SnS0kP2fGgt
	 AC6nOok6gQEjpio8ZZ4Bkp0GFut5ZRCO6kdSP78fKfwUc5cXHrUwKXAK1UG6k3qCSu2SP
	 IV1XJEB9MTyQVBaR4nViv8jE3HyJDxq0qikmX7Abw8L7GRduT6fd4tGDhjgGb00J88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHEcRLhr;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45ED2606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45ED2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHEcRLhr
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f13c94e364so3876701f8f.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799045; x=1799403845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
        b=CHEcRLhrMQYSj+Lhy/Mh0/oGvu8gG6sGGHkhUsLwG7ORkYhGzpbXlwJWrYWPH90T+c
         Jp0/010FGXYSedsA8ZdRCVlUtkeSNLEwZNwnyFyOwN60lGn2JO5ENKK+RYwTkbChNyFN
         Xz4lnGo7SxWbDFX4DTIpMfrbDY10j2pWVdvWuuxsS7qV7Zwd7s9leLOPrj6GjG0FlLqQ
         PqB+q8xwnSTY2k2WbSB9f8NdhKqHusZiLcLSWC3E2KHXSU83rCUZ9vFQa1FWn1xx1ZT0
         iq2Cs9ejigM7jOfD+OB8+GzCVCymAEaCeZh4w09CP9Bx2eQK5/0TOazxn22rjy2Ud3lS
         FANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799045; x=1799403845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
        b=XPJj4LfcYOWKoMnm5sA02/Iy5aktJfff63UKtS8Q5P9kGGsyVJqWnO/50lDCDAyVga
         4jYIxAGGtMecxplebsymXWO7Qqzz1+mVw4oG1qxLPrC2Dhn/bXEDoLCfqUFpl5SeDnxx
         cHmktdnZLrKfEY3KB6QQR7dy4VZBNVx4uXnNYn0XkaSYiqPOreBtV5NBXjw54NZ8KGgA
         DSd9WctYVfJq/4MPmYzJmau1H7+Yx3VpwOD5VI5623Ge0P0ywezNB7aZci83fbpWx/XK
         TAFKThplCxl8DrjlnF0BYd7xnsoJMi5k8WVqMYC4TUkmdiYgYAsSF61tEAJyupd42JDf
         3QBA==
X-Forwarded-Encrypted: i=1; AL+hErHx8/xKaJPCGjCewVZ9IWeDuOYhhM+I58PDcZ8fxDpcFPj9He9o9wib+9wgVhbSZdD1No9H5O8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc8RpnKD8I3sugSb1G84lxPT32P3sKG9teq6pmryYynGbP10gR
	jgGa8P0/haMRJQd9cDdz7DnfP5lGg7sGj8uDKsxrYzeByTxUxA+EbgM=
X-Gm-Gg: AZFdTZeHAb9ZyhoMlYdgaiPIaNshwk/UjWwB/pOTHFZdAifnMtga9zNjwKWqZ60phbR
	nrakuHYUf9GW9PHfrYMhgWVAYi4+G3uYfu704lNaYv/x9k/o0gcOhkQ3Y8wnaMsC6y5QIsruzjz
	DtN65HjQlwDXYk3kKKUIVpmMmWC7a43+8n5gYkbbZsZWT5HWg28zQQs/dhrEVXwyk5g7z1yayeB
	o8dI42V0P3DyEwma3NIbgj3LIWOsThjdaARkOirbF9lxzVIHdBYDOEq0TnvRwdSebcqH7z8r75s
	Lt5jThXQOpDu/z88JQdQwGtO6apB/mnEEZgHivTctP6ECCsx7Zw77Gao+9LCc0ZeayXMWz3q5G+
	Bv+FS3qMWaZtzRU5uv72V3nOe3CuxzAvK/ubhqCj7THqUS5uVUcibyVyojiUA8XjFtsn4HmT0we
	UUa8ZJldhdTRIgt2y1Sr2njqDp487ANgalGC/0sEZyjBQSKgPsQNxcHCi4i+L1U9x2Wo4jZLNga
	8q28AvL3glSOmqDNrOlX5b1Bj7IJTfM9B2oTgW95VXP+Wtxpd9JuPsgPpKEbkdGEIp5khRFOU7u
	9h0UUjoi8Jyt4JDMY8w3xwMMZsq1gSQEul9D3b2Np7iqxOIwkoI22M7c/A==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr427345925e9.33.1798799044567;
        Fri, 01 Jan 2027 02:24:04 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1033035045e9.6.2027.01.01.02.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:24:04 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 0/2] Drivers: hv: hv_balloon: validate unballoon requests
Date: Fri,  1 Jan 2027 10:23:53 +0000
Message-ID: <20270101102355.1971008-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

The v1 patch added pfn_valid() and PageOffline() checks to
free_balloon_pages() and a range_count bound to balloon_down(). The
automated review of v1 showed that neither was sufficient, so this
version reworks both and splits them in two patches.

Patch 1 bounds range_count by the length of the received packet and
drops a request that does not fit, instead of walking range_array
beyond what was received.

Patch 2 makes free_balloon_pages() free only pages that
alloc_balloon_pages() handed to the host. Ballooned pages get a tag in
page->private at inflate time; on unballoon the page is looked up with
pfn_to_online_page() and is freed only if it is PageOffline and has the
tag, with the test and the update done under ha_lock. Processing stops
at the first page that does not qualify.

balloon_down() runs in the channel tasklet and cannot take
mem_hotplug_lock, which is why the lookup uses pfn_to_online_page()
and not more than that.

A request that fails either check is dropped without a
DM_UNBALLOON_RESPONSE, since the response has no status field. I would
appreciate feedback on whether this is the preferred behavior.

Testing: both patches were backported to 6.12.117 and run in a Debian
guest on Windows Server 2025 Hyper-V with Dynamic Memory enabled. Two
balloon/unballoon cycles driven by memory demand in the guest,
including a memory hot-add, returned 687104 pages over 12 unballoon
requests with no request rejected. The rejection paths were exercised
with a debugfs hook that is not part of this series and that passes a
synthetic request to balloon_down(): short packet, range_count larger
than the packet, PFN of a page in use, PFN without a memmap, and a
range with the maximum page count. All were dropped and no page was
freed. On current mainline the series is compile-tested on x86_64 and
i386 with W=1.

v1: https://lore.kernel.org/linux-hyperv/20261231184334.4043747-1-tristmd@gmail.com/

Tristan Madani (2):
  Drivers: hv: hv_balloon: validate the length of unballoon requests
  Drivers: hv: hv_balloon: only free ballooned pages on unballoon

 drivers/hv/hv_balloon.c | 109 ++++++++++++++++++++++++++++++++++------
 1 file changed, 93 insertions(+), 16 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

