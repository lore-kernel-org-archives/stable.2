Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116548;
	b=lP9srRcQdjptHwuuFMbAhqQ9HBdEYuuQSYa+MlLAAXfOar1TF4LwewVWd++ZYmdH6pRP
	 rQrjkDg/9YKIJR3MvPiDASyQdx6GVEPcrGiq64EHSFKeVxgs3pLdhW5lMDTkVfb/g0Qwr
	 aG6fO7JRNny/irVaQ21cqyRVNUVGE8ebMLoslG2BE7AUvEO+IDyGDzGOXwTAWq+k57HXM
	 BwHi36aZS4LUVhDlUf43H3qG/dz4mFSZ0zM6tox/VrDC6uOUwT4KVn+8pmmOPm0siOCOF
	 hxSHcimDEy/5F/g5cDxk+iyDaPuFCd3cUOVHt+joqBIc4n1QR1109lh0iRhhwWtqlEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116548;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+i1TZt7EfInWinhokM1n9o+rgxTZxLAKr8fgD7UGKro=;
	b=cTliD6N0wI5e5ESSqU6aLVctM/V5g5z33HiQjRWkUyX48CHUtLALH37mB9EOc5vI5daX
	 sM3iR3oAfMqWnyLyuydwo7s36c25IbsBaoWUe27h2hkAkc3SMsbFLWNat+K/AiL7oJzbE
	 PD2HZuDVDA7WiEhKj0RZWBYCIATwefImLtu9RSRb97oUFYrXNzIwn/Z/eALgO/JKaE42k
	 BNdrtqYBrK5B9+1zJR27SjVJaf1NlPRbFn+VkhusiWhXjZiFjjdmLkLqWWtrmrGkJMcAg
	 LpCcsGUiObN+ZIJk1PuvTz5waVRZgL/6LdfPuJwsUaJ4FtMf/awRQJKvFgN5Lp2JQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUbpNS78;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0997606A31A;
	Thu, 24 Dec 2026 12:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XUbpNS78
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E6901F000D9;
	Thu, 24 Dec 2026 12:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116548;
	bh=+i1TZt7EfInWinhokM1n9o+rgxTZxLAKr8fgD7UGKro=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XUbpNS78bHr88XLZueYGlnGf/PnQ+NRICMQD9jUB6gHOkxgxMpzSGCTNbo1e803vA
	 kHmjUiponDMndZPJfNCLdqeJXXYkc3ac+d5sLqpPHDNbQ0ZPWyJmTG5qbm4cEl4Ptj
	 XTwa6r8HtmNgVYLhwCfN/cEst7vV4cYM+eGPWh4Yaqd0Y3z+lOWoZVeHfra48MZzT2
	 M8CEq+i9pplRUar9qjWOW+oCVEKhErMNeddxCYaF+KFAI5wPa5/jExkkqS5dyHkL9y
	 zZOchiRCxkms3UwkYv7Bp439VUYiMJoZDwpjfmwaPDAPlnmkyMIDKBD5rdp0YUOfD/
	 9tWghrsMqSlfQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 023D73C5139D;
	Thu, 24 Dec 2026 12:49:05 +0000 (GMT)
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
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
From: Mark Brown <broonie@kernel.org>
To: Zhiqi Zhang <zhiqizhangg@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org, 
 Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, dri-devel@lists.freedesktop.org, 
 driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
 <20261206024833.37825-2-zhiqizhangg@gmail.com>
Date: Thu, 24 Dec 2026 12:49:00 +0000
Message-Id: <179811654063.962067.7740418254421464829.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=610; i=broonie@kernel.org;
 h=from:subject:message-id; bh=A3uWtRx/DH1D/UQYGpc5Rw2cry9Pbw6EmbDSvAhsvv4=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1Rfb6FkwJnXm26+gfDecQ4Z2RzxK+t3ZG5c3eUz55R
 ekhQYFJHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZiI+TtGhlYGu1k8EiutAsWu
 +6/4mGExca7u1s05q0WuqHtur1Z6do+R4eXcee8Pbp9rVxO7q+hxw8+jbt/nL95y9luB4NLfSXM
 iFnMDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> component_match_add_release() transfers ownership of compare_data to the
> component core so the release callback can drop it when the match list is
> destroyed.

> Release the compare data on add failure and make
> component_master_add_with_match() return the stored error when it receives
> an ERR_PTR match list.

It loos like people working on a bunch of the existing drivers (pm4125,
wcd937x and wcd939x at least) noticed this issue already and added
handling in the drivers.  If we add this without updating them then
we'll cause double poots there.

-- 
Mark Brown <broonie@kernel.org>
