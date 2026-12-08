Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730961;
	b=qh9cAt5h/DeHsQ39m49iLpuD3Ste4vbIVQjuKLdQ2aKVKQVsrz7NtQ4/32XM961yd0hJ
	 ubGlv//oPWovvFGM38TFO8ltmhK3+5yxjMwdeWvihqSh8MpbNVF86OY0KOUeXHwEkli+h
	 SpqX5wmm4GuTNqruA6dbznDG6/UKStMMF9V5QLngDDfRe0unFCI1ysvEfKVOxlK/aVJI3
	 00bzvtAC9tJ0OfRZpump9iOG+0CNEDb0elvqZPpn/teG5hhDrWYwUDL2aYqxyzZIt/Kc9
	 ykFw+7eTBR96NuJ99ep82IoWSUWvR9UTKbA0fru61zHQi+peMcYkzP9I7EByYKmqmQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730961;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=GIVe0+LqZ6DtlP9skaw2hdAzGeRczXMOb497mUh8eNw=;
	b=OGdmCSBNBVRKKVQJBrpBugQF+d7GTTFiBQe0dZdjGIB7nFeqsYIFmZAoZMJWjm6AoBKH
	 mUa47eB85EHRmeb5sIrYVP7b1sa7WQsD3ld9ZbpdjUXSdBpNBKovIQgW01ETKyiJVMFqc
	 0qb+ol81sPEypgLuKdQJgeyXIehDNXZ3n6egQih+XJk+1prmHftxXRZ33jXTk+nZyvW2G
	 GwlxhVvnGUw6XehXJ6SZjV9bY+m8bAlnG81s+DFcN+Yru6/eKKvRNkqKyBpiWyk/BhBd8
	 x6YcjTMv9lrwPULBV0mvVcRmxzPRAPFVWdPJgD9g9LrD/fAJoZW0+WY7pNCvwKw7t0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gbYNQbmT;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC458606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC458606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gbYNQbmT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796730958; x=1796990158;
	bh=GIVe0+LqZ6DtlP9skaw2hdAzGeRczXMOb497mUh8eNw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gbYNQbmT/UYdpP7Vf1oyXrFHCG/3YaYExUBilPaPa9cMudbi1bMk+9zIiJ4jD3S+O
	 /qYsdv0NCk61IgyiTQTEGX7bAmxoClSmYhPCSlgkg7vfzZrWCgvQOmtEFyva2tyW57
	 5edUoIILvQ6MXapHmSt7rHKipfd5ZjQLkZOj9c+uStABfJPqh0muOKO6jbq9AVC5G3
	 243QplFKaHSpIeCHD3WdRDQczGIz7IBI8+jDY0w7DQMsF0d7Y61UXv9FSozFQLWuX4
	 M7Y/oo58TxnsbMGQznm4zl9Qj3+UEoIytMHhqTlQgDbhNuki3xDbVyy9NpyHBKen4C
	 XF4JKsuQ5pOVQ==
Date: Tue, 08 Dec 2026 11:55:52 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, ntfs@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] ntfs: write new sizes before freeing clusters when shrinking
Message-ID: <179673094470.3313857.7785109108206959620.b4-reply@b4>
In-Reply-To: <c9f4b22b-ac16-48d0-b390-483e58615483@163.com>
References: <20261208-ntfs-shrink-size-order-v1-1-37df51d006a7@proton.me> <c9f4b22b-ac16-48d0-b390-483e58615483@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 71cac2412a9762528f775b728ec16318358cdd74
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

Thanks for the review. In v2, the failed lookup is logged with
ntfs_error(), but the shrink still returns 0. By that point the new
sizes are written and the clusters past the new size are freed, so the
truncate itself has succeeded. Only the optional step of making the
empty attribute resident is skipped, and the attribute stays valid as a
non-resident one. Returning an error here would make the caller report
a failed truncate even though the file size has already changed.

v2 also addresses two comments from the automated review of v1:

- The shrink now never raises the data and initialized sizes, only
  lowers them.
- On error, ntfs_attr_truncate_i_locked() sets the attribute inode size
  to the data size in the record, as ntfs_setattr_size() does.

Thanks,
Ernest

