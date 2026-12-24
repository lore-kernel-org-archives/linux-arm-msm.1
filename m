Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101679;
	b=Ddn6cBv+Yek8W1mVn9FpUeehCj2S1sFVdLK0Bjk/XhW6E674/TH+lUoPBqp/dmva3tXc
	 luRYq55Ljy+OCehaOBsS+57f3rPzFYWHzgICHVFs4fDdEQTYSzNLFfJos460eBFeeEH+H
	 r9F4qmUjjltdG4Kp0Nv1xIuhuGimMk0PJ2fZ1DXpMFABE4/RlESBUcjNW62NpSCeJKL7i
	 tYUXAetMygr+OgComPpIiOSjohkJ+tmzN3/4Dcw1FZ24yv7gl/yVxie1MiMXPy7Snq/qA
	 yNOApPcUQoyVQbfHGF7CkDnZCNJ0IcIY5TnxtEaMV7xekisd+nYSGBU04zdvvUiKy5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
	b=hePut7ensE0qZtmtQtjErXrLGOgNNQW2zcJo2t0J83oM0/6xwdln94s3lmNpdSv3kcWA
	 hwZjKItnYxSJrZxY+3aemfrTuGPa3yj5/ak08EAU4jkBDp8uApSai/Z/cbkbe6QwuY05l
	 nU31I5Ox5Efs3sp5HLk3Fhdygf18I2LfAX9QSTwnUOsm43F9eTqmJyci1PZARuhj1IHAD
	 p1d+1Ew6wELys1+JLqKzENlopkZU1Za6dC8JP/zPftxtlmt44CxqADCI0yOATl/AZE6qe
	 au8yPUNCa7rQgJrRwWmbau09ChqqfYwd/wanRynzf14mXkAhY+tcG4JJQsE2HSSPG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A71606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLBuusWi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so2035421f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101678; x=1798706478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=oLBuusWiG+ecRPZ+uKvj2VTCJkpnC3UJE0026uRg5f8VHc6Y6bF/1IDYH9j9aG25BK
         1wHbodTnX2tc0WEWkEyuv0e54JDkKMctqQXrysVLfr6PR2c3T82nEjz+I68gqYvG5Kao
         DMY3nGbTyOyriI8DIq5d2ZFWMr451OYlxEH5i5FaGppKCFpqZbYxz6HfiyiTDGX8miBu
         j8Dy0jU4lPh3SMuJ085Y+NHnJBt7llDnT2EQG5OkMsc29OUq227Yxn1L8NAWsDX9mZCf
         Av/+UVYo4dRWSFZw3lObWgLRPqIbletn6P256wPxlj/d6cFO9AhaI36FyzNWJvf0Rscl
         Sh3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101678; x=1798706478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b4ZOeCmEVgTUbrgX5EOdjNW5MYEPYtv8LoW2Z/SPAz0=;
        b=rs4qK5pbrApXTaLNuvPxkNcQWudJnRlta8/TafKggxvFfr22uSrYgIn3pKsDRpNEqF
         gjt0h+lDjLuU7ZzaJlqNrbhkZ/pWPzullC14rp7ZKYLoa9hJWLO8UHY9bbFoOtvdzBlx
         h2tSvCxtDFhe8JW1Zzg0cXKA5h+tDjKQSAv40j6JHsJEzuj1Gecsk37qgKb7FoR5bPlI
         fwKAtlDll2DdR6D2WsAd+epYOrTQWTKUc0QHvi/ZJ+T3GLlWQtu8ogpWSdJIqywERU1e
         Y47UugvyIPT5oqCe/VnZZD3GXvH1Lji0NRyvWd504UaiRgwx3FmV5i4ebIm9hAEUFY+Q
         mX5Q==
