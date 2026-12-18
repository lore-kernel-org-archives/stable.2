Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598412;
	b=w/f0g0ivZJko6djutwUwI3J2BDRwuSVBgSiVttgOhvR+y3znSrQe9hr5w0/2zzqZvKA+
	 0ED8YCtKVQ7rrajN2AVdUK7OOPF3o7KEWBN+B4EnwiPbd6aChOlKYgo7fnvr4FIwOt5Fc
	 8ydMbkEGlbxEljHDwSyD93gQ4poD6FHVg64BE54TGF4homW5d1NrLV4zAWSUlKyq9DNJi
	 s1+hQAa4k7qnxdNuUhLmTSHwhfCg1/gVsa3OL2nY8aLu/JOCdsODMzBaBYT1U/RvwHfLJ
	 VfDmJJzXW+8RkcVyOOeBHuYeohwb8BmxIlE7TIvxnNqarWt3rS7savuBbsenIu7QpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gGtThT1aWaBmWSo4NE5CIPLRAHxHkNKSsi1yJX2oFu8=;
	b=rRrOxVmsQPScFDptQ8ZQdmMoOOzYIz20u934wVdoK375VWp2yCElkY7dzcVfNQIcvz6m
	 SRwbZT8Ge+WjeijhoIIeLEnDKApMSb17eAsEp2MDuduZg/KQsia4bUCQogTsic0BDfHhE
	 9vuV8EKj80s1DmW4F8oTla55es0x8627+ka1RGnEr9ybz7/w2gG0PPTAqswJJk9zVnZiW
	 Y8swLwI+8TpxwIveC2Sjgwn1SsFH0alXRyxKewttTqYMMAbRa2gHJkyDo4PtkAoCFdyGe
	 J+wbz4ADZFb7UxL6ExfxdrxeBBQ2QmpFr1Pi1l17nF2f+K6AmMX0mIyOI511wO8+F6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yoin1XVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F40606A6A3
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yoin1XVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3951D1F008B4;
	Fri, 18 Dec 2026 12:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598411;
	bh=gGtThT1aWaBmWSo4NE5CIPLRAHxHkNKSsi1yJX2oFu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yoin1XVbS//u/3jz6RIae+bleMZs3k6H/sBbFuxsi1x5mUlHJ77Mzjsp8WZa1mrSj
	 3A3Du9AZvpFXC6VgGhHPeGTEnagX6/RRoJblzqwkbECIukrDw4mPqwdcutL6Fg4oCF
	 fbRx8fy1oUrpJtZbLBHVH/1NEHr2+x9ruAXYafeFfu+59kkxKojEScGmEf5NweUSee
	 DwfbRWAs/u/iz7xEQetfcB+kvRjPQb2gDsIZux9dEifqSMMDWz3NOJbn9k0my/ftMN
	 chNSyyRjzGOBPPtoMmoloIeEUSFOc4GmGDR6pWM5YP7qGCkQSKZDEzGWKW2W54fFeO
	 la6hNBCN32GJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Frederik Schwan <freswa@archlinux.org>,
	Ronald Rechenmacher <ron@fnal.gov>,
	Imre Deak <imre.deak@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: Re: [PATCH 6.6.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs
Date: Fri, 18 Dec 2026 07:52:46 -0500
Message-ID: <2026-12-17-1-daily-reply-0028@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160406.201478-1-freswa@archlinux.org>
References: <20261215160406.201478-1-freswa@archlinux.org>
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

> [PATCH 6.6.y] drm/i915/dp: Fix source PHY updates for UHBR links with LTTPRs

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
