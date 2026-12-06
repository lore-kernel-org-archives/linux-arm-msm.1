Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796552533;
	b=nJ5dQjMPUT9QPUhBKPgBzh3kt0MyHsp+TQJmSG2JnorLl8EQwzg+xN+TXRrfaIBcoMtr
	 IG01IOe/M3BGZea5gRSqElaCQ3lbTanVeZcxGBH2VoTPMKnJcEQtJvkRGqLSrJa1o1H0U
	 255x1y7cQ684Ji28FAgCIPKRcECv8gYf0S4TD12GxLr01QLowwLogy3bIlDh1I6Ic9qWS
	 8YvZyGUU2e/mDWzaxwtjsbTj66u9R/mmL/HgWKaQyhGeHAzgVEDlzkgD0qNcIZaeOjRCl
	 x8lNJ0MuAhwGX1UJPPRxrEKfw+GqpN0z3c6JptapFYi7VynwtKTLSXQxE9gNMubwN/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
	b=39dWPEcb+JsoxHel/vmj9UV67AhKWmGuHamGpoTQAvYRkXx+i23g3a+xnu1Ofe52piZ3
	 TlmZIk1Omx2zCor6+iF+xNvHoPY8/vXhJUcHEI9P8s3qMZQPFGL8mgrmGs2MCiXAQbEmg
	 2tFMONiiUFZBjFtAjKT05gzU2zRMyVPeLF15LKfI9rru/Wmu33tCYOF225FN/HsYUX2Cc
	 D8dyfwawi/eh26DcbZ2mBp7HyHJ0d65JZzdLE7hhmkHAnDrADnyKeawRjEEoMfXlZEjQW
	 X/oQzN3zOihui98VvBhc0x7iPGfOnukS/X6bnaOdfnrnYPUeMWaXHbzMotYxmv5X0tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=fatecpompeia.edu.br;
	spf=none smtp.mailfrom=fatecpompeia.edu.br;
	dkim=pass header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6863D606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6863D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fatecpompeia.edu.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fatecpompeia-edu-br.20260707.gappssmtp.com header.i=@fatecpompeia-edu-br.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JsQWDHJo
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db8985419so2419725d50.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:22:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796552531; cv=none;
        d=google.com; s=arc-20260327;
        b=gkRer0eMIlZj43qXUil2Fh3O/7UgnfPeOIOuTF5YmUIlvLdGMpQfY4mE2aDtSxAfqA
         jHt+gh0L7dbvlCRY04YFx46nX1Sz1V0iQQZAHR7PjNzfihBYkN10oDjd6iTaWfMTii/D
         nFfDnDTn7WANHIVvcS+9K0GF1gm+5ZPythrl1qI7acfXSHOBlrtbv7vuJkS+wTH15Noa
         uUU76z4yKCpEa1wTDPlRw2uzyIB5w4vOO1aDDZZYXRc8EtkzpFSXaHyLN+xVJstjryO3
         x8yl+0viS0e38aA2VjpHtBh6lsR5cNfjrcO2BWjNPwmisflYEH3W1FLw364f9ryiREz6
         2Nrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        fh=zarzVhIPMhDkUb5Z1tcc65XiAcZg3gNZ62CjQLLma80=;
        b=H2pFcWh7E2oy8Ng4FSk9BwDehsTtxhc1zkrDjSvADXFFOtqgt/WTsPoYD2fxRcBQnH
         KCqdQOnplGZGUkLFFnjS1G/mlqrkwe8uN326cumLEo5XhqDhZlr16w//R98ThFwm25pE
         3WpF69UAhRmhgm4tDMaUbz1khtCikOSxnob47DWWa+EPnS0MYRoRTKAiK2yU5uJC139s
         d1MemGHiOLv4EFe5bKBrtEMQ6yrWu8L9GIjJDoowj9m4z1j0b8SqUFliS9PVbOM7XaWp
         St2heMPl1S/pYYnlY3CSnYuT0TfMLct8JiYY4PHWrDFE9PFzvBgVlAjZZhYMqlVWdIk8
         VShA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fatecpompeia-edu-br.20260707.gappssmtp.com; s=20260707; t=1796552531; x=1797157331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=JsQWDHJohnS7ucCk7GVyrEKoxO5uHM0srebUxS4k2cySpvOWWs6aMfAxbsrJz9WAaC
         Vxt+xzBZKkh1E9xoZruGpn0C5Xzo+W52Vki2SVmQmSVSavPsmLUpCOe82OxZgSZBSOzj
         vF3yLa/tZ/ygROc7m5kNXTS7Q+ZJX4n0eqEDJDV80BRW4xbpTGZkUaP7lHSFskGhKMtX
         GO0Dt0CeBEYQaCJ8WBxjhcpx4mnNFBQfuaMyX7adLhhLNVfV82MsxolBPe8gXFmsIIKO
         hx9FJLu4x+Zs2cpQ0ZReX33L+TIA4nCsj2s4N5CWQF+n9fEw97VHxfmOTvuKLzxGeI8E
         pNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796552531; x=1797157331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJJbGccmGxceaAmeeNTsU4Z3jtEnzlJMajFlaoHNKCI=;
        b=fm/ShJoXhkf725qAuE9VVqcqDg6j71Roiua6XPs41wmkpUBfuAo9C27of7tm2KDEJ2
         Q9rq+4KpN9rPtt2pmjvQPxCP4EK4x8dj+RaTuwX8Ke8ongHEaZaWZl7E5+ryt9IfD0FK
         vH7rIbDiFOF+dAbuhhhfA3SH/XTbKQh+IGihKZV+OHh3QCtj27ro2Jmk53zSv1DG4Qvv
         zRkdElq/L6PhDjLjAUPz+HZK2XkBOnt078jq5XSWXuKfsW5RKozDRRyozyKJwQd/ffME
         hH6KG2lqSSPLlTUhQzKoxYUypMtZ7jAb7acyBmXCryNoCkxmICaIXH3jtyyOzvZY3xk+
         kT0g==
