Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473387;
	b=er8hGkg4YROGAwlPVn9E/oEjiwl8KWgI94iy5KCD7e9muMACFyhjclZtSZ1oGUNanzzC
	 B7Hg0C2T4uWP8qfQCHFGxcML8HOpanqd3OP2T3TYtrurB7baqrBBSQxmArxNbdj9EjMkB
	 Cq0YFTys4rKU8grD15vU9DD4NErKZsigdLU9uZSzXX3HQjcEoU2Sl37lLavmPsArYC7hp
	 bU0PgmwZTyppERsknkulMe7RHAd9cXv/g0RhOJk7GsSBqK/e1a1RYp2ikiKFtjlqyfHHL
	 m3wVi0CgIkh6s4/y/6w7YcoSH5iYGA3ErNkk2mrA2Wv+MnENeJ5Rk4eKeHjW2KKxRbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
	b=0oy0VKZTr/4mJO/Oaf4AWaP5upbU332L817RQS5mywjdi7ny5J/tQDWKMviZuNyEYO1l
	 u8i0gV5BZU06+eMevXcPEYh+0nzaLwP0K+GPocPjJo8OcnUgwSOPDkXKBo6LI5kDxyqJL
	 YkEWWhSkcT96mI5IRbfnFWYbsH6uVzuG3pwX1H7Y16ZGaBP44R9H44aT75E+rB9Qz3s7U
	 rF9JN7Z317joo4sVEj1tLy/uwrrb9bmRHPHnHXc2OzEOI2CDz0Hg74vzuXxFppDK5/2Ft
	 hhga9Hdnu8y9thezxlGPUeEuhvVV5SfrFtexoGm2jDzFsWgf4LD54atL+0fHfRT9M2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBYE5h24;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AED606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1AED606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FBYE5h24
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so5226451cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797473386; x=1798078186; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
        b=FBYE5h24kJsLL8vpJcveZQN55JnRok3AtvSVedDj+yTTe6YaNYlnWhFr6aGSvw6tQN
         rYioTkb0DNEqiUuKGy+EB81llOffcdEMOJ7ClSBcG/zk7RasnpqKWId9RM9cV+wC/3+d
         xpxjiVhJIpZybTOo8Hlo3R33+t2I/85+YvouKtiAEb9/0xwBVq78UzgvXLLdCPXByDVo
         gu/9QqzuHBhq1EeITY7+cLNAliSu9lXE4a9W8JFRgGq0f9o5sLH2/1CmnEeIj6Fd+AkZ
         SWOQLsCBWfnbb84lSLaXywDi/lcb38ONllvMgBwYtYDqKcsj1ceHiFZRtbDBJJNpoaHt
         N71g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473386; x=1798078186;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l501XEMyhmBEUuGo2Fv2aRQycr98A4wjbUJGhuA0zjo=;
        b=y8WILIGMOwpsXZebKK16WhKj9f6UU2za4wH3yaSy116/k2I4KdZYUianbSPGv7Wftw
         XpiYCwsSW4Def1XnalpAlZXxfjbIywOFlVXFLKkiOn1LEFcrCMUzYMmBIPlgq3DVxGot
         Q+MdV0mXMYaZnsomWVLL2RyNDJWYRdiYSjLjKkLVfvo5FzAwkT0K0aiDLJeZrKmUJrQk
         n8W6Bf/PXvCnskVi3tWo/w/Bes93zmlJy9KmhixlvwDC3WhujRvLfqcQkMJQZUQe1ysq
         Re2aQnXHBqECoeNJIszw+mbwtJGMUNlgcu3uwrfIJZ0q1lcSHGtsy+lttqbeSEMtn84W
         0igA==
X-Gm-Message-State: AB4q+uHvjHflzNm0F8L3D5syBdYX9VSC2yJ2750mKJMAnnArOZq5EnJj
	+wL2cNKKrt9OoP4SrnLjiS7QFyRKP0IsUhmWR3Rp91e5u+M08XIj7i0elVv/Luzg1VM9qePsPMo
	XvD7aY/+swg==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:344:b0:536:6ff4:652d
 with SMTP id d75a77b69052e-56050af2753mr2800191cf.45.1797473385397; Wed, 16
 Dec 2026 18:09:45 -0800 (PST)
Date: Wed, 16 Dec 2026 21:09:44 -0500
In-Reply-To: <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-nowait-qrtr-v2-0-3f7bc8d87107@kernel.dk>
 <willemb.1fbaf954e4970@google.com> <8116c860-1309-482e-855b-1ef74dba4c88@kernel.dk>
Message-ID: <willemb.305a5f8e2693e@google.com>
Subject: Re: [PATCH net-next v2 0/2] net: qrtr: tun: honor IOCB_NOWAIT
From: Willem de Bruijn <willemb@google.com>
To: Jens Axboe <axboe@kernel.dk>, Willem de Bruijn <willemb@google.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Jens Axboe wrote:
> On 12/16/26 4:08 PM, Willem de Bruijn wrote:
> > Jens Axboe wrote:
> >> Hi,
> >>
> >> This makes the qrtr tun file usable for nonblocking IO that is asked
> >> for per call, which is what io_uring and RWF_NOWAIT do, rather than
> >> only with O_NONBLOCK set on the file.
> >>
> >> Patch 1 is a fix for an existing problem, poll never reports the file
> >> as writable even though a write never waits. Patch 2 honors IOCB_NOWAIT
> >> for a read, and sets FMODE_NOWAIT.
> >>
> >> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> >> ---
> >> Changes in v2:
> >> - Add patch 1, report the file as writable in poll
> >> - Note in the commit message that FMODE_NOWAIT covers writes as well,
> >>   and why nothing is needed there (Sashiko)
> >> - Link to v1: https://patch.msgid.link/20261207-nowait-qrtr-v1-1-47f9704c33a2@kernel.dk
> > 
> > Patch 2 from v1 was already applied. Please resend patch 1 on its own.
> 
> I'm confused, the reply to this very thread was:
> 
> Here is the summary with links:
>   - [net-next,v2,1/2] net: qrtr: tun: report the file as writable in poll
>     (no matching commit)
>   - [net-next,v2,2/2] net: qrtr: tun: honor IOCB_NOWAIT
>     https://git.kernel.org/netdev/net-next/c/86fd18c9fcf0
> 
> which I took to mean that patch 2/2 was applied from this thread, not
> patch 1/2. Then I ask about patch 1/2, and you want it resent?!

Actually the patch that was applied has date Dec 7, so was from the
first series. I committed that Dec 14 per CommitDate in git log.

This v2 has Dec 15 as date. Not sure how my apply of v1 and send
of v2 can have raced, such that pw-bot can have sent the above
response.

Good point that a resend is not needed. I applied patch 1/2 on its
own now too.

