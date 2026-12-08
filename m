Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690586;
	b=XeIquPfQ1ScU6J0VlHUq/zAtfSnL8IvPzPAaS8VsisxygQXfvOj1pXFDIqrrVza4OxFV
	 tnsxWL9T4r18jUlwFWjFqL2oWJiu0Wk4QSvQp1CmtTSybTT5BHX5DT3JF9+N6e4NtWLs0
	 DX6JK+/Df5k0d+6FxCbjr4nyIB1HaZxKge8A6MpS6hxkwjlj68ZDLtvI9bBRSHckAqsAd
	 btDWFI58cmVeuXjKAPjrwy0Ce/QvO//q2RCznl1NMkZ9mL2RN7h+CVu4YJe8WxtahMCFH
	 pF5/sLEtvM4NiHNrKMMA5iB6whXrkoPhRQ+ncvYi4ZYXyQiaSUINZPZN6s0/9OSKdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690586;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=odvIIpzsLbFPpp9KdWzN2LAWHIhThHtaGF3R3shWv44=;
	b=NBptl3UsR+EKz1s4vlCltbpWO0n5ZzUXJ4OkXUH8xSvBXGLC5SJRPed4156bSblaBrWR
	 r30hL9Fx9bjxytki/0jH5xWQd9uQqO3v2cL14O9ND8cYKCpDE6esMCogMxmdtgoCauHpN
	 kG1DE7Mf4yETx/SeglEOOfZm/zIpPmogXlqgnaGdUaYc2mNaK70HafYwfQah75psEyER2
	 VLHNhG1ePeJJ/k5uWyD3rFeMWQBbK2/x9CTYp+RdfxfYCGNg+780x3nkYot8RUtKDIyVL
	 tSxCzueeKg89vHqD5EgQ9FFIfXxJyVIZKqaaZ++f4Bi/BsGYfs0mV95AHHDbHrS8Tsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="s0/BFk4F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87003606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 00:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s0/BFk4F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997C21F00936;
	Tue,  8 Dec 2026 00:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796690586;
	bh=odvIIpzsLbFPpp9KdWzN2LAWHIhThHtaGF3R3shWv44=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=s0/BFk4FnqZY1jT9dsBdbdBVgQBKRbyA9TVf4Febof1WCj7+zFhK0JoPsO021MGb2
	 nTZ16aEjO6j0vD7Z/8jcjwrkwwI3nYxdw1fn6kmwqJ5wdEiEZ41z05GPBR2x8bkRnu
	 PTyxh10EQHJpa/gm6t4V2tz63yjP4OP6UgJJLeY4=
Date: Tue, 8 Dec 2026 09:43:03 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"Gong, Richard" <Richard.Gong@amd.com>,
	"Lin, Leo" <Leo.Lin@amd.com>
Subject: Re: ACPI UID handling changes
Message-ID: <2026120855-district-impose-154f@gregkh>
References: <1d44eb6b-11a3-4acb-adb4-49bd6e37701e@amd.com>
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
In-Reply-To: <1d44eb6b-11a3-4acb-adb4-49bd6e37701e@amd.com>

On Mon, Dec 07, 2026 at 02:12:07PM -0600, Mario Limonciello wrote:
> Hi,
> 
> A commit I did in 7.4 was reported to also affect some older remaining
> stable kernels too.
> 
> Can you please backport
> 
> commit 3107a9a3241d6 ("ACPI: utils: Ignore leading root scope prefix in
> string _UID match")
> 
> to 7.3.y, 6.18.y and 6.12.y?

Now queued up, thanks.

greg k-h
