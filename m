Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237561;
	b=KPptWozi/B3EKo2H/v8hqodX4pn8lcglUNynUt2pbeQy0AEjoxzy/wYgOCFI4GZomxKO
	 uvlAVRHbyJ5wswLJyE9/dC237VCPKsZduVQupaarBj9d5v0Or7mT8085mzJVOjV3A1tka
	 NoNMsxNHoW3/qXVU9NnkXEKHRHQLmE425fpIQxtaDA3xixpamiRbY/HAJcKjTStIEJS7T
	 T3S430Qj6hEFq+66e0qKNzy8aVX2336KGhQvZ2bRCkToCSM1QkT6AVLUIUBTGGUiqHmOm
	 9ZvVrkcsPSZ9hxU8+nX7EK2ocf/cgMxIUp5AJedCoeUVllmhVKXzt28TFI8ifmjHrRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O4QLks9lBVs29DQDgTFBaRo1tr37ghicOKE+FVA4I80=;
	b=Ei9uoupIAXkM82jHaNSa9AsTS25lXMOTlvApu4L/fNyR51W1drmZz+VHy8W+Ub6kPXE2
	 0WZXCxJIBpquKFk5xGPGLRnWQWLrBdVO06u2fL20q1POhNXcPo+IdNEjv0o+ukFPtyYzf
	 CvxTMktMBB8eu95Dyox0eJZekC6Bkhveq3//GK8yx9hOFuC9qydgNtltrfPVvm4n+D0z7
	 8LaPilCM8qfBdVe2OY4T0TorI5kq03rSoez8CCqbwGHNzh8uLSuAvwsz1FR2xJ6+5vczL
	 v/FW22QkeD5hgYOCdUbwLZoiBpSvuDVUVcQoGJ2EZkklGksPuPTbho7g07vQ5gnjF7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X1S/6KLU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB984606A333;
	Fri, 25 Dec 2026 22:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1S/6KLU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BFD1F000DA;
	Fri, 25 Dec 2026 22:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237561;
	bh=O4QLks9lBVs29DQDgTFBaRo1tr37ghicOKE+FVA4I80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1S/6KLUQiXAU4Gq5FahwuBazBf9HXDzqszKf2dIIzyipafobEaipqMJDa87cNrk6
	 BUaitw+hnoOEVBGJyMt6c7pMi46b6QQ24ISYhJdwiR2JXrO9REyD8QSo4EQ1Ar1/E/
	 j0ALt59wb0dKuZayjGJ0p7d9wrareE64fv+jSfGoPWcXGR561RqWm33C6pKf7iwu9Q
	 WFJHq52lauqR3oNSKT/oPpQiK0jcJKCligtxLZeVdyywr0irTwsWoZI9DbG8tmFsdM
	 K6wCGfbX8+ll3bLpNT7pTJ6pFsjkcTmKThQKLK6u4T4w8UcXb+cmPj0kY4hiAtKD9f
	 R2mwdnDgY4VKg==
From: Sasha Levin <sashal@kernel.org>
To: Hadi Khan <hadikhan31415@gmail.com>,
	Shyam-sundar.S-k@amd.com,
	ilpo.jarvinen@linux.intel.com,
	awal.nova@gmail.com
Cc: Sasha Levin <sashal@kernel.org>,
	hansg@kernel.org,
	lizhi.hou@amd.com,
	platform-driver-x86@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: amd_pmf: NPU metrics query lets SMU write to the wrong physical address (panic); please expedite f2101e0f5d68 for stable
Date: Fri, 25 Dec 2026 17:25:49 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0002@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CANkcRSy3bxEJSy2VghGj4TWnBK0R0Gm__G-17RcOaPaWRtweuQ@mail.gmail.com>
References: <CANkcRSy3bxEJSy2VghGj4TWnBK0R0Gm__G-17RcOaPaWRtweuQ@mail.gmail.com>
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

On Thu, Dec 24, 2026 at 01:20:29PM +0000, Hadi Khan wrote:
> The commit is tagged for stable, but v7.3.11 and v7.4 still have the
> bug. Could it be picked up soon for 7.3.y and 7.4.y? It applies cleanly
> to v7.3.11 (dry run only; I have not tested a patched kernel).

Queued for 7.4 and 7.3, thanks.

-- 
Thanks,
Sasha
