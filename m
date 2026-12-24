Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130184;
	b=hNs3Jp1vpZAnH5bj7JecjIQNJuy3GnO3nfCVijv29B9RtqfmUeHitTiKQLCIJZNTyLBb
	 OPb6ZYLnwWq6XlWk/B03XWhanOs8c3P7dVmaD0pJuMeaREVAVOJK9D5y/DYwdv/GDPXyC
	 e6HoZLzF9jXHuZ4bE18nYm5YipbpGv1pIs1TymmIhl9ojNXl3lbV1pT5jsfVKbj7Xo1uq
	 TfwlmzOnP7JB/jr+A1+Ai5oMP2xdXxe5V66wF5nMUCWxZOFzwXr0FGxhCcW1jF//E+jiW
	 K74laCvLayNmRSCeaLjgOOiXysvifSGF00xRFAKW1rBkO18i00Pja8nV2U0IRwRS4Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
	b=qGf4VUMCb/3TL+r2Ar/DnLPO6N+K9sGmv7NShqew9IoGfqEwDYfp40RKpP10XLV0HneH
	 4yD95Hh9dqHa3i3A1dNIlabNMpkRf4m6dDR6vqt7JVgiQzu2fn5PO+CJzA6u336Dw5Csa
	 +I9fORA1BtyhBiu+9hWmDCBRcJYpZPcRe/uF3+ByBujf+TWBBNB0rKcSfJYgz8zZRdNX3
	 HTaefhUHu3ktWLM1AQ++OAsVENohkSrz35qCrJogh1eh/oTqLS3mrnoZnm1j4sSkj7k16
	 IjNebKgPyP4lxumtBo3KTZIEO+ZPHafhO3IGokSH+auU39hLyahVdwIXbBu4Ps3wKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Loo8++W8;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E2D606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Loo8++W8
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso581944c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130183; x=1798734983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
        b=Loo8++W8HhjZBKVI3QTn8hz+xJn2xvLo7/Z1V28T0FKN/SNrLIJmET2Qt5qNL+wwPG
         BuIb89Eyk/0+40kv6whn3Ri8LeXiosICEhJVES04XcFQ6wwiIIbgSNgO0DNnQ2NjRmr5
         lvofetnCj20/P3GsgBksfFGNMgnBAOa+OhrtopHJUbh5CUCC+SyQPQMarAKkpdbN4tpN
         OiRKUtVJ+coiV9TeI0VXbFyAnj6eyFi0FmXAfx2PW5kbWXA4GkabPjAG6duPxulDcJse
         pNTOMZ9U++qy9uJN1JZ+yl2JjeQOiDOuFiNPGgUkoFj0DT3rtGi92M4NzEenBLE5SX/h
         tv5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130183; x=1798734983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=33RMEgGJCSI4kpXAbBWifQGtLtOcmrDrSAbkkNu7Fpk=;
        b=WioJGNfg+xx/EpOehWzyxORVK7texSRa1TrjK+7IoiVkZj550PDtAk7tGXXuGlJn2g
         j79KDrGK5XvXFeuYvemWHAzoMlMZJf0teBSePzGGUn5TD6U0oEXGtR9Rsxi/oXvNuKJP
         eJ5ZekBv86C/di2xLF36gbzjPHZc1edB1zUCmt8deaOuxwyMrQOpuvNHRwWUwger7hNd
         tBTI3pOmYnNI2i30tIJqzlMsnyWVpfn+nINiyZU1bCXk5OSxMSFko+DvDWGSx/hhUq5N
         4pM74NMzsv1YUzPoeUsSqEfvAAXvpj5WFQlTxy9oyywUlqxBOwptV6YAfVqlrfLwPJ0Z
         vSzg==
X-Forwarded-Encrypted: i=1; AL+hErFkZa6opeSnehrID+ze7NKFETakVy/uNKEdexLP1KhnKEdvrz3JnK4riyhlm1urplAF/FZhiHPPnYtNUaCT@vger.kernel.org
X-Gm-Message-State: AB4q+uGru6jmTgSycF6j8qKuIQwgnujUzyGUzLsdeVUz7O0qF67xV7a6
	DlvAOnOVMR2Gg6xUI4sb7/4AI9oI7fNc4KNWBNJ5R0Seu8p4vje0s4mr
