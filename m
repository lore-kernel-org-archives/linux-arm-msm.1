Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607844;
	b=e93ZY2GyP7R90Mp3LskyAnyfthoVkquaWOJvb2toFkTqSZghnQCSepwpedacs9dxqiLJ
	 Tj6QGYBqBC3wsb4jVBg7c8waTUZ2zaq4hgAYzivhFOvO4YTyrdTCdrsn6v7X4ADghAqdL
	 NE1apJ78vnaTcuyKdgrZNeaobZeLuipxhwt4dmqed/DjtMJrYI2c2hPlsA8G22qBIXrdP
	 gh0sPcuok+XuYg/q/ti/qDkDrSHthRPK6PAuortReNE8l8ui2CW1fFHwoXze9875bVzwK
	 77fUDuvmJkafLkefNcuKv5Rk+FSdzkuoWgrUXnFby7ajcXwjMdmoxyKIHcLY5MOlubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607844;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:From:
	 Subject:Cc:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=+LaTu6W1F1+EqjVtTd4uxLdPnvcj/zOkjL32lMMyans=;
	b=XLf8lSH5JUzwGNnpZ9mZKszM+8lwsiEJXJLrj9mmaq3owO/dzj7/30cU++03gB97tg2g
	 Oc18C00ouKVRAfV4dS062HPjOoZGlVecPaRSN3QfWavYounC7aY7+98VUP9IH3C3cY7wP
	 1TFoRMgN2KYV9kgxmPu9G5NgB5LWzxR5CZrSooJKe1ES1vxIKiBwwn8htpK8qWrS5sTi9
	 S1MTbCAQZEQqGI+qbPb2LvDB+rbwzGt30invKIlzI3OnWM3CvuNu7aU7OZ53teV/ZAh8N
	 Qab7cxpuFjbSB1zoKV535x+3AsT4sJxDsA9Ip2YjLfpHbg6zduy439vdeFPy6mQcDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gvOdvtfv;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B917606A684
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B917606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=gvOdvtfv
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A8D254E41A2A;
	Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 76FCC6044E;
	Fri, 18 Dec 2026 15:30:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6E72103C1017;
	Fri, 18 Dec 2026 16:30:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797607836; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+LaTu6W1F1+EqjVtTd4uxLdPnvcj/zOkjL32lMMyans=;
	b=gvOdvtfvwa2GyDRq7VM9VGnq7ecLhd/eb41Ytr1wYfsj0bdKjPE9Yjod0rr+rOb+XX5ueC
	xZQW7/sfiPAgW4f0oFxVJPmNhP7eOZp1MPjMG08waUioPgs8Q356r9+ofVzSu7JP9daLn2
	pmrAN3O+PCkh8RGdhQ5IQNHApYYxuorfFHiL904rud/IclwTFW8+fogTNv3uxrlRPDVK/M
	V5klh6zh1ND4fziX4sb2z1K1tXXO+/Nj9/fHdnyuhq9h0J02OuqfjQRdS0n+Vz9wOB/+CN
	JgJfoM0zqm4SIVBrPK4vfFtanEHQD2esbPaEGxi7BrL14QxdTQkGOGA+mUsQ+Q==
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 16:30:25 +0100
Message-Id: <DNNYSIPRFU3W.3HPKOPUU7126I@bootlin.com>
To: "Arpit Saini" <arpit.saini@oss.qualcomm.com>, "Andrzej Hajda"
 <andrzej.hajda@intel.com>, "Neil Armstrong" <neil.armstrong@linaro.org>,
 "Robert Foss" <rfoss@kernel.org>, "Laurent Pinchart"
 <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman" <jonas@kwiboo.se>,
 "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Xin Ji" <xji@analogixsemi.com>,
 "Heikki Krogerus" <heikki.krogerus@linux.intel.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] drm/bridge: anx7625: Fix register access in low-power
 mode
Cc: <linux-arm-msm@vger.kernel.org>, <ayushi.makhija@oss.qualcomm.com>,
 <rajeevny@qti.qualcomm.com>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, "Salendarsingh Gaud"
 <sgaud@qti.qualcomm.com>
X-Mailer: aerc 0.22.0
References: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
In-Reply-To: <20260924-latest_tag-v1-1-7150d373f042@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3

Hello Arpit,

On Thu Sep 24, 2026 at 12:33 PM CEST, Arpit Saini wrote:
> The INTERFACE_CHANGE_INT_MASK register was accessed outside the
> Type-C initialization path added for minimal Type-C support.
>
> On platforms without Type-C support, this causes the driver to access
> the RX-P0 I2C client while the ANX7625 is in its low-power configuration.
> The access fails during probe and results in errors such as:
>
> [drm:i2c_access_workaround.isra.0 [anx7625]] *ERROR* fail to access i2c i=
d=3D3f :39
> [drm:anx7625_i2c_probe [anx7625]] *ERROR* fail to write i2c id=3D3f :43
>
> Keep the interrupt-mask update within the low-power-mode check block.
>
> Fixes: f81455b2d332 ("drm: bridge: anx7625: implement minimal Type-C supp=
ort")
> Reported-by: Salendarsingh Gaud <sgaud@qti.qualcomm.com>
> Signed-off-by: Arpit Saini <arpit.saini@oss.qualcomm.com>

I saw no follow-up or v2, is this patch still current, or obsolete?

In case it is still current:

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
