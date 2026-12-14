Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797210294;
	b=VKptp+ZctQCqriV56evmaXnl8nROfaj7nksdIxtw1mhwmaUdXZ+PuWZmYbskgNperk+C
	 tPExbgYiByLHThjGkcyHuAS9pSSNuUh2KQ/nsaOdJU8e1llbeEm3VGZq0dSsUmYYWJSec
	 lK/h1nBQ1NcNd6bmYe90C6Zo9D9XQhJiBbOey6vPuf2Kibvl7H6GLgjth8J2QPRyHgMa/
	 bYup61BWQbLfyjKbjlZSSNzxC1phES8ioQNFcWg0uYhBcVFJ7y41xSjyEkeSxv+lDh0Ln
	 TL/R4+eWjpV5DmkEtSZGhz6kbMZqdtCgJjuPSvfVvetRpCCffKPEnB1Zcm4zOfuYFNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797210294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
	b=Ma4ZNWZy7dv6rs04qe4+1TDTG6MW93Mq3cX1nMH3WI0TGyrXWuaa5K6b9LHUX9cMByYZ
	 Hm4HG6wvcrioOkpI35aR2t7C9gnm9D3p1+srKk+vhGUMWoRzw8P/AYXw+xOWYoI+xonVW
	 UzqE5bl/I+SeO97nXHuAwLqk0//QzAeGwKOo+27ngntvMPS5l4af7YAVAFT8wHv1BWECI
	 uQAWO4spNqGI8GOxDx1bQlXztnnePFttGniOl9B528nnfZbkH6u+wESumT33E87f0DW8/
	 58TMj6vZ0P/H19NS6z2eKC2gR5oWF301Ea+2iRDXfSHfETtF7eE/+jvts4D/CfHaiOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xqV/nmXf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF65606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FF65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqV/nmXf
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-502576c8b06so137569fac.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 17:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797210293; cv=none;
        d=google.com; s=arc-20260327;
        b=ihNxn8SA3MQXX47n3F0XVyPXhovVYVU3DMNueLNEmPFn7D92eAhUS5eioZ3JpgMw+J
         RBZqoyTQ9nszDk6sh25zuySAhaxnNdJr6795354knU+kvu7TRlZTARTJZW3/g6otKWjW
         Jy2R05tQMtGxnR28/Mm/1W32iPfpjvX/p3Fe6PQOAl+zEqyGk20d3pWY2BGtAk7orIri
         yOLHakLd5YTSrVmbJ2sZilo2kEScnNWRK1bTW33lIFxHtrvMmFG5NnhPxe/T4DX7+Mth
         q4mnkAic/+JmCSrXPQsXFZkGITL+hCj9C3aXrInY9K7YlAvIrO+1Rqt52b3sm6uwbasU
         3HjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        fh=TJ24lFA3c60C6i49q4+AQrOdgZekHg9Xo1JDp9q+0cg=;
        b=BzXpGhbA8v02t0YsIRUKWx+5YRLCi1xqCUDsXVM6LnCBnk8v6AMpXR9+Jaf3CLJQ3K
         0Uuyx4xFqXt6p78Qh+Gcy6H5XsJbhTwrTXJbrh9q/Fg9GHBRPHEGDHwcHLHKjGTB/bwe
         NrKH9yrteyHxa+iTcWPWIWepeYM4lkBV0lf0TAXoD7NnQzGJtLRD6hMUNfjUATyjoXCs
         ZX5RLOODkAqjZkXDNEPAcLgzGXRXm/90q8QcQ8L51QJksBWef0hbkJkpCwdEOUFeJpTS
         Y4/Oh6z62XBik9MnRmzDPC1AH8m5/dCE070OWcJG1gOzsmJEYDGWJPvA3wJP5nsL8eeY
         ZQdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797210293; x=1797815093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        b=xqV/nmXfNiSdjO+N8v6BLZPkSX4nXo2TiaQojUKPeeJSOkZy2FzF5l0B+80q8w/SSe
         shfeMbkrHy5XQgyZzBL+wt45zKzcqpWmYEv4m3sBrBnhBhInIojxgoDij9jJr4dh8mQs
         01Kq8nNuy4zE3HAwD7KR0lzKrFRAvZ3ERa+WwCwdn4KFmDhf7IyorqKc82KGI28Ifv9F
         2bwazinj5v3UH28/IZKjEnrJTO5Zlcb3AwX5neCJX3+s2E1F0Gypix8vW5EzrCdOOFCy
         HE27aOwBejuNc9IvvRq+7gVLGYObAzZEcK+iebqCEMmn49fdikxRe1bb5xWD0mX/0Hrx
         LN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797210293; x=1797815093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awNBXerKGQrZZopDNDEIQYjU9orn174QTkFfyTuWqhw=;
        b=KdyAMVkgIPuMpjqnZjO5+I+k1kQmxmkfgdEAwjQ+roCCCgsH/h0wgMaDTlcaa0Ao0N
         1psNjDpnhIVDdICHmiYkIlI0pJWE0CsfVTWJlf7r+xfMI+KPAYjgSQopL7hjClDMZPDC
         96A9zxZ4dWoE5dq8WBvA8Kt6v0kve3Kw+SeYFEqEe/ayXbt1a/j3qv4RWdOohUAoeYRO
         138f+egCpHK1ZJEEo1ZuIXqx/+hyRju0HB4PrQj9JP4RIXmGiuPQqS3MObXRYjRBXmVc
         ijxx9IpMnTX+xP032iEXdIv0Q5n7yU+/jwv5RP+pMSAZxmFZ8sZkrbNDEPLAa2SLqvog
         KlhA==
