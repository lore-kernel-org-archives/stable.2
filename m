Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797278964;
	b=OBk0/vz6Y+ccUO/gdLwujV6dVyGNxikNReZN0kIa3RDjGH3O2S4REswTCKX0DW6A0STL
	 XM5IHiGZ6mJkzRKMJYF5hqq1r+DijlJEaSgO6eLbRKFNZsbBMU1frfAw7zElUkZxAenTD
	 tfoK8mO0UvlBSM1gPCy8x4rmjQEkrgLRehRX+SeeWDLeUBf0UFCayZxNLBHQ6Av7sj5Pa
	 4MLc90/mgXxRBK8pOqjD3Jtd+LfRoOXJ4Dy481qAWWmvQRzOU+um7jOOWieqWU6gSfk8k
	 3nPSF6lQ/ZeCL8BsfFA2m3hI5sP0XdgsVgIXDy7kRQ1GNqZtTh3vmHWrTyE2hP58DGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z8jrHcpcr9w3dXZN3M2J8tVNogKItiF3G3Rz37gaeX4=;
	b=w3hZeOfsXRZx3ACk9Xefr2VslOnLCNRE6+5KU8+s8WWIY3qXVaCUHgSg3kNORzyuYF1h
	 YnWyWqdd0uBc77wN0pa2bEY+95igZUnkHwffq2o6k8XRq+ghXwtWL/i1yEN5TLyitHOoc
	 blmUmsS99lOW3rfmkzASdCpV0qrKlJvXBsr6cH88NHjaMIJ248HwDDnzrVKrLQAB42qbb
	 4T1mN9VQL0d3XN1LOtYeWv08piDbaEpkxBIPc40nxNdYJBMae8kHfqwaCSB8XaSrAWShR
	 1nCgNNoEQavJ6X84kQK08Ndnk4arJz1QRmqgxa7u9Q8iMFlup5K1UV9XmTgtUGlA7Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1fbN7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FAB606A324
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 20:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1fbN7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC051F00936;
	Mon, 14 Dec 2026 20:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278963;
	bh=Z8jrHcpcr9w3dXZN3M2J8tVNogKItiF3G3Rz37gaeX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YX1fbN7zvOFHyLZ4FkeHt+FjLBt/45KwE1tvC784Xj6/dgkM6Q9tvKsf9JZBR82SJ
	 KJ4nLSDEAJ373v0lUBDctYhQGROH3fVzVwjDqYMmJnRD6QLNuJBiTNKo6BFWtF8Q5V
	 yh0Texm6FsuSio1LkwGEZsQ9FIR/cZ2x0mK88qMCc6/h9NBTCsiOuR5ElO3gu3J+TQ
	 Evnqb1BidRnZ+U1f1a4TKpRlWXWJ4rcC1aOF3uj3WFuNhYfAc+3Oxei7oMYGJlhEXh
	 agWsjgsR38FOHqeTcknQ2TZz5FOU2e4zKPZdaYj46+X7Pbc7lDAS8P3aUOpgpfwCV1
	 DHemzc8mdNj+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	krishnaiah.bommu@intel.com,
	tejas.upadhyay@intel.com,
	rodrigo.vivi@intel.com,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] drm/xe/oa: Zero OA buffer at allocation
Date: Mon, 14 Dec 2026 15:09:05 -0500
Message-ID: <2026-12-14-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-xeoa-612-v1-1-11b5fe7b3906@certik.com>
References: <20261214-xeoa-612-v1-1-11b5fe7b3906@certik.com>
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

> ttm_bo_type_kernel BOs are not guaranteed to be zeroed on allocation and
> may contain data from previously freed pages. Since the OA buffer is
> mmap'able by userspace, this can expose stale kernel memory contents.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
