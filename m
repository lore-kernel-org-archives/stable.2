Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549335;
	b=Q4wvW08QfUEYJQCidhHb+AxycGgzL4eGaRRmqtw1Wf3NPVlJ3zgRZfD+qHRz1Yo165gD
	 oPTu3NC6sfFaJ8qfC5Ir+EA06HCa6IIKpl3OBYShGjGviqiP2gTRCjQMZfPFEeHfURLqH
	 OmETbULkJ0iyVxXF7RLartSWOa2t3MnBRIAQ7IHB6RQDb7eD2t/b2qA9Ksb8sj42V3MNh
	 Gc6zM78LrEGFsv8zPhFFWO47MqAWvi/lBXHDZ0OP5Uh5OZ4kVax/kFgYCOHZ4BtUlZxYI
	 Ep5+ln/keHj7gvnmU1bRIybNw6Ioo3nWi9MTsTL95Y9ZmNyjefEViirtBZkIDuwPLMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=ZQqq3SFlizYeMv9PfEP7khLUboEnyGxiffvpqjtketg=;
	b=Sca/NsG3DwMZeFeS4MLb7NnJ8FvFYvEH5GEDi2V8w5wfBGT56D94DM2eHOt+DnsJE32o
	 gLIu4IPecHPiID9gH5S2KadHOxBupVLe+hGRJ9ostHod0ufCLVnvbcAsXHOIWbLAkpWbf
	 D6wuOGM19DeSkAZC5jK0uHseY+TAlROrLJQLiua79JDihdzBkK+EhsfDA6PcQhYZqXTFb
	 iOlgshSZe/FiSKKsrGyHXkmMNW/oIrso7abJLFsX/8iY3fo9HKBTSj56LWJUFzR7lbyyB
	 QnqB0hmnmPbfxSQmtOcn7fY7hU/f7UA9tX0lY2PaOSrxUwOobEXvKmOFcW3riWuV0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b="NCvl/hP0";
	arc=none smtp.remote-ip=45.157.188.13
Received: from smtp-bc0d.mail.infomaniak.ch (smtp-bc0d.mail.infomaniak.ch [45.157.188.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEC4606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=NCvl/hP0
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch [10.7.10.108])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jj0KS3H2Xzwp1;
	Sun,  6 Dec 2026 10:28:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796549324;
	bh=ZQqq3SFlizYeMv9PfEP7khLUboEnyGxiffvpqjtketg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NCvl/hP0biBV2sdBITd3LslPrf08KOuq+FyQdsS0BYYffAzv7Bk55/ZcOFmlQVhYv
	 Ed/8PcGtSpbJLZ2X2v4LOEA5rJCu0gKql9gRKoF603soynBaO/MaUPC5/eGwwkEzns
	 3r8XavE0GBwHjbIfDs+SlBcMnlyKFK7qZqgeiRrQ=
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jj0KP3QjHzgdh;
	Sun,  6 Dec 2026 10:28:41 +0100 (CET)
Date: Sun, 6 Dec 2026 10:28:29 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Sasha Levin <sashal@kernel.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, gregkh@linuxfoundation.org, 
	brauner@kernel.org, gnoack@google.com, jmorris@namei.org, 
	john.johansen@canonical.com, kpsingh@kernel.org, matt@bobrowski.net, paul@paul-moore.com, 
	sergeh@kernel.org, stephen.smalley.work@gmail.com, stable@vger.kernel.org
Subject: Re: FAILED: patch "[PATCH] capabilities: Check PR_SET_SECUREBITS
 with ns_capable()" failed to apply to 6.6-stable tree
Message-ID: <20261206.oangaanoHe1o@digikod.net>
References: <2026120222-aspirin-anyplace-2c7d@gregkh>
 <axA4cUecKrtHzg7r@hallyn.com>
 <20261205151814.3255064-2-sashal@kernel.org>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205151814.3255064-2-sashal@kernel.org>
X-Infomaniak-Routing: alpha

On Sat, Dec 05, 2026 at 10:18:14AM -0500, Sasha Levin wrote:
> On Wed, Dec 02, 2026 at 09:25:37AM -0600, Serge E. Hallyn wrote:
> > On Wed, Dec 02, 2026 at 01:59:22PM +0100, gregkh@linuxfoundation.org wrote:
> >> The patch below does not apply to the 6.6-stable tree.
> >
> > Hm, yeah, Mickaël, is this really needed for stable?
> 
> It was queued for 7.3 and 6.18 (it didn't apply to 6.12 and older).
> I've dropped it from both queues; we can requeue it if Mickael says
> stable needs it.

This patch is a fix so I don't see why it should not be backported for
older kernels, especially because for those kernels the fix is much
simpler (a few lines).  Writing such backport was on my todo list but if
you have it already, please sent it, we'll review it there.

 Mickaël
