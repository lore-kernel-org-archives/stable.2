Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810996;
	b=k4eNfh3b/ieTYlp7WPMEnihtq1bxsBh23PYHzsZpgJp1zGnXs5J8YrjoJ9xjDDaQpU+5
	 bACCXfZ7+Y8GmQQeHSiplJhHMOkWQEE6JaZR0/KqFq6rAtunfulC4mw4+joDaAKwRPEMl
	 3bohNofQjO0ZvO7rKZUwa0fMpomAc3dVpOxyYJGQ4URoptIESjakpaK767XKQcJP36LEh
	 o13BlJXbvnpEItbZBUuxlfdM8RASgkHkYR+s9BppKKq+Fz3H5C6vIcPgwmMu7QliuXGn6
	 84iI5o2g33epZPJSEHVt7OgbaUlBPEmzUBOzeLEEJpCM2b2k8jbaz2a1CUZ4s38WjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810996;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=q5kNa5a56M7brWST8oR/hFU4lZaQko1cMq5MOyEPFNLynLJgP3/qOSc3lDTluvkGMHPe
	 cQUqSiyLfuQNLMeRjKtdHmS/E0wtGEJZur71tg3ZyZy02AFRMUF7E2I6jsmZ+wV2nWu63
	 SZ52aCdzz4zpbE8IG4SJ9viEDfJNLfB/DBUH42Ghowfl6oQuJdizU6edvMwnlhs3m1cWu
	 zz06WyP/ge2gokqHUgz6Si1pPNtXKyq8cEeJPODAjL/lE6pS//ragSeg44xLwaVexJ5yh
	 laraJSrVrI3vS2Aiv3gha9Xk8V4v4/YR1vUSJ2eLYxiDcOrmtJPDMz+g6Rj2wuS5yvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Eu7xwg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3809606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3809606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Eu7xwg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QuSdORCm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796810995;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
	b=A8Eu7xwgy6+Kx8ILVmlu9OQo31F7UVk8eAwDI6AhQvWVZnPfrjGmYYXxZoUZqmXOSLYC1D
	akz87VqNDf08yIpv81+d7c81Q5Fr41EeP31LDcsdN7QQu3nfdvhOgBuhXtjeKrgYmfIb2h
	GnDyrlhd6Hh9/TljpZsr/+lS9AfgZjE=
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com
 [209.85.208.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-483-gCkkJgF_Pm24gumcxU4gHw-1; Wed, 9 Dec 2026 10:09:53 +0000
X-MC-Unique: gCkkJgF_Pm24gumcxU4gHw-1
X-Mimecast-MFC-AGG-ID: gCkkJgF_Pm24gumcxU4gHw_1796810992
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bb639459e8so679465a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796810992; x=1797415792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=QuSdORCm3x7Nu2Xks49/ZVsQPdGThEBVguXJvosFuKfOMVRn6KZ+EkYPzjFPxkp5k6
         dQrRwCEo61DV0K6odEGD5KfPTAxgOs2enrmD+ANWMAAyueUfrpYJxGrkGRgoWe5lRvRK
         hlc3ljP4lQutonCc6llh/B6rcFcnI+Llhp88x44/5rAGm6+g6/gVaXvu4ZmeO5jb6j4w
         aQP+cYEr9WN1wBJR64H27K/QnMwjPkxlM7VXIz+WzdIC0ozomSG7azY1HoRluKvxCXgY
         EGdDtUXrz3shwkFA8pQrhA3DWSHS4NtVlApjzrK9AfY7dHG2d5pD7m0Lwvhtp1ctMDGs
         0SUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810992; x=1797415792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2JA/ZHeBtOQRcZXYMyPFr9AM0jtMRofaIEbugAqJD0=;
        b=ZLNjzYWkA/9RJf7Dk1al8QtYC5ff2CMy51Y39I9fmmxbZTIzZtz0Nhd/waRqzpH8WJ
         3pFwtxeYP7wGKj2JHOYBGvElIut4iy48E2fhGw3SOltdxEAelq/8JRndxGzja9u/9VS/
         riOz/CpGi34ZN0IUJVr8SMkqVwtX6o0w/7FI5Mli4S1bamxhADIVn+80lerHSfPvQu3D
         gWiY1XT8CHWHwoZgWgiEsDbXEOCJFBXK6yiknDaHAka+fJF61FlHmgatJtB92c7Cbs9s
         kuPyZdmrgypQqoyu+UMulxSmyFUTrSyq0oHWpcs3R0DbLpDsPy1LXi6yD360iZcq9GoN
         GT7A==
X-Forwarded-Encrypted: i=1; AL+hErGznB97vvbbl4l7cOa1xRMbBc1SoY15gyQSRTJZUQ00F7Q34nqs+X5RVnEwWbveXWJm7W693Sc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZljAUcQe2CnPT0k1TWVhB42kjYc76zZ3bscZAZ+5NDkmq10zY
	l8viJdVu9H1OLk4nS/r+sZKcLa2r3ucCWuGtKOyXjI9qQUzAFf/AKIy5O80oZIlOSLGikDLVClS
	JfS3RE+aGMORmXv1uD5kXJ6TLqhUTgW3BgD7c8PgBUfJ/oboNKgRTbp6gAw==
X-Gm-Gg: AZFdTZeO9J0WThE9xsrIbNr6eVVY6v9mjEX2IEafCWE4nXYjQFacbcrqiTLIaP/WMbR
	6dpKNCH7W+l8FoPcuIb2j5Yun9M/RvWh5MrCjBc8ANpWLC1VGXBCNcVIdM+U6dpwflhsX2P0GoQ
	LTJKpF0yYpJ66b38gP6iIZj7oC5/KUKz0R95gZ9ZM95CdC/ijC+wIr8uSt79iiih7XBBxSxcUyI
	jZPSJ/6jyCSQatOmq14ldjVS1MlcZqlgPB18DNbePyrvli7wbhmVDliyKzsUqyLByqaniZNaTTS
	//dE0hJ7yF3GL9FdkCv/OFHqvuNyqnOD2N74byH1w7gNnpI4MIfAo4nrJ0TOpabMKemrMiYR5L4
	i6MZMJcBd1e8B+Z19E3YD38VaVX5DorvXASbDQV6VonWgo+HEZXN9u38O/YnLklPX3L+NmB7B3+
	ziK44RHm1Gf+QK2ATAbsDO7s8sHkTqD6xY+7h7jBKMTW+QQUJDqqUI3OwckoWmO48ujcFHwcEJm
	KIo1pb8k+GapcHabA2HxGWLHjkpJ5na8rDz9/BwlBq/ShF0zHgf
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264753a12.43.1796810991904;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
X-Received: by 2002:a05:6402:42d3:b0:6bb:2a86:1a58 with SMTP id 4fb4d7f45d1cf-6be65fd74femr1264740a12.43.1796810991559;
        Wed, 09 Dec 2026 02:09:51 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm574628a12.27.2026.12.09.02.09.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:50 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	=?UTF-8?Q?Niclas_M=C3=BCller?= <n.mueller@mueller-it.de>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] libceph: fix OSD request re-targeting on PG merges
Date: Wed,  9 Dec 2026 10:09:48 +0000
Message-Id: <20261209100948.2591457-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
References: <20261208-libceph-pg-merge-retarget-v2-0-7ea502e5aad4@clyso.com>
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
Content-Transfer-Encoding: 8bit

Hi Xiubo,

Checking the target tier's resend epoch addresses the pending-merge
case I raised on v1. For both patches:

Acked-by: Alex Markuze <amarkuze@redhat.com>
