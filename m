Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359827;
	b=v/AcOxzDwo+4c2spjoRhZ9LLcN6YNdMGwAV7ZFTZOCS6oStwzPzOgQMuwPoTc4EiVpE3
	 1TA9HSD6rp60bBgYUnFud/Z8LPT2w/Zk6AAedLa4F3U4aIYaBQ73v1A4+YB5FhJreHGJD
	 K5rbHYiaRWhJxYEQO6Q8Fwgisg5w7lWZlMjw6Th3XCbuE0a7VAN6yWY8fvf3EbvEoVIjf
	 VXdnhsw1oFoM34UFeZL3MWgMBb2HEnJEdPvxuofpYELGrqfxKuItOu0O0GYuMrJhMCONU
	 lydxHu+xPbCiZQgDsGoilz6MzuH+wJ/m3TL/mZTYb6ntHlG7khr1iSo4jJqwql2VOlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
	b=NwDeeJDWLp+B8NNhSKX7MgeBj6A0Yy8Ew++nsUY6iXJtpOUp9QRqmRhUJ/6Nvqaw1tZX
	 Hilp3Sib+Od4w5eGgQ4JXAidOXMfLTvJRN3K8uhuEnmJsR9leKd9oRsw+2jmp6DA01Y/e
	 wstkLDIMUHEuKUuzvv8MpWAy16ja7Zs7QgGOFPRPHBvmZWAGXgn3OJWuImAyQo//rAQIN
	 aGBgWml7aY0m4qKdksz6Bxhl+qe1RuYtIQuJHFlVuiwDMrl3Yge5K+v0bNzmSiOEGwWIh
	 bqEt/5YNV/yWp3vahzJLN/sSh7cyp0SdLNCsOg8H/Lz00TEdGYuhj1IIwq+h3cgoIBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF4C606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF4C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fejUXYuM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFmEpaTx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwM1E4031793
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNfUYaQ+eoP8LJG4Ffh5j3V/
	xV2UoetoiUpaHcHrBvY=; b=fejUXYuMzg8Hik19lKirOCpaBUzuliig/pvoeJfP
	yo1ybnFGKTe9p4YpSck2g/LF9bxoqqWk4da9F5bpL/c9vUVO/uMFQQw9Oogli8ha
	XIkWZbY6fRfD700aSrX2zz/UYKkMbV3RyOERuSeyouqnjdI9Fw97Ts/yc1TxYe/K
	NLU3VhksjmMGhjA3HKkxxCMXibKWrX4uwWXCrWT8jlJnzJzBDy+6KBnACgp7yY1O
	FV5kL0ZJKg3I1LZcPlDpD9bUvhbR2rZK/TeRC+wsXk9J+sjvLMDfI4Zvo0QMrn9s
	5PgqwWVQ5DXqIjWkohDsgQ6zMhlyuwOBIWqqHXamxWv/rQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabxqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:37:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d7544d113so21401581cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:37:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359825; x=1797964625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=TFmEpaTxFcple1vMIFHF/JvABNwV6J01cLb9eF4vkhzCmjsQAXEuKm9X5vyS5JbGxN
         oZNPpSdZecp+ZZAFgSgs5yMAb9SFM/Q5WItoDTK0NdmMOK1gfODhNMv6ELt/NPFe/Kwk
         70tMW3kBai/evGCFbwUMZmh6oDMHSVFCpPFwl2qW52p0aOmjie0Aqv58s37jxiQqBodO
         X79LSQxByGxylEi14LaPpuOkse4lc6mSbsJnfildTlXSMIubdOzIVj+1P0O8eZQgM/Ei
         zcWnvY+vbvD/dyxH6bZtOjLQDnlXvAv3bNTDmUIRSLK9ajibEJTbF52v7YD9+i2O2dDt
         YBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359825; x=1797964625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNfUYaQ+eoP8LJG4Ffh5j3V/xV2UoetoiUpaHcHrBvY=;
        b=z7lG4KotQjXMoTPoLy5pIqZzkXJwupTbtXxFbEShw1pbhhjufX6Y8ph/koxWH5dLRZ
         5riuTQpNdwpgMQmbjuaj+lDQyC3BOquD+HhVETVpnj21MO7gzvblvBReh34Ix3Wonw1i
         qo9wzKE5nfdPX8gtUDB/Ogs/OusSJqiBc3B8acTV6/ePYJerxwiEOBWZCv5On6jqbeNE
         ehzkT9/Ok4QHcg+EXbpiGz8BQ0hLZsEv09fzxMa8jk/pSSUh6gdji0Og25cn3zN/cnQQ
         5dtSemLchIQ4qclASyYvUbKnF7U9lqO1ovZRDF4vmc7GMyQtISxXF401g7O456mTOHeh
         DdjQ==
