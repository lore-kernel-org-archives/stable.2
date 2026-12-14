Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237111;
	b=MKPDSwaNa6TTZD7nwGXJVGgb17VssrkgsIfgFtDDqdnwTEjY8jsDqozPBrmdrl6agor+
	 cfFMJ8fs4lVmhmlORu35bDCOO/WH2ER+Tf5Vnk/f8EOzX/h/P6rRlng3ORMC5Da9fvA91
	 N7bK9n26MM5hhPl7aqXSzYhkcrfaIspBJ9UKBfuVrY8Bl8tMUqpK2UQueMC9dBzI9tubE
	 y3+yB7w8kZFqZ0MEN8ZiGeLty1+GOg2v0lIHVmvnZHiv2acCh4x0NQnlFaz3VTCOyBvo6
	 LTieTIGxJxyup8nL0g8uRCGPx6OoTfx6oTcLqPqKXvh/slYkG2pGZoxJW7omvjzkwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237111;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qDczyYUMqXCs8jM0KgcRM7ANwEr0CmH4qRv7xxFC45A=;
	b=HQkuwuxYnEpsmSlbSLcGYCLUQo8Fq7zu4q+eEBOv8YsNiZCLNmkExPgK7NLi0DJZhpu2
	 M/8nVToVYb6XYY+wqDOHFkMN55gniJLJmbaQifon1WOxzPGxuw1sDSTtboTzckefT3mQC
	 zdD1BFrBpufU0iCWIcc0s9VzgxljokcGBXnXgUCPF+jc5HEGM9WtZraq4mIcjsQJcgFIQ
	 TYeW4qkeu6PQyHzTaikoEgAWduQgiNT07kF7t92ZL3IQdhrr2yt4AHWN/JNeas+qTB5zm
	 G47mL6ka6lmbEzDLfEjq52g7m38q17e3e2C7qMQM0M0uzCn8Gf6kZKp8n+oQRtjK0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ow1VnGbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13ED6606A31D;
	Mon, 14 Dec 2026 08:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ow1VnGbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B5F1F01566;
	Mon, 14 Dec 2026 08:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797237110;
	bh=qDczyYUMqXCs8jM0KgcRM7ANwEr0CmH4qRv7xxFC45A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ow1VnGbfnz/g5a8UDXz9v5T+DL7Kv1EPp/srHwILcodxtghGKgmDQ8L/LVtYdr0Ba
	 5s8eqJ6RHu5fKwGmDWSE17POVlamSaCU5JP4ygp8314twZkA/sDTwm+EULMUju1zcU
	 VUPHrC0mjshwb9JN/BmM+SW3F940F2MWMTGUFtr8=
Date: Mon, 14 Dec 2026 09:29:27 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: SJ Park <sj@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of
 CONFIG_MMU guard
Message-ID: <2026121412-degraded-substance-228a@gregkh>
References: <20261212202418.664587-1-sj@kernel.org>
 <20261213220142.7760-1-sj@kernel.org>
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
In-Reply-To: <20261213220142.7760-1-sj@kernel.org>

On Sun, Dec 13, 2026 at 02:01:41PM -0800, SJ Park wrote:
> Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
> vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
> unset, like below:
> 
>     kernel/fork.o: In function `__put_task_struct':
>     fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'
> 
> Fix by putting the definition out of the CONFIG_MMU ifdef scope.
> 
> Signed-off-by: SJ Park <sj@kernel.org>
> ---
>  mm/mmap_lock.c | 2 ++
>  1 file changed, 2 insertions(+)

Thanks, I've reworked the commit log text a bit and applied this now.

greg k-h
