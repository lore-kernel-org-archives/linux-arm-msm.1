Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729478;
	b=u23PqOckL5IdgKrf/9c+lObVzAuM/JSJFSaTSbN0SMhCPav0NiM5f5QZ5tV3hpBCx9kt
	 y2S8tu9a8lbS9viE6Wo5ik/sR0hdM/8w9JGWoxhTvNIH8F+Of91fKECjItLkv9OVx4UXw
	 e6Cgbtr2l1EZMYK8mTAJlNOWSz1XamG+k/AAyWCTYtv9C9hek9ByGqqcaDPTOciWFYKsk
	 /Anin4BoLIrishZomj6mtPRurvp3uzgGBX1rTO3V+2Hz2HvWNZ9pgVlrPwncASMiUVPp1
	 l5SZnO3GpNZm7/6HVs21FIXfElk0HBV/Uymf14SRd818lrHqs3LWkswSeiiSRgx1f8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729478;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
	b=e5JumjeWjqiYsp2hi2+z+AkMtj61IqMz365WkYVBZaUoJryiiijlvr3HuVidc7SvoPSM
	 ZAJj1LcNTSy7otEmm6B42aI3byPvPs6CF8499nLlCMGqQ9g0OGwAssKfxbLMz5/h4EZL5
	 ZTmlKvLS2sv20I2a1koTlOHTq8oG0V6k6hxyuc2t5cn8aAdl/9/7hUFfJrwgKC0RzLEpc
	 kcYGHn4PqN8itewZHbmtIqAHAEb7Yfw4IpYrIjaq2CJ1uQ2H9o7gFI1mDkagOdLX4NFkt
	 0WqZpGEulaJjOtrdkoT1tPlq4b4XrXDPjxTQY4cgk75JKpL5PbtC2DZchOIQ6EKpW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC134ryN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1RRQiPd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBED606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC134ryN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1RRQiPd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQEKA2945285
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:31:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fUhMBrQVlCE80E/llBab0+4G
	xajOyDeSNGPSXtuTDUA=; b=WC134ryN8d0YfGALzdLZ2dQdNRsbNzRm1oHIkKYS
	uXBkwXptWJ0XUBi7siHeFy4Fq5LXHKnMH36A7Ji0apq2aRH46P1HFtegz6a2aaTU
	FgmSlh6dIa0nRN1PmSm/JdC/ZWT2cPUIEdnGCRhTdd6zkqNdmTPp4iHUO20xSWEu
	L9L5w5vJBBJkKutRRhjR1UNWPjqnUG2ZnqPAKYKDfkJWxBbPhhexGmQ4neV6rXq1
	CIBQmMEEZFkiTnD5oDIo2ayUWzFEh7CEbRt4btlSRG+ImV751qWJe9f9/6YFKybK
	4AIaEdeUz+BsJ6xKSiRjmqKn2XpP1wDQSTQjVBPI6Ud0YA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68sfu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:31:17 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso1680385b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796729476; x=1797334276; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=R1RRQiPdeSJH58RHAQQ5zp4eKhaLVbmAvDxsw+jBcYsL2PWbUlRCCJ2AXcyAK94GX4
         iIO+h5T6xrYx9S7XfokBAQREf1+Ez9QN8CChoMjNjtjpgjsxOV3DAG/OzwEXCX/t3stE
         +cwbc6zboSGnwqAGjca/PdcIJ66bT3uRrCo2cI42YfBtXByUzeDzFyYZHqc2TwtVIUjg
         +Enu97DQM3HUz0by+RqF68Ktw1bvXCcLGlZ7CvAaEeZhJABvCW7skSmOVM365QyYt0tP
         JOggz4y6l7X19QNXHTvDyMkIWa2ZxME1M5J7R01fImfYn4nwqqHJ7LddGqhMYIDB5RFc
         xTuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729476; x=1797334276;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fUhMBrQVlCE80E/llBab0+4GxajOyDeSNGPSXtuTDUA=;
        b=IGPvDS9KkmCBiaTDwvzp9UEMsVOBeqzwELS4Gl4Djhh2RSPhy7pC8qVUeEfWL8DuH0
         hXQHwNq9lcd5QRqcfg5YdF0iSoFncERdLfyiGW87EmT/04yVqAH98WnXxuv5LmiJt56t
         3zUmEL6aSKiWBpbqlESucZQ7+IqSnG47J91tUVTofV7ZPIymYRLXIpjhxVzgtabvvGy6
         Q5it7GTMt0/3uYV+/FV2FPivogtyqzJAlo771mWVgsuu49+dN5mwSpAc36Z+VnNSKDFq
         PyknYgpI6xZx91efV1L3c3JZMU7VkGZ5do1IT0VJfkNQ7aeOUs24xOAm7Oux5GbG+dC9
         VXMg==
X-Forwarded-Encrypted: i=1; AL+hErFdugFufEGjAgM05SQKBFqkP3pRWrT89EnSWSWdUC3r9YPT2jmqXpEx+fUL+Ong2qom9djhoUPkLrPy1uFP@vger.kernel.org
X-Gm-Message-State: APuU4Z/5jBz1eUR0sCiw1zqpxGIECYKcQtd0j/4dA5B/gKPeoOToVFtT
	iY/xElGq6H2mI7EMU3eGmOg1Q1Ix1Ed7Tc7H/9eBIOaWGyhp1AWIca8qKHZZD0Jzk+zoxpVYScG
	ygEzFCvX2mQFDQ91cKrG9T+HLS7lUuB+8HWIuJ+9fmByAQeXScM97ScwqswqNHcStrowi
