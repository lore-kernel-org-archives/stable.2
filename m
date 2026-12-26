Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273744;
	b=2dXabvAVhRD0vWRYMUVuVcqslwgTVhqMFLO2J9EFWpGu3XrFjbx1/kY5CZwmFCzZYYg4
	 1qbItMkzNslZt+UDnUxqGe96vVASDG8jx2/ggiyMCqkDTvnnW4u8m1jAvRk4RfK7i3NEV
	 BQiubfsFEVovDOmkLG2C6FCynBmPMRVh5WxIBXNdCV88z3l0DvCSbYG4170e+JjojPXra
	 9Cxzi+Ch4G0jIyrbmELYVlczPiR73MBToo9P1xIdFPg0mdfBTFYePpDAVQ836N3dSpxSf
	 eAW2h1dKRgbL5KFmGvrxLARC2w5B+RvLWBlY37g4zQsS5hbYRNmSMPK6slHKoaZ+pHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273744;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:
	 Feedback-ID:X-SES-Outgoing;
	bh=BmoXqrGZ7aKtAnfJ4uT3XItZsEljSzT1+V9Fh/4Yl/c=;
	b=PZllWa18EEzL4qnMHRpCufumeDKhEjrJs3UVIsi8+QFZ+aWKh0rCUp71fh6CRMhFS389
	 Kr57XaOmTA67W/0w/EjT8JpJbPIVjixPMhb2EkIzZgQWsBGlJF+44crz7mT7aTvtzVDOi
	 WVCHOj7OfAB5TMBWQnSf4nSlsnGz8ttpQ33pa+9+DkJeOPXDlWbLM54uWowGT2jPY7aPG
	 fuHplOqdvZYMeCtD7hXa06vbfGhkVc2E86uQsd3j8OUMvm9qFaQAZuelgDYICB/1ttlw6
	 0rAOcjA/Vcc4VmZOVpANAtkApNZ+qIAM65G5cdtu+t+igcvgD0Oj+qAf9yDbhniTegg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=BCUdHdq4;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VndfbB8Y;
	arc=none smtp.remote-ip=54.240.48.65
Received: from a48-65.smtp-out.amazonses.com (a48-65.smtp-out.amazonses.com [54.240.48.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C57606A322
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 08:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C57606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=BCUdHdq4;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=VndfbB8Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1798273742;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=LhbUeqCaTWwLacQ5JiirGvpH/mjH7GISNSCjQAeb2WQ=;
	b=BCUdHdq4qQzUSwW9xZZlH9zjroaC/PUaxYw7IX5tBYvv4Bv1fM/P2dmiBYTH66kH
	5ftx1eykbmWM8qGQmZMlQqY30q2rwufNHaVqq5+SDWrBnk9/KriEaP37EDxa3JipVlZ
	lVuZ3VsFOMQTAIAlzp6AM9ikimJINfFYipzaRnVk=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798273742;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=LhbUeqCaTWwLacQ5JiirGvpH/mjH7GISNSCjQAeb2WQ=;
	b=VndfbB8YSKuQtVRrq3WnTvaOXBYpDPXvMYw/FQe5jn1HSGAxsQ7hO0IMZpO0yKsv
	IqK58FMQCiV2Xea7oTXohqW9GcOAD1dmWa7MbdwYrjpwoMpfKpjmWZyL6QhVuRZugRl
	FUn8LBerLP0+iPRpwFPRIwkExP52g2J1tTKE7Qq0=
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: stable@vger.kernel.org
Cc: mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	jon@nutanix.com
Subject: Please apply 3b34d6324d1f to 6.18.y, 6.12.y, 6.6.y and 6.1.y
Message-ID: <010001a2b177b6a2-491c2f7f-e70a-478b-816b-891c826702ec-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 26 Dec 2026 08:29:02 +0000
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
X-SES-Outgoing: 2026.12.26-54.240.48.65

Hi,

please apply this mainline commit to 6.18.y, 6.12.y, 6.6.y and 6.1.y:

  3b34d6324d1f ("vhost: use "checked" versions of get_user() and
  put_user()")

It was sent as a speed-up, but it also adds a missing range check. The
tag would have been:

  Fixes: 030881372460 ("vhost_net: basic polling support")

It is in mainline since v7.0-rc1. It applies to 6.18.71, 6.12.123,
6.6.166 and 6.1.196 with line offsets only. I built all four and tested
busy polling with and without the commit.

Thanks,
Ahmed
