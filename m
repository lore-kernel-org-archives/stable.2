Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245038;
	b=cpLXGA3Um1Tqi5Op1lT8B9HglzsvHV9nlKzZ4KMrlKOkN7Yep9jkAOpESqo00v95Wyv3
	 0b/LD0P8NpVCn65/WhGBpv1GQoi8GzyU82ok1Rc/e72O+A4UOf4qxV06IJuFsGm3ZyNT5
	 RP/yxQ8/U0mJWZ1yYlqtmpftuffP4+80suKw/ahsD/Z4kyJr0nNC17pzADpap+miadJ+Y
	 ebX37up9ATncovnUvw0TxkXOF8iCGQuQq3jqDrhIo29Iz7optqwxgAI/O0RFBbwj/arEv
	 0vd6u31wfSMzFa/nHLUxy9/t5h+G2QaiTxBYoXjsTS6gV8GvbY/vURG4vvjnVoP5wqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245038;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N4FZFl/Z8gO1jZfSM8ZIpoeNbVP7frpqjUGIoVwqMp0=;
	b=CNLR5TIiC5q4o7qJQZZ0Z2KbL7a4Q9+t8dQYghI2DIElSHA3I9qGtc8RTgT87lQTV++A
	 XFOYRuCGFiORPuY4viyM7WjNRlu/XcB6ueLpOKnjndPKYQPGmz+fFqYXtG4ka7JUTKtxk
	 OFA8nYxV32DfHE0JL51F5kDvBdRQtiR1JPJm0dBCFfRSNZZokiQ9CbFHlYwQsE070H0mx
	 0WzDSWWj0pr8+HzxXxRc68GilsiyYe6oq5ZMZZFX3aCX5gV5aSVL+Tbgw7tHd1iIEL3c6
	 AssDCMp6qt6EkVDE4btdicqW3awXhdVNharvZAnGtcRbh9xVwRko3IBQJv7fdHmTh2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oqFaVRK9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CFC606A32F;
	Wed,  2 Dec 2026 20:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=oqFaVRK9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6021F00893;
	Wed,  2 Dec 2026 20:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796245037;
	bh=N4FZFl/Z8gO1jZfSM8ZIpoeNbVP7frpqjUGIoVwqMp0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oqFaVRK9QnLNK3iuQqIftivqCz234EfgnKGq+zIyEuL8kylKSfwTRf8jgEpTBgexU
	 SlQqJHmJ5dWeJbhlglExLzBsNc1mSQRvTZuiKYp6jdHTNJMhRP1Lz5NZZ6m1p2VJJt
	 lA7m6RuTi2OcapFYRyXttqWamMwL5OARyf4oZwf8=
Date: Wed, 2 Dec 2026 12:57:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Dan Carpenter <dan@pereq.eu>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, Nicolai Stange
 <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, Dmitry Kasatkin
 <dmitry.kasatkin@intel.com>, Karthik Bhargavan <karthik@pereq.eu>,
 =?ISO-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, Dmitry Kasatkin
 <dmitry.kasatkin@gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Message-Id: <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
In-Reply-To: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:

> Pereq is doing formal verification work.  These are some bugs we found.
> 
> * Dereferencing an error pointer on the error path
> * Not implementing the RFC correctly
> * Allowing garbage bytes after a signature
> 
> Fixing the last two bugs is just about correctness and they don't
> actually affect real life.
> 
>  lib/digsig.c | 11 +++++++++++

Thanks.

hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c 
Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
LIBRARY CODE status: Supported
hp2:/usr/src/mm> 

Someone please change this!!

Also, Dmitry wrote this in 2011 and may no longer be @intel.com.  Let's
add his gmail.com identity.

