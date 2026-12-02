Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219329;
	b=IBdBSp+oKh5Bjh9DwRF7nefwJ3czLFGvpaIOKuJdPMxDq42hFmoacLfb+GYkr/sRWHPA
	 snXqnMayWWDwshk2Oe+opgQQFNyonx3UUEb7HXC57YNj3uSXLjPtUGm6zY3Wpyh2n/U8K
	 juFp+IJFX5dqBnp8lCreg6cpvUtWY2j+6/NMIxXTR7BZuVVTBJHNy1ijpBeEmD1CXjtib
	 hJrurJB+kxyNxI+0O6Ru3hccgQX/M54EfJyupHA6VUjg0Ep5i+Cl6lWuHBvRGWYHy9E53
	 OX9YuPODajqvT7+moh0TclBmUR/AGYvD73UoqzKrsqrl6uf+Y1ZhMwGM4Z6iO449/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q4Ho/tgiqMj1FdzxU/TWY5ltIggSobNLL6DhM5Itkso=;
	b=r6bXiYLA4N51Le2zeIEr/Lm7lTM71V8DU9JojWkF1BeXsniOxTNfe6rsYyo4HLgtAqOo
	 HvosufwrKTP17nO/GYhDACLB7yl9FXy+T5xodffJ1BJaodTiVb4ZZixDj5jcYOn57JysP
	 Acq+XAmyHbbxFbzwAbh9nVwUrZ5mEMsq6tTnN6sefWRJP5ynqdmpyuolTOWdrNrRQknPu
	 3nyQIhxrMg/jGX0cnbsoDjk12me0rCFuEveCCIuNaNJn2b19PGLIucbpZIzFyZ0/lm7mb
	 Cr4/fj72Nmgxnekm3Jb/A4XhHRoDn+O4VM32LI8dDJ2i5ZKlTNhoZxpiOve4VJKiXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCxpyywv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5152B606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCxpyywv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56A131F000C1;
	Wed,  2 Dec 2026 13:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219328;
	bh=q4Ho/tgiqMj1FdzxU/TWY5ltIggSobNLL6DhM5Itkso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eCxpyywvCH+ufbHuddJhh34LEbPPqIR706Zz9BxxBmQwnhzsZyyth/hJJftbjSB5l
	 5EHzykCXpHkBHCcW+sF/27ch4bSB06Fc985AQ69I4U39ph0ip42yQAgTt2rOMQZTvF
	 1WjH+FbH/QlT9zJ+9+R+FJFi+IQibt9JRUCLv3HAb3dX5GKQYkd/59sZ/nKHCSW1D3
	 zbNFr7Y1kyK7JB1jlCU8fllIlxJTVu57IryDjyYDSHpXqGPJaNznTQNuVN8N/0gRB6
	 hcJI1f5W9C1mz7T4q+opWtUaBsFpZjMv+o0JLyejyz5zYuNEt5me1UnR7deAwO8neE
	 4z3B0tTtONyVQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	Sagi Grimberg <sagi@grimberg.me>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@fb.com>,
	linux-nvme@lists.infradead.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y v2 0/2] nvme-tcp: sanitize request list handling
Date: Wed,  2 Dec 2026 08:48:14 -0500
Message-ID: <2026-12-01-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
References: <20261130-nvme-r2t-61v2-v2-0-bcb5d92ced96@certik.com>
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

> This 6.1.y series replaces v1 at
> <20261128-nvme-r2t-61-v1-1-2c1875964e5c@certik.com> per Sasha Levin.

Queued the series for 6.1, thanks.

-- 
Thanks,
Sasha
