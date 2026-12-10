Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897070;
	b=tJBGCqICnWsmJvhO2DByu8s3AfbfdrBHWA2+BpZufJ2RKCanThB3Y6Dz/Jo6Yj/Ft8gk
	 fpIrRZexwCP7CwNUwexXxypA9a02UrgYr6XMSbaNWR77+SVxSSH3SA44a7edY59pUx399
	 gp/kAzZf91KNu5PR+TZdjGzS+P78mG0Gr8ARv1btjGKutYzyIqkw8g5D6Vp76uHyBQ0n7
	 HSwLeKQNEohLXnAnFU8DpDO78OyD4kAGSiIxJ22uz1T+7bKmfzIL3oVS/L2/ZLqLnb/fn
	 WLkaxaHwWdZzOQibM/Pg18F0JnRdy5J0289TVO5gbmlzRJxfASNG3VCYkuI5CnqBbqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
	b=oeX0JBPbc5/n92RDigUzdDONLeJDDk8GWtQzGZ2kAQm2/Ie09F8eeuuKzdrByMTvIy69
	 0IOG3ULT5EF2HwPMFUtL5mu+9he/QLDtOkMlBg3C5rxL48aQLBrKvkkcFVbnLcQa+qEQd
	 y/pvM1SJXzw7XE6WoaNbeNPOpt9mqn20cFox9upLFEQjh2dzRtLa3g1xl4FTAoyoJYtk2
	 aysdRoNcraaFmLjtZI0NLTq/thYcQLxsKIpP9PYQHBQw2m19fmHvPknXEOKmQaIksXqPU
	 6cvPaEYI7swS2fPjNXs/d1hBpi3vxqz94NU9rM81XVPCQG9a6qYkb4WB0tCvVkgr8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XA/bq69A";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87066606A6B4
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87066606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XvdfKDeE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XA/bq69A
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4RLMa2397350
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EvvDBXx+lReKG/hAcEFXfT7m
	Anxe7KF5lbPauuzsprE=; b=XvdfKDeELV4lecl96uyJLn1HwBZVsdiY+Pb4aagJ
	Rzkj13Tx0KADCNRn0CjEjwTsMzHKZiOIuKfXdLaroa5277pCL22sgx/NG9/kgu+a
	TOfQUBPwhdvPF78IyucnzFY47neH90iPzr+sdU2hFZWoV8u4tsaj2Qxn54m9UNr9
	sEbQWic3GC4B2c9Il+1G5Hyye1lPQ+WbFufQ/ShZJGNjne7+CB2gdeSeD0dXC7lc
	n/kTOk2mw1tbUUA54WxCpg2X84KI9vN0tDBs+ileVaEKZNmmczG7TXbS55DRTK3Q
	i4Tz1jQdklG9CnU/WfcjYEBT2LtF8IeizNsd3AWvZCcvjw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n95tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so430429eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897066; x=1797501866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=XA/bq69ALti81Jpgvr8gXfF6/PZ9OpQnowkxh6aEVz6nJhThxIiKqjnDIzSglieBX2
         izSrpocN95V7qyOWzd55U/nknMRMDTvSZTh9QY14aYxwV4CYtQIWNFaMvbSs7O+lYTOb
         aCuPkyWrWkx+tE+OT92aEddRcTGmhyt0kGAvs69yyV0KIRIgde/vwkKuL3HomddIGP+/
         N11afXOIPtEmlbq6Zq+z62VwiUJosJBqVGMB3RHE6HAQdloG6gOy/ENTn9GvXUT71x9p
         NhLvX9Jethpm4CjlunTopouDMzkep4Qz4sCbulCVcoh0ITEWFVdwvCC7Ta8+Gs90LgsO
         86BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897066; x=1797501866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EvvDBXx+lReKG/hAcEFXfT7mAnxe7KF5lbPauuzsprE=;
        b=UH/o/h9Cm40EVclmVRhYz8ZOd+rvZu4pkObwH1hkvgZnmIy3Sk2Y12w3tK+V1OQU+v
         zHGM30sT5tK2HJAyH8t0jbz03StMN9kw0r1EYe2CHWd1IEFKIpPzzQiVgcGhW3JRoBJH
         tORVFWArUi724mEOfrXcxw5HOHkJtd8GF1/Tffg/r/w0m/7qnD87yiXHYpuqayncsoB5
         V7NUijMuBFgmqtTJ0MY/i03AadBmAjtqkPtW7alAwORGTPSbSe5nNxDINIPdFp6lAEhZ
         yMJLLy5wQm2HmJ8Ij/bl350mACNx+yzTouPopvgMVVoQsvKkReQZ1HhtmWL2Q9nhpxyd
         OTuA==
