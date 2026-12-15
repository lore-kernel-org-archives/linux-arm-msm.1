Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360123;
	b=JH//2qpi5nX7T+O2RKh7C+/MKPA9F/+NBB9tqDxgjO1f0lZK8+Dq1dkqMO5/b/nu7FxK
	 OUXpWOFMYdsO0jk1dPqj+YTbronwh1yHHH1KG9rKMrmPdf0D1I97xV457E4/WfuYSkhUc
	 Q2/voVVfHSCNmVdPN++uvlW4+5bbR4uZSXLYDLFq3g2D+W7FpExQuza5bfLOcmZdLCuOg
	 AQjU/HNBZpBWxFO24La82t/VjRqIhXE2pJAcLDd+rDvSmCrukWNNUXCwm4ZmMwZHjzCBW
	 eZclUflGqv+d0zG0nTAw3zrZ6FnKb6QEj+kY0X21+5HnKz59nKaB2Z2zheD5O/SS3pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
	b=kA2oS2cBmj1sA1MZOTJB1PAf3yhLskqTiRjBHsNw1QTYMiUfOlue/NPQ6x1fYFTAw/rU
	 hREdEMrkKyLeyVjrxA4dE5Y7qJSZBsXeZz5b7ocyTva0oJ8iMjGyAEIgEmte7t9kRncNn
	 LW15AEnET7/LqtH4MTMP1H+McnsXPa74tHZHDO7EyuY2lP3XA5X1z4Xo+wyopfiS2BePD
	 9q/u/ArXRXBjmDG3U0PECwrEF0nxMmEPSXLrgjJ6BbQLxiq1ytTkvJAchAI48nT6mhDAj
	 PGCHmwL1Vwor2LoU/J/VKOb4EZTXikUE42dMHtX3hHgqHBoNC/skaXANC1fJ4rHJgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azzoK3Fv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50141606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50141606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfFABHdq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azzoK3Fv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwqPa1777927
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=bfXF1xB/02EqIfXeMiuhHBxZ
	6oNng22pi+FALHzePyQ=; b=lfFABHdqobdXeXmzsRd6/NpFOEP4TLdlqOwcoAZK
	qCRrT0PdxMq1sQcRdHpN9v2uIoqBqY1qHV7+JURHJaMV8G40V7XhZXeVsKcX7DYB
	H730SzIoTeIcy+C3906wbEIOqUqINylWhs5ee5ff1vxKYnBZzj+ut7MptXKYTo1G
	YioPyv34bFsQp1qwmAjNjqwdoFlaX5TNDUFnVNrdgqOMxqBH/vK09OzlzSDPQOT1
	62y8jxR1G3Fs9SppRkSsme9ReaEZ7dJKJ2YV2rhMJ9cM1cjelN8o8Uy1SMzi0pBz
	+kiGOlLa7FcHvNltzIkKciN0eV8LtrzN07kbTXKaXTkkeA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mkf0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:42:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso17345461cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360121; x=1797964921; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=azzoK3FvucsADIjLjROHnet5AiRqKJjteC1F4ruiGcNRVkJ/x1ss0bXVo1dzp5ksza
         nPiU7EbxJV26JIsJ3IfttfRfnvAfY9WwbrgBVKLknt5oTlajKyc3iRGvDewpda5ZuRhU
         Vp5V8IlScB52s3iFqNflXY+IvGbSMK4mw+MYp+0oRre86gHL+Npo7Oj8xTvS3MCT2Wib
         nW26FdNTfzROfR8IePsTbAj7mmiNwrGm0Ta/ED50PVCo+pcAFlLM8w19Yz+CHga91xNk
         FA9AQd/DF65UmWlQGbIVlnZ/AV+PBD9BHVWatRsWK7u5yqwOQWLnGDTsaEaUQh+/ob9f
         EEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360121; x=1797964921;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bfXF1xB/02EqIfXeMiuhHBxZ6oNng22pi+FALHzePyQ=;
        b=iKKuiC7qrvc4YchRhsRwaocexrynVsFj0H0XIh+AKvI0qnMZm/k1wzFFGXNLZ7v0jD
         qojQj3eg41ruEHVW+e6ABDeXwHwxwnzYmZ5TEWd9spm0xwAjbtw3rgoosDrOiEW1GHCs
         ZU3lC93cPOM07kyf/VP+SBRvtQiv7LZG7LYD7zQqjQMqa6g0vDIx/TFSrUkBqw3eml6b
         LlOSEAFinfxfxCiukM1QGdBhru8F6Idwly6LX2eMI9oCb+vK7hJiAkZdKF2xfx8gAcue
         dERsGEy4k294na27yoQr57YRBz6Qv5CbaIqJ0EZwc3rGQAUrttVZnwNlaRAD6/+cGG3h
         iWzQ==
X-Forwarded-Encrypted: i=1; AL+hErFXRkU7OwA8c5IljatNx7C0XyXrFjQ1ac8/PygPnW5pgroH8DQYB7G+6jzw0LNC13FpTMoe19CgmRhqb/2E@vger.kernel.org
X-Gm-Message-State: AB4q+uHxXMO+HINBMM8U/XpuvugpOOoyonoihtWw+2/6LCtUIPJXrwCR
	xu1jkI2+ZqHerbg+9soCchZIgwzq0U1+piKPgndQG23TeM2/a+o1N0dGsn24K/K/SU/dvSrtObQ
	icOrC1FrFn0gPAxR0XoiV77yI0J+loZcw5rsDUL5pV8oKr2pblGjUitOMLk3om2VVmquO
