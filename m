Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317854;
	b=wE+/3auaTNO7RJJJPefi/ZpE2pNX7AQBRRLwpyMUwFTAvmfpW9ALC+Lw4QW3wrC4qKPP
	 lDV8xoeA7kvYI83AOTIaEzxkCqwgN4shP21+Xy4HL93lwxoB95hqm5fKBtqMX8xIH2K67
	 xuAKyi+/t4boXGkzoRTARI+EYb1gjVwZBK6xGwlS+ZwZivgTDR9RqmZophioHEBJTW7Ld
	 suXhobwbtScSe8qJlLFCNh5W+j8yFrtj+RE9nCVPsPBILp5a6fn8aJliOWCXln/tm7C73
	 pxCKFvq4gPawTM2nnb2JojorHAtuU5w9/HUtsY47hjOauR/botZ8DHRlq6mwpAs/AZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5RcCLfU+vIS7eHFbBiVKmeUeZcq3+rgWn1Cz5+CroO4=;
	b=07r1Mezf6mGswoatk/dcHvBPOJUtEahpaop0cfw2A7Zre8Z+kNq89+CgVSdLRlvYvPYM
	 VENbWCMyC8EXNoR2k7wAlqssaqRs3SnfbJjB9+HXnosD+9gf2wObHazDZHpN+IHtr/8bj
	 Q2iOYqqSx1oOR0OpCbSJN+kIPmlCtggMA4efvqFWc+B6hC6oH6194puM8P9oXobxp/E6n
	 oIAdzewVJrXIH29j+V1GDewBH6X0AwRKZOye6QcB1x0u53Cby63jwm/nGzVL+LBGl/R5a
	 Is1dC89WvqGOL8KIFiL5aN4sE6JUn8AI8Ahxg/DV9LvIzfuYSl9qQ0UJLDxPjS2TANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=jIow3CRV;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E738606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 20:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E738606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=jIow3CRV
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eba406428so49922941cf.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 12:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798317852; x=1798922652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5RcCLfU+vIS7eHFbBiVKmeUeZcq3+rgWn1Cz5+CroO4=;
        b=jIow3CRVCGRH/Zdwd9mNx1cQHAkg8URiOEUkJEiBvxWFWqzEBhHHDBF++ZPdSDsoL0
         6RcBHyGrwWLb0Ok3L3oiQVrtcEqIw4+XP3LtVOvjPQuoAMgPgL3VWSSo0PKAnQg1ANj/
         yXbMn8ArBoXMxmuMQJ9QSYApeAlJLU4OH76iA6PZiFtnMvZLWfnRep4BX5I/uxq10Qtf
         brR5Up4TZBoSBr4OKG0HYibpo3qvU2y+uJ5IIkG6hqVEciMlPjsJTdUeLlA9UNLqCwtV
         En9DZhm9PLgbuddgbdcLQNU3UMtZXJtgLtMrTuMXO8gl/FmtU4r3/Ppa8oZ8mmjNKMbA
         1JEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798317852; x=1798922652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5RcCLfU+vIS7eHFbBiVKmeUeZcq3+rgWn1Cz5+CroO4=;
        b=bpT52ChzcxbUKLpDOdBosUceO0Ah0EBxlodDpfVVq7/W5iWlkIvd+AzUskfwNLeHzf
         HeXEW3622UKhvTpt0Qu79KDBfgOeUVZZ094p0K6+uI+bfmN2MMDAj2lLDILJVfSGhsng
         hE+tDWjYyMYAiqHF75MYFetbHk0Ok6jsF1FJ7CEa2B014O5AxQc0mYDCwjF+JaoDsK6i
         zS+trRA80Vp11KcXUdO0MaU0H90O54yovlhgfe++Q0SfN2TycAYOtZJUwU/Dx65/Bs2p
         nNwSgwOSHTzEbxbKFTvUMUOb9oGdtgmzL7HG4ivydaNWTfgUCnz3nk7BRc6fKhClltR6
         LZxQ==
