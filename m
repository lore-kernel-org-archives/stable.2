Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705122;
	b=FqtZCuYlTem8nJX6lyDdLpS2VINLA65HGDHN4ty1C3q/kDZbTyFxrwvXsvAfXMS/2BXM
	 5hNp4ixQ1Zimsy8sdom4BKdKwABXAczv1Q+qtWDrXNHqEY0VQ5oJXoRKmt8NphGMyBxlX
	 nFmAqOYlS6atMhsuRFHUR+kvfiJ7ZXznS5v8cMdn6myUTu52UVE9eFXuTTPqxsyOfrAwL
	 nW3o/l8UVPSyYOjd6eAmTxHgHn7LMZNW7lzFWQTxoswiZJ2IgQtzO+naz6qih450AE926
	 5VTP0q+/QFfPQ2OAtVfmGlBGgKGGMwxhQOvCQwqbnigxIl5cxSvE5L/Hv+pwXcCjVng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705122;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=QSMGPtFVQ6kWpUg7sUkECFKvCMEmp79aCNoOP0zobf0=;
	b=xXVxz/yp5ghfK7VXfz1V6rKEB/bWU9lrjOHO3YMzt3DiyCVeydcCozJVB3Y3P9in4jAD
	 /tevYEim3WYOPiMBbMfPT0am5idAkt8hgGU7eXXaEHgzMfD9BtHTEBDP/rP9veNFpjZoe
	 Hzp+8y3j0rBr7r84iHWlRXtKCDeFidjvOzRpmVgKNmqKo7/kNniiwSyyoa8yTYnlF3UCv
	 1LuVkrXErVwf0cN5Z0tdgt23y7SUFXYEbqRzZZkplVmORbAO1bneyjZZbz4RnH6u9Le7i
	 yr9RF5SU3if2vzbGliYfSzCEhOx0Ft2yNBJfZdFrZhGu3bBKVVfKjjL13Xb4wqNkPeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=aszhzagY;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=fHWj8Ben;
	arc=none smtp.remote-ip=54.240.48.63
Received: from a48-63.smtp-out.amazonses.com (a48-63.smtp-out.amazonses.com [54.240.48.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EBB606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EBB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=aszhzagY;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=fHWj8Ben
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1798705120;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=QSMGPtFVQ6kWpUg7sUkECFKvCMEmp79aCNoOP0zobf0=;
	b=aszhzagY4x2OFyEnQq0O2py2WltEWpQQ7JflgVLFLey9MTKjdRwyJusfAKZp7u2l
	MyXvOCeR+LPAnSuRT+iGm0ef3H/jUJCxmIMXkblxq7V+gfiUXrbs/4LLNusHFJbKr+Z
	m3f3p5x84ErES4frU+PHZklBK27XluUCtziDPc08=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798705120;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=QSMGPtFVQ6kWpUg7sUkECFKvCMEmp79aCNoOP0zobf0=;
	b=fHWj8BenAnEk5UqnLlnT0mRLO/dDYx/syNvDDjj8ifNK8xpd2QXgIQ0YtkP/JwPt
	xRm7+5Ak1DZrsbBlVEN86XR8dXsmDK1SjzM5k/aREa4rXyl5pSFycmL/DU7hE+xEVhV
	PfmHusUkFY8ly5miWd4osstMALoaQ5LYkbAX8rWE=
In-Reply-To: <2026-12-26-1-daily-reply-0006@kernel.org>
References:
 <010001a2b177b6a2-491c2f7f-e70a-478b-816b-891c826702ec-000000@email.amazonses.com>
 <2026-12-26-1-daily-reply-0006@kernel.org>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org, 
	Jason Wang <jasowangio@gmail.com>, 
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Jon Kohler <jon@nutanix.com>
Subject: Re: Please apply 3b34d6324d1f to 6.18.y, 6.12.y, 6.6.y and 6.1.y
Message-ID: <010001a2cb2e0513-3b91e75f-a9ed-4fba-b9f0-c9fc10d4c4bd-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Thu, 31 Dec 2026 08:18:40 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2026.12.31-54.240.48.63

On Sat, Dec 26, 2026 at 07:48:31PM -0500, Sasha Levin wrote:
> Michael, Jason, Eugenio: do you want it in 6.18.y, 6.12.y, 6.6.y and
> 6.1.y for that reason?

Hi Michael,

could you confirm this one for Sasha when you have a minute? A short
Acked-by here should be enough for the backport to go ahead.

Thanks,
Ahmed