X-Forwarded-Encrypted: i=1; AL+hErEG8FVDxMWtgWEIvK0eMywz95zcoZdLAYtXczWhZLApRwKzHBlVIav5xrJugaFLFbUeRMAzha1qrwJYlApO@vger.kernel.org
X-Gm-Message-State: AB4q+uGKAECnZNNk/lH0evUen5r2gBTqMqyFTAGN1QVAiRtWnonQDgZt
	3r42pom5UG3nirnWmWrzbE4TSekanUGE9sQCtmKTXj1GFPUTsC0sCmuP/qwDJddtHIlKLuWnIRA
	WttwGBqSjFzLVDBuo6fvJfRV9Qxn2l0nGXOiwPmtf30Y2SM+GLRkYaq6pRVukeleP0m4i
X-Gm-Gg: AZFdTZeqjyUvUC/NLfe1j3IA4x+fQSyMExi2wKBLDsYIgYqCaT4hRockIeFgI34h/1P
	DwZadXjVGnAYOJJ7maMDXu+rRFD7EkQFis4K2HJjO9Cpi0aLMpBFVgP2XHVWKcLay12F/lIrRrX
	MZgvZ4xlO9Mi08wFzDcKeRx9AgoqccPTdMUTeVG3m13Z1EpoljuYP0kofEH3oKOF6DEbn8qXzqh
	TfPCmudyZ5HBuGYeJfOLQjFFYdEYTVqKCVJkCZpGT7QxH1Ky5Ejuf+kg7ViUxW+D+whkT6VOd4n
	zRl/rld525OLRK59MefOtLRCGlNTaJ8YgclOeIJgTH783mPTeUprUJa7tCZ5+XrSSv1TLneSAzD
	q6VKdh624O3XTlnUgPHDeBI1Zzx2RDyX9n2/f+gFLONPEMbJ2kJhrdlw75PlEZtWxRKZeApHSfN
	gIiZrSKieasqMf9lUNRuPlioO3dRK7OBdVFz9lyiC1dh+NaedWEkFZa+pHCQp8ii8nOwB++H7S
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4056221cf.39.1797359824647;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
X-Received: by 2002:a05:622a:8d13:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603dcc2f6fmr4055661cf.39.1797359824157;
        Tue, 15 Dec 2026 10:37:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da84191asm6753021fa.26.2026.12.15.10.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:37:02 -0800 (PST)
Date: Tue, 15 Dec 2026 20:37:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 05/10] usb: chipidea: msm: support the HSIC asynchronous
 wakeup interrupt
Message-ID: <owbhv7vtgskl7awsawgseemppfuttyvogcbcpirumf2vyjbb2y@mrvb6qa4bw2y>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-5-e5f93ea76ffa@oss.qualcomm.com>
 <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVOI0euyCIZq9U7@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0x916lIqXQtO
 e8hGjKoFgQoTrDacmqeYPDU6eWFjGjzAldSAbWLSWB/fUyJ3Dot0q14rHbRqshnWBbYVHVqH3tD
 UGJv3EJZGgR50MhFD1lPbomiT96xfYI=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2188d1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XR5CHqxU8HvLsaBWe4oA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: H9gmU7A_GPX47-xRSBUm19cttextuJex
