Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588505;
	b=c+rytPTibhzxNERbmw5adyDNBQAtzXZRH+Eww5A7IiEm5JjCHkUTSTogYodrWqVA6Uar
	 9oXecwfLVyOHLg7Vq4MbXvy6TlaFz2psI9p/AJoX0YQroBd87nNNBTUUXTmyJikyzMbMM
	 EXdF/eZLMUxnlSzdU53ymYrJWNmDo7to7ekAIbHlKS9WBisox4zRLh55R/mU5aFbT30AM
	 44LlMqMywkgdhFhjyMV4vMZ07WS7nCzPsmaVMVHP7haHrdmbOXr1ORAiBoYAnwQaEdAsN
	 doejET3EPCfmZYK1CzSJLvoxoyS8tHUQl+6j8cmsA7f2cefd0Awaq2tIs0UvpXHhYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588505;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Nck3nkdmtD0Pf8Ap0ztP8FjSTF0aESQcOFLysbuXTUY=;
	b=TJKDd95apZcG6MTSR+XJ3OPct+b29sP6EHmVq4gD2FPMz8RKdMzAdC4jovQ31SvBTJZq
	 f6KXIASDDbN6K9yIIAfqofoe2NWG0qgq1CFypFTUXRMTTNHtXoWKajpT0bJF2smRrjWXx
	 NeFCCpNNKOpN0d+XmNXKnqvrZ4UbFfT9U8d+WU2QVYs59UeglAzXCGmx2UyqPb3ufeui8
	 vYjSUwPqdXblFSUGxjLbAFmfPs0dHVJmvyuAXGl3b8N1oFYFxGR/qXIWsorxRqRN/7uRs
	 anGoex6AenBun+5Fz7HSlnfClkWcQtAUyyx9itJBYMCcb6ksNUbHsSStZwgkI2I40hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZPKtFz/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE54F606A32D;
	Fri, 18 Dec 2026 10:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPKtFz/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29AF41F000DD;
	Fri, 18 Dec 2026 10:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588505;
	bh=Nck3nkdmtD0Pf8Ap0ztP8FjSTF0aESQcOFLysbuXTUY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=ZPKtFz/o9PsUQdr2wqQIA+kHabag/o7/rCDC8AHzXyKmwTfe/Pm3yTgQpKfGhLMsv
	 AxlVmhsF2EsMkExkCSA1psmlCYXKShe+KIkiJfZss5CnO6OKFKgs1dD62ZjXzya4nw
	 ZFL17VnH9yj3dxEpyp+AddNBRORcpuQFxffZEd+52KSS43CYELqHj1ucpQ7H+Ylbad
	 p2rbSzI1BcZ6Pg9J6qBORHaeWo14VOIVNksKYoAduRRuQyYdo1YP7XjJQwApQxHr5P
	 h0oT0tahtzUTX3mZYJSMONBqa9f+NYm9UySWHt39uUfMOQP4JyK6Ae+WQ6ulQn1RJp
	 Ho3Bi4gPA2WxA==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 09/10] tee: optee: Preserve notification arriving
 concurrently with wait timeout
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 Gavin Liu <gavin.liu@mediatek.com>, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-10-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-10-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11495934698585032033.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=900; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=/PhbcaONbjUyXD/IYToHMU3NRL6vPyDsKn+Isx8fMi8=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf/+VVj6jUt/qpnsBQb2iVLrBdftvzHn1F6blL3mB
 kX/lOKqO0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAieeyMDJduuAboBmzRbWDv
 DD+y6Z5+wP+HP950dISw2H2RVZPdbM3wTydnUSef5MEGjtVxdt3vDydw/s2PFz+wS8f7L1+GaM1
 LNgA=
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> In optee_notif_wait(), if wait_for_completion_timeout() times out and
> optee_notif_send() delivers the notification before optee->notif.lock
> is reacquired, optee_notif_wait() still returns -ETIMEDOUT and removes
> the entry, silently losing the delivered notification.
> 
> Check try_wait_for_completion(&entry->c) after reacquiring
> optee->notif.lock and clear the -ETIMEDOUT error if a completion
> arrived in the race window.
> 
> Fixes: 14ca6401d870 ("optee: add timeout value to optee_notif_wait() to support timeout")
> Closes: https://sashiko.dev/#/bug/linux-f8336f88-5583-4ce3-84db-1dd236ce0fa0
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I don't see this fix as reasonable, timeout window is meant for
notification to be received within it. What caching it afterwards adds
value here?

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