X-Gm-Gg: AZFdTZcDWovCqwxGvkgjgkH/UJ992mHz+5LQIDaI059kjLt8X3ERmFiNlM+skaea/cG
	YtZHq4iJlpbESaWqzWvT1pFwL399PBy5x+IbvNCO/r4Owrn6mSYhYN+oqT9rcxEfYkamgEE1KwD
	EGqcXpGEH1gnD8rUFWqrWgd2u935hPJXkJun6PY+vdFL4J13zrranAS7Fa1eVGZcIP+717P3u1R
	S823a+GaSUDoiVsQz0fbICiQqLAJp5dF+74avXincdxr/fVn/fnV1Ebunijsq0D5AHkGRg6bOho
	ECT8i66+0CQzvXmblG3oU0voe3FPa51Vl5J7ZBqdXXu24O2N6yM5Bqoe17eFwNxQqh6lN9eTTk2
	u2znVkonk4CKo1Bm09vBAWsSViKgxQe/b9GrN1vz4zkXCwHa4FU0eZ5gns7vBqc+QdXQb6LQl3w
	F3oG/DiJN/AfeR3Zsqot2DF7WjzJ8OUOFQ7jgH/IkmdimIIoNOZr1mS46iHqbPVwrkvCccpFi2
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3080531cf.21.1797360118898;
        Tue, 15 Dec 2026 10:41:58 -0800 (PST)
X-Received: by 2002:a05:622b:183:b0:55c:5ebd:881e with SMTP id d75a77b69052e-5603dd8d500mr3079591cf.21.1797360117368;
        Tue, 15 Dec 2026 10:41:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm640091e87.78.2026.12.15.10.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:41:56 -0800 (PST)
Date: Tue, 15 Dec 2026 20:41:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Peter Chen <peter.chen@kernel.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 06/10] usb: chipidea: msm: keep the glue device
 runtime-active
Message-ID: <7wrms5nfqbelrtldn2gl4gpuwymqbjhsffqaauzjocudks5l45@kakews54knbk>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-6-e5f93ea76ffa@oss.qualcomm.com>
 <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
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
In-Reply-To: <c72378dd-edde-49c9-833f-d107f6573989@oss.qualcomm.com>
X-Proofpoint-GUID: FC8-kfOe2005OJGYIJ1fZwz8yPD_pO2_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXx3lrRBJZUrgH
 HoT2UBOjzoBEGDpVqKAFBh0nEZsekF0fQ610v6iFJgcpW6X2Zu0Lkpb53iGoAN7gB4i0dFTof6P
 xpEejBWZ5zUsp3a1iwV9Ic3XTMeKXsT8xUtDj4o+dtoybZQ5TdZrh66bdXuceYasP0JY0VyiBnp
 MT2uKhPu7e3B7aU6fAjqpPmsO348a8KSEdZK98Em41XztjVs2RbSV7RbXr1yoRKu49IfVAIC99V
 m1xxZUKFBBKNVRvigBsrLkdvjt5vs5omMWJCNm0o/X1APP/+HmUyb8rbG3I64IgPdCJ00MKTDYm
 7eOxd/I0YsQ734mWjH6+jqoXbeqIAG3kBDxBWFBltdNQzm6HPVp1nBdNSwr/dwKaeP0PqWy22T2
 5nMN4YAOoqrvjmO/rsyT3Dp6H1U8auohoy/DgkUPDn/Fd3otPcyHW4dFqydenYN96YrohurBDWR
 oIUqX5BUvg7GVsLxuIQ==
X-Proofpoint-ORIG-GUID: FC8-kfOe2005OJGYIJ1fZwz8yPD_pO2_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX9PaOFjQL3psq
 GEzzBzECStbnTyyIGGyXRetFrLHFoatuACAYCajGFsChWdUJSOyPkc+/DzrjHeLUthPOUkgOHXy
 eQSJgWDy5BMcVM8F3DZWCOLLS+1+zZ8=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2189fa cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=JfrnYn6hAAAA:8
 a=EUspDBNiAAAA:8 a=hdWFvRFsCkmbXaADS14A:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On Tue, Aug 18, 2026 at 12:02:14PM +0200, Konrad Dybcio wrote:
> On 8/10/26 5:42 PM, Dmitry Baryshkov wrote:
> > The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
> > and nothing pinning it active. Right after a successful probe the
> > driver core's pm_request_idle() runtime-suspends the glue (the ci core
> > child has runtime PM disabled, so it does not hold its parent), and
> > when the glue sits in a power domain - the HSIC instances live in the
> > USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
> > underneath the running controller. The EHCI register file reads back
> > zeroes, an onboard hub's connect is never seen, and subsequent bus
> > accesses into the unpowered block wedge the interconnect, eventually
> > taking the whole SoC down.
> > 
> > Pin the glue runtime-active so the domain stays powered for the
> > lifetime of the controller. Proper low-power handling can later be
> > built on the child's runtime PM together with the HSIC wakeup
> > interrupt.
> > 
> > Fixes: 2d0cdcc5a0e4 ("USB: gadget: Implement runtime PM for MSM bus glue driver")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> FWIW downstream seems to implement "real" runpm, so perhaps your
> agent can have some fun with that

Yes, and it's a separate piece of work. It needs low-power handling for
the PHYs, the HSIC wakeup interrupt and restoring the controller after
the GDSC is turned off, for both the OTG and the HSIC instances. v2
keeps the usage count and the commit message explains why; runtime PM
will come as a separate series.

> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad
> 
> -- 
> linux-phy mailing list
> linux-phy@lists.infradead.org
> https://lists.infradead.org/mailman/listinfo/linux-phy

-- 
With best wishes
Dmitry
