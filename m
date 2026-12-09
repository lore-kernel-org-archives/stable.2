Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807652;
	b=Fjr33YdvalR+iu02gXMFD62O7F7dw/gcqSZlWDLwvQrGjT2DsBEIuim/KddjM5okEdR2
	 0aiRbOwolOGd91wkyAxUWUfFIfLBjya5TMNPTydB9yNDj7p+AwDkzVrgTXT178mJ22ShY
	 Hm1bucRbaSq7Sc6u94kSiJxYtyxMUTOBzNnUxfZOacPhpTPx5+V1eD2lMLpDqyKQ2x9TF
	 CCuuGIWXUSyYTHm3ZEy8k7TINvTubI4Qdtnav45cUNxw5sGh6Y5DN9woZ99b+dqw3uMNC
	 r/vJSjFd1KD7cHR1SVROqZgq+We5vhJ+KjmMmBKe278HfB6/E0eOhAjfUiloYXYTVMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z/pDJ6vTrRUkYwNHLyRgXCllhd3fzYMtHkR5bX5+1jo=;
	b=DtLMa+j9kWKVYHIj64G3fcWpB/VSmzKcmSLOABpYV0d3cKylRdvKrIc943AB8QNccrAd
	 +bkcMcqIAQwA5WQRFrLEGK/xHsogz5/MNeDhErnCkJ6LqPYBq2DIXkT3KaZe7FzIB7udl
	 5ParP34yFH96WXfictU/oA+xaias45aLAJnAhbCVQvbH5xuP4vrTk3D/G2gXlMFdQOvWF
	 cRzkKigaoQ8f59tRcdNioOGkBtCbJdhxno1xeOLoQi7ml2oSbQuXy3Fm+ZYoAzQoJ8v/W
	 LJdoeFwnfjaAa1oXYudEnx58bujHncumY97MVIzUsCotX5OrlvgE8wmSS67WzJub+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZeshT/XO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id A3892606A31D;
	Wed,  9 Dec 2026 09:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeshT/XO
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 560FF1F00936;
	Wed,  9 Dec 2026 09:14:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807652;
	bh=z/pDJ6vTrRUkYwNHLyRgXCllhd3fzYMtHkR5bX5+1jo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZeshT/XOaej77xneMCXgkRCNhzou/WWCshovdeF+sUfk5TWZG003Ack1dFe42r6go
	 VQoTGBGNUHlEbrgnOlYOX5zyQ8TQD01OdUZGzfbjMeCqXN1pSTMomfNqwpg19JbKM4
	 WtlEbz2UUKajqooHpfVUtouF0K49E4G6SXKzTgk4XLPzWAeNaE5SyfVZkIVpoXNs6j
	 nRe6zeljHd85vrlKklehVYzuEZ54fLX8RtgHFFGoIRwh/zM0sn54CI2eylmXdvbdZS
	 TcnOJbtkW98WbNE8dBP7i+nG3RQMPGggjygPpeXV1NlvYlThyC63iQRKF9yQfEeMN4
	 B4J9MthQoBoLA==
Date: Wed, 9 Dec 2026 10:14:08 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>, 
	patches@opensource.cirrus.com, linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Message-ID: <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <axFcB-FEomsVgqOe@ashevche-desk.local>
 <76b37401fb46d112333b5490740b6dd1@gmail.com>
 <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f>
 <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>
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
In-Reply-To: <064ce56003fd08a2e4c8b5bb3326c001@gmail.com>

On Tue, Dec 08, 2026 at 09:18:46AM -0800, Dmitry Torokhov wrote:
> Hi Bartosz,
> 
> On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
> ...
> > > I'll leave the decision on combining them to Bart.
> > >
> >
> > We can keep them split. Do you want to address Andy's comments in
> > another revision? I'm fine taking this series as is.
> 
> Please go ahead and take it as is. The only code comment was a line-wrap
> nit in patch 6/6, which does not seem worth a respin.
>

It seems, there's a comment from sashiko too?

  https://sashiko.dev/#/patchset/20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1%40gmail.com?part=6

Bart
