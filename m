Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810598;
	b=yU8jFb9aWsjZMFhgrmisiIm2bdwoRiDk+E3qvlQNcsv4mrdP9jzsTwRM4rLt7KoxIAtn
	 SJI8bQ8vS+iv75LAQ/GzvAloXlVT0JU7YW+Bm6XAoen68OT09vsZCwtT9zkdtUyCGHAK2
	 nFKSRiEd2OZUotzNTl4qhcDhDBYVk71artsXv3BIbDZ2c7LOu78S+veh90EjbsgGepgfz
	 S5/f12/AzSH+4A1fm1+iXCk8jIcQmieSgVNDNDL2P1uEwU4ZHdXoXHuGj4YRRDh6832Pr
	 tijXnI8g4gjxtLlK3rN+JuaET5bz4Ywp+D4lDcfuuIpa7/rlbhCgUt510d+9QFErp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810598;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=3ZGNjN6dhtpq+DffNUVRrkrR6EkV6ODndRbj7R4TCL+AbgpLI5+fj3X9KV5EnAkCh+cV
	 64/SQH6Z7dGhp8rnSIXjE0SAUcxeXdSyTkyiKVqOBkZ7MR9tmwl1SPKcKavQOZ706zeNe
	 WAlVht7J5NOn1eihsTASRJ9zRmQes76Xevgg9k+x25As6srhEZHFOUR3iboYewV2BlXZN
	 MAyHMfbyX3so5bnudxaW4HQUuEBD6/TBnlU8hbfV+Vp2M3iuCyv86PXtUY4+o1g6aIYc5
	 ZCmA8Acof90MEdIuF/0X69/sY05H2fm37SqwQh4ZcyaxwWI61VyIQghOE5uDLOA2CLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BG15PYyK;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C8F606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=BG15PYyK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810597;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=CGMkaPTd0DEPO7qkgnhNCzYAI3WfU+MYCvCcJWSjq6Y=;
	b=BG15PYyKLubEpWjmcDVoKxTILbcxzm5OAyls7+LmAKA9Wp3LW7LuPNbJRl1JPVvd
	N124X0Mk4j0Dsxfl1l24FyuLW1tBiCQ1eb/6zcT3aL44Ag2V0P4wx64G2/5ty0Sh+kC
	YVIk68vqN24URCQuh3rhnA5mESx9rFJNTWNMse8Q=
From: Customer Billing <support@mslogicmx.net>
To: stable@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8C?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a41e3d8-12529df4-55e4-4598-9943-fc25d8b6c3e3-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:03:17 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8D