X-Forwarded-Encrypted: i=1; AL+hErGttmDRcp2Q6OyM99Q3Wl6uVvNiJnIZ16AkBqbZRdKNBK02y69re8j3MLkT07R+ts1750V+nPKpbLm+z2SD@vger.kernel.org
X-Gm-Message-State: AB4q+uERU1quHSytCCFD0rDZR1163fSLL3nVsFPm1ZHD54GYLxQVdiln
	lvqalVRrLWNotxnogNuUz7YBRUd81EkURq1SpOWy3DvnbGYJi2Y6vyWw62oiv7xO4lETcO1WuoV
	Mj5xzgjSbJMTidrzwrt2q9j4KKs/kaY/mtVKbU0OZY91D7kjGYDwhfdFwe9nRqd0LqxhL
X-Gm-Gg: AZFdTZf6bvDBvmM/5YbKmbfgD9YgwhagSZ7AV66xUqMI7KAif7SUpu5K9V9SbbjBw4s
	pZj2VX6kT+Puv+SbiVmfPOYmOQGnM9a4bEO53PB3vGXJJJZCju07TIuy7nUJbbDaVERO1t+ckZO
	1W/sysmixvDE+OjP6RW3WgWwmmBl05lKrKxYvWWF6Izr65DD4kXhlg2PLMhKUuZFR+m2xbRobUB
	rn3uibuD2HQnUcjo514cVLNKyWkd+151UrGk0duZTK4GNWTzkROXSS3gjVroL7YhLC+xXu2D+5u
	koJOzYOAznpG/qvMmAo4LsMqfn8ZxAI+4/z+mHBiSzHff7x57sDDCAlTKNMLpZwfTLBp/jcO99+
	8Aka43suB8zCD3l20QxjiSLLgfp0qGYf91G2Z/87SWKUxhGwskeGeuSBAI8hHmn8URC2bsrxUTL
	YhnYNpqEzvTedQ9+xOKRMHSA==
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926362eec.37.1796897065719;
        Thu, 10 Dec 2026 02:04:25 -0800 (PST)
X-Received: by 2002:a05:7300:8cac:b0:386:1920:ea0c with SMTP id 5a478bee46e88-389bc408bfbmr6926321eec.37.1796897064985;
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm17321990eec.16.2026.12.10.02.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:04:24 -0800 (PST)
Date: Thu, 10 Dec 2026 02:04:22 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: Re: [PATCH v6 3/7] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
Message-ID: <axp5JrP4PP9lbJdy@hu-petche-lv.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
 <20261209142152.3389756-4-faisal.hassan@oss.qualcomm.com>
 <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <axpqBM-sLJAyPzas@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX98qop3XIQEZT
 ScJzoKOBvOZDwSmfAZK9gzMzj76KIBB89azYl5+a5wU2YpmDliVhUYYmUhvgTNW98ioaY757R1X
 WEz5aixmPkdGjEn4W+QKncEtxkEz314ul4CzFhYJxXmGDSJT+I38gQlYHgmxQu1UPVhUbdokaQ2
 iXnPrcZ0a3Puw54g/+2lXPki+BFkzg7oliEh3WrAb8M7M8i5jqu1nPmkpm00EP8EIZDI10aRZoZ
 LsYVsSc65ai6aqbDifgoLFabx0bK3E8R0by8mag2Cr272QsQPf2OSdwVSiH6zcqmh1oHKaPCMmE
 KGD01YOUOCWFAfrfrQseRHAge8T114VVaX5Kb3jDRZ8YiHE9nXP8qIjgaRxQGg6hVQdMph2Efo2
 H8VZ/XfTgHnwK3+oYJ3xn6TqG0OhxdDmlE9zJ1ua2IbZyJCfj1faeIFLCrMWMzuIjItqTJ63W3v
 vr0CVEy3nBoevqaSI4g==
X-Proofpoint-ORIG-GUID: _3w-AkZZ9VJpHPRcsmA33bgxKo_eFjAg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOSBTYWx0ZWRfX+4lXluol9OQE
 3xZpylNHGGLKN8x3bSch7urWZ4drO5LwKzN9kFtwhuO0yXM7B+TavhT1aX973wbiVe9aJeJTGqJ
 rIo+eDlTTh/TGC2V0NDhHMR4+bXVHfo=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a792b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=G5eTq_TkBBLtOxkbJPwA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: _3w-AkZZ9VJpHPRcsmA33bgxKo_eFjAg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100039

On 26-12-10 00:59:48, Peter Chen wrote:
> On 26-12-09 19:51:48, Faisal Hassan wrote:
> > On SA8255P, automotive platform requirements call for powering down the
> > controller's GDSC and entering VDDmin on the APPS side during system
> > suspend. The controller therefore loses all of its state across system
> > suspend, regardless of whether wakeup is enabled. Runtime suspend does
> > not remove power.
> > 
> > Add a per-compatible flag, power_lost_in_suspend, and use it to recover:
> > 
> >  - Assert and deassert the controller reset on system resume, so the
> >    controller starts from a known state. Skip this on runtime resume
> >    as the controller keeps its state there.
> >  - Set needs_full_reinit, so dwc3 core powers the core off and
> >    reinitializes it on resume. The xHCI host is then reset as well, as
> >    dwc3 tells xhci-plat that power was lost.
> >  - Return 0 from .prepare, so the PM core does not apply direct_complete
> >    to a runtime-suspended device. The system resume callback must always
> >    run to reset the controller.
> > 
> > This follows dwc3-imx, which also sets needs_full_reinit because the
> > controller loses power across system suspend.
> > 
> > Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
> > Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> 

