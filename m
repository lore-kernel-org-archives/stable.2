Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926110;
	b=bRcPpk5F6bYsTK+qS320PfHkSs6hQwdoaABgy2z6jlkACcQZ8vujAVuq2TO6M+EfI2h0
	 XZxjXY5PZbI3gHQvsqDIJC5iVqRDmzLiPrQ4fyhVMB4kgkj33p93SvpgAMxoWIa/3Nikj
	 877EIRX2/krUhDtm3m7iVnwgWivUS+Dt9y8gt/HYdnw0bX8eLaD5tWJZE05Ph/PxM96n/
	 gJPOxaA1c5JPJhqN/aWxI+1PvsJNyjCaHvrHYIrYlgBGKmP9vE+kD84sL0OcSacd1eyKl
	 W2Gc+h7TWy/LKhRCbmE6G3+BjdR1G3U1LcdW+N0k+Aw+ml5RINWafAH0sj3tFFIYIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926110;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=7KWiYI/QHnyNr5bJkqVESytSNeuo+gROBJsE1HlGHTo=;
	b=RGonBWWRK+uoLvwHKdytW8VhZMqMCJxd/8bkNwLXHovCS6kRKgWczGl2XoTf8yDLxRWo
	 aaqXODTMatED3IX6G9AHgROMCkBiGLfteCw3Vi4KUHmz6XEZ+2fK0Z/3sZxzHcq7ABUJI
	 /qMHPDZdmb2qfq4p7Oxckrkyid9242PhDz03kzJltZIAGwfgmU9//NoQldoCm233yM+Pb
	 3yXvk337YWf/Y94fQNPY7EScvX7q42u2z4VEE/KAmnhXdgkN9rJcKNVz+OAK87Sb+0waf
	 brp2QxF7qTv08/wIUGfP3ORtfcMYub73ySPrxR40l0vuWb1DZrHrCUxPLV2drh7bWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=E1ICZrBc;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F07606A334;
	Thu, 10 Dec 2026 18:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=E1ICZrBc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=7KWiYI/QHnyNr5bJkqVESytSNeuo+gROBJsE1HlGHTo=;
	t=1796926107; x=1798135707; b=E1ICZrBcCmKwhzmY76FSylk0RbaRNRNQcswau9iICAv4IBC
	gWQZpZxpx3CkfcvsQPwbY73V3RAet5mKSZ+LjdEC7wR8WmnVy6hNMQKmjuuigoGdB2NIUpj08LuCB
	FYhReo/gUcChU/4hYx3XkPIdCKfGE/B7oHoI1XD6dtZK4oqEksnNGSnMY9ZMWeI6YL7Y4xjQldYjR
	GghMGn/eessAZKb2lMhBtnboZXNc5JGFlHBh2JUhaK+MbSpWi9R/wCDeM0o+Hz8kwUn6EFjDo+rTu
	MMDdItZS3OV6kynFR13aBkx86S3avuRuWW5SYg/WMFubXcr+TW+zTxdOeV1OZopQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xbiZ0-0000000HaQ0-2dCW;
	Thu, 10 Dec 2026 19:08:19 +0100
Message-ID: <1b33f902f5759303e5053120ec65df07422731cd.camel@sipsolutions.net>
Subject: Re: [PATCH wireless] wifi: mac80211: fix 32-bit CSA deadline
 calculation
From: Johannes Berg <johannes@sipsolutions.net>
To: rdhan@smu.edu.sg
Cc: linux-wireless@vger.kernel.org, Benjamin Berg <benjamin.berg@intel.com>,
  Miri Korenblit <miriam.rachel.korenblit@intel.com>, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 10:08:13 -0800
In-Reply-To: <20261206-mac80211-csa-deadline-v1-1-c355824d8c3a@smu.edu.sg>
References: <20261206-mac80211-csa-deadline-v1-1-c355824d8c3a@smu.edu.sg>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned

On Sun, 2026-12-06 at 23:24 +0800, Ruidong Han via B4 Relay wrote:
> From: Ruidong Han <rdhan@smu.edu.sg>
>=20
> On 32-bit kernels, ieee80211_tu_to_usec() can wrap in unsigned
> long before us_to_ktime() converts the delay to nanoseconds. The
> resulting deadline can cause mac80211 to switch channels too
> early when it handles the switch in software.
>=20
> Cast the delay to u64 before multiplying by 1024 to avoid the
> 32-bit overflow, and calculate the deadline with ktime_add_us().
>=20
> A standalone arithmetic test checked the new conversion on i386
> and x86-64 for every delay from 0 through 16,645,890 TU. Built
> mlme.o with GCC and W=3D1 on i386, x86-64 and ARMv7.
>=20
> Fixes: fbc1cc697309 ("wifi: mac80211: use wiphy_hrtimer_work for csa.swit=
ch_work")
> Cc: stable@vger.kernel.org

This is utterly ridiculous.

I should really make a new rule: I will drop your patch if you add a Cc:
stable tag because it means you used a stupid LLM to output it.

johannes
