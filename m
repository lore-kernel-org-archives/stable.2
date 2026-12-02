Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796220095;
	b=TqMeCrJsBspEoKEJAkv4SL9d/IRLKrlQmMgxloFejYWLJiipgP2bCSpg/tJ95J181iXW
	 0Sy/xz9iM7O5z7SRNPBXpfjsSJ0U520NMyVOkcpiYAetjj0oBohJTxdrqcnV8Pcqf0Ftp
	 DDKbLvdnOV/1f4rYc61IJaQYD2A/uBcEr6zqVigsEMlBP/gPnNOterwx7iqx6ncLpSapq
	 EC6XyvWbH50SQeynhoRrBBBy7bRJknEbUU+Dmc1QHjgrBk+r9hENQB6rydbwpsJS3ddYP
	 8q23utTfP1IZO56PNFzylwaB90ya9p2FcdQBRAE8BLJsNS0iwEFM332dTETAT75kVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
	b=iMCnYnQJIZJM/+IUgep5LKcNMxYprbca2o0GFBAIcd2cUveKe7Ke7BlFmK2CvP8E5a0R
	 8165fij8qysrxdrCY1LU62F0CikssGQ+BNLk5NPCzRWra+fNCJ6FGCK+JoxN0oZxzjJFV
	 Lu8DQb5HmJykJMm6yi/+f+o8FqeI4MSn2ruBYhTysbAVxLH0YWRdKzfFukwG9VGl/17T6
	 pSB//ZE2oZ+xT4c/BPoVlTzq7+3FvujuFISDR1qw/9eAAEDc+LUgFRkPFmH7HDJ7feUNF
	 Rt7iAqlpZmHw7XlaYLpxK6kQth6gedkvQGYhbCwCd2hOMLQ8ugX9rcJOwYw3cNIpnkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D367606A32A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D367606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JhApBGEz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so137172535e9.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220093; x=1796824893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=JhApBGEzn6H5thz6kxNvirCUMeFQwzR2ZICWnlV5SE1JZEebbk2tFhLDXZ4XxIOe86
         wnNqKFY0JMdrWXxVnINij7MoQPxZhJFQcqq/mlgYrqAUduswDjsm0m2p/0Ie/XkA1WkD
         4W2DLLl6FfvymiJLellu4XADeYxue9ZgcWrNqvwEQpB8kg539twXoZNaqL4gTJ/z7en7
         pHeBV2a6LxR4CAnYZFhcYua6MgUFyuEzO/awd2OXfj4axyFZ1eVzxX5ULm7e3Jirimj9
         br4oeJBOF3RQu5xmLvuZ/ZzY2m7/9pa90kVUIu61txPwg9ZwAsswzMRpKBbpZMAzbh9S
         uLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220093; x=1796824893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y6zCeSEMBUvMyzOUn9jnYCYZ9uj3hkoB+M7dJtQzLAE=;
        b=Y0/6mUCUbPggfAZnZ17tUbjyPSkjt7d65aQ++bzSzmufQgDYjFz9Knw1nYlxuz5BlY
         QfqGR/nkRhYGMb8IPjVBtKl4TLcIBCzLZxrzmm2UbFGBsPGhj1q2o3GHgTfw2yqJu1G7
         dMiYQ91ZzalEPBvHOFVEuW5YHajPOJoaSZ1gvRGzKZxMGsKCAU/NYMcVXSN4UB5wpbET
         NgwV/w0uZoKh+NE6gKg9sOW/sx193NT9McgO86uc89aU2WPsozg8ZxXkkblx/6noUCvF
         sEhLCN/WwH6YbAaI2emoJCGEBXdUKiBWh/SkJb4OMByAZJBuxyh4Lga4pVnlMMllm0PV
         C9qA==
