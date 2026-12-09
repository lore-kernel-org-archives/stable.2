Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837613;
	b=IhDUhz+FBCOEyh9UxyLdoD3OJPzzVI8VJI/sEGtyVqJ73kglSARV1nUTm6wJHHaQKUgF
	 ht9Igabt+goDKDkk9vBLiKBsPPRikhPXTzdQ1NfF05YE60Czisv7AmVrldUnxMfwULx8H
	 eDuKlouhtE8jXQPnCsmMTzHvfrSLJxADhfz6nSONUgAcokEfB6Y7JR6YMsOxHE/ARghPe
	 oeMDSa9l72DIAPjzhjCUG3BW9Do8TProxPOV+hd8kPJe5c6bzxmmoUErDDXgUNjRgIYLN
	 QdD2pKkbaslNrw8Z9COj7DCOWirFcA4Y8KDqaytuzAr+KPuI8VPp9zPcLkSnemSEzWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837613;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=BqzdNvQ4m3aaXBpLaMXjht27HMxhOu8FJp7lkXc++uA=;
	b=uiK0wXoB/TuLhhAue96tYpg2Vc2bsdAv8A5ho4ud0ONyDaOgwXolBmHhU8uq3mSQEg03
	 i1/Q+iRVh/g2v0l8VkSX8ZB1Qhp9gTAYmAQc0s+tSrBXDiN7jM0Vnnt96Pkh79mQ3GEwI
	 QRQxxXlfqmmsfDg10j3D2K68UwVXm8eqMj1NNsRSFjJUNTUbF0+FDHCvn83bMsljPOR0y
	 mB781wXntoESfLhQ77KVajxB+7r5bUqDFYGamGIn5t3PEpjpZJ7sY4nF3TvXapUSZJi2R
	 /TfCcI7VGgrHyQVOHJzy9WvYO1Kyf1HM41LnD4fHso2RFhs7/etJIKdpHZbapBeVRgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jDVle8W/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB6A606A682;
	Wed,  9 Dec 2026 17:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jDVle8W/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FFA81F0092B;
	Wed,  9 Dec 2026 17:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837613;
	bh=BqzdNvQ4m3aaXBpLaMXjht27HMxhOu8FJp7lkXc++uA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jDVle8W/7piU0wAQXYWjeaYwRlhcGLn+lI2K3OhXOsSOOjm5sq+zH8sHzEO8F7zPn
	 /rgVdKUBe2OCY5OqYUaIYcKpCQB4dDpLGcNMEuY6dpCVRg8tY0rbuVZNj+2GYvCEvp
	 WKTDSfmSndR1dqaeoASSEfUn4Qht49nOGsG3H+elUsRW0rOLpZtkgK0hat/O4nSVxR
	 jOSX73lBLKEd8R0zDFbY0mfpjMQPOX/kusKgmVRbZ1l1tU/n7aJ1XEE0sT0laqUlsS
	 Tmwk4EutKwAbP+rNDqvf2cxNpGdyi1qlnCQiWCULalSlwl7wYdaoAI6gsYrBfnyDbF
	 8dgc0oZxahy0w==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Priyanka Mani <priyankamani2100@gmail.com>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, 
 Florian Eckert <fe@dev.tdt.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
References: <ee85f4614c5e030d7636ad60502249478d3c6469.1796024108.git.priyankamani2100@gmail.com>
Subject: Re: (subset) [PATCH] leds: ledtrig-tty: Fix memory leak in
 ttyname_store() on timeout
Message-Id: <179683760941.8380.5589291575605282993.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:33:29 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Mon, 30 Nov 2026 07:59:50 +0000, Priyanka Mani wrote:
> ttyname_store() duplicates the user supplied name with kmemdup_nul()
> before waiting for the trigger work to complete. If the wait times out,
> the function returns -ETIMEDOUT without freeing the duplicated name, so
> every timed out write to the ttyname attribute leaks that buffer.
> 
> Free the buffer before returning on the error path.
> 
> [...]

Applied, thanks!

[1/1] leds: ledtrig-tty: Fix memory leak in ttyname_store() on timeout
      https://git.kernel.org/lee/leds/c/78dade4e33cb

--
Lee Jones [李琼斯]

