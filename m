Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998821;
	b=HgDXMa3NF2/UTra8fYrD547CyXwZS6oNXx3VtEHMxGWLbdozZjfS8fJpQTfEYZbhq1jl
	 dbK91jvqG2gjT2UxDkH+B18kHfmqoaH5KfFaZELrKqyDuLqjIuzC4KazYOWPyQLkq3ghi
	 UZQ2K2ALWGKBnAp+eXQRGjX4FEvFlYWfaoOH+Lvn9InqtW7Enl5lhIA8JjH1KFSsPthY8
	 JZNPxVdE8VoYxCQZChIDInaitSY2775BMPTMMZ5O5feGcSLtPcaKP2LBHbXFVozvkuiYc
	 6codhZb2pC+BKPM1H8bbMGEzdOZh9Mw0EH8EQ2fFhxgS1rjBubJ/vXWAlY4DW7WIgwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QnXeT7dXKtn5aazZJwYrHqbCFfQJJuVuQLhoBjeu+80=;
	b=EZ88a6gmXULS+VBVBqYL5iJgUOflMy3BCNuCydeFPb3uYh73kSEujdISoSWDC9ZYPNjs
	 +eULoN3g21gxG1jsebgYn2/6cpTK+7c6skLZDbQY1W6ik9a3qfEBMuMiiYn+9Xy3iIuqC
	 Dhj7YzT1ZdcKBTEhkTKlGlkcsUJJ3YJ5cipnvmxSKzr6MI6jjSpi4Xnc8k7+LoZzlymy4
	 3UQVZAFT12P9C0hhN/jBkF38qD5FKe3ULZYadr32w07Cd1o7XHGn9ekvCPpLQRAmbIEKv
	 x1f2EDc8nA1clGKUDHDysVnyOp8Hoiz3ZJn6zoN2Q11Mnif/wATNF/EONDzdUP2rzLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wjUsV81g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCB8606A335;
	Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wjUsV81g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9986F1F0092B;
	Fri, 11 Dec 2026 14:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796998821;
	bh=QnXeT7dXKtn5aazZJwYrHqbCFfQJJuVuQLhoBjeu+80=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=wjUsV81ghpRT34z4iXXq5mBPpGZxnUkSwTQ/0Ba1VcFApYF+/l7t5GON4wbVgOxXD
	 6H2mQf9ukz+JhcIBrkHU735DcaLbqnEgBu1Yfs7ZoxOyQRCe1++jlF+DJUOUNY0kFz
	 lDB1rozPGK4fZPepy6npznmUsmpMUHoxY2ta2g58=
Date: Fri, 11 Dec 2026 15:20:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: luob87709@gmail.com
Cc: Neill Kapron <nkapron@google.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4] usb: gadget: f_uac1_legacy: fix playback_work and
 endpoint teardown races
Message-ID: <2026121155-saturday-constrain-6077@gregkh>
References: <20261208074022.477-1-luob87709@gmail.com>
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
In-Reply-To: <20261208074022.477-1-luob87709@gmail.com>

On Tue, Dec 08, 2026 at 03:40:22PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> drivers/usb/gadget/function/f_uac1_legacy.c has several lifecycle,
> locking, and request-leak bugs around playback_work, out_ep, and
> copy_buf:

<snip>

could not be applied to the tree, something went wrong with sending
this, please fix up and send a v5.

thanks,

greg k-h
