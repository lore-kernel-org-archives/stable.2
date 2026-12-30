Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663513;
	b=40qjAc9S4IMTCk+yXzD1/3S+AX+sJaX0/hHAsqTKHtlRqDYjJzJlYm4vwjPbKu2qBYix
	 rJNINyCuGAP+ghKHXn+M153HlV37cE3u+TWVFTQPlOCOgQZpOKpw7OS+WIdWuvWp8njBw
	 WfaDHu3fl7fJbKtWPbXYm0kJDMb5FKAgXR9OcOMuSrhecgbmh1nLrnqu+/XCHT1o/1tiN
	 BazW+9hX1BbkN193J19O3gbEHs2Rr91d/5IqzdOuUbWsF1E3h4FQfZPPkVSCn6C6inHzI
	 NkoRuI/1ZTysELx9wk1+5yYeRVi6LNKIdc7IhrV4FWS8gieTgyQHNObgv5pLe5VFdSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6F1rbHpMTC8FRw5zAuODD1/LsN0UWbcqudNff50kKaA=;
	b=5HrD0mkT2MdMEd0mAG9GCVne7NGrUh4o+oKYgf2icqD2H+rSLCK5OI/CNcryh/rEkBAV
	 OeDmTsQ8/xftusxXffGEyUtTIu3tQF9GAVWGFBypDybgiBvcq4e8Tzd1q3d+h9/XHiKHb
	 lo/X9Gm52pUzXJg88KmgHF2K7iZWT6hz4Z0B0gvz1/r/mJ04rCL47uafVHrMrFrHW1WR/
	 w6nCRyWygCLQpuZ/XzRtFCKH0mEifpbPhtaaMpvvjR2j2MSMHRlBpI3mw+n+ppCsMky18
	 t/YvTTqa/OC9RYKIMh1HzQ3dsVAdOkpCHcyK6TusX1W7s5CkTIspn2+2nMBVYr5wIHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2J2Rt2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0778606A683;
	Wed, 30 Dec 2026 20:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m2J2Rt2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E6001F000DB;
	Wed, 30 Dec 2026 20:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663512;
	bh=6F1rbHpMTC8FRw5zAuODD1/LsN0UWbcqudNff50kKaA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m2J2Rt2WDM2vO2gdUgYOA9iO2UElZmchstqlqlEwfr+F3/gOem6JuqYCpc3K9IeCA
	 pwBb4ElKPyVEhPeIp7EUqMD4HRzvbpa97c/8S+AaDIDDT2n9cqbY0E3ERdGVKbZANU
	 E4E1EQZFnvEuC5ZE3odySfZGaOsCBEMYC87sWymdi6L0Akw9c51HrV1zJlp1ItkNkJ
	 MrPo+OvU2m0+olJ0T62/B6hgxzvJSuMK6Dw4FFqOy8xwGVNwJCelF3TYrq7IAtjB6j
	 D/neGM9WjSpvLWNLrEnlZRLlrO7ZO870MLeTgr0SjU5xf/AnOUl9Uxam4S+vYHHZVV
	 Xk14SU6Jfd61w==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	Jeremy.Jean@oss.cyber.gouv.fr,
	edumazet@kernel.org
Subject: Re: [PATCH 6.12.y] inet: frags: prevent acceptance of partially authenticated reassembly
Date: Wed, 30 Dec 2026 15:44:40 -0500
Message-ID: <2026-12-30-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com>
References: <nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com>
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

On Mon, Dec 28, 2026 at 12:00:41PM -0500, Jiawen Liu wrote:
> @@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue
> *q, struct sk_buff *skb,
[...]
> @@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct
> sk_buff *skb, int *refs)

Your mailer wrapped these two hunk headers, so git rejects the patch as
corrupt.

The change itself is right for 6.12. Could you resend it with git
send-email, unwrapped?

-- 
Thanks,
Sasha