X-Forwarded-Encrypted: i=1; AL+hErFuakNLq1jd6jaSBaurW9DiRCoOera2NCoAUl8Z+muH5M+05HUspdqLMJX/UgDx8LEXdEKLLoME+BkdKd9D@vger.kernel.org
X-Gm-Message-State: APuU4Z9UQPyiLiuKZJMn4JUXhQr+dmWqw8nEdzneRJSRMm/ParKAhsaB
	tp6VVoTsVhJrr5vEK9HzydacwnJCqqTNxSFJiJQqYSv6b7S2kD/pL+u0ivaaDiA9GO/xUT3i/Tk
	rO6pIxj9cVdMI6mz5EI5nc+JGIdBPgU6zMc6XNi8=
X-Gm-Gg: AZFdTZcCGn7uwctaQk2Tmw76t8MA01/dq9sJgHYOV17CbB2Pnuz6GNEVNpw5KTK2+jT
	k2acjK0iX++PJJR/PFelK8JWzcXeLAYW+Nj/hzgnTpVVtCsGyFnIEeAZAiCQjX1PdQgyo+zHtzv
	GaSxvxMplR/pSwqwa32h/EHV0azB0y13+QRoQg6eRWRkGNeO56PVJD7LTNEuQxNiXjYqmAVJVb2
	h5DABX+C4nQb+ZpOsZ/+Y7mClGbavtJ8KXB/4vtWBCf4W3AQ5Vvyn9kOcLnj7L7LAy40Ka7eh1L
	pfT/P118IebS6V+90ZA6/Zpq3o7r+rygnFQ66zbzFmDIvaSWWU54cw4TgK1pNPYmYQ+zLJkvw/S
	c6wEdl5YMu9RdOgCB+yz+SlJ4BF4lZ0IvZmK3+dMsirMGp3308zklezU05UuvJQh9o4QlSp3f
X-Received: by 2002:a05:6870:2c86:b0:48f:e0f6:c46a with SMTP id
 586e51a60fabf-4fef4e96ab9mr5193623fac.56.1797210293203; Sun, 13 Dec 2026
 17:04:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com> <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-1-b4b6e224b127@atlr-engineering.com>
