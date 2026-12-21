Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861651;
	b=Qvdw83W7iHSV5kzDPficH0tnG/SEBjGrhogqCAPE1ErZBOOg+GouWm+7CUmUZtpV3ZK0
	 lTeXYVNBclul0n44a1vfU4xd0Fv9+aqPVieNMfOM3rrnWqRGU3/J86SzbWqvpEEH8ydqp
	 I1SQPv753Syj7mqS+Q6InPZWZS223HsThYC6kP3mhzCgUJAFtfLBldrbGS3Ga6BGkasB/
	 wjmlNeEx0ZQ4S3e8urR/uRmYqjIhBC69NmhSsjFyrQcGvGpoHO9OaKWDAMjWF39y9lK0E
	 fxc9hP5SEbYVaVdbL/Uxf3ons/eqpRe6QITAalfwpGzVeUkXfkThr9BlnJRxlMPG5MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861651;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
	b=mzOqWLpCcCE4Bb36MOhDK666zFMHo22J9UWt0/UXmGwo6K4ine5QiJvGyjYJ0HAc5sYq
	 jKFY7Z18nC9lkKgHJkt2J3MU6hNrz0/LDbGJ3LC01A2EMylLM/JlCZHg72lBp+3rr1HIZ
	 4djlOKa+iK74gEt3caom5sgETIhUZTLRYhYnBjC/joZqHXJRyyIfMDBnYwEy/BhZRLKLI
	 SGdLikzN4Sy3Dj6OxMMzKi97K79W2SSbldBqNp3QH5ZhiyQMId7jz5mCRPKmiizMi31h+
	 mskfrJU1aTrMUYQtT1L8XEaUGuDwI/GXusHkDetN1AuM1e/Z9LBFJBFXOee1rauEKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNBoNKXS;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3344606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3344606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNBoNKXS
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+qDLpaH0FbLKUF9e97Ixl+Zwk8DBHqnqfqBzLHmwoBQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797861644; v=1; x=1798466444;
 b=VNBoNKXSafbnPCmfJwfE7kpLZu4TNOVeomdKtw+9CBR5UqvVENEZHWgfhYGEn8tD21h/L8cm
 5hk4bZoKeK9yIVSW5G3IH/5dT952QTSUXoFQvS66RxH2DQ54ffz6dHgcwpLo8XLur/TV3Pfdynf
 qmD7SKbST2TqNzfG7ReXBkmY=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5ee0190c104cbc56;
	Mon, 21 Dec 2026 14:00:31 +0000
X-Mizu-Trace-ID: 5ee0190c104cbc56
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vishal Moola <vishal.moola@gmail.com>,
	fujunjie <fujunjie1@qq.com>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/3] mm/filemap: read ahead for mmap readers that move backwards
Date: Mon, 21 Dec 2026 09:00:20 -0500
Message-ID: <20261221140020.40770-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
References: <20261109-bug-mm-mmap-readahead-descending-v2-0-abac52890a9c@linux.dev>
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

On Mon, 09 Nov 2026 05:34:10 -0500, Qiliang Yuan wrote:
> A reader that walks a file mapping towards lower offsets gets almost no
> readahead from mmap faults when the mapping asks for it.
[...]
> MADV_HUGEPAGE
> became much slower in 7.2: since commit 0b9c0aeba938 ("mm/filemap:
> count only the faulting address as a mmap hit"), the PTEs mapped around
> a fault no longer count as hits and PMD mappings never did, so a
> backward reader's mmap_miss passes MMAP_LOTSAMISS after about a hundred
> folios and readahead stops. Each page after that is read on its own.
[...]

Hi Willy, Jan, Andrew,

Gentle ping on this series. Patch 2 fixes a regression from 7.2: a
backward MADV_HUGEPAGE reader of a 2 GiB file takes 42.23 s on
v7.4-rc2 and 0.58 s with the series. It still applies cleanly on top
of v7.4.

Any comments would be appreciated.

Thanks,
Qiliang
