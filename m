Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007141;
	b=T66fMTotITiWOPk/7toX7LHHigHx5fpeY5ZEPyKCj2ZZN937hORVy/J+DiRKc9q6fTJE
	 Q/sAAB32KvRSPmNl30tk1J++ZLePdCF/c7oD3/uHfHd80bew5LtCnb8lFkNHKpEH9DzBL
	 iPAT63rMhnlxZSvCLlsyuZjdT/R4HVLcXnDU4qHdqqQH30nR++oNoIAiqSJSCxqhsOGRz
	 qgN4rGLGsd3sxthB5mdCFtBNhqlWMzeN5FY1UdUc+9U5mSLXnZTqvWZY1wy6DVFYPixV7
	 dcdCNaXGoi7wdnK5qvdkmMRTFG7fH+fiaz5wCX7Wo3G4pWHH4zmZJupbnGO1F8e47xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
	b=vkYFHHQF1S1jhM8H1fuH1Y1vXKJ/k8iAXKSCYX6HUgUmKLT9q/oL7U+RYw6OuWvjvjSr
	 4lQM2GGpNGawth2Np552Li8ip7ewARq5sFYzHGq9Mx2tLXkAl68ZSJ+Z8qKKiP90NyO+/
	 EVK9NiIdGmzbaaJWUEfSklHb2zRNmHUr24nOOloHpVG1bKyM4syAD9oYPvEQ0avaIoRZU
	 bY8ZGtv6r0z4QQMx7f4Wbr38I/H93RgAdhoD5BfRU8oQMOezmu6JHxVAV9ytZEtM7XIdi
	 XBi0dKHBGgQpfH8Ao9vatX3bD9KshZ2yXNmQZCN91ll4dRw6tEKG1wmBTnfxZhMUBvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C68606A69A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C68606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=CawGvUQW
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c38cdd5b7so12590461cf.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007140; x=1797611940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=CawGvUQWxFxCUx1CFEb1U7uLH0dvQ8cdhIZu6hGIWUzCh5CDxsUTDl2WvD4hoKZv+q
         xtP9f/7nhzsIZ+nIlLipeGXVdjSQN49lEXjWzORqGmHscJ7nS9KC0ESkoVird1MKHExf
         ikcDV9BpQxQhD0dYWIgw6KJyCtkABLSFDzXnNL5hyerd/uYN4YPc7Q/STIgppIlKFvUi
         PvPfhh9hnkAC5/eZexcysbCMQ2PnsXWiSB9JvDiumWhOXS8ZawoGncn+7EQ5BFXMeRZp
         hTqwxn7CIDU0lw7P1HAMcNwF7dqXOwYWsK9g0MHhRyn6A/DcQ+lyD28k0cfVk3G7nucn
         s1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007140; x=1797611940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y36dHZ8oh+u2HCZyzR3BN4GCLbB+8kY+zKAHsm6aFzk=;
        b=myuxtg2xxd9lpdI1ha8nRH5MXwuCiuqkwkxZG+mLoq7FshCCw5Yg7CEUtRR9bvYBny
         GC/4zpoVH5HHRMTPzijDKJSuQof/ozfrVyZ3tPSmEevLYuEUfUdnXOhby4xk1Z+sCUsl
         UIMzwQmqUHcTkxtO5d8z5lo3KRli7bleV8Cc1FUl9iia2e/J7DR99gzQatYUTNsUfEvH
         bLDBrAGz5NJeqBep8w5Ej5y2S4VhBvMT8QIAyb4t90IQYgPkTt/11Uc4AgOPWW4pPOQL
         zh0nca/lQkL38noNKDeYx64/QxfYFxT9dYC7shJQUP2Qmz7ZAL2VUHIjAMFoZKeSjbY5
         7ZSg==
X-Forwarded-Encrypted: i=1; AL+hErFRK+WIKq68cm52Q1WGDEaf2/iA9lCPG7oOfQEBH3qZocO+6rjwsVG/mXyOK7o+7CNUlrteeU0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XJgsLvyOO0WdpPQkK4hpjiuIaWrRt4xkDhVTtqqw/Nhu0dYZs
	u97obE3xZnLDwA/mO5f1vFHOa/RymxRSqyHgG1c/TUc3Fw1E9xjvsUzKZXyagJIc7YU=