X-Gm-Gg: AZFdTZeS0cHUQys0fX9qoWd/UULuc5a8Mm/VwdMUF1Nm34VtHt+thbxvSafAFnxhsTg
	P3IDxYkTqaTJbFnztohOh8kX72S0t5kPorEp35etHdnogAUmFDzE0CWf7LkHB9l/1je9ZfwtJBJ
	GxHLpgzCgbc+ouOx9RbwB3NZakj36UnKBC2IV7EJJtJmu+GvBXkL682Lf7e0XlsiVDD64r8GMcY
	H7H0WJskS36SAQayZqhEY0WjBpx4fnx839vW3vvIBy2j9Rr1g5LDVokOuWIRmwEsCOky6siv/oz
	eGwjOk8NH8L4hjVXeWFj30CXp4WlHIzSocWx57eehD5141nvO2LbW54fYbfgS2MhSWozQa7XDb/
	EjRfW4cvdsizGJSPP5rUVe6YxFU42nw2SRd46KRjhRifcwrGd3J9/riOoJf9t2g==
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385468b3a.38.1796729476329;
        Tue, 08 Dec 2026 03:31:16 -0800 (PST)
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7385440b3a.38.1796729475759;
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm7853259b3a.12.2026.12.08.03.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:31:15 -0800 (PST)
Date: Tue, 8 Dec 2026 17:01:09 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axfqfYcuaxScu03B@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
 <20261202-nord_ethernet_serdes-v2-3-95bb41a719c7@oss.qualcomm.com>
 <axKfBUNeA1T75DLT@lore-desk>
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
In-Reply-To: <axKfBUNeA1T75DLT@lore-desk>
X-Proofpoint-ORIG-GUID: TylMSP96ptM49OSpenaY-RE7Nr7o2KfC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX567rSs2bB+Dw
 127R+l+btX3LjDFV6j8ILinIY+ISiD8H0NXxep+GELGQVCOQwFRanvfPsUm0jSJcbY138goHieL
 mNhdgYCU2sdDWJmEupWcg5eI2YD79ng=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17ea85 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=x6BpqCA7R181T9yhIvAA:9 a=CjuIK1q_8ugA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzOCBTYWx0ZWRfX8hwVahkYwjr0
 bsUZsWvIVRuw6XQbO+WGMwNCuieUejvNsfr+8Ws/FI/w+l9u+CZtcwxCsXjTdWAmu4kzt6i7bo1
 abfVDubt9/5eFuTb1MH8KGftKUWLQJZqU625g6B4BzCsUa0tJ5KUF0scGLPYMA2GsKo34iShxs5
 SVfQ3UFhI9y3+z06Vj8ZdlitMzp5GsLlHyeSwlSusmiDpnP2Mi8CUGVR4nx65ThViG90mCWQ2mq
 IOUxsICImeev59LMhJPzmW22K8UNYaGMqLuIzZOOPQB977dfRaNJBQZ2S8r/9VB9er4ndBowUUG
 TSCLToA8/qRPNWZwQtGy80R6i1b8IeRYbpltTO+CGm5810S1i+Xl8tPD5jFcQDm7T3NKodHt/ME
 p9Hhy6f9t60+rmic0Q1FwbX8V5fBvERNcdWMPqwUhlUJ4QSV3Gxg45VeZFFSxqG6Yptp8PfR2DM
 9sXDGX32lHR5xcUkPIg==
X-Proofpoint-GUID: TylMSP96ptM49OSpenaY-RE7Nr7o2KfC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080038

On Fri, Dec 04, 2026 at 12:07:49PM +0100, Lorenzo Bianconi wrote:
> >  
> > +static int
> > +qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
> > +				 int submode, void (**init)(struct regmap *regmap))
> > +{
> > +	switch (submode) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		*init = match_data->init_1g;
> > +		break;
> > +	case PHY_INTERFACE_MODE_2500BASEX:
> > +		/* 3.125 Gbaud */
> > +		*init = match_data->init_2p5g;
> > +		break;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +
> > +	return *init ? 0 : -EINVAL;
> 
> I guess you can run the function here instead of returning it, right?
> 

You are probably right. I was trying to have a generic function that
would work for both the validate and init functions, but this is
probably too complicated. More details below.

> > @@ -325,15 +348,13 @@ static int qcom_dwmac_sgmii_phy_validate(struct phy *phy, enum phy_mode mode,
> >  					 int submode,
> >  					 union phy_configure_opts *opts)
> >  {
> > +	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
> > +	void (*init)(struct regmap *regmap);
> > +
> >  	if (mode != PHY_MODE_ETHERNET)
> >  		return -EINVAL;
> >  
> > -	if (submode == PHY_INTERFACE_MODE_SGMII ||
> > -	    submode == PHY_INTERFACE_MODE_1000BASEX ||
> > -	    submode == PHY_INTERFACE_MODE_2500BASEX)
> > -		return 0;
> > -
> > -	return -EINVAL;
> > +	return qcom_dwmac_sgmii_phy_select_init(data->match_data, submode, &init);
> 
> Why is it needed here? It seems you are not using the init function pointer,
> right?
> 

The validate function just needs to return 0 if a matching init callback
is registered for the particular submode. Should I just have a switch
statement here to check if the matching init callback exists, and return
0? In that way qcom_dwmac_sgmii_phy_select_init can just run the matched
function at the end instead of returning a function pointer.

	Ayaan
