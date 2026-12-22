Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947539;
	b=wK5Tp+Rc/xOi7Xj10bTkY8cjCOAixlI/5vuK3qKjhxM5p9AtDtECPzKM8yRiX4Wvxukr
	 uqdsX690TkL7Ae9vmgaLiIFY80wETJQjQl65KlBmACorTDFR2Ov1QaDuvSzt46VxHFzhn
	 U57g1+cXNQYknexH44JuYBs3Yx/lRC1+m9gO2U2CKAxEy2h68xQg+NXXsKBQxbTw23RR+
	 DSYhtKobo0nMN2munUgB/mZobykkzkNk1mdV9e6zOyKDiO/wY85sB33vsQr4GrGsfLite
	 QBY2NLTSfTHu9q7rP/+8jbTh+XwcQGnqDocmiNUad7uDbpn5gzEwJJwVJBVTqw7oiqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
	b=H5ZusAB3KjHq1iVkX8nIFqLl97aiW+OdpxwCKO15uRe4x0AR30DofIS/xXyuQtCr+MIJ
	 60b2vqCTTdriGw5o/ID3Like7jSemoQqzTKH8sDvKYPj0yN6c9gDrDnrYh/nSvUcdW+Bx
	 jMZ1sWnDY2evyDgpbGuXkl5AM+x1AOVxXc30mwm5yKPD1ZdsBqhAUHWdrkw2ILyXlDjuL
	 Wq7udhaAFf7eC7KZNNvOD1eLRmFJb5P4+KlXlJ3lVPy6GmSzyTzlkqh5sEKQjuCjyZxBg
	 hP0z0YTjI1WOHWls0pM3tKauv6cWTTNKpfNPhyOWCIYqSHRvCo5Qcwy2olKgoCGW50Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65DF606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65DF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXlPD1199475
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=; b=SOeDjarMA1aes/s2
	/MvTjHFHU4raDgWpSpXCNxWor8U1SJTHr/Hy569Y4zkjqtodjJLioD9NLcT8GHR6
	w7VHIdm7XijTv+7Xj12jaMTUNa5RlG60AvtHqimexMAKmY7sOm83XfhbBMO2K3Nc
	OTiNbbVVwcWQz9wxkj6oKp8ElNyCgJfrPOYrfSbp0Sy18W53Q8ikPW7d7xc4fRWq
	DWg/3bR02oZCJcZ1mX1uotptm9JvGvayQ2t9NCHAuvQqdD1Y2PdCokx/iUrl/F2+
	O+yTlmB150ozjj0tXM3gkbwHcpyWmoV/V0P969ZFdrHXjTLYuYF43rRT1bq/lQe6
	daAhvQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t9uut-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so137230885a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 05:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947537; cv=none;
        d=google.com; s=arc-20260327;
        b=a8iCfaPfNsdwauqk9wh2fJ26E9OhJ7v31GbMPjcb9cy2/8QAvNLjCV4wuUvSuE+aP7
         hoFeVOIRGejvhoBLdMK0gsYmHJ/V1SuVO9ZodahXStoDK+OZvqJh96mMT25soab7t++B
         ib11bb1yButtpqBVgvv212rCZFLI8TfqEc1q4RB7IaNtQq3LDHkxia7NNv4etx0YkiTZ
         SV5FOhYjo1OqADU4NqyyrWrCrxW1cZgVLJWafs15a4t7AE8rG8zcOb8OE0lE3z8/+ONP
         WBIc4SrJCDEro8IOOfTvPtFWlTNseaqB8Y8XsRqDN3IdoLiSUZatYjJ8SZAsJeF6FxLL
         lGRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        fh=9C8LZgvnZNRmGA5YNa5xFMn/rU/mnvB1xKp57RXZ+Ck=;
        b=fqZ0OH+PLhdHiPZzkO5xvm8FrXsOZdd1lj646cnmndMnYkjAT44r0gdrkTH1QL7CVS
         VBwT1Eli6LW5BjAEqMEQ1WQTx5r1BkqrL6AHQc9zL+/VG3uVYXiWiGloB3e7iR5Mpyiu
         24eHf2QLx22TV6gaY0w30dg8NTSxLvOEyfydGWXDW8vrk4F0yyxk7H3ocqKIFpIFZdij
         hjSe9qnTuEqLpLnkSUwObwr4sPCBESqZNRnksshtbZ9Y3zoZ1YklqzToIRR9o/u0i6B7
         QHbQ0CAGJI1+KzUK1hpHmwi4wRefi4jjFiUzX+0b8GHgE8yC38qIPRBIIWU5VJigdJHb
         pNSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797947537; x=1798552337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PDPn4PBdX9Zw8p8F7mqZ05fUrHvJyYc1y+Pc+fWrd3evK9o1Xpwu8Rukp4lkyANEee
         wJgqfQQ2yfsTJXFUMWkd5GlCqLPQEUos/XHrtPJNtDCrvYxMdcjef+QeQINX0cZg2zj7
         ETFBvEGz1zw4SceaJoj1GD/EJzgRsA1I+E2zQW/ILDpJgL3xIRTOAPi/WLmgoGoQ7Efx
         fcrauwRUxURC6qRU5JJhw//zVBX+CSdbnNtbGGGQ15ZlWeuCu+a7ganRfy78ByIjybVs
         5edROTNs0fkz1e8tnHJPrf+WwZWDC/2Sa9dyXa9K0BvD/K9xIHg1kAY2K/Ovxu3e7EMu
         MJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947537; x=1798552337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PPEfLFqsdOdSi1Sw+TBg7gKoAFj/gNWp0Tv4nBm9x4INq8xyGv7nICFkITwElSzkKT
         McdD82wtROXQr5Ie9Pf7vnO3afV1H0EMEYwNVBpvqYmEbZUJaFw2CMNbcRW5mujo0TRh
         irS2sGMOoj/yYz+iX94zN1rjKp+lpUn9tc5KM8RkXbNquNtOFOts4tqaMQObOKgiT7HM
         1CwCXtP1bhYT9HfPqjr7MLdYG3sA9ubMc3V74Wn2MCgSZq0XeWxRaRu6ZuJ9drQ0/HCN
         cYLzZG262CJpXCJgWUHs+S8sZj6ZshxEDfL/N8jI1Iu6R9ANTQcNXCUvQaK/9D4qd7PU
         j8MA==
