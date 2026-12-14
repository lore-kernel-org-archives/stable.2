Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266944;
	b=rkG0lT/7D3P2sK10Pn2zJTrNR3QLdtbtM65vnsZa5JkLnIW2Q4Juz1Tq7etiobAoHbxi
	 F01E9/K3VeuJLSYTAwLsG04iRdrmKja7JbQurppz9aB8aUzXENFhd/fok0m7T3i8nZbqU
	 z4vVljjrocFGySWtkHCrMuNeZSmf3JLuQgrG5SxQUc07/5qhock1C4nI+5XyTGTA1BCpA
	 9CMEfgoLmulP5SM6gThPfWe/a4I/1k2PdI9M2tJyH6rb8JwL16qRsHYyJhSO1JFrm4UV7
	 95VQ1IY8mrh4PNubIHX4OSpWDCw7EIzpH7K3bzhRFCSvaAvJ/terKTEqYlGiqAG43Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266944;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9pjhcLFifFLtrKk5M5S9t6ldeCcIzm1TWUD0drBI6X4=;
	b=v+jj5aqmj/dCD5Zf7QZEpWp9S3wKqZkr7rxY3HFvcFqTxfQ68rBwewR9yIwsBBQ2ZXht
	 GE7nel7EXncXbduyNNQnEN1qFI7d0ykISMDsj5CywQ4o2Mx1hb7vLb6Y7dou7/FHE5d3u
	 d7JadEYBybsVJCPSQuc60lBjLQqbfkOfq223kS98x2Dh7cy6yxkSVi//DP+yMJ4siM/9n
	 BcPUPhAXVb1Dp1HafZdYfx/T74XcWLc3O9gvTugdtOyISJ8yymDmS80pyIuLdnzTb69N3
	 EtW2OF6sZcWxVLuSGDJPcWvJSsmNj/YO8YEvd+ynhcxfrz+l48KrFpMQIFNUm1PgeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbobuvAu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648CD606A32F;
	Mon, 14 Dec 2026 16:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbobuvAu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A5F11F01564;
	Mon, 14 Dec 2026 16:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266944;
	bh=9pjhcLFifFLtrKk5M5S9t6ldeCcIzm1TWUD0drBI6X4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jbobuvAujjv7dxChGTRLWHYNkkCvN4jzmCalw+rNCvprcnQvCx3xdu9ikGiVBFL0M
	 1DoOVJj10TPwEhLsLEEEP8ooFQq20S50LCpRlEBcH0KgtmszNQXQ2Nh9+A9FSGueDU
	 9QAEK8wX5wJfyEWM8SbAaMH/AJXT0KCZOSiESe/lgBTn9BzbFYobncAYR0hkf/vJHb
	 nQuqZ5vyK2gXUo+iOFNXYfgcyubPUpioN0BQqF0TjVJNIApm+vRU/coCuIq2m7j7sz
	 VkBfBe0xtlyoy/pakQDHvnoeYOqMyVO088xwivLMVsov6uolEmRcbZ/LIzL9Y68xQz
	 zlCcCWYtNcYcw==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd9ET-0000000Bs0F-1p6G;
	Mon, 14 Dec 2026 17:49:01 +0100
Date: Mon, 14 Dec 2026 17:49:01 +0100
From: Johan Hovold <johan@kernel.org>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH] USB: serial: mos7720: fix use-after-free in write paths
Message-ID: <ayAd_WHDy7ISqnT7@hovoldconsulting.com>
References: <20261204162044.17524-1-25031212351@stu.xidian.edu.cn>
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
In-Reply-To: <20261204162044.17524-1-25031212351@stu.xidian.edu.cn>

On Sat, Dec 05, 2026 at 12:20:44AM +0800, YuanZhe Liu wrote:
> The write URB pool is allocated at open() and freed at close(), but the
> TTY line discipline can still invoke the driver write_room() and write()
> callbacks after close() has returned.  tty_release() calls the driver
> close() before it flushes the flip-buffer work, so a port that is still
> processing received data can flush pending echo characters to the driver
> and dereference the freed URBs.
> 
> A KASAN slab-use-after-free was observed in mos7720_write_room() while
> reading the status of a freed urb, followed by an "urb submitted while
> active" warning when mos7720_write() tried to resubmit the same freed
> urb.
> 
> Give the write URB pool the same lifetime as the port instead: allocate
> it at port probe and free it at port removal, after the URBs have been
> killed.  This matches how usb-serial core manages its own read and write
> URBs and makes the write callbacks safe against a racing close().

This isn't the right fix either as I/O must not be started after the
port has been shut down.

> The issue was found by exercising the driver with a virtual USB device
> during automated testing.  The change has only been compile tested; no
> physical device was available for runtime testing.

Don't send untested patches for things like this. If you found this
during fuzzing you are able to test it as well.

Johan
