Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561281;
	b=fcf0uS8VFFLNQ8/V+gTqDJcq7mKbxjDK9IFll3TdneEMYbmhDNqKB4l1SveBJ1r7um/o
	 YLlZcVP9pEayIyS2jnaA1Wl8m+Ca32Wt/GUF9/WTY0Aii7xzlHRzFbpz5UnRrnvPIyyKC
	 19N0TKNrPi0L9Ht1T6AdEnC7QYsyRMhM4mBnzZN/yqP6z9HP8hjixmcGFP0w/ZI0mm6C6
	 E4PXvd6LeAerBzP1owqPeqWm6qJJIKSOkz9WdYmf/c+SS+kHTnPYwEv4QVIR7DBQ84rxo
	 RKbTx/dLoUzF4D5ik7DBtxUKhNrWDlxIol3WRU4oeVQLpxxrGQRWJFKQtmnD3eLzikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=XtIZUD3ECkyCxezZO1pEKx9MQDNDHqgBKCs6Iv61aQO3CA7nKMpoAZC3N4GXVhjdzH08
	 vckPiL3IAe8mrUSUBtV+MhhvKkSJuJwfEKAoMPrSBeeGIpi8at8iFEgeWEAl42LKFK7ls
	 NWMGBl4VTprEAWgAT/Px5YxRSy0F7CMenuPjBdjvHAOFGwZYd/JvcGkPA5su6d3SGXEEl
	 pkSaDHLrIMZUqp9qVAKrySbVYUwsVarjuIAoMyo9lCGDpUsJFIA3s7LJK0+Y9w0LsL98k
	 L6fBos60a0V7t9KXdz95LzUSP1r3X2v0wUls5Mwp9UKhIjpwIgWwEWBlFRWoPBU1XVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGkxaEzG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8757606A31D;
	Fri, 18 Dec 2026 02:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGkxaEzG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B57581F000D9;
	Fri, 18 Dec 2026 02:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797561281;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZGkxaEzGd5gl+veHhOhiCCOIm3bVmgDm9WMaIBbeqyI2IF85jkZdV2q0mvcvlwBla
	 NXN+sPkhPdH7mXt0sqnUe6Co8cjJnRRpjRylakuk/5KPJHf3QDp7k/3ic1hBx+VbOQ
	 2f1Ig0HZP9oPBbYUJVsP/HqAD7+97hEIB9CTLuQ051Hz77TsMyagiPeMKaHooK1J2y
	 TC1Ghwc+V2jco0Nus18SdXdiw01gAzK2kudWZVzqhMSZxUHnE34b5dv93lQAJ4TaZ7
	 TYVPRJX4jbrunoOh2k4yHekghEf5uqG69Nfl57CSTAclrrSbWxWdhm2Ub8eS3ypoh/
	 1ovLZiLca63zQ==
From: netdev-bot+sinfo@kernel.org
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>
Subject: 
 Re: [PATCH net] net: fddi: skfp: unmap RX buffers only once on queue teardown
Date: Fri, 18 Dec 2026 02:34:40 +0000
Message-ID: <179756128028.3303.13128497819415981468@kernel.org>
In-Reply-To: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
References: <179756096374.20816.10042392164559759538@stu.xidian.edu.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
