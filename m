Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630133;
	b=iSlzyM/rEbXj9j/KCurMs6rKO1AKcvKGc2dRdhoas98aVz7om4wfO0T4itqyAAQ77gnu
	 n+g8WRtieljgDuEBMbv2YYnpsXp9SW0V8Qm/F6G2YjyFqnK3kCMn+hF4bX+nBAGTsoOop
	 Fs7i6MlpsRLY81UVVpXqa7AYJx+EYxe97/gFwc4hZ/H3QlOLJqDysBWQT7nabjbn47+r7
	 tq4gAeI6AoHN4uVT+PoS9aZOZfuntXuDbRzia+T+yOI/Cr8Jq/hIHVPcvq7kXMgnnjtuL
	 mHNyUNkyoIvkRjCIvOqfS7UZYm1jBr9oGz4z7GakgOBRXWeU6G34V5x1KgopPjeUC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630133;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0702ozDEZ/Q8NCR/1cOsmEQl19QG4WE7ta70N1ei9gA=;
	b=UsOMzVx6KE/02Dsm2+UV19svbND3ru8a6erf1gTN5LIMEQVImNrg9UGn4GayF//JOGZk
	 z6VcI/e836H2dg9yJljbBDkNYYIai/XIADcKKEU63jOo6q1Ak5a+hxNx2OXCLGQTTJfmt
	 Wc0tpPgDNqw0OhuXGrC2KfYKnv3rfVMNrH7SX27ho7lGg7xVHu6SzLHsLJfHw7X556y5c
	 FmdpNppthaiaVx8xEii85JfJFW9cegTPuBtBRFBzltL/yTh6ZJwJGVfi1OOdHo4E+Yvyw
	 y47O5aaHXGuoTFF4gVWplC54VrJVoocHa1FoLiwdVLVpRTjstmX6N0TUkRHsNA22Dog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHYY1xhH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06AC8606A332;
	Mon,  7 Dec 2026 07:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IHYY1xhH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AC961F00A11;
	Mon,  7 Dec 2026 07:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796630132;
	bh=0702ozDEZ/Q8NCR/1cOsmEQl19QG4WE7ta70N1ei9gA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IHYY1xhHmoGiYBy7ibQEAI0p9dNcJMuyrbrjK3iAhYZdFjj+xJT9UWInIznchDKHQ
	 1LhzvlkL2jL+mJQqyoLfOTMm+/DC/aDAlHuxQ46IQk1EwE2jVxr3UMB5tUeI/uzJYk
	 9KbnjsSw8NgjXbA4/em8bVMH1iK92ahy66AIpMEU=
Date: Mon, 7 Dec 2026 15:55:34 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Zhao Li <enderaoelyther@gmail.com>
Cc: stable@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>,
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.1.y] wifi: mac80211: fix use-after-free when MLO link
 setup is rolled back
Message-ID: <2026120713-half-relax-e473@gregkh>
References: <20261207053141.53959-1-enderaoelyther@gmail.com>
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
In-Reply-To: <20261207053141.53959-1-enderaoelyther@gmail.com>

On Mon, Dec 07, 2026 at 01:31:41PM +0800, Zhao Li wrote:
> commit a155ef2ef79531c139244289c5b8f15c05d16a0e upstream.
> 
> Rolling back an MLO link addition can free link containers while RCU
> readers still hold pointers to them. ieee80211_vif_update_links()
> publishes new links before checking for duplicate addresses and calling
> drv_change_vif_links(). If either fails, it restores the old pointers
> and frees the new containers without waiting for readers.
> 
> On this branch, readers such as __ieee80211_beacon_get() can acquire a
> newly published link and dereference link->conf. Wait for those readers
> after restoring the old pointers and before freeing the new links.
> 
> This is adapted from upstream because 6.1 lacks the later per-link
> rollback cleanup added by commit 952c02b33f56 ("wifi: mac80211: tear
> down new links on vif update error path"). Its CSA and OBSS completion
> paths also queue work on deflink rather than the newly allocated link.
> 
> Fixes: d3e2439b0f33 ("wifi: mac80211: fix link manipulation")
> Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
> ---
> This is a 6.1.y adaptation. The branch predates the per-link rollback
> cleanup that follows the grace period upstream.

You changed the text and lost the original authorship and signed-off-by
lines, making this impossible to take :(