From: Jassi Brar <jassisinghbrar@gmail.com>
Date: Sun, 13 Dec 2026 20:04:41 -0500
X-Gm-Features: Aa3M54p-L6bkRjFtVGQHB0pzPrLZNSTCJmH1r8L_VIYnWkylIxkl6IUPVU7tunc
Message-ID: <CABb+yY3z26CsDA7zgiidg3+juegz9qmduepHV+9Ln9RkrMXScg@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mailbox: Add mbox_request_channel_optional()
To: arapaille@atlr-engineering.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:57=E2=80=AFAM Alexandre Rapaille via B4 Relay
<devnull+arapaille.atlr-engineering.com@kernel.org> wrote:
>
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
>
> Some clients have mailboxes for only some of their 'mboxes' indexes and
> fall back to another doorbell for the rest. mbox_request_channel() logs
> an error for each missing or empty entry before the client can fall back.
>
> Add an _optional variant that returns NULL for such an entry, like the
> other *_get_optional() helpers.
>
> Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---
>  drivers/mailbox/mailbox.c      | 62 ++++++++++++++++++++++++++++++------=
------
>  include/linux/mailbox_client.h |  1 +
>  2 files changed, 45 insertions(+), 18 deletions(-)
>
> diff --git a/drivers/mailbox/mailbox.c b/drivers/mailbox/mailbox.c
> index efacd24a085d..2702367a34d0 100644
> --- a/drivers/mailbox/mailbox.c
> +++ b/drivers/mailbox/mailbox.c
> @@ -408,24 +408,8 @@ int mbox_bind_client(struct mbox_chan *chan, struct =
mbox_client *cl)
>  }
>  EXPORT_SYMBOL_GPL(mbox_bind_client);
>
> -/**
> - * mbox_request_channel - Request a mailbox channel.
> - * @cl: Identity of the client requesting the channel.
> - * @index: Index of mailbox specifier in 'mboxes' property.
> - *
> - * The Client specifies its requirements and capabilities while asking f=
or
> - * a mailbox channel. It can't be called from atomic context.
> - * The channel is exclusively allocated and can't be used by another
> - * client before the owner calls mbox_free_channel.
> - * After assignment, any packet received on this channel will be
> - * handed over to the client via the 'rx_callback'.
> - * The framework holds reference to the client, so the mbox_client
> - * structure shouldn't be modified until the mbox_free_channel returns.
> - *
> - * Return: Pointer to the channel assigned to the client if successful.
> - *             ERR_PTR for request failure.
> - */
> -struct mbox_chan *mbox_request_channel(struct mbox_client *cl, int index=
)
> +static struct mbox_chan *__mbox_request_channel(struct mbox_client *cl, =
int index,
> +                                               bool optional)
>  {
>         struct fwnode_reference_args fwspec;
>         struct fwnode_handle *fwnode;
> @@ -451,6 +435,8 @@ struct mbox_chan *mbox_request_channel(struct mbox_cl=
ient *cl, int index)
>         ret =3D fwnode_property_get_reference_args(fwnode, "mboxes", "#mb=
ox-cells",
>                                                  0, index, &fwspec);
>         if (ret) {
> +               if (optional && ret =3D=3D -ENOENT)
> +                       return NULL;
>
I'd rather not add a new exported API just to suppress the dev_err()
from mbox_request_channel().
The noisy error log is a regression from commit 8da4988b6e64
("mailbox: Use dev_err when there is error"), which unconditionally
upgraded the original dev_dbg() to dev_err().
It affects other existing fallback callers too (qcom_smp2p, qcom_smd,
mtk_crtc), not just qcom_smsm.

In adition:
* Unlike clk/gpio/reset/phy, mailbox consumer APIs (mbox_send_message,
mbox_flush, mbox_client_txdone, etc...) are *not* NULL-safe no-ops, so
returning NULL from an _optional() helper breaks the usual
expectations and invites NULL dereferences.
* Even qcom_smsm immediately converts NULL back to -ENOENT, showing
the tri-state return isn't actually useful there.

Please fix the root cause instead: in mbox_request_channel(), use
dev_dbg() when fwnode_property_get_reference_args() returns -ENOENT
(keeping dev_err() for actual parse errors like -EINVAL), and let
clients decide whether a missing entry is an error or an expected
fallback. That fixes all optional/fallback callers without expanding
the exported API.

Thanks
Jassi
