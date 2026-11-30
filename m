Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014218;
	b=mXyGaIuIMP986KtGRdRJz7q/TVHDM4mp0d3G5uH1Bj4DnzazHxBBGMQg4pUmKf6StGyd
	 GsDSga5K1PgK4dH1PjfUnVpf2ozgimmWxfSUC+YWY321lO23X6IUi0oZyBcphY/9qKwpb
	 dojLmca/8PjuqyW96TbcTgTL0TGsXybXzQAMsnm4dljSp+7e/Y+1h6UeFwzFbwmyznSVh
	 97pEsnTiebunNvSGFFPAuUM7E1RRensAPMqnMssrdtby2Hvs8nwPKgdTARMTrUmvAL/rg
	 2rk/hd3APM1yIt7U9gbvkwQoYXaqyW+cOnW3eoMM4gRDs3UUedIJ1Y3dVoJAGxkzN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
	b=bouYiwNGIU9z5hi3+jw5DL/Y4Iqr+2/TyTx4urAPSrUBSg5X7shNMdbgFhcVzo26auMB
	 qDnTWEOKiC6p/uvfchc5VmNmlqUcQnBxcy+qasAMvJVLojandn7/MqzX6gW+5/fmIX9zC
	 bahYkMy8jk0CrJEih29w2hVcik6oW9CVbNOVM+arC+4EOiMhKA38ca56rJKjNVGMTvQJc
	 5x7WRPJR8rkMNCt0z+AJJnz+kx5AoaMjCEEDDWIq+LB/CVe9IHTk8fXTh7T274uC5EDtZ
	 ZRTnOQ+WDkuZ51o562SJuJlRTlmEr/NmSp7CUjqtN0iOLcgypvR5eRI/nAeLWz631tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFBF8606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFBF8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iME4c+ea
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso2484791c88.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014217; x=1796619017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=iME4c+eayH1KVjUIZnDUTXr5MEiLM54onBTm0OLZq++H3T0lVK4oNkFHhaxedVqYeD
         1YP48ssCcQZ3RbpUoJS1fL/ra0srnTu4pKZxDAnJB/XfpLBAZCzoPWLlv90a2PuzFPL5
         M0E2sL228iLDxPEwkbArZfFrs+b3HaJulYXtQYh6uld6pLuLbS3ih3Vr2K59qZe/WJJv
         60Isn05sTDBkimlwxwRcr2VmoSXJq6xC5OlkaqRSjwiz7pPvr1rLV4d3tyLO8VqlAjet
         iMvf59kkMjp0MxHYoo6l0V5cXwplbsMGAZKEiECOb0eKAQjz5td8VVZH5jc6K0PUpgxY
         cXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014217; x=1796619017;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hP+ispfblD1yX2booe938fkazxGuFejfDyWQHd4CBME=;
        b=OvUASdFdD2ItM3mJhbaKjsrJpAbpPhKIrpcgPVR8lvtbDchT91bDx2qYu7zpUJZUvB
         BBLDO3rAlRH6vW/FXfZNydapLChzZHI4fqIwvT/EOyZEndm8TeXxiiX4OxLLQ7rPmQV2
         JIItEhEtijW0CYxHKoiTk9u+VXYvGirXhgBfDmmTM7ZdONCmivyPOKiZg4sDDwPSr4Fe
         Bj34xyOxpdM+9mU6boL1CzYxCnAq9UrdjTpNdqMepZZJdKyNnu31G47dihI3SdC9k6NE
         2/Le8F2/Ju69nfh944JtBNoKDIBdiU5gCppdh8FpqZXBVxapOGwd0PSjc9Uz7jQs+HCD
         bPgQ==
X-Forwarded-Encrypted: i=1; AL+hErEPpDc+zh0JjRYA2B2TlKU9bYbAEJB3d27TfxNkqygVV/AL11+Lyi9xSzvyI0m7NyG3HcFedd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aPQmJHF3PuJwzTXNE3JJW5PauY80Yj3qtVUPQmImDHN3dHWW3
	ATI8tMv54N2pWfNYJYhakl/tnz8Q8cEfl0jG3XTLadiosG5DjMqlHF85
X-Gm-Gg: AZFdTZdZHX8sxYAsMExbhKJMbBqJWDIe+04nPmCpcFKaIgwIkamq48iKJ9+FDwY0buf
	6lwJFQCedZqidYYsddyHANmxmUU85oV/LiBXSGtJOGnRWIQBGhtlAcBp1u/MOrggfcwNZVZ5IJm
	8zjZBKYWiV9pYGLVAuXwLP1oQKSk80m7sTSbKZtiZ2nkk0VGNNdjIy0ld194dtzA8KTonzsjhJS
	d1f/hVEK529zDeIQp99SoAR8krIyVqiexSN27r3Bz+WZ7x5nJJMhH/P2/UrSMrR8kHV9050fT5O
	dR96r7k9Gsxzs/vDb9bBOjegyv0kWteVC1rlyhM4L2XH+wpQBkuRA5kR9i+lrTHLmBjQkcy/qw7
	EOSNog0CU6C1fcI9mF2VexNN0W+tKE13cIEsXGgXrsm0TB1wR7EzxB6GT/mCNmDvZrplW2TDPu+
	W9IP1TGuIWGGlmIdI6Km+QpZCtDSy1PvCHcCDn0HKzSd8wBhBtdHz0SOTSo9Znah4O3Bjn4O/Pe
	uNnBe/0WNe/PiMRC8mKa8DKGICoU7OC0lU5nKep4eSkR7XJSUE3BX8DSbUtIsyBFzJGs8/0SG0w
	2wsjN3i+OcIOMRP08LcA6GrTSwlHSto3gtLAY0ipzGjoHCqvMhJJeokO5nrUcoHiQtWyrFvCgLs
	390xheIBXPmWbkw==
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr32678822eec.22.1796014217017;
        Sun, 29 Nov 2026 20:50:17 -0800 (PST)
Received: from youngkk-vm.localdomain (67.216.200.102.16clouds.com. [67.216.200.102])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm55485359eec.17.2026.11.29.20.50.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:50:16 -0800 (PST)
From: Cheng Yongkang <teel4res@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] NFS: defer access-cache entry and group_info free past RCU
Date: Sun, 29 Nov 2026 20:50:09 -0800
Message-Id: <20261130045009.3414328-1-teel4res@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
References: <20261026105230.1150218-1-teel4res@gmail.com> <7efff03de5428b1f203e1d5d44aafcba547cfed9.camel@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 2026-11-28 at 20:06 -0500, Trond Myklebust wrote:
>> +	INIT_RCU_WORK(&entry->rcu_work, nfs_access_free_entry_work);
>> +	queue_rcu_work(nfsiod_workqueue, &entry->rcu_work);
>
> Why is this a workqueue job and not just an RCU callback?

There is no need for one.  I assumed put_group_info() could not run
from an RCU callback because groups_free() uses kvfree(), but kvfree()
may be called in interrupt context: vfree() hands the area to
vfree_atomic() there.  put_cred_rcu() already drops a group_info
reference from an RCU callback.

I'll send a v3 that frees the entry with call_rcu() and leaves struct
nfs_access_entry unchanged.

Thanks,
Cheng
