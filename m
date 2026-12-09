Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845663;
	b=AT4IBaVudFuVEfnvs9BQZtaA/pfN+t60ZpSQ6GvZFrQdc+WtLKNNUDnFrNY3QVhEcUPT
	 /d+PK5rZ3Ayd/PUKNLjnmSurbRdpVlc+tmoA80DJlx1WMifGHO7ZQ4mLluQKM0dkY+DKe
	 O3xMYrSJQO7GZaI+BY0GZnh0tlORS1xF3PjG89bC28wN1wN7O/FtIIffIRDADY8RtxijH
	 +GljgKUWe6QZE+xyu+xY9bmz5Tjbm6/hYqiYhc5RI7txkd2O8e2iVuSOcW/loYsTggMtp
	 GCl5NGyBKqrMEipuEEtxYDEZ5SSb0ayjkgvDSQoX6yUUEb+U1ik3R1cOqZjcR0NkAAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RqI3e5oSfeCtOwJXWwMFmxIa5jbLtRaVlNb2qX9uUW4=;
	b=HPAbItpOMp8jzC7HHnRYDuWJmJSk5EKm9FkbXwCh0BpUzNq7fept1P2msjaHIIKQitAC
	 W/xt+6doaUY03zQqYepSqYo4SNCFMp6+N2vpmUo6oDCX4HqIJEeSRUQiCG/Dj6nXfVQN8
	 cM1FaYg54yrAVu1V5osqilAiUICsvWho5dVkGM2AMbPZx5AE+K+DXwBVn6iE1SIvFyCk3
	 Jq/s1it1xklsndZeNhB5IwJfUSwFV0zfCM/lnxpd25dB7n9cT9qj3KTDIPlfEYkzxU7G+
	 E4+ZejcRyOnq+wboI7uNXQ25dxfwDFp6Q8uEUYFfyIA7sJedlIl8NGEA5wcAbW8VMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b="arw3R/aa";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E42606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=arw3R/aa
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2594670c88.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796845662; x=1797450462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RqI3e5oSfeCtOwJXWwMFmxIa5jbLtRaVlNb2qX9uUW4=;
        b=arw3R/aak1EzPJOeRaRkDZJ+DqUR8A1OwPe2GY0I5hwJdCBiwULStHSpgQeNgCHDv0
         TT52c3toRoDPDQE4wT8gFdyY9JmEnBkwo0ggj9vWLRkbf1AYJBY8O7RHQq+duiDsUXyX
         BFSnnkrdqOCK/DzMLWAWCNszsqnXQiNC4nU0GSwemxXX7+vMgFC9BEobzZJB3isXBSpp
         WCpQbwGzfqYqlzzpPJcIQURCc06U4KnScrOcSnzeCOjAFchwRN5aqpmdTHvFgaMCaukP
         2dChIMPLPEzwqkWtjBW1PhLnywjPi2MyCoS52YhMoTOADltNVsoPIAjtAMxQC7+/vUIv
         IIGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796845662; x=1797450462;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RqI3e5oSfeCtOwJXWwMFmxIa5jbLtRaVlNb2qX9uUW4=;
        b=R1B2y1S+rd/iG/YJLKLl8mH1QBfum3uAZq3AzsnyBoOOWPgcW1A97t1Q8iQ+QpvFtI
         uJUgsbC1+ZAxWmjX3Q9fs6wUz4B1lWS311U9o3ExiMbssw/+NxzCXXa3ikc/uEv7XYQs
         STpuJa/Z+M3/QIuwu9HKgkO3q/L0/OzmKSu65TlGLwVgl/Kgcxj2fsaxAzYqxgJqcX7T
         hM+n59XvNKRmADzhA4yGEKDlbI37y2qjzaUpcokibVxrrm0su/t/maDgUTwOgOj3Cg6U
         d5Euwkk01lO1aclqQfSNFFklcvOnRHz+f30hkCmdoAeq0bQ+EOBPzUlvwviNv/3pPMoT
         Pqxg==
