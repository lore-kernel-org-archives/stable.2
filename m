Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894049;
	b=Sp2K+9ySt1JAFbf1jEm1DVwwkOY+klQkcRQZWggcxQkJm2YOf5tul7ujaTWNI6jvgdAP
	 w7+hBrluEgz8U752gZWFtJKcJmGoiG1DlpaMDb6IwfiRjLvkxDHSWVY5KTyVukKTUOPw+
	 Rs8vu8GB+zRUJwuJi/O+YyicccQlHSBhop/fCn5vXQ5Z8cvh47iDNAca+umw61DC86WeI
	 R1jSH1QHXij6EHsniHy3K/aQkcyg8799PNK2HAZtfwJMMJYNOoZZaSVg8wBbbSByY5voz
	 DSoafJRi0oAQMHD2xbZXqJuvVMzaBHPDwIoEXRg9pCPGwaN3e1IMZo/VFx+2xWODaXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894049;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=4f4mfs+V0uTO9qFrFPTDpkQkkQVrasGeknOscddB7MUk16HSD7K2sEJQm0dgcsyGeeen
	 j8U5haPg+fpsXz4/0RijZ+tfOoyWDCVnI2i6vL41JJu/KtK9j9vYoEhE4jUZMQvQXe2jn
	 tqC7t6y/8h4JY0GQsYMSOuQaM/EtkeSB2nzz3L1pCUTNHjMDTl9x3KBkLsTW161OL+95v
	 Jqljz/Uhh2PISW1I4lpSYPN0+3ssYn1JvMfrzopxrIxwkINiuHbtBmiePj7AxJ3+JB1nN
	 FrHa14qTzeK1kHmT6L40a1dWNUzFeV5SZ6gKWHzHeIuvU1N8ol+aLFhUVnrSrgJqFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GbhN1DCG;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MkP2KRhw;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1443606A682
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1443606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=GbhN1DCG;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=MkP2KRhw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894047;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=GbhN1DCGqRvY/KTx5dkV1sQ3EAy/nxtVgbMe0dOlsl/DcCqRZUcvCCTC7sfmuxIx
	fB6h+uWW6NhYFxemP2Ty0mPlmyNVD3D8dwEbFWXXVfvf9j9xQ5CDRGjKMfBH9bWktSS
	KThtPuGBWco0sc59BiKNsonygvap1Fbtitt3driAk1KBSdoU0jaSquckbpQz1EyemSY
	8HNGNyMPKk+7RZtjR2Zv2eOgKaqpcyvwHUbdvfu5ZFANymEgYdOotDC1EV2WEZeqU2X
	tpNS6RI426mahkoC47nQXvah5KgJ0YJQQRV9yvbXwEQZ72GN4Mk63BlAdYy/mCsZMYz
	18Q08pbcJQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894047;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=LFUp8KI60ss+VEwn7XmPPijexwXvbpUGPlzNVgjdBNE=;
	b=MkP2KRhwOEA2mW7ppGpZkdVz+b+VYOGfwKpZfUVdRhUShaXYWgJ7lEYDZPZ6guoc
	5DZDNhu4DQ0VLHu2rU6Gs06PfH7uBk+2V1Uv5qYaaBQlM6jgKJNbXA6NdXcT1/iZrJK
	mX3Qv7D6g9hV7viAFEPfooecZ18fEJTgzNJ/8cfc=
From: Customer Care <care@chinamailservice.com>
To: stable@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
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
Message-ID: <010601a25f3b3e11-099eb00e-cea3-4cea-b4d7-9abe4eceeb76-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:14:07 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8C
