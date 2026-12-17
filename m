Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526507;
	b=1efNycxnwR5jWcV9cbUiOTnOZth16mZRqtQaf/G4mJYsq/tOpj6PtF56QHYj/FTc0Ps3
	 SnXIeNKo4zjuQm0mwdPiUq9DB3oBp03vQ1W2DJMsS4Lym1P6o0cQkJ8ndguYTiQ+YHs1v
	 4ouyUzlcwZjHQ4BXXWkN6mAOXja0ErwQAbJGkbCszi3gvHPE12NqJknUFW9c3rhF/EF7t
	 UYXiQtvF7E72yqJYHuJf8y6E8A+YFYb+4wwvHM8xFwRV3MS8yCIwpyAdkKAx28CoxhxnE
	 +KZVpz/E68aKRsotSy4eG00rPmROBbbfd9chtjy849HeAtSztEqZLWTa6migpirEitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xqcDeV0ElJhzS7dmdteiFnJo6sG1rosjz/YTjYhHS24=;
	b=XbJ6we3TJhpo5k1zJhDilqZ9epMQsfXd9wFP+ddS86Sw+yxzTpYu2Vb+EcbjFEUXom08
	 /t5ADCvXloEvbvgiqhJmeB1cC+HouzNIF1J/hRqWushaWM1Lv0QHl36HHGTMgoeW/6uo2
	 phKP55njqpvmdRUeOsh9N/eIJgEChzHRP1ucvmtzu61iR9l6oKKKGxAnWVW/iFDVZ4Nq4
	 s0VbCmxaL0dQC6Ki19xjiD76iceIY1NJLj9VXABc450rjwYnToM/U/Q/DQ1tNwdQM+veV
	 K5af/sscoywdFrctIsaH6Q56XU8fpDjfaTk40ItOhCYvWBlcysqTIwaoVuRR1p32mpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g53IVpYl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118F6606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g53IVpYl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so815026f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797526505; x=1798131305; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xqcDeV0ElJhzS7dmdteiFnJo6sG1rosjz/YTjYhHS24=;
        b=g53IVpYlKuqlo9saks5ALQHo3cRVrDF4/nbnqC8c+QbEqad0EjPuF/L9IP8N7CSBnG
         ycQlqS8J/5VZTOXISzEQ9j4a5JtI3jG176U6yFcx7odZpOHpr80Cv+hGeQ8Bt13+1OFh
         B1w5sfesRZ3roUaCjlI9qnEMt1pMlwsUIKE4H0sjEzKmBRSfbW6GdbBMQts3p/xFljdz
         SzDK9M+M6wzjCogjcNdgadjxrX95GaWuCbchslPJF6yi77mtArjjyAVwKE+ff2+3FPco
         QFTMBTO2d5MDInZXFqBwV+45Wa2/Bd9XdWt1WI9W4lvJHvmRGEFhYtSgMW1RUCQgRRTz
         0Q2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526505; x=1798131305;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xqcDeV0ElJhzS7dmdteiFnJo6sG1rosjz/YTjYhHS24=;
        b=S9T7qEXJnad5Y9xhuvhnFUYSg2js+pXjYoABehkPFsyRDxxXL1oekvPtJ+XvuDKpPV
         bXtHdWus8b8y/aVSP2BpO6Xm+2bAxsdyPURKdU+1HY3UWpsib5YPRDEPNh8AwpphMMAU
         mZGKDtY2jX2232sFK/pqlOBqQfKZr/wMctf8zsuirRYLNXKki4ya9oLFe2bPd+lKPypZ
         yrBup1Ymic+kefbgoXcFWf4Lo2mw7qnqqm0zcupBuQqzOiTyeofLRcDapXZt3oyXdHk9
         NaDUwZYTc2PCK4RwnOm9nnOE8kynUSdKJD4V44JfNsr8HcGj9tVpC6NSTiBXwIdvKhIE
         waFQ==
X-Forwarded-Encrypted: i=1; AL+hErEiyNUu/HUaDQsTdsUA3S5gbWivfzg8MkDj9MGZXiGppKzM2282xRYaFpOvZfwVfUCa+K5XSwXwueau2dNB@vger.kernel.org
X-Gm-Message-State: AB4q+uHUpX8so6F8T+kvxQb7oz0oU1XUPOEGgm8XgbFNp6777MEP1RiA
	vy4TBEfTS444QsWPKiPDPspjOI+qxx2OMkG7BtYCqegtVNGY1OGo5wBijNgm9piUIjo=
X-Gm-Gg: AZFdTZcpfW1zNElf8LCg473GjSVTbks7JGIjWCZDjWKzPOSEQ5vrncdZ139ZEgyGvDi
	luL93pjRGGzQ3USsq4gpAHcAYaaAuIAsJuarHeoXfPrFAh10aFl2R07T4GgGs84gipeQhImFfnR
	O5STIQe4C+d1VeYhA+XB6/b1dmLZXGJWjH3MBhbJewMMhJWbc8TiXGEROLkdAB0O5r9vf07V5kX
	Y05V0/TmKP4+g8P0ADp1OGXjID+rMm0+F4WE8oag/i34GoJVr27YAvSk3m9YfS/pGF7vAtDBvl9
	1p/MazcSBpAvhNIEC9VlBJmhFVdE/T6h+VGfPeoZlzlxtKvRTvIUZv5ewjvFQfPlHA/CXQwyteG
	dK81j4ZDwmN9iXAG/W6HaPMgdNt6gUhbwUscp2c8bGrJx5yb5ppdfzKShW6m+09nrE6+DqLVmxs
	SctWAFxaXKoi8RQ2Ivb7nY2LC6bAEIG0m+2ZKbn4xCc04u437nZbJTeZEWT3YZS0NjJmWZC4dPd
	JKkNY/2iy6e/aLrUHGb5nv6McM9Jm8FcXHch79oi2T3gGZhXhvXzMF6ONZkFLRCnj4gvz8a1nd/
	MF6mQ4wDDX2x7BY6If5Z3hJXvZsus2QunhkE8xgwHlSzpR4KAKgcAMAcStN0sw==
