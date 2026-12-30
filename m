Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=99.33.87.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663373;
	b=uuNVQn91XoXPX8VenbLT6V/U4dWhM/Z5XYE+KDy0tumNPExwNNTsUGR2RuT1D2HuvTF8
	 VZUQXMZQCKkUzmKRe0kk6fKiCSKxt26b6VvKdXF2oWk+UAOd5uPq6lJiYRbJQR0CN16RZ
	 te+vJHXUYrDNQb6lq8Gt8YAkUr5Cy/DXotTgu3nv+mdDXIVprHu0n4OgKLCb6tTE2XSkB
	 jvHbLoQZlGauLZLNflgTr+QRq21OCYnHLUJOSj7eLP5OUz4HGHn8CyYWRaBvQP2zE4SBx
	 fOwYLTcv0jGqNnv0QJFmxwKey+zAL42x6hbvVelFdHRfo6WxLTo9GdJBIzoCiOK7I+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663373;
	h=DMARC-Filter:Received:Date:From:X-X-Sender:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=oz3doTblEeoAKqUPSzqjSTG1x5PFrRFl509Lof+gUR4=;
	b=MuK5iDxmleAkZst2Sq9WpbxwncmBlo3+EsgVcNxo2eWzIV84cCybvfdBSbcZVUL2ezEU
	 FXWFkcjyRTCAIJhH+27Mua3/qciyWyWX47tmoKHliirHF/TwjQmGegenj49oIa2aL/jtd
	 SnIlSICt6pvhQN+Xtod3c34fxTVt/omrzXuuxMfe+qRsOlUPBymS883ufNtC0UG5H7p/l
	 TfHRS8CrC/+43wJIQC5S4LXglDSwkmwaMzp8hJsMhxCyFaB04qHYlF0Sjbnc2ktgJteoD
	 4ecert6FDYJDMAIieCeVIWj/+07O4OAoo+GnzLASj+ENfKtCYg0XRCYfNaGV0GN4tbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=aaazen.com;
	spf=pass smtp.mailfrom=aaazen.com;
	arc=none smtp.remote-ip=99.33.87.210
Received: from mail.aaazen.com (99-33-87-210.lightspeed.sntcca.sbcglobal.net [99.33.87.210])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66B8606A31F;
	Wed, 30 Dec 2026 20:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=aaazen.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aaazen.com
Received: from localhost (localhost [127.0.0.1])
	by thursday.test (OpenSMTPD) with ESMTP id 791417b5;
	Wed, 30 Dec 2026 12:42:45 -0800 (PST)
Date: Wed, 30 Dec 2026 12:42:45 -0800 (PST)
From: Richard Narron <richard@aaazen.com>
X-X-Sender: richard@thursday.test
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
cc: linux-kernel@vger.kernel.org, akpm@linux-foundation.org, 
    torvalds@linux-foundation.org, stable@vger.kernel.org, lwn@lwn.net, 
    jslaby@suse.cz
Subject: Re: Linux 6.12.124
In-Reply-To: <2026123052-passably-asleep-5e84@gregkh>
Message-ID: <d256cd9-4e97-768c-34b-2d89f9c37964@aaazen.com>
References: <2026123028-amusement-survey-0212@gregkh> <2026123052-passably-asleep-5e84@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Wed, 30 Dec 2026, Greg Kroah-Hartman wrote:

> On Wed, Dec 30, 2026 at 02:19:27PM +0100, Greg Kroah-Hartman wrote:
> > I'm announcing the release of the 6.12.124 kernel.
> >
> > All users of the 6.12 kernel series must upgrade.
>
> Just a short note to explain why there was a "no -rc announcement"
> release for 6.1.y, 6.6.y, and 6.12.y....
>

6.12.124 is as high as I can go on an x86 system and it works fine on my
64-bit systems too.

Tested on   AMD  amd64 12-core and 4-core                systems
and    on Intel x86-64             4-core and x86 1-core systems

Richard Narron
