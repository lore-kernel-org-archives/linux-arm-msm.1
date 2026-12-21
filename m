Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861149;
	b=F6H2yJZ8ztVB4scB1tlt8XcdGgdC6GRG9FLPOpxjG/bbwjDBJwWHtztxxAGViiP9d7ox
	 vYtfUK3+g3tYcH73/xRXc9ClpJBUl49cWwIH7K5/uxDoydWzbFSJZrGq24rcWbUrgaZf2
	 Vok5dGfMT1z5KnVG02PMLEmyplBXn4CRMp31gdTKKHwO6/Tvo+uMZ2oEYZ8IJYhuxxtY5
	 s/O8mpPjkSTeYi/O6tSAoqfVpU2kv9Qcv5z3waBJY8NbeCHHDXQCEyA4ZMfJHqpDgyEH3
	 PhJf53L/l12hPgNu8WTx7yVTU9VJxoZ/x9Zx1+chj4OkLFy1fgKiRw5yuP/z0Nv0rZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
	b=jYhU0psEUXHzumJQDzJZL9jYCtYn7gEiJKg7BbbYo9jm0mSPCVkhcMbFigJawCwnwHuu
	 iMMDWWKiOIrUa0cno7n0EeF0IouT0rTwiAtxncYiZkA6PsnQ1Xi6s63/NT0miL0vsl5zK
	 ygcLl5yoBNVSz/OF2sN1DOkDP5kblrbHPx4huSUwQudjQVttG+2UD2Q7yncTfmZMUstzb
	 zmcoCC5YMhDDBl5yYRnAS+yxrjEgKVJlNPcwXxBOoXMYyWu4wvx/8WUL8AYm/E9Xb8tj5
	 1XVbtaiIbNnb2CAReZuphaGX79/5Bunqqj/UXhRF3dAzTA9nOOtZfK/uF2cVeabA5vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE988606A681
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE988606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrJ0We9q
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7d5547177so37784477b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797861148; cv=none;
        d=google.com; s=arc-20260327;
        b=VduZR+srM7ukwXLhrk8x+s7P2DSZ++vdE5Q2KA2h9QKnieG7I+vk403iyE4dJt+OOW
         0ZzonshVjAjpkhtRPvwI92xX4HT9Bhbu+CEXOHAXTC9onA25UXbGXr8aXIRYg8X4AVjy
         biKwSEAthM3zRFkZo6/IwzBuk071uWMJy5H0fJIodhvoIFux84D5CVQwllaPq1tndq1B
         YY1Z59sTvXMGyspZlj5by10nUVGGTsjmVK7TSrSKWH8kH3Rhr60du/3PUXCZUIGf2gxY
         +ZszW7OP21R+AkGzD8EyIFjBDPdFOm5VxG59+Z44awm3V0a5BLr49P7JDmjJUJE/r6uw
         IRuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        fh=Q0ndqzbij5tCCx+d23lSFWDnuXbHasepkuBZ237MONw=;
        b=cxqcKJ4LPTfXfspU1HxQucWtC/iGSrN6VA5OtGPuro5kyltLSctT3WFTa97oJhK8bo
         OQ5mp3Ter09LOIDmemvJcPTgBaHg+h2T6oQO1nlFLoL9+oAbwTB80e+8AYLPFjmPN21T
         d6iel1/2CY/2PN1b1+zHphuQgdiMUbf9Q0hyIkZ+VXtHQ6g3ZW/fIsW9Nd8UpBuFr4+j
         4LDQAuBchTdh9wGBWTQQgdnS6HoBQ2juv5KwjFth1bzyAmNXIYXHgK6KZoHoFHW1jGF7
         DkEjmZxvfw2AXFc6IAppAO8Upp/JFaPbIpJvXb8Y1Ja1maEcjJ6OC2zKMvRoN6prCAKG
         7WqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861148; x=1798465948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=wrJ0We9qwbtumqFWjiEk9uKnYacvmmoZiexb3Gak7wJEOqGoJuKIZrPgLVGqBlwI26
         mC6TwRY4MyJpbAX0WOs5a/idz81lSo0TT5Ywk52TVaUFjS/1b4ZPqJCuZ9PZoKTGOA7U
         mlMldps1q/B2Z6OqfWuC+ot+tD/SFQgx+DgVMoZ5xaL7n22XvOMPQM7FkMw4ljKGbh5D
         IZdAEAO5eyK1bvthYUc13/5Hn74XbKGM9K7SgJhS6+h+W7ncr/tU9aETN6MOb7Q7d6Yk
         lcdVD6wzYQCQbR0MV1By9KI6Jq9KoEcjiump3MfQmMFjuGcLeHLepWDe0qUr7LgzIryq
         soLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861148; x=1798465948;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sGayDYWzV84ejW7N0LKzTVKM0g3/7tTeX4AW1+aIQzY=;
        b=CJ6ROHhFT5KeGDn1Ye6uRK+mT7QFU5aRSKVlg0sjBkklJy4t/69ZXXuRGfHppNhelh
         gwQueF7Xy4gpNPrFcrCbvF1ieYDoHCsPbll5pahtF9idTbHqsRpfIl1+hto1ZjRZcbOl
         YjBv5NBHe+zfDdLVHMmBEZuoFGdVEF+/x+yCBvDumO3qqI9hCkdzEh5O99iRJrQzslec
         WnHgvkheM4uD2tTBY8Bwui6OKXputKeNCW2lMVDpwVUUnUaq2p6nRiPCxKfdzAG8nAOP
         fLOROT+h4C6BrzLEh/xilban/uNyEPJBdsTb6PTeUDIzm+gTOnoHBDEl47OpHJyXILHk
         I4jQ==