X-Proofpoint-GUID: H9gmU7A_GPX47-xRSBUm19cttextuJex
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9Vll0b+CLZpV
 D7UZ+gOXr3/HGGOEohIGl2MPMF7B93fQsXZDuYETHZYzCxuHVokG8Ba/FHpqW4xNJvJOsJqcKmv
 i2X09Qx1/J+O73pjkGqV5Mcvt7dOrV75tAEzqj/Fl/dZF5MXh6/i5SNoQvhZ29B05H/2mBExhg7
 EUfD13BEmDinnE3lqLGoToWjEXv5ZnUoOZ7L1u88sbIN4QeTG/og0m1MOAX/P34mo9V+XUy2XIN
 6pmGYHmdLv6ks/Rn33THR2O39NyKGxN5SDIV9Gkq/GSgY44Ssxl3TXGFrCk0e6Jrw6fcKlPvGf/
 orUTzaO0ylaN6yVBO16Jvb9VFu+AtTms5IU7KIEUoXUpRluvgkKCijcsh+7l69Jz2CAbzZ7SMvZ
 snaneWejkfqODZ4JoMrGrHKCtFd1wEyZxi+uwaQiPBaaaiELir4uqTaSsM3L9GzE8k0kRatAvNS
 29OyT9X7bCXi3i/pBEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:33:07PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:09, Dmitry Baryshkov wrote:
> > The HSIC instances of the chipidea controller runtime-suspend with
> > their clocks gated whenever the bus is empty. HSIC has no VBUS-style
> > connect detection: a device (such as an onboard hub coming out of
> > reset) signals a single connect event, and if the controller is
> > suspended at that moment the connect is never noticed and the device
> > never enumerates.
> > 
> > The hardware provides an asynchronous wakeup interrupt that fires on
> > HSIC bus activity while the controller is in low power mode. Pick it
> > up as an optional second interrupt and attach it as a dedicated wake
> > irq of the core device, so the PM core arms it over runtime suspend
> > and resumes the controller when the bus reports activity.
> > 
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 3ab3daa78e34..e28ea87f9898 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -4,6 +4,7 @@
> >  #include <linux/module.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> > +#include <linux/pm_wakeirq.h>
> >  #include <linux/usb/chipidea.h>
> >  #include <linux/clk.h>
> >  #include <linux/reset.h>
> > @@ -173,6 +174,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  {
> >  	struct ci_hdrc_msm *ci;
> >  	struct platform_device *plat_ci;
> > +	int wake_irq;
> >  	struct clk *clk;
> >  	struct reset_control *reset;
> >  	int ret;
> > @@ -261,6 +263,19 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
> >  
> >  	ci->ci = plat_ci;
> >  
> > +	/*
> > +	 * The optional second interrupt is the asynchronous wakeup interrupt
> > +	 * of the HSIC instances: without it a bus connect arriving while the
> > +	 * runtime-suspended controller has its clocks gated is never seen.
> > +	 */
> > +	wake_irq = platform_get_irq_optional(pdev, 1);
> 
> You may need to consider error case:
> 
> https://lore.kernel.org/all/20260807065619.30604-1-phucduc.bui@gmail.com/
> 
> > +	if (wake_irq > 0) {
> > +		device_init_wakeup(&plat_ci->dev, true);
> 
> USB wakeup may NOT the same with system wakeup, the user may don't want
> USB event wake system up from suspend. You may consider the solution at:
> see data->wakeup_irq at drivers/usb/chipidea/ci_hdrc_imx.c. 

Sorry for the long delay. I'm dropping this patch from v2. The wakeup
interrupt will come later together with the runtime PM.


-- 
With best wishes
Dmitry
