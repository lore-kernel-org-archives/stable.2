Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534673;
	b=OZswaImOtgDuoPY0WVqQGie0TzpL2YEPphb/quDOQNN4Jn/NRyhf2v1udExT7zSDiYbm
	 TeYx1yGRKE3NQ1zDDhnPlGMpAhrdKAo8X5vAPnE8UNZVt93mU6eKLkMQERo5HEBJsv9dG
	 eQRtVzk08oTSOmnxiBI2uRuCraEMSu/ZXQktkf6+aqD4ZUlCbE1Irj7stWpJjSyAFsFTj
	 LqD7/vu6jePcBxByKmqEukZ3X4mPJUVjBBCrYQu/ph4KFZI4hWyiJ91RxNece71Zj4Hwb
	 QAStAocMx1KKHMvpXiWkEz6xGb2RLPewBDol0FGjuTypiZrYFNXHzdMMxUZa4WYo54Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
	b=WBi2DiKqQtD9P9bQwG/ghHIxqIc7h3RMbJe8Eo5qkemyMS/ed/A3Id3/BURxef2g5aZy
	 KriMMrfDeZNMLGcEtlxIOFAnrslnLr3cy07z0el5oryjbEZwT5h8sObdAxHfwEPBGQe3w
	 KDq8fbtIKaCPsdPspRnG32YaQiKyEEDUL6PxXFMohBqwHt3RaaaogkcwtTObWTPYGgxOI
	 cHu2yVx7gaaopldWTZslyqwjDkxfAWa+BM7tuwn5bVSkWEfNwg42iDuYoBnRcsmCaGMVj
	 xUqkAE8p2e+lsiCXMkk41yPalu0lenOX/Owh191Gi+NIHQaNU53HjTojgZ1bn+6/TYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB7B606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AB7B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUOmx0LF
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c3441515fso122992585a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534672; x=1798139472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=FUOmx0LFQb0G/a1qqyUWmXk8otanNz2/PLDWCraPz0p/JWt0y139b3O9QCjqSS3Ygm
         Baf2yiDMwd3bSFZODj01xqtGHzMBTeMc8sOocg6Op7yeT033KiyzoEiFDoQMocp0CAfu
         SgSXz0txqVA8VspxmguJYfwQ1Qos4d6yjUK6lK/zKsUlQrW5RdbPjaIYXZUYGHbOPZZU
         q6HarbXUi6K90GVVwhp2Xm0hKFB7L858VZa4ErxYNgNWsDVzWvW9EGvKHqDY6pANW70J
         5u+pKTz+auBrEz4vJFS9rQFIDUiJokOkaErJrBPb5vPVXR+U2RCA7loKR56W1q7+btG5
         V/MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534672; x=1798139472;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/BPj8iooAvYgdZc5PFkvQfvgJpgy+2tMXKCzqEjN70=;
        b=kjH1TsZk1mVFQuiN2bzXLsF/ZJMLJTLL+3Hq+GHRsUpNUCUbl0VNFcfHzMwf88tiDF
         aUVwjdgIMFnj0tIteR5NLPlHVbCEYaLvT4Z/CtD5alQtxvdNgfy8e1Jrd414MdrrsSzc
         swgjcacxmdhS9uKtiU8TvizQRkm6F7tCteID6/9FYSTrvt/vFjnkbPId1QxSjKSwxlOz
         Y+AozOxztOVlyo+9WI8HFc36rT+YBoAiULftkmVjsh+gHX4h3qDJGw024D19c6jKlvBb
         T5KUc4jycSTiSJiuvMfrMFTD78UDnGyhtl3Xavxc6NMuRXnEQi3xkQr0Phw5GHsL9Rk/
         8pBw==
X-Forwarded-Encrypted: i=1; AL+hErF8ytAjx1zVUSAePk4N/hxrOAI/5DKpQgUbu+ztiHRBuCbd1DunfuRayK1PN7BlJKZuU4LEgVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVrWv+2f93ytuhqbSD0cVvblPL+aFqYa9T+Emhl2SRmswfCtBl
	AqXHltXOAmOU5MdGlKsoOayaFMKWnj8gSDjOMvU65yifPvUFhcQNLwnK