X-Forwarded-Encrypted: i=1; AL+hErFjjlUpOG2BeNIBoGnkzDV4pblL8HcvfdNE7roXlhwKKNGgG7mJ28Sodes21TgEUfDH0zL1ipxAg/ERafKu@vger.kernel.org
X-Gm-Message-State: AB4q+uHhAEoDZ6nC7DYachMzKTKLzS1vMoSjvdML/3Z3xYVkRNxGxzcK
	b3UrIuUOR+8nDYFTgXafB6BEyDdfg6vPM/PDFy5lJNvH+tWi3JU2yEgkp2cXxWKDmAxAbqXOjT9
	FmWEnI5A7F6qyFRKMjuC2q35y17grAcc4Gvg5ZfuTOi3LzMhUxIiMgzQ=
X-Gm-Gg: AZFdTZcFescSxwI67O10AiL6qO7rZ3k/xwwyra6XNsUrwNu01ev/0if3IcBXY5PL4ai
	JkZIJptcS2Nv56YgQCVpGVBHFtlXBFERpdLRdi4pVYeYjPImkcztGmL5BGmKg7iGR7hdKiQRq12
	oEtWUiKznQCSSC8YMNxT3Wy4YrwjkwvwuCLUktmBorxqcFVWdq28OcvJLnUBRUFbI0ZsDGT3IWV
	idJC0kpwbNkWU2MPMzzNFqOQUNPWY2YYkqu3jesAl5SojbD3nwZG5urM74cNVzAIWJa6N30nu+m
	VOybt+UAXCZSBV0+zODgQoE5QEKWsmvTVqSXUujxSSiSCyDAbCCIjJrLGtOHwFMe2Zj1+W7XKlo
	4ECnn+1j6o8cTULjZsi1lzAVAYH+WV1fKKXyQFsnb6rnZlRDHZOwm7bdtNq/ecLvgaliUYK8Vb+
	s9bN2BtXBmE9LOjx0JuM9erqlEOL2EYouOc2IWKe4pAHnZNZ2wsIpokNl9aaNtW7oZNwBY
