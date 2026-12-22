Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962399;
	b=tIfwylVC2T0HbcX+1UrJFQ8JvrgPvP60W34Kjo5sbPZ6ptYpHVqFhCZr8eJg6KzO2QG0
	 9P1tlRfPvQuGyfUiATPVFAhLDxT0tNYjOKsAnQUh8ZZjsbmei4whYv1nUYNcHJo2nF7PZ
	 J6IXHrF8pWHrbfXn481xBONHWWUYyhaWC+6t/JnaZHwKjlAtOrx+BwW/jRkqzTgXstii9
	 i3IEQcKlM8D/KrrCT4bu6sZGYJDlbDxyFDVQoHTFxrbywQMlgaQ6roxaGKTqhytBYWUCn
	 yWxPF8S8wJYmLPfP7HXHKD9EbSdIJK+U0Egv/EYUMC+KSqxSMTwO60lboG+EHoW0VJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=419Dgs11Wb1yxCZl2XkYnK2mbR4SpoBlGRNcEPN1mLk=;
	b=d7MggvxKSUw9dQ5xRk6Ihf9RLbKsaTjEwRZew0Qp52Zj1nk1LduJyvotD+vTahGzyXWw
	 ninQ+be+kR7kaZO4Z9lnrpxec82mshYoxQM61DvKc8pzp6b1Izif2mIzVQ/JuK2UGZOFN
	 Lq5kjBYYPOFYhkxTQupKfVb7nViu9fIJo1CzND7QLZ8q8eX8ybEYGjGO859tQAmFtIMiY
	 dTyS276Fr4Ps7TZ49XyPYeF4lBJu+JnQU8g7SRWWubCtpsNHuQV44iErvxnp69Utjw12D
	 0xSOzBCGvA/OI8vGj+SHjpxBy03TDOXGsUgGLbyQjKz50R24wW5TEO2G3R9SRxgdsbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aCp/P/Z7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99035606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 17:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCp/P/Z7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7D8D1F000DA;
	Tue, 22 Dec 2026 17:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962399;
	bh=419Dgs11Wb1yxCZl2XkYnK2mbR4SpoBlGRNcEPN1mLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCp/P/Z7FZ/1fjiH/JHRioFuPqvstOzDjdOdOrgZMKmVCR5aKpYGbRKEP6+Xybxyq
	 I3eFCGY7m1zQTH0JiXBVca69oi7zcc+1tHt8WoxxZx3+7U8VqqoaAXu67QRqYA9wht
	 cooWtIj+9Luy82Bv4D6DoDHt2uSdOZhYkGe9AwM2woSQ/+9nqADPd5rmWCz2Rkis4u
	 XFACgfxfabHnzBmkZDvTOgm8TVzko+7I4Mkn7GRF29lS5DsFcIZLaNIrXHqxMj0oIH
	 rvJgjmT5XkMjaBazfbpuuwbJRh+6NnaTORPrcay+rXJwpbQKfXeoNoG/1BJ266NzlN
	 wY794aKI25tXQ==
From: Sasha Levin <sashal@kernel.org>
To: KernelCI bot <bot@kernelci.org>,
	kernelci-results@groups.io
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] stable-rc/linux-6.1.y: (build)/tmp/kci/linux/fs/smb/client/cifsglob.h:2149:34: error: incompatibl...
Date: Tue, 22 Dec 2026 12:59:44 -0500
Message-ID: <2026-12-22-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179786874427.584960.18145911521546784231@kernelci.org>
References: <179786874427.584960.18145911521546784231@kernelci.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 21, 2026 at 03:59:04PM +0000, KernelCI bot wrote:
> /tmp/kci/linux/fs/smb/client/cifsglob.h:2149:34: error: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
>  2149 |                 sg_set_page(sg++, virt_to_page(addr), buflen, off);

This comes from a9ff6961601d ("ARM: mm: Make virt_to_pfn() a static
inline"), which was queued for 6.1 only as a dependency of 188f388188bb
("ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch
code"). Upstream converted the callers first, here 605a97e8398a ("cifs:
Pass a pointer to virt_to_page() in cifsglob"), and 6.1 has none of
those conversions.

I dropped both from the 6.1 queue, along with 7e8edf55cf72 ("ARM:
keystone: Replace platform SMP with PSCI"), the other dependency of the
fixmap patch.

-- 
Thanks,
Sasha