X-Forwarded-Encrypted: i=1; AL+hErGK4ovsUcoFAITf9sTQ346qLIlJZmcK9SYFOmBCWrs0bb4fAZHD7qfWzKvDL6jGVMilehIRF5meaoDYBtBZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFZdT+WjbNzt+6O3Wno+EbEAYRrheI2KWd3tsQNNBRSVRFypRuO
	5YXPIP2xb9gQYr9nKaDeCVR2dReKhSt9EcYMlDxal89r9C3OYCIvaLtN
X-Gm-Gg: AZFdTZeHtMhnUMLFL6TdPi0FlJod0NA9JBMmgIviPoy++JaEhUSBDzv15a+PD1dj33x
	jiMTLzVYqYKn9WrvDMzWtDXPLe12Om8EE1ONCC270D1uomMwaHKsiMvCNP8amJldPU2D0BBZXyh
	SUxY1GYp78VOX85Ty33CDH1+5XANwemNGEpstR6MvvEfnErHfLyUf8nElurvQ+N2EmcLqHdAXjv
	/9p1o+jLv9GXuWZII3LrgjzhvjNZ9t8ff4t+qSSvhNDwCXqhh1/dRzCtMnpjlbE3gB/dFDpX03I
	p4glGV+zVbeYK5EB6VUK1b/CGuRMc/U9DsQr7NRRIiBsSojYBRTL6vzE4HYU3oFlhBXl5+8u7fB
	t2Odfy2bQY5zXcxKYkkAXMW/FT9iV+/lE9y7jBP8vHRNYHEHrAdANrE6Z0UGBWzHyPZXj4TTALO
	iXO8SLGKLmDsQu3C9+8PtLOeeFroB99d5qjdOnzfO9ia4UaojVZnqxJjt0FanH7YNs5yBwVMcHl
	/q8XOfUMzqk3GDtQOkDtolOSojTtnwwH8tsyl5hckxbW5o02pe0yMSWcDQCq/xE6CJnFLdFJc9h
	B8U5Bno2QCJnErPN24x6h/Uw3bLotlCe9ToEPt8hD53aMr6Pa8zfIUZoy8Fl/VGIEliX03K+wvS
	PsPogNbTSzvdLoU1ED/s=
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id 5b1f17b1804b1-4bdcf896c32mr133082125e9.12.1798101677328;
        Thu, 24 Dec 2026 00:41:17 -0800 (PST)
Received: from arthur-elite (248.239.19.93.rev.sfr.net. [93.19.239.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcf88c139sm181640995e9.9.2026.12.24.00.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:41:16 -0800 (PST)
From: =?UTF-8?q?Arthur=20Woimb=C3=A9e?= <arthur.woimbee@gmail.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] media: qcom: camss: Add SM8350 CAMSS support
Date: Thu, 24 Dec 2026 09:40:45 +0100
Message-ID: <20261224084045.1345-1-arthur.woimbee@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261104234533.3044265-4-vz@kernel.org>
References: <20261104234533.3044265-4-vz@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Nov 05, 2026 at 01:45:32AM +0200, Vladimir Zapolskiy wrote:
> +static const struct camss_subdev_resources csid_res_sm8350[] = {
> +	/* CSID0 */
> +	{
[...]
> +		.csid = {
> +			.hw_ops = &csid_ops_gen2,

When rebasing to linux-next, this table needs .csid.id = 0..4.
camss_init_subdevices() now passes csid_res[i].csid.id instead of the
array index, so without it all five CSIDs silently get id 0.

With that fixed, the series works with a real sensor: a Xiaomi Mi 11i
on next-20261215 captures 3280x2464 RAW10 from an IMX355, 4 lanes on
CSIPHY1, through CSID0 and VFE0 RDI0.  I had also added gcc_hf_axi to
the VFE clocks, so this does not tell whether a sensor needs it.

For the CSIPHY part, this is the SM8350 table I used with
phy-qcom-mipi-csi2, taken from the downstream sequence.  I don't plan
to post it, feel free to reuse it:
https://github.com/awoimbee/haydn-pma/blob/9888d6c9d0e8d53d2d5e36be69d1157c5def9a52/kernel/patches/0014-csi2-phy-sm8350.patch

Arthur
