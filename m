Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598387;
	b=rLF2LKHflGLa+SlUCdZU1AE3PqhojVRXcj+tGvMZaf9fEjCL69n8BvAj4/N/1s2D6VYc
	 d6BGtNiSwGstaG2CHO5CWXU0fHzJbhGaVGumz7dCCCLQ4IstLHxpE4qmVnjHfuRBlfR39
	 3xgCy4VqV7Sne7T1S8SWZUYKi3OoSmplotMIsBpkRtq81ylug5AMNCzu+6LpjOgxqr1s5
	 +xr5WVLQy+CNaYaarC3uJPPiTxEa009hmp6ffR5+GrhslibIvUohLSr6IVErZIaP8nfD7
	 uDnRMqI1/RQ0qbraVDQAyV3Dlw8qxfGNrfMjjRoZtR7iVI4Lq95xNHV01Oxo6X1oS5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o5YO45pbX4OgMYpc0yqpGqD3VGSttFFDVa1tLawwYAY=;
	b=IuVYPHC6m9skrxZ2Y8yDZc7js+XulR7iRy/5synuGzkIWdW08fZUXItXAoryNSSXA6hj
	 WOR0pDh9oiIQiuj5dT9Te8Xq0BTnjv9WkQzNmgCdqk1FN4HdGFHHe0r2Z5eKttx7WJwe4
	 r3LEpwQdrBEHh5EjcHlAr+LhuqvHNeNvFFs2ut8is9wt7WvAb9dykbuVDc2kw6uCLjbtV
	 hPscyv/uOS6aUjjQAhl0mIYY5zMlLCK0NHnyodi4Gum2iqJ98H7pnVsop9581gzoJpCYV
	 SBOoinwUX6Temxw25SKo+gX5QfyzqZ/23cjBlByc9GlCehAOPjt023uCDgM7O8H4fYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbETtI5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47EB606A69C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbETtI5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A871F000DE;
	Fri, 18 Dec 2026 12:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598386;
	bh=o5YO45pbX4OgMYpc0yqpGqD3VGSttFFDVa1tLawwYAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mbETtI5rX3izTjPbbowq/FD7ycgHJLulAieXKZaJJDxwupW9GYu0O6o8y3kSy0kF+
	 ybBdeblqOVhTZG7d7QJFClUUpFN0Nqdabw/rfCnFsmr92DecJyLfaLzKSmqH9ka4je
	 nrU5YLuIStng2WWtbFXPZv2OioQuHdwGjnX1H55WcVudinVLgVf26ihm8MHXPekVlK
	 6bHrdWELc3wn3Gu9gnaa4BK+Osns1wzpBY61ogmQCQCPU5i5MCLU1DRmp9kYpMVmPz
	 u4RgmI2ZfwR0VMO/Gwyy7/gahxtQsQstD40Pig3SuRvELy9ya1B+g/1smX9dho8oAk
	 ERePCN4vccL/A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Daniel Vacek <neelx@suse.com>,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: Re: [PATCH 6.12.y] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Fri, 18 Dec 2026 07:52:22 -0500
Message-ID: <2026-12-17-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215161302.1310053-1-neelx@suse.com>
References: <20261215161302.1310053-1-neelx@suse.com>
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

> [PATCH 6.12.y] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT

Queued for 6.12, thanks. I added the upstream commit line; the mails only
carry the cherry-pick line.

The 6.6 and 6.1 versions aren't right: both delete the
spin_lock()/list_del_init(&cur_trans->list)/spin_unlock() block that
follows the TRANS_STATE_COMPLETED transition in
btrfs_commit_transaction(), but don't add it before
"cur_trans->state = TRANS_STATE_COMPLETED" as upstream and the 6.12
backport do. Committed transactions then never leave the list, and
btrfs_put_transaction() hits BUG_ON(!list_empty(&transaction->list)).

Could you send a v2 for 6.6 and 6.1, with a "commit <sha> upstream." line?

-- 
Thanks,
Sasha
