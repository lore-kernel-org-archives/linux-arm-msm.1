Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796981508;
	b=2aGkqPjjB8nFv4Mf3J6FLS1nQAME08iG9jID2P1XB1gqomSeI/8fWIZ1n/sPec+a0X2W
	 mnd6bsmLEurftjWpyagrzsRztJcYc+DX9iwj25Ap43fum6pvJsO5JXjSnePGB0gmAwlsF
	 o763p8snfoi9PtOZe58nKo34KaBI9fXzoQ9wt4ogt8VnmZLK/1M0ICbSQ7EYcc1R+e9o2
	 Rm1L55lm7i0dzGRFRrPYDzSAwXRqwgV6iaMcpnrNTYfkI/cZ0uFAXPIBiqVJCoMTeO8Lq
	 cTKupQKIHk42JaZBVAjynrTo7SIqJGRr9VCTLiiZHfuqw1+Fi7giA3dniR3sqgYkYVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
	b=EbC8k9ywQra+HMu9PxzMpvifHHJbQd/5SbSaHN/5zH3+sIdW5BBdj1pCvaqZFfOsoUnm
	 n9T1cx+A2Vz/qFxmQ/Bqi31GkrfipUj7GGr0dsrgLs3EY0hpUSn78aMKGXF/TgiBXUVV5
	 R83qpzPazEPNj2TE5v9Nz6gacA88mNuYGVS3VFSYwrBpOziruMlYU3fPYt1cc8F34WSZN
	 8GCLtN3Mu02VYGi52t9EGi3JSdp69MzZQGMpkeBbIFzzN/+oxSmqTCvZzLxuE6qH9W8jt
	 WzVnD2WDLcfkxnKNJ+1Seu/ivwCxaAAcrYGh4JCrYu6DzTOWJmkhGMLshBAkIVjjdtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KEKDHCy/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB7B606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB7B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjR6GNkY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KEKDHCy/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRrI3405955
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=; b=YjR6GNkY/dp31vtB
	GbTySVKB1zt/QGriOFREA9GG8MtCOJCRvTRN/QM8zcPAflev+SzqYc46jCEO9bCQ
	fgo4iuSOxzwj/KzuZDEKiaUW2eEB737gqsMSgspNwWcocn753eo2AVHWEKD2JfCg
	F8CTeCIq0oqRAm8fMMecItw/sk0m5t4QdA2GmQ87WYhfovmLj4hwzsTh0UHVHIlq
	5a1s+ebk15NBvVevi/ukkRf2UNiiEqBYAat+VBzBE/V1gj+T5BW+qqzVS+Wzf7zl
	U8UHe4nCnluvYpdIWXxgZEltlVGao7K912hdBS6OQXi4aA4MlpJ6ru6RtPv3oX74
	WH5muA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb9wmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:31:47 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921161ab1a2so7282876d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796981507; cv=none;
        d=google.com; s=arc-20260327;
        b=AN6aCCE6gxkw5XPuqlEYPorzj1QiMdZ2geotsRmf/cE4CrBUky3C/9L1qONSvt8l0w
         RapPGXfVTOj70F6D8ZuZFn5xusydQnk/HdmTPMAB0FZ/9/rnTvvlOgbYutfB+DQT90EG
         lyth8+1MbpJzHe00zYyoccuhLiOtvxgiSdZtwRt/uQhDHg/VjyUTiSBPp7Cl8ZHKnBYB
         Y+To0iqevcN0hb3V13ovgGXt76sgnpBrn88z+5VX9y7zvQ4xVWfFFK7YwEfhlEbiBGVw
         FC1n9cuFZ0b4zrLwmbs5JX8nfm3NocMwvUvePE6gB7jP0qgjChly1MLxNln+J0bPXm4e
         L3Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        fh=X+S22yCH25PB7r+xvMdSzggiADsVfolw1pcwk0vXNP8=;
        b=iYy2hZWgycEAmVYC78jnzT4rvQ2uF5Cu/dW0ZAuvemR07E/7k95ajcHWE+SziRyK5b
         9IFogkG2gw/P7caI0jbe5fonPG0PybibQYVrWe7UJ/uqWBa7YBhonXc8QNnA6EKA1UO2
         VGu2FgV/i5KlsOcGhSQFkpn64wAyS+Jn9zcQphGcte34lyrhJkuTP9eqO+SanetLL1yt
         h9Ax45o3joMpMsxmamFZBTyXdq4Emk5dvLSSVmAZUUYtqRpjQcxvDcXja/l2hk7shDlX
         6ywDAwEenWPrM0+GYhEaNNXkMwBmUI4dv6AkgkF2wWNS/7Dw6vIGMQL/Sa7qO+KdsiCV
         Sb0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981507; x=1797586307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=KEKDHCy/SAfELq/iUt5K5vb72l7dE2Gguh6yWglZ3B2fT8KkrJ81Uj4QGcQq5aolXM
         MmZgzKMn7HPIqCCnqZb4WQJD39Ji8FSdgqPa1JXbXl7lmLCYWxit+M+RHjBmoEYN0ynJ
         s5Mz9XS2+q+loK0wlQkfoSAmAdjvdOv5+pn/KosOcL/gJzcFXLnIW6t/Bs/+yfURc3g6
         xml7atj0vo4zzP0dIP93QyM1zv6pIyNn2eAgzfE9p8WtxuX6aNS7J4ouStrB0Obyuh65
         fvv/weoFO62agvZL69FWU29IDQKz3QMwugrDuwCHkue/5xw++MoXq3OJTJOXvQNek9m7
         AGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981507; x=1797586307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5vWiVC2YRAi21iKGljfbE89t+t6dYTn/8+UBFRzUYfA=;
        b=VYY2GLMB2WJscqaZOBgM7J6+TU//J5Zhih/J+rJKSMABdvZDiutEX5NY3KZqdoJpiV
         6DfS6fBZyKW6OJrTMHhFcB7WPbF8GHFZm1k+O2zhp5Tt/xVo7mZyXZVRw02jf5sAf0rA
         muetLMCKOcIFmuUOsezVQYPKgSukPS2cGZ/XTeNkhvcz//j7LsKPlrw4PCVylO0CDHxS
         FRApbWc2DY7i8/iubnIkzHrQ1zL3/GpaCjhtYIg6edsT/kx/dVpRIpLqB1cZY80JGEuu
         biZR4E3SIc9xvuDvU7lEKatxQ1evxeVjXTx5M6tAQggeZ1rfbLf6Xr8op0MEdLdwT04j
         pIhw==
