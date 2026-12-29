Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524006;
	b=HjsE6yH7xm7bX+4QROJN3ZLxEmvf4X1oK9wsaWTAwCLILjg6q+PMAHrVUhBNcBtqiTZ1
	 CO7oJ382y4E5kFBU0pM7ZAcoMS8DK76ahcGtT+FqsnBWT1ikNiNGvMij+qYMECCUTZXKE
	 Rk4/g3mETwGKaGXLIDIzSQ6lcBqhtorEBzIjrfHjmZf0p7o8/Hv6Y7RFOTqHd5f2sdMuC
	 /5UwfRH7NKxXYyOLEQ5N+PfL5ojD1FKte8N99b3yBB5z3yjdBhy5VhMVQszEWdo+vuTkZ
	 npjHW2GrRW5bUM0y8aaQloGKu6inFlqawA+hlTdEM6lkHBghLmBye11/dNS6+z6NBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vd/GSeM3KnBHssRYKH4fXWr1/K4AY4WPy2TACOtyVjs=;
	b=ZPBMYbIf0akatXM7fdoVOybbUpU0miAj1OAq1G/jxboQPHUgl/O1o8HSBuv/QbVtGdXy
	 7a11Y6eAhpppqlzyFFLfKqwF17NH+QCK2fb2b5t5hQM1/wPNbMlLTElyYtqMcjwPh1SPr
	 5O/8zxIy55g0TSWupnCb5IMas2X53+LQTkla31dg61e3NaJ0/my/aayvWNaqFyv8ib+0s
	 JNFF+fIQocrbLX6aSQDcRpX/BZIChL/fht/tkxRKAO0+dx+av02R/cVVSNc/xgqCmmdOd
	 2tyIwqrAzqkxkd5RMU4ceDDJRvTihPbwlpHFXW3RAdX9oq+8EJ+TpfNzXFiF6Eeq9JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujvSAiPQ;
	arc=none smtp.remote-ip=95.215.58.45
Received: from out-45.mta1.migadu.com (out-45.mta1.migadu.com [95.215.58.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A43606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujvSAiPQ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3DSMsAY8inv7REpr7meKfwVgsInlPHlktGZt74PUWKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524002; v=1; x=1799128802;
 b=ujvSAiPQHOp9cl0qeGin/gUMnjCSDByldzHeVmGTXMf5m8gUQ/XGYwdZA3QnUXMcHEzj37S2
 GXQ9ic2yg7zSxB5CtbolaWTyKrVR7VCwJ6xRnP8JunI01lQvwPgj6pjr8xUugPBL/f2m/V4dhj6
 oig1bDN1KnpbeCrRiRqJaWO4=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ac33267c8d87da85;
	Tue, 29 Dec 2026 06:00:02 +0000
X-Mizu-Trace-ID: ac33267c8d87da85
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 0/2] erofs: fix compressed mapping validation for corrupted images
Date: Tue, 29 Dec 2026 13:59:42 +0800
Message-ID: <20261229055945.677287-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: Tao Cui <cuitao@kylinos.cn>

Hi all,

This series fixes two missing checks when parsing compressed
mapping metadata in zmap.c.

Patch 1 rejects invalid physical addresses in 4-byte extent
records to prevent an out-of-bounds read and incorrect physical
mappings.

Patch 2 rejects fragment mappings on the packed inode to prevent
recursive folio locking when reading fragments.

Both issues were reproduced with corrupted EROFS images on
x86_64 QEMU running next-20261221.  Test results are included
in the individual patches.

The two fixes are independent and can be backported separately.

Thanks,
Tao

Tao Cui (2):
  erofs: reject invalid physical addresses in 4-byte extent records
  erofs: reject fragment mappings on the packed inode

 fs/erofs/zmap.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.53.0

