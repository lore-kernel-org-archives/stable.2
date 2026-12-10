Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896996;
	b=kqbuitsXaGvY/HFZEWnTKtOTyK3fI/bWm9oohbvJzuR+EVgAR0eyMceU4KLEX4nDgpZx
	 vWZZwMI2GsqY4u7F77/mh1of/E5ANC2VWz+QV7/sLjRiOgZdq2tCdiTCIDZyB0ZEPegXN
	 E3Hj4afNz47Y+F+Bgu1qmV9iLCEdF9g3sfRsg3sPLW4Zcjfqi+1bZUZLKZEIK3GhFc4//
	 xqYGD4oNXOamvApFuGSvyDtlrd3yaXlnvG37lwB/WRe9+1YuEk68s2dIdCQjie95Xjvpi
	 vk49TAg6eJkirFe87d+S+9w/AluaWbtt7FZ0EUoqtJYhEh6RHXYP1a2wU7n+4IgAvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=ig7RyTc6f0656eeHf70PjZDI87z0XBYvlaRkv76mfqBiRllDvCd8HEolT7bni71KVvuj
	 jT6TB9TRnyWfdiLsKju+xRBqQeCM+A2SBsOEkXpZpwzVPo45Lpy2k0vVloj5zSTgZxSwa
	 M5dgOmtv7LbENY2P2xm5+54Ycn8KKmYJQP92/GPGeEo0pst3lgXfM3bf5AsBZpEQ64Ibt
	 GpUdyiIa1pXKw4VL3mZp6HU3k49eezqtBO8q/UEKFnRdcMrQHwP+4SDsjupmZ3o/XxuY4
	 0nJYGTQiING32GNUiWT5MLoei4pjLeUpr+MTp+HDcFKur3lOzt+dLrKlAuvHAKEOlfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cvwQTdZ9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66C560A2606
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66C560A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cvwQTdZ9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jtsX0YZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796896981;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
	b=cvwQTdZ9ThyDvrWoKliO2plW9aVpiNNsN00A/VPkO6yCxs5GZBplhaLSjIwZ995kvsfJ2U
	GzMVMX+DwOba+xUBKZFNmyzBcLajTTUOr9OThqVx/m68mLXEyh9Igfn0xYGFTCHprlS5bj
	OxlGFbYIyYFTOIDgSlLjPFaGP4EEo70=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-DkMqdSPRMJS-x9VCtyYJbg-1; Thu, 10 Dec 2026 10:02:58 +0000
X-MC-Unique: DkMqdSPRMJS-x9VCtyYJbg-1
X-Mimecast-MFC-AGG-ID: DkMqdSPRMJS-x9VCtyYJbg_1796896978
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so436933785a.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796896978; x=1797501778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=jtsX0YZxnRFv5ca8bq11uZWbCpU5T/UQ37FS9uruKJPIWnEA1bnrhOBILyZ1smFKn2
         QBYiYKP8K1Roc9LjpcRhmQjMt8zJnoE3pNuwiRd6M2PgT1A6T+jMsmFGgHiGwHssPhiC
         ONJ8fHK6shkcpyYWik2Anr5F1A/1vfTbOytHmFV107OLYjSnEj4TGI17IS4roDCxkPfL
         Y4jHo7JM2ygx8JTa7crSKl90UtAxRi5xdHFidHKltOVB42MKZhsdt/VEb9f9FfeyWas3
         pSTCOALqjvErS1cIAFebxQbctwpvoS6hlSwyHrVagzuDU4TNHB42zn4vTSXwGgxQng/s
         Fz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896978; x=1797501778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ueZj2PLnLi7Upfk1v/4q8ZtrucGeiyNo1sZSaAZK6o0=;
        b=jU2rFnRfsXitY3XwJu30lKaBrtCLH3sBKR/eTOoPG3WWMbUhHyIg4GRm0hm0BKK8ZH
         icFMKrfv5xJhoekxhe2uXcefWjXYsRYMcX6k7CvDUUxbZ+XNnXo78Tq3mT/ZHOXgvGJb
         2/lc9JebtuMCXrNTDd30Qiwn24uq6M6vcfpLMrTNtlxs+g8iCcGlOty8k84V3L74f5Qo
         k+9moULVz0haW96RpvsikGnUljRZLy9gaIcjR/366/jYNuzEgpEiSndX5Kva2q2W+gL5
         9xXIftYthnNU5bLPdUjDJ7fmu1hQ6jNQmAkSoddo0h1OTFt1E0cxkYFNg3gx3aEMb1QJ
         AiFw==
X-Forwarded-Encrypted: i=1; AL+hErEc0QMP/YDHYXOD/pp6rzVcRdXzZCd2k56Eebszf9rl/zSJqFgpy7cVTFarNfYiJLsTWEoDoog=@vger.kernel.org
X-Gm-Message-State: APuU4Z8elg2drqNx3o4lYai3SNSp08E+0VhqaO4dbEiRv3XkuT1gm+R6
	uggkr0RD+QWsj9Gm6BCBW3AANrVjlQKhGlU300e9I51VC6gX2Usq6yrguHwJTLtl2rllxokHVss
	xaBfOz3OedQSfk1koMqHS79eNusHmwfvTLW5OJF7xlycAJ928Q2sjy9eMRfrwBWgoAA==
X-Gm-Gg: AZFdTZdtemGMLCfElf1OBP/Qd5+D3p1XnvP/2BQPIacdR2jjkqd+C1QbNbh8H9ZjHWm
	4WTsetifC2+lh6mc8uiNhJZ8W6dn71zRoFhs9/2Ze+WYoMzGLnr1b0YcRm7PxI+sBBPYdwGfr9G
	M4/DiT0yXm8Tv0vt6+jRwz49fQ4Cj5QCPODvhaZaCdAzouZ/sBYfUVzhLPPZD5B1arFBRZVK1F+
	JakmHf0Y6QvNwdYvl7ej58V1AGWyvqlLFVvNKPuDuU6DDoI7X80Dzh+GC7GPMZVrAa9mdx3Usda
	EMMCI67OgLRzAB2ZPjxP6L8BeuFjTH238l4HH4ewki70tqXbb02r1Lz52STkYipHX9Me4wsUX+m
	HlDihITUUoYXEL2egITr7ht/z73H+Ao6xhagL1VSqpjoYrklwWPqL2dkoiEQXR7FJygFJVSe7SE
	tdfxL/ivYCOy1tAa1wHoAMCuMdMTqkr4AsCM4uf+AJ1PuwEorjo+UiBa2P2ScVyyoTwOnBKR+3a
	pNiZDsGnRlXAQ97yoLs/E9eFHlIviWqFJ04KfLCkrLT74gQ3wCW
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978598485a.30.1796896977791;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
X-Received: by 2002:a05:620a:7082:b0:93f:5717:e7b9 with SMTP id af79cd13be357-94ac2f40243mr978594885a.30.1796896977337;
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac41e0fa5sm404384885a.0.2026.12.10.02.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:02:57 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] ceph: bound the split lists in a snap message before skipping them
Date: Thu, 10 Dec 2026 10:02:54 +0000
Message-Id: <20261210100254.3004877-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
References: <20261209-ceph-snap-split-bound-v2-1-af9b14c7ed23@jamessawyer.co.uk>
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

Hi James,

The new list check drops a malformed non-SPLIT notification in cases
where ceph_update_snap_trace() used to fence I/O and its caller closed
the MDS sessions. If the client drops the notification without that
recovery, it can keep writing with its old snapshot context.

Please keep the early bounds check, but preserve the I/O fencing and
session recovery for those non-SPLIT failures.

Thanks,
Alex
