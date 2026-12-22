Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930352;
	b=UdKDOIFyVw7jqoX3g76bZG926hJfonD9Oq6gBLlgXqoSsz6zXvIxjpNz/fWupyAR+FqI
	 rpJjquetdAnXHc2vg3fWFpOeKwzupb+7OZ+2xnHQhgrWIrPy2XQmEh1b7vlM3EsjGibIW
	 U55Ke8YwYJx3yPWD323XqTNbeQ26TdAeAFuKQqv6UJWzHjPP27QPmkbalmREl8Ha1eGLw
	 c/2yIMsAk/JU9j0LQDwI2ezmimC+YUyRRvpdIG7qku9xSKwtUjZ4NdDatN5oJnpgPUrj0
	 UCgd3j8voAGyLCuYIH+e5V31gs2b/JShdUC3A5YbxcxSH4RSr2to2tfUlALoiVwS/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=GxSRS4rtsieGj3jTOfVpqb/Utc5bzORlcXBXYBO9djdPxl0Sy3o4CQB4xZ2vjfzKadHr
	 NX6OVSW9Ak2KMwipcfgBYDS1SW4Vs4I6lnvIXycKBTf8LIxgGliWUfCWOMlCGJfEuk5HO
	 Vn/29I40iS2G0T+UkfEiXSBZDkQffoYzmnrIbiRCJAwDULV4c3D/VUuyBMpPnzpsk2oTT
	 /KzYg1NVkKOBKvshkO6sSOu4WCQtN+O5EIAbs0Fp0h9OWGGcnNLxKQkzzYRzZeVKhi6Gt
	 hBSAOXljzArISUt/MKV+q2vp/YkpNoirYa2CmkGKF/0KVer5maEb44hvkTCwdmCjDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JluthrpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A486606A31A;
	Tue, 22 Dec 2026 09:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JluthrpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A3541F000D9;
	Tue, 22 Dec 2026 09:05:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930352;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JluthrpZl7HkiYG7SUxfUMO2FAgrRhbJ3TlOVgwwIq9eUXqe/svtra89LmXPVwHIg
	 IW9/BvWaiq3ILb32FnHV80mjx3g0CHrBsYl0mL4Igi3q66FMR0RnXwDUXsiAa+sMIH
	 i9GIMvLWnD4w2j+VXyJi1B6Hho74qlFsriE5GPxmipvIQUVUggR5RPl/eF0TBe2PKN
	 nTxu2vCOZnaGoY695iiI13KXl4eh56xioDhNsMsfoe/8sDtPtdX2DVQXwCaLnQ3JVf
	 ztwO0uvC27RDSCzjfws/MiH9Ed43ddE1gdGOlOB/vr/w8/bSEzhLnBUCv+et7xu8Vv
	 6ms8GspVgxQDg==
From: netdev-bot+sinfo@kernel.org
To: deebumg <d0b34y@gmail.com>
Cc: elder@kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
Date: Tue, 22 Dec 2026 09:05:50 +0000
Message-ID: <179793035098.3287.14667147183056545177@kernel.org>
In-Reply-To: <20261222085857.14297-1-d0b34y@gmail.com>
References: <20261222085857.14297-1-d0b34y@gmail.com>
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