X-Forwarded-Encrypted: i=1; AL+hErE/2BEJQEw9T7z4xc6T6/YmWRcYrFzLxqZr6BIfERwtXzC0gnhPOm4BWEZmYlZuZjl9NDgCdugb+xrHPUDe@vger.kernel.org
X-Gm-Message-State: AB4q+uH0smWgGLTkqlUloZhJwenhjNlU42Q7VzeBtPF91rXcaitOap/k
	1nJziCnEyMKfAeA2pM6FV7qRDiVgTstT5qzWl4xh0BbHdvs+n7qHBPLKRgT9Cgt/hAti5sSb3co
	0PRwWkYcROgmeMVVPaDG+L29cf/AecZaKi3apVbYuhruji+qehokEE0kKmGbpVoJqi3jFXhxjYx
	I2cqdytBbP13C1GXRxabuOa+Jn+sXn/v9G0xwSSi4BAME=
X-Gm-Gg: AZFdTZeG8V7jd1WKP3Ev60SNoVkLqEAqpReliGVoNehn78IRwN82CJ/fsRcpmKiGA/8
	S1WBFP3BEJzQqaZmQ/r6GuHvfDwtxMADmA/i2P2lMMJoF7nn3nl4XGZ+MuUfnvDH4FTT7094kT/
	/QVsDjMJs08LsLdea4wbbZy94YelM3R4ZRDUoN7TJXRWJLOIQ0LRcVHSYb4iuN2fYgrO8NEOnfV
	0IshhXtHaDgQhHB3Xea7k9g2fPB3PtmUp57ecw7sUE5F2bvdX+iy1C3ApZXHEfE2NjXUMXVjdkA
	oMutHIiwRp4nCMtKM58YsF7FYX4NuOuSoS5Xskg=
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id af79cd13be357-9562d1841afmr335436285a.67.1797947536891;
        Tue, 22 Dec 2026 05:52:16 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr335430485a.67.1797947536338; Tue, 22 Dec 2026
 05:52:16 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com> <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