X-Forwarded-Encrypted: i=1; AL+hErFQXd3xX40X5H3nx6SS/lM1vQHpcFCOWvsEm5qWY2Ju30K3mrmrxG8PObCyG1XTf1TjjYgKB/aGvcs1Yup6@vger.kernel.org
X-Gm-Message-State: AB4q+uERKNW7bUDSnNtRzo5UvPf/316NN/ScNfgnT2IXSTRi9IonSIdD
	TCDPwSnoB1xpPAuBou1DsnDvwt0Jfd+VrMTSMzeEc9mduZGKHeYA1LBLO1DoBR28Wua6OrtOqtQ
	NEgAOeMeqJIXLAcj/SXr0wa12DhxIABw=
X-Gm-Gg: AZFdTZfsYeGwH1xusZAT5Ru9qFyBkYvWbg5R0t9n+0+muROgriiMKZZKiHdHq2zgbXK
	H0i+1bNEOS0LbLoyQkC1nJkBSP6j0mHQLOjOnPc+gZ8tqWCethT27kmKALDW0zfzn0Or90XbRDA
	EczPIdGwcG1JBBClQZqDVnMHmc7sERGxiIoCpLoZ1afBKEH6uA1VrM65XR9ZGv9F6Wa8EHxfNhb
	niyN1D06W/o2fTlJp4Ya7K9W+pr184nWBE8pOorUM3OuUQ9/9jwi7Web1InVuTn11drfkVyYp3p
	dzy/9FlPXe9kjeguEDRrNbHXBq0el7heN+Kt4Nprf7XnaUd5wPtYA4915ogv7LCMzZ5eRWshtCl
	p0sy2vhmQqQg2PFs1LTWylXtnXnAXwHxOn5MP4oFDlbCUCi0mO7OVvRg3gs67+h5JV2BIIoCaa7
	gtQjwhwI+nK0x6z+iM8ZWmSZDRpPcupos3EaQEyAnBANenvlAnVZpmPh7qjAyHOJd3RdVoAQmA
X-Received: by 2002:a05:690c:30a:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b90d6f7ce8mr2838557b3.100.1797861147351; Mon, 21 Dec 2026
 05:52:27 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
In-Reply-To: <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 14:52:16 +0100
X-Gm-Features: Aa3M54oSNtvlnQo683I2HbcbQXHe654dO8a_Sn67ZRFo7FFEWY1cWAGXznYTgII
Message-ID: <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > <konrad.dybcio@oss.qualcomm.com> wrote:
> > >
> > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > >
> > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > domain performance states for CPU frequency scaling.
> > > >
> > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > for SoC-specific OPP selection and array power mux control.
> > > >
> > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > Dybcio.
> > > >
> > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > >
> > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > ---
> > >
> > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > that?
> >
> > Hi, I saw the series, it should be possible to use that as a base
> > instead, but it's going to need to wait until after Christmas.
> > I am worried that it's going to stall again as it's quite a huge patch series.
>
> I need to take a look at your patches too. Maybe it would be easier to
> land yours first.

Julius found a decent number of missing things that he fixed, I
planned to send it as v2, but then your series was sent, so I paused
that.
The tree that includes these latest patches is here if you are interested:
https://github.com/robimarko/linux/tree/qualcommax-next-20261211

It also contains IPQ6018, which was planned to be sent after IPQ8074
CPR laid the foundation.

Regards,
Robert

>
> >
> > Regards,
> > Robert
> > >
> > > https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
> > >
> > > Konrad
>
> --
> With best wishes
> Dmitry