X-Forwarded-Encrypted: i=1; AL+hErFVPy3g5sRN5oV4Odd5JbyOFOw8GNWgIqPQfos9We2soUmhUqeYJUbGxyPgx38UffT7m8CTxaYUicaars/q@vger.kernel.org
X-Gm-Message-State: AB4q+uGy6Vlk/j4mVZsFa+WLZPm5CVktYUARmeWhIbE/j/R76HelO0vI
	mbdhmvYOch4JPj8rFA1HdoaymsqvIIbL03Pu8BeLzR+Iqy/GGmNGHKQ0I3sbDHllMRUzP6rKZa+
	NHlCwDQP05+2uva0Pd4ZDaGwn3k1Y81MOfU8DBwt1xAZ2E6vrf/yzNUFn5EWKNhAq0tEOlLCOdF
	ayiPVgdn9Clgd+CIJWOjyALtTKTCOJS8Y9XM8GKIhuBUk=
X-Gm-Gg: AZFdTZctyEerZ+f4nb2zYIlGDQJmo+ITQpWjOHZHKBC2+9IhYRcbpah81WXUtTEM5Zq
	9yUUTuQQ3j4VxIFpOBCVBdrbTyYKCfQSLgjvWxN6wPoqqO1Q6zSZylH4R0arI2wXr8KoVVRbwLU
	UAIJAnWuyaCwpA22vyadNCSAVGN9nS2CIYyvDUxJ/vEvSpDuc485tkrJO3XgOOUEGTxEAZQUc2G
	VBwZ201o8BRTwn3ZJVv4rsdzho1VXvHCSxOtfrYFP5SZAHXZNxSozLmMPs85bD5hQ11KV0kkdYn
	FzcYyrh9Vw==
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id 6a1803df08f44-923eafbbf51mr9750906d6.0.1796981506743;
        Fri, 11 Dec 2026 01:31:46 -0800 (PST)