X-Gm-Gg: AZFdTZel9NrP1snV+BNTe/d+DdNwvyafCUe+3O2oiTrQbmMyE9PaWw/VU1D9YdS84It
	D2cyf+IxYMpJSBQoe3ZsjbCKitb37auBeNHrkrPymZIcnxNVk9YmGOp+L3gmv9+ZD62zZQA8yb/
	t4xAJyErPL/kZecJcbT+f0ZzZQiT8oPmwIERd/gyAmrnYbPrNUwF5scIhwJomVYnB1uYqhRCmR9
	6/fJE3F3cZFFJWH/W3JaxyRDq/dU20Qge/NpA772KmMgNQw+wmYOwn69K9oBehkvRHVFqajnJlP
	MuVYILcQerS3FNxs9l1qjtOMB+FOJlDB3WelhS6ya5j5enikUzP67fm+NIMvpLSINawc7v1mVU6
	dGRCuswnzu+KeBXUUu6kbpx6bFLHN/v+A0+NaKYiohrMz+pIrg6mksIFaEKuXfCfC8WjrBUHWRN
	YUq9xxyoIjKjOSuYfYESN5CteCibIBRO692UYp6uHe/YmIdT9XldiqRRUOkswgGDdbsHFiN5XMn
	w7ebGYl7Cyo5/yslW3SO2okQJrGXUGoQT2bbUkUXqqWnEdh/aDO6kmt4TtNHv4gd1tERDZqDaIH
	NOkqQAXBLbxCncUd1zEe0ztyleMtw/rsBUG2ctALXGQtsCq8onXJM2gp8NbsCNMVkax8ywSAonD
	DSTt+Z/w=
X-Received: by 2002:a05:622a:1391:b0:535:8519:6ebb with SMTP id d75a77b69052e-55e98fa98f2mr55838381cf.4.1797007139741;
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:59 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:40 -0500
Subject: [PATCH 4/6] mm/mempolicy: check the output bitmap size before
 rounding
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-4-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1595;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=zLYUhD5cc3Vidnfx6xRsFDaaLs9SlElkLFx48TqALtQ=;
 b=UfJxYukXy7+In6lLdbACYwNk5FP3DqA9rmFtFKDaFpS2g9EozrbQHhberIYgA+FRxHG2KpzCv
 bwD2NYYDYM4DERAcLHtVnh65OWaO52L8fPNoSmEYyf61OKCbUEV6ITx
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

On a native 64-bit kernel, get_mempolicy() with a non-NULL nodemask and
maxnode == ULONG_MAX returns success but leaves the mask untouched.
Rounding maxnode - 1 overflows before the output-size check.

Check the bit count before rounding to reject oversized masks with
EINVAL and keep the copy within the existing one-page limit.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-ac5645f6-43c8-4fdf-9a38-f894e69f9574
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index a126c3292727..bc05562ddbbb 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1721,16 +1721,18 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 static int copy_nodes_to_user(unsigned long __user *mask, unsigned long maxnode,
 			      nodemask_t *nodes)
 {
-	unsigned long copy = ALIGN(maxnode-1, 64) / 8;
+	unsigned long copy;
 	unsigned int nbytes = BITS_TO_LONGS(nr_node_ids) * sizeof(long);
 	bool compat = in_compat_syscall();
 
+	if (maxnode - 1 > PAGE_SIZE * BITS_PER_BYTE)
+		return -EINVAL;
+	copy = ALIGN(maxnode - 1, 64) / 8;
+
 	if (compat)
 		nbytes = BITS_TO_COMPAT_LONGS(nr_node_ids) * sizeof(compat_long_t);
 
 	if (copy > nbytes) {
-		if (copy > PAGE_SIZE)
-			return -EINVAL;
 		if (clear_user((char __user *)mask + nbytes, copy - nbytes))
 			return -EFAULT;
 		copy = nbytes;

-- 
2.56.1

