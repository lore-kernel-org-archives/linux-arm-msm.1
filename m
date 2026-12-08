Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765325;
	b=1vwDK8eiBKuS+veS5fNstRMwemCKz8ckCXwU1RAz1/B6cY2RaSUwOMgxJgy74b2c7ZKB
	 im1RBBRRgQ6ZvkPMw6iUzonbMCb+AxhzXT2RX76aweWxUsCSUA9fq39R9iJ7zvYplLA4q
	 RbkGWilvKp7SEhKLMU2PVq7pUTZcq+ujijfu8qcAy1a2DLMiqD3yvKxTAqbIcI3XPioKD
	 dx3J9DVvuYk12HmrN2Z3au2+76qLDx1FtUCp9GR/XK9ohg6+JwM6H8QMdROBU5DQY47MZ
	 rtTCPWRxqOJduxayPTvsIz1FrOipHzupb6aQBC9sfPIMui+YmtOM/XCSAij75lSOKyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
	b=42b5ZaI10qbdxYyQoefNUdDhM/ADxdBJu6zqUWAMc/LZ8fQRmz1qgadzX0MuVYptBxwv
	 D6OCfVxxBtRc177jhQXMxiqjsUq6fe68vDNHEp9DSWRbQbDm83d/avzm1/Iti5NQP8xQA
	 LhVPrz5MSP/TzzycmSb0qMmWQl6rECk6VOC5LG4H+B/Q633n8cIY+VtwWWu8x4pOh8RQt
	 nPNZXmf6gR5RUQ3fWYKGcEMkAihkr50W4nKK+h/FOYyEItVnr2Kv68Z/SpPpcQ1491qTf
	 pHec0H4taUg8EBjlPCJRYFxR5S0mmTRoZyGz3+3gQjbPyH2MIw2BzIGFZreUuWf9z7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C394B606A689
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 21:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C394B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tg7BjF0M
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be0390so12904766b.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:28:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765323; cv=none;
        d=google.com; s=arc-20260327;
        b=sTlUDIHAhRJPs+tGw0iF/vVVUlj4LKahPipVWtjCKEXJ+C8dPHV9l9bmTPh/duE9Wa
         u+ymfIHbu03Spx9jKIne2MoFzWk8owmnDuBnOUX2RSo1FQmrapuwzZQq4WE+e/G1ddtj
         sw4+inWKulltDWlHJyAyWiAhsohqsRwnLWxWYETBCetEwNFfpBBwrS4V3YFQxwppGck6
         uHefAgWKzdoNNiYpR887IFCm3MOKvtPXOmQp1xYhYxPgUIVJ+WT7iZr2sWRT7VXHzI4Q
         DApBTEMS2Gr6IlFWirDilzpiEhrQGHXLo8fcaPJcLeGwYaaHKWBwP2nGtLNgUmbYc/aJ
         u+aA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        fh=j/rujnexqZIDTihH8claPvJ01fuokDTOtZbGs/mrtLk=;
        b=fcO+BGedYhZCCbpYZFIuHpcpSWgKY5Wyjewu0qxASVL7fC3XUtncLTHnlStxrXZHvn
         MX41OPMaW0BqnjTlAOaN+7KyHHe3fUyXjX67KoPGoVk2462BpRv+hyUKd8rCJ66mEYtM
         VHiw/IcHcl7gtKIslcg0JDOosz6PqxBVjpFs/mnFsugOax8OLgOPkGrDkF89Y3PtHZZC
         xbS454G5A4/U1hXZVTLwzN2QLI4xQf14YxKpuPf0h6SPOFX2yvC5RxzPomoPpzb4iBzl
         Sxi7Zo5kVISN23OzsDjpw95DylFR5+9YjMBVDShpuOmihOX3xRufbjzapYbVlfNXOmc9
         m9aQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796765323; x=1797370123; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=Tg7BjF0MpkiE5gHkYBt9dpBAEhyLJ5KnrYN5ir72chQhjPaftgtVnDquGeiEkJqqCs
         0Gn9BnL5QXRzNedsQjXB00O29Ms6Elu/muMB3cBQmK8bT/9FWStn/AwA2s+mDIEcKrEI
         ANa4zPmnY4dND6Ub5jn+51OXCijT9IYjbrtqW11QahVdUrUU3JRKW5Jr9zvZ0v88kZHM
         2S+tVJU9G7ft1kUeLtg944DoNFS7DsLUyz7KJRPRyjDn9+4u2quh6BdeO7JGKf/N/mwY
         F9gYHXarEINHhbPMSPsMe2gZRter1XfHAkWjxL2MzWEikhUqmJwJ5QsAJvY98U+xV0pM
         tefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765323; x=1797370123;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sngdQphpNJIYyRvuNrRFuc8zklR1/PJzhskjcQ9jDYE=;
        b=a55VEky58d7/nTDkCNwF+58uo3gP+glUH6yrwHHeZwGC9mCgNTs3BRCcrHtra0UVF2
         r97jaOrJ/qppufyHnUAzhXYWQwn2ZM2yaMzen4Tq9MQBORqXwJbXksidfUyp/gC6s8H/
         ubVfWaQfE/HegzIqYx9BgY4UE5d5KkjHCqOP0NCzVr6kogAgmSgyHLEr50/KIXOi5RAs
         Se/O7jmognWvT9VaZsGDWApRDha+uNPpWwTbRrmGlfdvQ4DPO902T1NJ/Yxvjq+7Yino
         rfzJnPt1JlBI4TDPND3d4tMZ/shtFytgjpI+iuFOZkwo9T9JXE6RHCizCnjCxhQnmDqK
         /xQw==