X-Forwarded-Encrypted: i=1; AL+hErFAPyB5Vwpdr17A/spVUev1gLhIGZoOxBrkVTT6vX05GjpmeUnfq1XSLf4Coa8+WGkA9gdtCRQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGt7Nm2XW79vpW3++4WME3mOZu8v7OBs0pngjQUMMR0RbOLiIn
	eg1Qu0CodcOcuued1NGelt3E9QI0OPUwKCNWXl9xbzDtkvOXl4FEgx7bECO502/sSw==
X-Gm-Gg: AZFdTZeCA0Myl1pCcRJkjSk19m+1hW6f8y207kjII0T7OQfuVQXiTek4p/cmN5+Dpjr
	mZacXSvk7l4lfALA5DXTsbhKIp7h+gbk94n27+q0x3wGy1C1BVVVl9Cx13kwn6LRT9Ufl0/SvEx
	+Bden7EhHAgHOaJyzSdeMmlBLdXSUlXEBQE/sf8R4dEqKf4yUMs4PH1lHrjx9H747Hvl42zczfA
	ublXO0u6cw/v+7lDwbPY26R/MkgiVTHqLkVYXxypuY4AKZ1ltJY3+oJK90EkoKrpduVxFbcQg3l
	U5gXxjlyzs1tLu1Ud/U57oQ8N2EuGXntYKWpHje8PZp+0cFC8PqCn6t9CoJ678rv2zc8EHSEdf7
	isE4IcEdG6sZVFJ00CI9WG7iJFuMuOPME00QdCb34VWnu758vAwotkKqTa3hfu5mJJpFjpfTPRU
	fahFctYD1T8+GaLdyk00ePq+No3JYIhvmwga5kAE+9I5JXVhrPJGg14b6A0WbpcYiPnMed5LDfh
	3YTx03BNQ+pK7mVGuxIduO+hPRdqNa+tBNJo1QVU7bLSX6y7/kdAWVFhZ5cN7X1i8rrPjJWCQm/
	DGJuNB+8q+ZiTFs2CmdU5dRA4DRCwj3VdxINdKmseF0yrv4ZIemyL/BteIx1njwbfUBxP1WQ
X-Received: by 2002:ac8:5d16:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-5608f42f170mr254500071cf.3.1798317852106;
        Sat, 26 Dec 2026 12:44:12 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm132435061cf.3.2026.12.26.12.44.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:44:11 -0800 (PST)
Date: Sat, 26 Dec 2026 15:44:08 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Daniel Owens <dowens@arescorporation.com>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"mdharm-usb@one-eyed-alien.net" <mdharm-usb@one-eyed-alien.net>,
	"usb-storage@lists.one-eyed-alien.net" <usb-storage@lists.one-eyed-alien.net>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [usb-storage] RE: [EXTERNAL] Re: [PATCH] usb: storage: add
 timeout budgets to alauda and freecom status polling
Message-ID: <1c696362-3e9c-457b-be70-2650495db1e6@rowland.harvard.edu>
References: <PH1P110MB1363D29B82C1F2EBAD07F87DDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <97e6b8f9-aa73-4baa-a909-88480f25af0c@rowland.harvard.edu>
 <PH1P110MB13637FD57C3423F7884A36C4DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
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
In-Reply-To: <PH1P110MB13637FD57C3423F7884A36C4DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>

On Fri, Dec 25, 2026 at 09:51:12PM +0000, 'Daniel Owens' via USB Mass Storage on Linux wrote:
> Hi Alan,
> 
> Thank you for the review. I will split this into two separate patches
> (one for alauda and one for freecom) and send them as v2 shortly.
> 
> Regarding testing: we identified both unbounded loops via static
> analysis across 6.1 through 7.4 and verified the polling behavior and
> timeout fixes in a QEMU test environment with simulated peripheral
> responses rather than physical legacy Alauda/Freecom hardware.