X-Received: by 2002:a05:6214:20e8:b0:921:9ff4:40e3 with SMTP id
 6a1803df08f44-923eafbbf51mr9750576d6.0.1796981506181; Fri, 11 Dec 2026
 01:31:46 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com>
 <20261130-cci-rpm-fixes-v1-2-45d80c6d6548@oss.qualcomm.com> <axrYCLXNtr99uhjT@zenone.zhora.eu>
In-Reply-To: <axrYCLXNtr99uhjT@zenone.zhora.eu>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:31:34 +0100
X-Gm-Features: Aa3M54po3IHC9hJphtAU7_rzJsDe_avZB1wQnRWce2sCjEVNe-A12GpjUjo9skA
Message-ID: <CAFEp6-2HVNpgd3wNekhJq1RKi0K0Hag_KUxQYOmeN4FZsDUjOw@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: qcom-cci: Do not disable the clocks twice on the
 probe error path
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Robert Foss <rfoss@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: pyLUG_vv9VCwtQRuYzh6J9xsqzg7tNqa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXxV2dFK46+hvL
 gjXEzdG6X08/8ESWDA10IRxy9R3WO57Xf2elKin2F9mqW+yJxdsKAWgGcJZMN81tp49EshAVrcg
 5rMQby71C4ZAjaThuTxQdE0qRv7ad4MvRtUUOGfP0R7uYFNGxV2V3bRwMpm1WICXth+TU9wNBGj
 0EzuO/p9HQEcijFv85ol/sjwtChL+uunqcxOVuh+ic36vJKm0r5I8ZKq6Cihy5IgOXrZbYl5Ira
 wdbYWl22f54CDHbkKMmTn9VdZKnxPXYVgtJ75weIS3HvtwYi1dIEJvq8F6SJielN3LwbkTNlBPT
 Bb83NPAUAyZtmh87X35O1AGoFSL0s7b+TsE0iPfY1QrulZo2ZO3bgTSqgz4XVXMu/RdXlIrvpCP
 2GY4trxFMMq+YZegkF2nADjkn6uHOA1Pm1Py2oNL4X1usHmHUVyIYPORk2w/SlrbfRk1KhsT6Yv
 QKIrzaTAk/0Ov9iOlGQ==
X-Proofpoint-GUID: pyLUG_vv9VCwtQRuYzh6J9xsqzg7tNqa
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bc303 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=Tq-tU-NNrmZTVJd1:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=_Sbnt4vfiZ3iKLQz27MA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXwVYgfPgRgp4G
 IKjKSi2WrPHSFCkSlg2zuS9meCmN/D8PQ6ONJTLzMgSCoOI7mSHANq5qkfBPI7OxQPMBjN4wjB/
 C6bcT7mfH6dFbyaHh7G43/FAeX5PLhU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Andi,

On Thu, Dec 10, 2026 at 10:28=E2=80=AFPM Andi Shyti <andi.shyti@kernel.org>=
 wrote:
>
> Hi Loic,
>
> ...
>
> > diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c=
-qcom-cci.c
> > index 9f6d5c3a28e59df6d206d599a71b9c60f678c2a6..dfe8f6c712369b052f813e2=
ade1aec9ce5aacedd 100644
> > --- a/drivers/i2c/busses/i2c-qcom-cci.c
> > +++ b/drivers/i2c/busses/i2c-qcom-cci.c
> > @@ -805,6 +805,10 @@ static int cci_probe(struct platform_device *pdev)
> >               if (cci->master[i].cci)
> >                       i2c_del_adapter(&cci->master[i].adap);
> >       }
> > +
> > +     /* Runtime PM owns the clocks */
> > +     return ret;
>
> I think this doesn't work with CONFIG_PM=3Dn and it would leave the
> clocks enabled.

Good point. Then If we want to keep the driver non PM dependant,
we'll need an explicit CONFIG_PM check here to ensure the clocks
remain balanced.

Regards,
Loic


>
> Andi
>
> > +
> >  disable_clocks:
> >       cci_disable_clocks(cci);
> >
> >
> > --
> > 2.34.1
> >