In-Reply-To: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:52:05 +0100
X-Gm-Features: Aa3M54oSrwPTot4OwfqVjltmLe2leM7HWlF8Y7a8nW9nX4yzSJ2fjgIFAmP5_IY
Message-ID: <CAFEp6-0jwp7QddULxH6_8SnuV5uM8kCpgP6LuRhR--5tWNkDBQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, dmaengine@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Andy Gross <agross@codeaurora.org>,
        Bjorn Andersson <andersson@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a8091 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=P-IC7800AAAA:8 a=625-r0rHC-xZLXZePDEA:9
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-GUID: z_j_gkhTFXEZiC57Ea1ztQ8ygQmUFn6L
X-Proofpoint-ORIG-GUID: z_j_gkhTFXEZiC57Ea1ztQ8ygQmUFn6L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfXxUkVR9BxAmhR
 Lom/4Czeh+CZi8MAupIm0h7B8SV+1gJBv0sYa+UyZ2SJmyw6fXF3yQ1ZmUm/usq7wgf2uLLepWh
 WPM5G4Nj7o9TWtmbpRPa2QGhyYDXFRM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX9iI77zBr8DNE
 ndYeBpmDQXt2/XUzjHgSIvWhPghTGZ5ifQV3G1m10on1YYUMMrxtyKliWWj/X5NtNSzADjjLX2e
 T4xmhflKHtpAbFaDjSu/aUv4sIl4nXOuSfI/g+L0T69YgybCspzpCO0LvccbCRYbU/7OxPs6myX
 8UcFzYmHYN9ek70EDVxs/7tTYpR4UZbB/lfAk22m799cxSbSIYoLERBqmCDwliX4DjaXwrkwYJN
 cDTvuDCG3NneB0TnNOixvlc7h4jihMASQ7m0P/mk1N6Qy7MKayBr+dvJkVvm4rm+C16liSZ6wTz
 3T01c1TrLgaY9DHeZZgoGQGhjA8A/x0Ar1ZAyFfzZ50m6lMzI0b5JAy1wIs8Ag49B89XxNk+qoK
 lfhfxjlocD0owKn97JdL2f27CFVrMZ7T9kPJDlRAr5g0dtC36YbTbNRJLCZOX+Q57tYVEm/IOrL
 WkSEUqmADZEt4pk7ZTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220039

Hi Markus,

On Tue, Dec 22, 2026 at 2:24=E2=80=AFPM Markus Elfring <Markus.Elfring@web.=
de> wrote:
>
> =E2=80=A6
> > +++ b/drivers/rpmsg/qcom_smd.c
> > @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device=
 *dev, void *data)
> >   */
> >  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
> >  {
> =E2=80=A6
> > +     list_for_each_entry(channel, &edge->channels, list) {
> > +             spin_lock_irqsave(&channel->tx_lock, flags);
> > +             qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> > +             spin_unlock_irqrestore(&channel->tx_lock, flags);
> > +             wake_up_interruptible_all(&channel->fblockread_event);
> > +     }
> =E2=80=A6
>
> Under which circumstances would you become interested to apply a macro ca=
ll
> like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h=
#L642-L645

I would generally consider using RAII when the driver already follows
that approach, to avoid mixing different resource-management styles,
or when it significantly simplifies the code, for example, by avoiding
error-handling paths and goto statements.
Also, I would avoid introducing RAII in a fix (intended for
backporting), especially when the original code predates the
availability of RAII helpers.

Regards,
Loic