X-Received: by 2002:a05:690e:450c:20b0:67d:99fc:2e40 with SMTP id
 956f58d0204a3-67f724ca633mr2256105d50.88.1796552531411; Sun, 06 Dec 2026
 02:22:11 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
In-Reply-To: <20261111135338.27008-1-allan@fatecpompeia.edu.br>
From: Allan Siriani <allan@fatecpompeia.edu.br>
Date: Sun, 6 Dec 2026 07:21:59 -0300
X-Gm-Features: Aa3M54qvxtTF7_nevR_-FMsGxNkQnLKyRO2eCs4HVbF5sCCADB59XAR_pCsRiOY
Message-ID: <CANOaQO_Z6FKWa6kw_G4ELQZM134CD8nYz5UP45znZHajScLFDQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] media: qcom: camss: contiguous buffers, RDI and
 CSID1 streaming fixes
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Todor Tomov <todor.too@gmail.com>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bryan,

Thanks for taking 1/4 and 2/4. Any plans for 3/4 and 4/4?

Allan


Em qua., 11 de nov. de 2026 =C3=A0s 10:53, Allan Siriani
<allan@fatecpompeia.edu.br> escreveu:
>
> Fixes found while bringing up the CAMSS on MSM8226 (Moto G 2013). The
> SoC has an IOMMU in front of the CAMSS, but it is not described in the
> upstream DT, so the CAMSS runs without one there today.
>
> 1. Loic's patch: use vb2_dma_contig, the write masters take a single
>    address per plane.
> 2. Program the VFE 4.1 write master buffer size in frame based (RDI)
>    mode.
> 3. Do not abort stop_streaming on -ENOIOCTLCMD from a subdev without
>    .s_stream().
> 4. Do not fail CSID power up when there is no VFE with the same index
>    (CSID1 on MSM8916/MSM8226).
>
> Build tested (W=3D1, LLVM, ARM) on next-20261105, each patch on its own.
> Runtime tested on MSM8226 with the same patches on a 6.16 based kernel.
> Known issue: on the MT9M114 the first frame after STREAMON can still run
> 128 bytes past sizeimage; later frames are exact.
>
> Changes in v3:
> - Patch 2: added Fixes: tag, removed the comments, no clamp on the
>   height (Bryan).
> - Patch 3: removed the comment (Bryan), added Loic's Reviewed-by.
>
> Changes in v2:
> - Patch 1 replaced by Loic's "media: qcom: camss: Use contiguous DMA
>   buffers", with his Signed-off-by fixed and Bryan's Reviewed-by.
> - Reworded the IOMMU statements (Konrad).
> - Patch 3: added Fixes: tag and Bryan's Reviewed-by.
>
> v2: https://lore.kernel.org/all/20261109112611.94010-1-allan@fatecpompeia=
.edu.br/
> v1: https://lore.kernel.org/all/20261104202313.72494-1-allan@fatecpompeia=
.edu.br/
>
> Allan Siriani (3):
>   media: qcom: camss: vfe-4-1: program the RDI write master buffer size
>   media: qcom: camss: always stop the pipeline in stop_streaming
>   media: qcom: camss: do not fail CSID power up without a matching VFE
>
> Loic Poulain (1):
>   media: qcom: camss: Use contiguous DMA buffers
>
>  drivers/media/platform/qcom/camss/Kconfig     |  2 +-
>  .../media/platform/qcom/camss/camss-vfe-4-1.c | 23 +++++++++++++++----
>  .../media/platform/qcom/camss/camss-vfe-4-7.c |  3 ++-
>  .../media/platform/qcom/camss/camss-vfe-4-8.c |  3 ++-
>  .../platform/qcom/camss/camss-vfe-gen1.c      |  5 ++--
>  .../platform/qcom/camss/camss-vfe-gen1.h      |  3 ++-
>  .../media/platform/qcom/camss/camss-video.c   | 22 ++++++------------
>  drivers/media/platform/qcom/camss/camss.c     | 17 +++++++-------
>  8 files changed, 45 insertions(+), 33 deletions(-)
>
>
> base-commit: ddfe51b0a0f5dc9e415cc2c8ad8db17532dd426b
> --
> 2.43.0
>