Oh, sorry, I have not checked sashiko's email again, I checked the email
sends to or cc me, but sashiko's reply only sends to author and mail list.

Faisal, I think both issues sashiko reported are valid, would you please
address them?

Peter

> Peter
> > ---
> >  drivers/usb/dwc3/dwc3-qcom.c | 46 ++++++++++++++++++++++++++++++++++++
> >  1 file changed, 46 insertions(+)
> > 
> > diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
> > index 9caf4608bf3c..bc2549923ec5 100644
> > --- a/drivers/usb/dwc3/dwc3-qcom.c
> > +++ b/drivers/usb/dwc3/dwc3-qcom.c
> > @@ -70,6 +70,10 @@ struct dwc3_qcom_port {
> >  	enum usb_device_speed	usb2_speed;
> >  };
> >  
> > +struct dwc3_qcom_priv_data {
> > +	bool power_lost_in_suspend;
> > +};
> > +
> >  struct dwc3_qcom {
> >  	struct device		*dev;
> >  	void __iomem		*qscratch_base;
> > @@ -89,6 +93,12 @@ struct dwc3_qcom {
> >  
> >  	enum usb_role		current_role;
> >  	bool			has_eusb2_phy;
> > +
> > +	bool			power_lost_in_suspend;
> > +};
> > +
> > +static const struct dwc3_qcom_priv_data sa8255p_dwc3_qcom_priv_data = {
> > +	.power_lost_in_suspend	= true,
> >  };
> >  
> >  #define to_dwc3_qcom(d) container_of((d), struct dwc3_qcom, dwc)
> > @@ -437,6 +447,23 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
> >  	if (!qcom->is_suspended)
> >  		return 0;
> >  
> > +	if (qcom->power_lost_in_suspend && !PMSG_IS_AUTO(msg)) {
> > +		/* Runtime suspend keeps power, so there is no state to recover */
> > +		ret = reset_control_assert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to assert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +
> > +		usleep_range(10, 1000);
> > +
> > +		ret = reset_control_deassert(qcom->resets);
> > +		if (ret) {
> > +			dev_err(qcom->dev, "failed to deassert resets, err=%d\n", ret);
> > +			return ret;
> > +		}
> > +	}
> > +
> >  	/*
> >  	 * If a later step fails, the wakeup interrupts stay disarmed, as a
> >  	 * level-triggered wakeup line could otherwise keep firing while the
> > @@ -710,6 +737,7 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	struct dwc3_qcom	*qcom;
> >  	struct resource		res;
> >  	struct resource		*r;
> > +	const struct dwc3_qcom_priv_data *priv_data;
> >  	int			ret;
> >  	bool			ignore_pipe_clk;
> >  	bool			wakeup_source;
> > @@ -721,6 +749,10 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  
> >  	qcom->dev = &pdev->dev;
> >  
> > +	priv_data = of_device_get_match_data(dev);
> > +	if (priv_data)
> > +		qcom->power_lost_in_suspend = priv_data->power_lost_in_suspend;
> > +
> >  	qcom->resets = devm_reset_control_array_get_optional_exclusive(dev);
> >  	if (IS_ERR(qcom->resets)) {
> >  		return dev_err_probe(&pdev->dev, PTR_ERR(qcom->resets),
> > @@ -814,6 +846,8 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
> >  	probe_data.ignore_clocks_and_resets = true;
> >  	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
> >  	probe_data.properties.skip_phy_init = true;
> > +	/* Controller loses power on system suspend, even with wakeup enabled */
> > +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
> >  	ret = dwc3_core_probe(&probe_data);
> >  	if (ret)  {
> >  		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
> > @@ -902,6 +936,14 @@ static void dwc3_qcom_complete(struct device *dev)
> >  static int dwc3_qcom_prepare(struct device *dev)
> >  {
> >  	struct dwc3 *dwc = dev_get_drvdata(dev);
> > +	struct dwc3_qcom *qcom = to_dwc3_qcom(dwc);
> > +
> > +	/*
> > +	 * Resume must always run to reset the controller, so don't let the
> > +	 * PM core skip it for a runtime-suspended device (direct_complete).
> > +	 */
> > +	if (qcom->power_lost_in_suspend)
> > +		return 0;
> >  
> >  	return dwc3_pm_prepare(dwc);
> >  }
> > @@ -946,6 +988,10 @@ static const struct dev_pm_ops dwc3_qcom_dev_pm_ops = {
> >  };
> >  
> >  static const struct of_device_id dwc3_qcom_of_match[] = {
> > +	{
> > +		.compatible	= "qcom,sa8255p-dwc3",
> > +		.data		= &sa8255p_dwc3_qcom_priv_data,
> > +	},
> >  	{ .compatible = "qcom,snps-dwc3" },
> >  	{ }
> >  };
> > -- 
> > 2.34.1
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen
