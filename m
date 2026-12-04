Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421032;
	b=izrYR9AveF6+PLoX2ru9o4IiGi7SA3M6vLsYsAnFBlW0Ag+e4aF6l2uZjYq3H86XVmVK
	 alUFZTPvhg/60gIxGoqYQ5Kin/w3YosYyxC3Yj/P0NQEgxtuO/sgscmc2/rKFJSzTc2eW
	 ROvOIDvhGyrT95uSDh7TWw7/iz7N263Qgh5Y+LyFS6J6VV8FPte1jNcQAsryGuZZ+fXT8
	 5tNvPB1SXHAjdHin/Dzph5g5mqo6YrTcUgTaa6MBcXzgWLRXpz7bC0w/qlXtljSZaCNpD
	 CNqoyOTS9iFclqJfy21KEdSEvN9ImCFht256l+XXAeCwqsLJbv5kKlopf2GoHwyy9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421032;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kmr3164qPFsjIE1Ad0vSvrYDlyurEZPVdeWesJ8sLd8=;
	b=EDYZ+WT6Qu8KnUV5L2H6aR1SRObO5o2e//t7IP7oA6wmUC2gEw/y5Qrw6O4KNfymHErR
	 /BgzlHXgCCs6CfcsJtxDREMaDFzMl0PbjspfnvJvBex/qfuRn7TFOzWoEUA7iPMRW7TYe
	 V7l3V0YmfbBEJZZAFx9jPKaizhFQCl8nNX250cz9YLf2fIsd7pDFSBVpzMH9gaaZdHiDw
	 TMARNfbghTe5BqE+qulbUw3RxrzU+K3E20qh9rfd/DMISlVumHdR91ZAClpyTJEEzGsfs
	 C6R+Bf5unzMMgvKHTNYFCbgwXGwef1w4BjU/N9siqZ+7UnmoAHqDlU2pL0tq1yaVmVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hNT/TXQl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4FC606A333;
	Fri,  4 Dec 2026 21:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNT/TXQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A26D1F00A07;
	Fri,  4 Dec 2026 21:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796421032;
	bh=kmr3164qPFsjIE1Ad0vSvrYDlyurEZPVdeWesJ8sLd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hNT/TXQl32sWWOkEcAdQU7PSroBnoRGH0JY8YdXYzNzMKFLSQhlvhuh830xLOybVX
	 7Qfbk1BCvFYws2Soaztrl0uo21c5L9/5t5jFz1HsNv4iLlwHgMClL758Fbjerbsqfu
	 vTPdjQyji82mVPwqEp9s0htyr8t15zk6oIgIx9GI=
Date: Sat, 5 Dec 2026 06:18:30 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: GitMcSwig@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix woofers on Dell Inspiron 16 7640
 2-in-1
Message-ID: <2026120508-silliness-filtrate-8737@gregkh>
References: <20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com>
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
In-Reply-To: <20261204-dell-7640-woofers-v1-1-4366d1074041@gmail.com>

On Fri, Dec 04, 2026 at 08:31:06PM +0000, GitMcSwig via B4 Relay wrote:
> From: GitMcSwig <GitMcSwig@gmail.com>


Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