X-Forwarded-Encrypted: i=1; AL+hErGYQCFiCQo1bM20jaaEWsQFFn8pIfrUgWw1FzCGuEUp5CShkjfT7ngGSnPw8pEGkUVz/osy5S4=@vger.kernel.org
X-Gm-Message-State: APuU4Z98J4nO8uTJJis2kS83bReM1OYDgZb47rOVUP3wfonuIgvA6jHq
	4EkS6kux+nEmRYedAoabXkKawLzR8WunGiwbTu79AhZ3TVrZ6t/Zyze4O+JACT9woro=
X-Gm-Gg: AZFdTZdl8mVJtVkYHcY3LxKGYImWQAqwb3fESigvDCMzq/igNEA8HMjmgtTp32gtbyw
	0pWRp6siM6Chy0bV0UUwovbrczqELSwJ7CrwPzl/TzI71AIgxNa4HoL3x7TorX6CJ8juw4wOCNm
	U9VikPKqB/e6xWtf2HwETNnRnon3YAcV5Y1JmGD/XglWB1Gj876WM3/5P+udcPMS6egaPrr8IXC
	/Kh80UqRwQqf8nF10cn9KYqaiYm3EGQtApUrG53SJ9nhvU46Pb/P8XJpSvehwiMM2eci4lfZNme
	0yUHpPxn35eDR4rXw2AWxJXj9kiJj/hvVOXE/pU8SpdoAFwS7NeqHqoiXUiQBplZcMiydYMr9p/
	CW7cVJSw8Llb+tV4iOVKcxyzw2COAtj7VbmPOKtcIEgRtvaAIruThXhlEWcOwM1XLbL3o459d5k
	g/htWtpBOK6EbKXpBiSZHcT+h6rX8wJspUP4qJnQadhiRRsHmJx9Mt+W17ashA/If+kON92cW0g
	hyxCg7PWFv62hShEjdbxXteUvDJfTO4XrmEiqJ/i4KgdAEdEKx5eiLWqKRn6VqjmClOGu80B/sj
	lkiayQGM3EVmPXClO3vjoCwBPFJI8HyLP7QNFi/cE+G1Xtg0cOba/ucreSpV6Xuw
X-Received: by 2002:a05:600c:37ca:b0:4bb:ddef:1587 with SMTP id 5b1f17b1804b1-4bbddef15a2mr229335e9.6.1796220093123;
        Wed, 02 Dec 2026 06:01:33 -0800 (PST)
Received: from WIN-11-2.drag-and-code.local ([196.179.202.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm678088995e9.7.2026.12.02.06.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:01:32 -0800 (PST)
From: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ALSA: pcm: Check mmap_count before freeing buffer in error path
Date: Wed,  2 Dec 2026 14:01:16 +0000
Message-ID: <20261202140117.1164633-3-ahmedabdelmoumen05@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
References: <20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com>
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

The error cleanup in snd_pcm_hw_params() frees a managed buffer with
snd_pcm_lib_free_pages() without checking mmap_count. With
preallocate_dma=0 the pages are returned to the page allocator while a
VM_PFNMAP mapping may still reference them (no refcount), yielding a
use-after-free: userspace retains access to pages that can be
reallocated to security-sensitive objects such as struct cred.

The previous patch closes the primary route here (the is_oss_stream
bypass), but the free should not depend on an upstream guard remaining
in place. Guard it directly: if a mapping is still held, skip the free.
The buffer is freed on the normal teardown path (release -> do_hw_free)
once the mapping is gone and mmap_count has dropped to zero, so no leak
results.

Fixes: 0dba808eae26 ("ALSA: pcm: Introduce managed buffer allocation mode")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
---
 sound/core/pcm_native.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index d77045aba..f8d9d145b 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -900,7 +900,8 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 		snd_pcm_set_state(substream, SNDRV_PCM_STATE_OPEN);
 		if (substream->ops->hw_free != NULL)
 			substream->ops->hw_free(substream);
-		if (substream->managed_buffer_alloc)
+		if (substream->managed_buffer_alloc &&
+		    !atomic_read(&substream->mmap_count))
 			snd_pcm_lib_free_pages(substream);
 	}
  unlock:
-- 
2.43.0

