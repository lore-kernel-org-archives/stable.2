Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656142;
	b=raOup0C2VfrAYjBuIV/k2oyf+oUXfEeUjsoWiYtGUH+lVCmdN9y/VlaZ4sMss/i2F7sQ
	 ukXymIgLD/R8cX+pXcokfzlFQVNvamMrRtRwjVFFQLaF6zEUeShhZQcQTW3oiSjQBnLdL
	 QlHpYvVmjlzRPryy/hUs6o778wiBOZ61nopwqDZwS82e8q5U1aOVtYN7yiHHvAWjrB5rs
	 XH2SdewVcMtdrg5RhHscurMltON7KNi8DwbG8gVhbEu07JjSNI/3ISf0GREJTuYGZHiKG
	 4n/GBP17/rETwpMqgc0qog35Do+9WCcmp13JQrUcqT7cc6gX0AeDbm9ki0r4lnnNXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656142;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=JJuyexrOiqwtYfqgPiNkAB8Qs9CrgaigOsbG3zPbdYo=;
	b=VzYEx3g9BedeMSJ0nRJSWNLrwKFHUnP2Dsn00BJGcyx80JkBWkq8ws5wmmc+YvF0hU82
	 RMXRo+W8hHXS1HXCL+noXn/Zz1WMS6KqaJ55sRHIkgGIEXrSE69H1AqdziMDFTSyCG6la
	 n+m/zVDVhQmILKCjVWLcme04exMhsyaqe6UL/y8GC0Aj0Uixn8YWUzLnrowbYvHYpkJ2w
	 PMWwYXCq/jvwQ2naSjPrsPQEUe/Sk3eLe4Mkc3EB74gzOPKawvjRCZ8Q5gPsfNRy8ueuu
	 Q9iK1RYcAr1CPh5ObS4AfBf3P6dozUmf/2OnX+RjAa25nBG9rIlpBvvvPpCu5BQtl3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=0igEb27F;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B67606A69E;
	Mon,  7 Dec 2026 15:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B67606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=0igEb27F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=JJuyexrOiqwtYfqgPiNkAB8Qs9CrgaigOsbG3zPbdYo=; b=0igEb27FWCHpcQeR4oz74CaHTV
	UMG99hnj/fXlz2hWCHpXkNsKu/F0cktxk20GCxI7ibXmbBbO3dPa5YUZAczQqJ41oCjnnEjmQAksd
	6jKbMdCGjSwMhU28Iu7QwpXy7/13vzH+oaJKMG+tPkRRavLN67YwgCbJIfsfNu1BAz7o=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xaaKY-003jnl-3I; Mon, 07 Dec 2026 16:08:42 +0100
Date: Mon, 7 Dec 2026 16:08:42 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Lee Jones <lee@kernel.org>
Cc: Rosen Penev <rosenp@gmail.com>, Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>, Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
Message-ID: <3e80c902-72c5-42b1-8bb3-934a98ba3a8f@lunn.ch>
References: <20261203205606.3905705-1-lee@kernel.org>
 <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch>
 <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
 <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
 <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>
 <20261207103308.GC12361@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207103308.GC12361@kernel.org>

> This series sets its sights on squashing potential security bugs.

Sashiko says this is exploitable? If you can unbind the driver, don't
you already have root? Is there a non root way to unbind it?

    Andrew