X-Forwarded-Encrypted: i=1; AL+hErH9Tx5IxA54r/oSyIcG87+qTpiJyePfeg9GUSSxzSg4ZfY1J0Gi7Yn6H+KEkjiKno9BULp4mC1mPydM7ZSj@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hx3O1EY1HnaFTnrVG1hX7Qlv+kI3+LSsAYAPpjO+GaSfM2N+S
	FX7Rbfcqp0CiduaOqJu8+EBzbKtf/Wsa8XniQcILjeKtfqJJWS9q0/g6TzR4XdxYVFuCFK+c1tE
	nap4zcNjwyKQ/IEWpeXLBB0MjX3OCDNs=
X-Gm-Gg: AZFdTZd3L7GHfZXWxua88f5VxONkwbDYn5mjExkNCywGbLRf6z3po2RI2L9NNVzwFee
	ZDbLnX9WNYw8AMPybzKnrNusgqbUUogd/N0WX1Qx+hi7/qol99L654PRHxg2MRq7hAyoyIE92AC
	loP4fqr6zSxw8DvahwPePmOeYikirnWR1nq/G+b4uZt4RFNGT5B48h/3tanWHMSxr909PBCGAGf
	/NmJDvMs6b1P4XJJvbB4sR+Pc4lrDA0ACnPZfMiWPY8Rz+jI4wJY5yZxcm47upN0DnznA0qc6xa
	0QSirh81ab13fyhQ9BK9sljozArVZdisjniKDWVCro+E/GN2zVbWvB3B8W1h7tFK0zBRZIlOurb
	g/AlctB7ShWUYShGru63p27o0HvFjKZbziE27CWktrh8Jwm0lf9R2D5i8RA==
X-Received: by 2002:a17:906:d54f:b0:c53:c75d:762f with SMTP id
 a640c23a62f3a-c55966f0823mr49311966b.43.1796765322958; Tue, 08 Dec 2026
 13:28:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 13:28:40 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
In-Reply-To: <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
References: <20261017040529.3832120-1-anusha.nandi@oss.qualcomm.com>
 <20261017104853.148839-1-geocausa@gmail.com> <101a2b35-5bcf-48c3-b862-6cd703c67d76@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:28:40 -0800
X-Gm-Features: Aa3M54oHd67J5rvSW47qCYoS9wZDgceqTi6id0eLmWC4alCjjNQd9mWBK9MghnM
Message-ID: <CA+7HbhLVV6J4nyU=uLAXG3H_OC_3n4Q4sXvZnqmDk=Cd_J7dhw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: configure C-PHY in the new csiphy_stream_on()
To: anusha.nandi@oss.qualcomm.com
Cc: david@ixit.cz, andersson@kernel.org, konradybcio@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, bod@kernel.org, 
	vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, 
	mchehab@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, gjorgji.rosikopulos@oss.qualcomm.com, 
	jigarkumar.zala@oss.qualcomm.com, hariram.purushothaman@oss.qualcomm.com, 
	akapatra@quicinc.com, bryan.odonoghue@linaro.org, linux-media@vger.kernel.org, 
	krzysztof.kozlowski@oss.qualcomm.com, daniel@quora.org, 
	konrad.dybcio@oss.qualcomm.com, alex.vinarskis@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Anusha,

Thanks for taking a look at the C-PHY fixes in October. Is there a
current revision of the series you'd like me to test on the Snapdragon
Surface Pro 11 (X1E80100)?

In my earlier tests the front IMX681 captured 3844x2640 RAW10 once
CSID-680 selected C-PHY, and the rear OV13858 still captured over
D-PHY. I also verified that the 1.2 GHz V4L2 link frequency corresponds
to 2.4 Gsym/s on this sensor. The Windows sensor configuration and
live register trace agreed on that rate, and capture worked with
those values on Linux.

If you point me at the revision and its base, I can retest the front
camera and check that rear capture still works.

Thanks,
George

On Thu, 22 Oct 2026 17:52:53 -0700, Anusha Arun Nandi
<anusha.nandi@oss.qualcomm.com> wrote:
> Hi George,
>
> Thank you for bringing this up. This will be rectified in the next series.
> Overlooked this.
>
> Regards,
> Anusha
>
> On 10/17/2026 3:48 AM, George Neacsu wrote:
> > Hi Anusha,
> >
> > One units issue showed up while testing this on X1E80100.
> >
> > camss_get_link_freq(..., cphy=true) returns the V4L2 C-PHY link
> > frequency. The media documentation defines link frequency as the bus
> > frequency, explicitly not the symbol rate; its C-PHY pixel-rate formula
> > also has the factor of two that makes the C-PHY symbol rate twice the
> > V4L2 link frequency.
> >
> > For the SP11 IMX681, the exact Windows/QTI sensor mode programs PLL2
> > for a 2.400 Gsym/s C-PHY rate (19.2 MHz * 375 / 3). The same 68-write
> > mode programming was also observed live under KD on this machine.
> > camss_get_link_freq() returns the corresponding 1.200 GHz V4L2 link
> > frequency.
> >
> > phy_mipi_cphy_get_default_config_for_hsclk() takes the high-speed symbol
> > rate, so passing link_freq directly here fills hs_clk_rate with
> > 1.2 Gsym/s rather than 2.4 Gsym/s. I think this wants:
> >
> >     phy_mipi_cphy_get_default_config_for_hsclk((u64)link_freq * 2,
> >                                                 num_lanes, cphy_cfg);
> >
> > I instrumented that path on X1E and get link=1200000000 Hz and
> > symbol=2400000000 sym/s. Capture succeeds with those values.
> >
> > The qcom provider then needs to keep those units distinct too; I have a
> > separate comment on that patch.
> >
> > Thanks,
> > George
