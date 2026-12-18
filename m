Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598411;
	b=fNOM66YLHia8JAbcQr7M2syc5D/DT+ttrZ4DcSblXP3zKlen/PTIDWoVGqK0geoLROXu
	 QB8Q1Nm5JYWhXQQK6v305ZRxbKp5os6YZ4pgpwUg4VprZYY4wR1JC+1I85AQ6MyqvYMOK
	 jSK9V3P/wlDNmt3gFn7PBJU80qOPoYtLDC7MA+55x+YWaUmrjwlFdSe9F8vRjXaz2AxOE
	 jG0E0e1bzST1TCwqwHaIIg5ilrhQPc9KdyUMkIVvK5uAqaZ+5P+c0ZxMOavgsqyRZCNOm
	 DwHonb7pEPkqancAuWqeKv+Dm7mRScWLAy+usUetSuLtosPsgBdImpDrsB/Htv0leWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x3fwjqmLu208WoaPAw1ovEtL28lM88mxSwVZfTwt2SI=;
	b=hrk6p0z/qp76G5xq8IMYq9xArrB2t29PI2exMb1sT3L53I3ZYlrWmYxcN+2PPadGS3g6
	 +Ro3Lhu0XufAJyqLZsQHBPR3rY8bhFYYVgZlYrZNZAAttql8a6z71a0ePlcnPsvoilhUd
	 /0HDuRhRDnGh9UZjk4r1ynOfo9tLmuMhHT8OcEr2u/tHpfTMiUJLzt6Pflm47PzO9NEu1
	 vgpkEJNCRhAJAWXXkNuRu0wgyjy7ocnyKiSseuqflPgK21GRurahRdpQA/RTzJJmzIia7
	 SLZJpQdtewHQjTYBcVL4TJLYjCIfDqAq/6M5o1RvYko5Auc/qkrmmPVLgBwNoW8Wswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ1xy+il;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B13160A262D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZ1xy+il
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48EB91F000DA;
	Fri, 18 Dec 2026 12:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598411;
	bh=x3fwjqmLu208WoaPAw1ovEtL28lM88mxSwVZfTwt2SI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PZ1xy+ilf+V0I+TNXI16QEdyrjpi5myt1biEgnq8n+DM7YjPtGbik5X9BjJ+ZRcce
	 buf+uo8yIZ1gogafzKgAwMbNtkxjm+fCljFyZAZ2Z4dkERIUSIKQwMb0BKNVCx+j6l
	 jHEJju/5ep/SWAkAED/vReHT2I9IYKucx3BRPDQ18hP7vzq+gWKn2HCJM/UllalG73
	 71SfzKsDBosTbHqBFNZhxfi8eJGCYTmM4be1bSALJ7i4l8GM3AYnMWcw334NM7LnL8
	 CAwvUCCqLJVEIp+wb8XcMo31B74fDZWtcfvNHZ+wnrfK9AZapdC+VaKQQVYJsyimH+
	 yoWUDdIO+vGFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Frederik Schwan <freswa@archlinux.org>,
	Ronald Rechenmacher <ron@fnal.gov>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: Re: [PATCH 6.12.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs
Date: Fri, 18 Dec 2026 07:52:45 -0500
Message-ID: <2026-12-17-1-daily-reply-0027@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160441.201746-1-freswa@archlinux.org>
References: <20261215160441.201746-1-freswa@archlinux.org>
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

> [PATCH 6.12.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