But you didn't answer any of the questions I raised in the review of the 
patch.  They remain quoted below so you can read and respond to them 
now.

Alan Stern

> > diff --git a/drivers/usb/storage/alauda.c 
> > b/drivers/usb/storage/alauda.c
> > --- a/drivers/usb/storage/alauda.c
> > +++ b/drivers/usb/storage/alauda.c
> > @@ -377,16 +377,31 @@
> >  }
> >
> >  /*
> > + * Wall-clock budget for waiting on the media-ready bit. Reporting 
> > +ready is
> > + * a short hardware operation, so this is generous for a working 
> > +reader and
> > + * stops one that never reports ready from polling for the lifetime 
> > +of the
> > + * command.
> > + */
> > +#define ALAUDA_READY_TIMEOUT_MS              5000
> > +
> > +/*
> >   * Examines the media and deduces capacity, etc.
> >   */
> >  static int alauda_init_media(struct us_data *us)  {
> > +     unsigned long deadline = jiffies +
> > +                     msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
> >       unsigned char *data = us->iobuf;
> >       int ready = 0;
> >       const struct alauda_card_info *media_info;
> >       unsigned int num_zones;
> >
> >       while (ready == 0) {
> > +             if (time_after(jiffies, deadline)) {
> > +                     usb_stor_dbg(us, "Media never became ready\n");
> > +                     return USB_STOR_TRANSPORT_ERROR;
> > +             }
> > +
> >               msleep(20);
> >
> >               if (alauda_get_media_status(us, data) != 
> > USB_STOR_XFER_GOOD)
> 
> alauda_get_media_status() calls usb_stor_ctrl_transport(), which does not have a timeout.  What happens if that call lasts a very long time?
> 
> > diff --git a/drivers/usb/storage/freecom.c 
> > b/drivers/usb/storage/freecom.c
> > --- a/drivers/usb/storage/freecom.c
> > +++ b/drivers/usb/storage/freecom.c
> > @@ -226,6 +226,7 @@
> >       int result;
> >       unsigned int partial;
> >       int length;
> > +     unsigned long deadline = jiffies + scsi_cmd_to_rq(srb)->timeout;
> >
> >       fcb = (struct freecom_cb_wrap *) us->iobuf;
> >       fst = (struct freecom_status *) us->iobuf; @@ -276,10 +277,21 @@
> >        * command that only waits for the interrupt and then sends status,
> >        * without having to send a new ATAPI command to the device.
> >        *
> > +      * Re-reading the status is therefore how a legitimately long command
> > +      * is waited out, so the only safe bound on it is the command's own
> > +      * SCSI timeout: once that has passed the error handler is going to
> > +      * abort the command anyway, while a bridge that never clears
> > +      * FCM_STATUS_BUSY would otherwise keep this thread polling forever.
> > +      *
> 
> I don't get the point of this comment.  What is it trying to say?  That the deadline value should be computed using the SCSI timeout?  If that's the case, why isn't this comment placed where the deadline is computed?
> 
> >        * NOTE: There is some indication that a data transfer after a timeout
> >        * may not work, but that is a condition that should never happen.
> >        */
> >       while (fst->Status & FCM_STATUS_BUSY) {
> > +             if (time_after(jiffies, deadline)) {
> > +                     usb_stor_dbg(us, "Bridge still BUSY, giving up\n");
> > +                     return USB_STOR_TRANSPORT_ERROR;
> > +             }
> > +
> >               usb_stor_dbg(us, "20 second USB/ATAPI bridge TIMEOUT occurred!\n");
> >               usb_stor_dbg(us, "fst->Status is %x\n", fst->Status);
> 
> Doesn't the regular SCSI command timeout handle this already?  What additional benefit is there in checking against this deadline?
> 
> Alan Stern