X-Gm-Gg: AZFdTZf9eMviejvVTOGNTpHSAnC118++6DL4NwGjtr/GWduvkJlo15gbAFe5qKwfsp8
	0cWLr8EYdXR5W7X4eyf/0oKSDWk/SO6zWAfQv5UdmfON1LwEVhY0Vd4IHG0IEj6EhwdNTE/MS9L
	lTXj2jiZCtN6EtLgpP+xBxDCYrNDyUNpQjkT4lTSOBVjgjolTeEO5PyaRA6Zbqf/4GSJF+6v0y+
	twxa6SbWQ8lgI8CmiKQQSegxVHP4gi/5ca+0D+owOFrbhuUT9TOlTdBn9Yw8ytaJ+5DF7F4BjYT
	F7BjaXIYvnDB4Irge/Rnosmo9I11866rfCafJKO0yNESTOeS8iD0beA6tUhF7cr3o9nzZ3s2Ru1
	haat7VVZ83gQ3l8jSUAFgR/dNbyI6Aha/dpaFP3a/PIsfqXGMXHzEOdd52BQF+NddzW2pIA0HZq
	k9krh7PYbN9D7hd51Ko2btXWe0sRS1pcWGZeCSQD/F6SOdjgc67UI0gOXNs1Pr8/pTkwCWzyBrk
	5R+bM+xR6KUF4o2+UmGecUMQiy9ArxP+d8s8P0bc4FUaw0RzzAdperut95ImXhAiLNAaBg9l6N2
	63XK1fI7QXcWOE/hk5tCRt+aZ3KvSupW8P5CYJpEmgey2TEy70dX4eX8C3lnU62tbnnhugXEqjz
	geNe8D78wLghHXAKRgKz/jZep2iaTJTxqmdJA5VDlKd2f3EYv4oEM9H5/wlhHEVoge27qUxFUOn
	NTuCkI6CeZ7A==
X-Received: by 2002:a05:701a:cbc5:20b0:1b5:f62f:962c with SMTP id a92af1059eb24-1c9b60cecafmr8187967c88.5.1798130182683;
        Thu, 24 Dec 2026 08:36:22 -0800 (PST)
Received: from rahuls-x2elite ([14.139.157.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm53521117c88.0.2026.12.24.08.36.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:36:22 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Thu, 24 Dec 2026 22:06:12 +0530
Message-ID: <20261224163612.294-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com>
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

Hi Deepa,

On Wed, Dec 16, 2026 at 11:15:57AM -0800, Deepa Guthyappa Madivalara wrote:
> +	if (platform_data->num_cores == 1) {
> +		if (select_core0) {
> +			inst->core_id = IRIS_VCODEC0;
> +			return 0;
> +		}

On my HP OmniBook 5 16-bf1xxx (X2E-84-100, Mahua) the video firmware
refuses this core, so H.264 decode and encode both fail.

I tested with qcom-next (tag qcom-next-7.4-20261222), which carries v1
of this series. The code of this patch is the same in v5. The firmware
boots and the decoder and encoder register, but every H.264 session
fails with:

  qcom-iris aa00000.video-codec: session error received 0x4000003: fatal error

An earlier 7.3-rc4 based kernel, with a local one-core change that sent
the same core ID, failed with the same error. It had the firmware's
messages enabled, and they give the reason:

  vDec_SetProperty_c2(2421): Configured core 1 is not supported, Monitor=88000800.
  vDec_Start(2951): Configured core 0 is not supported, Monitor=88000800.

The firmware is the one HP ships for this laptop, qcvss8480.mbn:

  QC_IMAGE_VERSION_STRING=video-firmware.3.6-aeb98f00ce9fd019d4902f480bfe2f73a56f7c4d
  BUILD_TIME: Jan  5 2026 14:07:39

"Monitor" appears to be WRAPPER_EFUSE_MONITOR. My reading is that the
firmware takes bits 28:27 as a mask of disabled cores, and bit 27 is set
here. That fits what I see: HFI_PROP_CORE_ID 1 is refused, while 2 is
accepted but never returns a frame, as vcodec1 does not power up on this
chip.

vcodec0 itself works. Windows decodes H.264 on this laptop with the same
firmware build. In a trace of its driver, it powers only mvs0 and sends
core ID 1, and the firmware accepts it. The Windows driver uses the DX
variant of the HFI properties, so the check seems to be only in the path
that Linux uses.

Could you help with these questions?

1. Is bit 27 expected to be set on Mahua, and does it mean that vcodec0
   is disabled?
2. Which value does WRAPPER_EFUSE_MONITOR have on the board you tested,
   and which firmware build did you use? I have not tried
   vpu36_p4_s7.mbn, as I expect this laptop to accept only firmware
   signed for HP.
3. If the firmware check is wrong for Mahua, can it be fixed, and can the
   fix reach HP's signed image? Or is there something the driver should
   do differently?

I can test patches or collect more logs on this laptop.

Thanks,
Rahul