X-Received: by 2002:a05:6000:25c3:b0:4e0:f861:2ac0 with SMTP id ffacd0b85a97d-4ec1e7ff8acmr4517872f8f.41.1797526504839;
        Thu, 17 Dec 2026 08:55:04 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:1482:71d3:5be7:26b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8454550f8f.34.2026.12.17.08.55.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:55:02 -0800 (PST)
Date: Thu, 17 Dec 2026 17:54:50 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Andrey Derkach <gabin278@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] rpmsg: glink: set up the endpoint before sending the
 open-ack
Message-ID: <ayQT2j9nFUc50mJv@linaro.org>
References: <20261217144223.1402454-1-gabin278@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217144223.1402454-1-gabin278@gmail.com>

On Thu, Dec 17, 2026 at 04:42:23PM +0200, Andrey Derkach wrote:
> qcom_glink_create_ept() opens the channel first and sets the endpoint
> callback only after that. The remote can send data as soon as it has
> our open-ack, but the callback is set only when qcom_glink_create_ept()
> runs again after its wait for the remote's open-ack.
> qcom_glink_rx_data() drops every packet that arrives before that,
> without any message.
> 
> This breaks qrtr-smd when it is loaded on demand. The modem sends its
> QRTR HELLO right after the channel is open. If the HELLO is dropped, the
> modem never learns about our services and crashes 40 seconds later. On
> a Redmi Note 5 Pro (sdm636) it happened on 1 of 20 boots:
> 
>   16.874579  we send the open-ack and our open request
>   16.874846  the modem's open-ack arrives
>   16.875049  the HELLO arrives, ept.cb is still NULL, dropped
>   16.875062  qcom_glink_create_ept() returns
>   56.881829  qcom-q6v5-mss: fatal error without message
> 
> Set up the endpoint before we send the open-ack, both when the remote
> opened the channel and when we did. If opening fails, clear the
> endpoint again, so that it is as it was before the call. SMD already
> does things in this order.
> 
> The callback can now run before the driver's probe. That could already
> happen in the short time between create_ept() and probe, and it is
> normal on SMD. Of the drivers that use GLINK channels, qrtr-smd,
> fastrpc, qcom_sysmon, rpmsg_char and rpmsg_wwan_ctrl handle it.
> pmic_glink, pmic_pdcharger_ulog, apr/gpr, smd-rpm and qcom_glink_ssr
> don't, but as far as I know their remotes only send something after
> we have asked for it, so nothing reaches them before probe. No GLINK
> remote is known to offer an rpmsg-tty channel.
> 
> qrtr-smd can also drop a packet that arrives during its probe; that is
> fixed in a separate patch.
> 
> Fixes: b4f8e52b89f6 ("rpmsg: Introduce Qualcomm RPM glink driver")
> Signed-off-by: Andrey Derkach <gabin278@gmail.com>
> ---
> Changes in v2:
> - clear the whole endpoint when opening fails, not only the callback
>   (found by the review at sashiko.dev)
> - rebased on rpmsg-next
> 
> v1: https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
> 
> [...]
> 
>  drivers/rpmsg/qcom_glink_native.c | 60 ++++++++++++++++++++++++-------
>  1 file changed, 48 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/rpmsg/qcom_glink_native.c b/drivers/rpmsg/qcom_glink_native.c
> index 55793fc18293..33c67208dd6d 100644
> --- a/drivers/rpmsg/qcom_glink_native.c
> +++ b/drivers/rpmsg/qcom_glink_native.c
> @@ -1241,9 +1241,46 @@ void qcom_glink_native_rx(struct qcom_glink *glink)
>  }
>  EXPORT_SYMBOL(qcom_glink_native_rx);
>  
> +/*
> + * The remote may send data on the channel once it has received our
> + * open-ack, possibly before qcom_glink_create_ept() has returned. Set up
> + * the endpoint before the open-ack is sent, so that such a packet is not
> + * dropped for lack of a callback.
> + */
> +static void qcom_glink_set_ept(struct glink_channel *channel,
> +			       struct rpmsg_device *rpdev,
> +			       rpmsg_rx_cb_t cb, void *priv)
> +{
> +	struct rpmsg_endpoint *ept = &channel->ept;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&channel->recv_lock, flags);
> +	ept->rpdev = rpdev;
> +	ept->cb = cb;
> +	ept->priv = priv;
> +	ept->ops = &glink_endpoint_ops;

Sashiko has some new concerns here about setting ept->ops. Do we need to
move the ept->ops assignment at all? AFAICT qcom_glink_rx_data() doesn't
use it, so keeping the assignment where it was should address Sashiko's
first two concerns.

https://sashiko.dev/#/patchset/20261217144223.1402454-1-gabin278%40gmail.com

Thanks,
Stephan