X-Gm-Gg: AZFdTZffnLa+Gy8KTooURYokLbQzlbv9TAZEre9YDZ39W0cyxbYCcpV5yHS/odzTtyR
	hEThzcUiWdUHQ9SX6AlfNIpe51jlttx9kQxkx8HTfdpr6LilHKawrW9F+puOVc1TB+zzvhP6Sap
	IVlmB10BmKkS6eyiXjo6FOeVRr9OTFcC24nCndsvrm2WvhFiu5f8bkYSkuA6msAaXyDrFROqNLM
	fohUN+qEMqqzUzYmBCuY8O13+h4Ht+WebqJwqPDHodxFZt+sBG3GL2j9rDgPjSL+uDP0huXohXH
	mFqrBHi5CXjAMJ6mVUZL2sTfx88cdJYMWs4/FOzF9hHz9YoRbcb71QTZ0Seg7lxgrrSiQnbvmPH
	C0vzpEUKJuj+Cd7PVF0A9fDVGmXEFPU9Yu8aq3WhzmL6+BBYVU629aHQrO4dzmzWhzYaFOFDcQR
	5COvapc+qURGWCLDbIxHf29kqm82WWBc9F4b+du8u+C8f2+ODUKzS+D9QySTDNVkcMaCNZXGSWC
	fgnEZuLm7a+fOepKFZzHZqm5oP8nR/Atnkd5VsfKFIH5kNPVPMVJcKiUgw903CMAiwwAI65NRth
	OW4FUvNBYq0yIMH4C6MbIiAmtibujoz1nYN5t+ZG5jY+d3mOiIRZ1akfoJrWwh/VedoMU87OyUM
	JePAefBakRFpRDU3J4XeF5sCr2Q==
X-Received: by 2002:a05:620a:2808:b0:949:c454:291b with SMTP id af79cd13be357-94e6e1faad8mr853709385a.37.1797534672286;
        Thu, 17 Dec 2026 11:11:12 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm369075885a.15.2026.12.17.11.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:11 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Fix 32-bit truncation of address filter file offset
Date: Thu, 17 Dec 2026 22:11:09 +0300
Message-ID: <20261217191110.35-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

perf_addr_filter_vma_adjust() computes the VMA file offset as:

    unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;

On 32-bit kernels unsigned long is 32 bits, while a file mapping can
have a page offset large enough that the shift overflows.  The truncated
offset is compared with the filter file range in perf_addr_filter_match(),
so a filter matching the low truncated range can be applied to a VMA
mapping a different part of the file 4 GiB or more away.  perf_event_mmap()
in the same file already casts vma_start_pgoff(vma) to u64 before
shifting.

Use u64 for off and widen the comparisons in perf_addr_filter_match() so
the full file offset is matched.  Replace the endpoint-sum range checks
with subtraction-based half-open overlap tests so that adjacent ranges do
not match with a zero-length range at the 4 GiB boundary and endpoint
additions cannot overflow.  Use min_t(u64, ...) for the clipped size.

Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/core.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 0b015a868df6..0ea60e68eab6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10074,7 +10074,7 @@ static void perf_event_mmap_event(struct perf_mmap_event *mmap_event)
  * Check whether inode and address range match filter criteria.
  */
 static bool perf_addr_filter_match(struct perf_addr_filter *filter,
-				     struct file *file, unsigned long offset,
+				     struct file *file, u64 offset,
 				     unsigned long size)
 {
 	/* d_inode(NULL) won't be equal to any mapped user-space file */
@@ -10084,13 +10084,10 @@ static bool perf_addr_filter_match(struct perf_addr_filter *filter,
 	if (d_inode(filter->path.dentry) != file_user_inode(file))
 		return false;
 
-	if (filter->offset > offset + size)
-		return false;
-
-	if (filter->offset + filter->size < offset)
-		return false;
+	if (filter->offset < offset)
+		return offset - filter->offset < filter->size;
 
-	return true;
+	return filter->offset - offset < size;
 }
 
 static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
@@ -10098,7 +10095,7 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 					struct perf_addr_filter_range *fr)
 {
 	unsigned long vma_size = vma->vm_end - vma->vm_start;
-	unsigned long off = vma_start_pgoff(vma) << PAGE_SHIFT;
+	u64 off = (u64)vma_start_pgoff(vma) << PAGE_SHIFT;
 	struct file *file = vma->vm_file;
 
 	if (!perf_addr_filter_match(filter, file, off, vma_size))
@@ -10106,9 +10103,10 @@ static bool perf_addr_filter_vma_adjust(struct perf_addr_filter *filter,
 
 	if (filter->offset < off) {
 		fr->start = vma->vm_start;
-		fr->size = min(vma_size, filter->size - (off - filter->offset));
+		fr->size = min_t(u64, vma_size,
+				 filter->size - (off - filter->offset));
 	} else {
-		fr->start = vma->vm_start + filter->offset - off;
+		fr->start = vma->vm_start + (filter->offset - off);
 		fr->size = min(vma->vm_end - fr->start, filter->size);
 	}
 
-- 
2.43.0