X-Gm-Message-State: APuU4Z/dO6e9hdS/LcOFgZ6dlZhE6U5bBB0Imp0uFINVfdLMK3OFiX5n
	nPkXAZL7QcLEGmVHqF7ZR2Xwzg6vWZwNyt8piM15ZmbG8d4y3+sapdEePYsIQRL4wCOnEH1L6Fv
	CeBMu
X-Gm-Gg: AZFdTZdinOqNVz5igCQX8iTHxqcJ5U7n8/JV6KbkNzAB4N1twrcXv7JWfzK7lsKIO6b
	524Uce1xm9mkAHJ9AqxfNlkeuOVDxPlQlRt+372q0FkM7V8NUpY5VeVl+W/DB/XyrWGysi0TwcR
	B/cSGw5LoQvgPvy07AbsZlPtd/9udEpsLHCIiqAgfmPKmvjifdfl6P5ExduIMyKH6PjgJ2Wq20Y
	x4aJ7TOMt48COGV3eXw3A1n4ls1kL6692rlLxsXtIyJ5YdTOlay4PdCNuBNZO4cQjclI8lD+nEk
	5pS0nzek8m++KlCwAV+R3Yztw1d/E78batvrEFuABWjrlQjzgMjRWeEKNLs6L7UQsRt5h4ykhL3
	Bq2ffbYhxG/a3aiXkO8XZT9oBihx0kVCw6uENXx8KUugd+sWV5qj14j4UOZqQjga2WHtFHAYCPx
	m1fCLY8LKqXli3NT0gB++vVeTznhXWHLIwSYVd7mETFBYZbDOPAxNhuu4BUUspaq7LlhTcqGB6X
	1absX86tz985oEe3E/T0GPVbdCFIa2nBmDO4Ia0Mj8FVMSnEFEPmclXnz4P+s0WF2AsjzrANujI
	viTuG3kzeNIUccATnxeyKzNjaHjpd0FMAKCo+PrUOhZzbAs488B8397Y9vdK+/jNodR2dlzwLtY
	b9MTNYzDL0Os9ewu6pWzjmPpucQ==
X-Received: by 2002:a05:701a:ccdd:20b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1b5fe88a739mr3130585c88.15.1796845661697;
        Wed, 09 Dec 2026 11:47:41 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:e10b:b7d4:43c3:8192])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm10647621c88.7.2026.12.09.11.47.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 11:47:41 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: stable@vger.kernel.org
Cc: wgnbuaa@gmail.com,
	ast@kernel.org,
	kuba@kernel.org
Subject: [6.18.y] Please pick two BPF and bonding XDP fixes
Date: Wed,  9 Dec 2026 14:47:37 -0500
Message-ID: <20261209194737.22643-1-artem@trailofbits.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

Hi,

Please pick the following two commits for 6.18.y. Both apply unchanged
to 6.18.67.

commit 593980175389 ("bpf: Use array_map_meta_equal for percpu array
inner map replacement")

This fixes CVE-2026-98376. On 6.18.y, percpu_array_map_ops still uses
bpf_map_meta_equal(), which does not compare max_entries, while
percpu_array_map_gen_lookup() inlines the original inner map's
index_mask. Replacing a percpu array inner map with a smaller one lets
a lookup index past the end of pptrs[]. The commit also adds a selftest.
It is in mainline from 7.1 and has not been backported to any stable
tree.

commit 184b5ddf82d4 ("bonding: fix the program leak when XDP is
replaced")

This fixes CVE-2026-98966. On 6.18.y, bond_xdp_set() drops the old
program's reference only when XDP is being removed. Replacing one
program with another leaks the old program and increments
bpf_master_redirect_enabled_key again. It is in mainline from 7.3 and
in 7.2.y from 7.2.11.

Thanks,
Artem Dinaburg
