Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911380;
	b=UeTMTg7nxVegFIcHq3J+hxDGp/MBsXHX7/cNYhr8NKMfn+7PX92DFp6arjuQwnMaI5ot
	 K+QFZyCPH/u9XuXb5jk3/B/dn3YBIDcNIu6fPXUUD5JBF3CBjB+mJEheLr1aCq1kSy0nx
	 vOQslhcbD167IaqwGXq/8wVMWO1pF2uocdId7Isk3jWUdxR6gyu0wiiG3uT8zgne+PlAM
	 TS6YGq8J7Q22XOaWIVEAZFAjN9Uky0otRF+L///b4RTabHTMnzRap5huW5TV8OwhvAKbL
	 +NKlWfESUkhBnzFLkgNMPB7gbkpTm2CNDrEEnSMvSWea0fudY9v6s1/X1hVK6cKwa2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911380;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
	b=YCAR4IfWycN7PtiUAMTijGqhfr59MelI9j1eFd2f6RTK3gPitX6iZwMwaAegn6weKvi/
	 JgShxc5QBKHyoAOs9sCDoUhVTWSUm0zmrqruLJJtgF2qSis+TeXajn9mmniQPAuSTPzW3
	 ysZjnuBbcvBBnnVzhPg7XH6fCen8mrHoCFGVq4kerP/RHDJaTtzSxcqvz7urAb7J9ZwrX
	 sC63USOeSZGAc3Hp1U0AXzVRzlWA+vfGkcln3s9O290Z3RuCdzuaTvywGtIPLhxhe9KiP
	 G3jRqWp/VjHC7e3hUR3ltgGT4wbb+kzyriNQtkjQoC/fxC8aQcjtUz7JZLI8uWxg7qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDbPcIN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9CdYXcs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A8B606A33B
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A8B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODDbPcIN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X9CdYXcs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD0swW3177869
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=AsO+uTR0eSy8C3PnoF7OuuNo
	3bcwwO7KUuD9EsyK1cQ=; b=ODDbPcIN9urX40oFQMBImHNczwS8DM7WiJdXMVzG
	rHmsoDHDu4XpCjhlgTqAccyIUWEfZqAk7QLMA/HhYIB9lLKxJpcVmtCNGeOPDkYl
	0NrJPU0XdD/5xjwbvsLr9LLLaUq2FFnHCDFsM8ZYSW/AYFQGZIMEniH2+8si1DcF
	4tlE//MGXgZwdYHojEQ3oRAZFdXUCQe2vkl+CdCA90r4MHAfzmNXAWM8A89L7y6l
	e39XT4iwHIkf3SPoqEpsTAkUbCvsWRW2e/aadLqYqOF7NxnUoWOsRlXZDC3I+RH/
	E60zVGpuKBl2eqDAxaGAur3giQ6AOmP9qmxTZj7L4htuMA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8hep5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:02:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so1094398a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911378; x=1797516178; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=X9CdYXcsOrS/vWbfipWJYuDm0c2M5bkSanjN1fWXXmpybiVNjH0SxqrPPGELXT2y+v
         +7pte9IXcu718zlih0Etb0xFEVF8b0D6iihx2q81/LWC6ewRp8V33r1ufGofn+KNSi5b
         PKwpx7a0yNPJmGBuQi39/0dkY7Q4VyAVGs1QyxxEKGdqPn8Z4p/nyj6F6ZWCt5u8C3+o
         j1I++Jn2iZi29bKyZ/kX0Kk9VzApeYCOrPkbuUd5hw6J4JpNrXN9ULYihUvLk9cn3odK
         zoc1V+KXYnq7cGFDTkUxeGuhfXsZ6mksb22ItZanmX+118b6lLJIoc+2JG8mY7n5nj0v
         ecbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911378; x=1797516178;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AsO+uTR0eSy8C3PnoF7OuuNo3bcwwO7KUuD9EsyK1cQ=;
        b=Gyiq5eatEBTu/ua2uS2c/a9OEqXiKMOqT2hAPpbWjfbKvXxzayvf7xVR1QdPHwcX2/
         mnMC90KaDOVoeJP3iujohy+Bj4aWmvb5qhaLLR3Zc0K45LjBjSviem2nLoXsYWVL1FxE
         ohhTDjLAC2C06fVeLccAykHnNvu3C8PYlUldBtavdJPCKu8sf996QyaZt+NL/aaXPs/1
         TojFtISpge20/JNm28v6DXXH+yPd1lPJ42szroCqcVf41wlb9Z5ahFNdPbkN/gP2M6/Z
         97NjTf6Q2GgsrfbiQd3lQwrDwO6CF8/SkO1a4KBswyMFpoJn+5CqdIVpqvDfsJ25OOPl
         ckIQ==
X-Forwarded-Encrypted: i=1; AL+hErF6jyLPAdJqJjklAVA+OWYzt40svMqNDTJWaUB6u66T9nSQQdDX/FytR+jdV9XdZJuxQFQpEVuBSKXWEqCQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEpZhfXKeJ+cguqSo2acJEwwpp6zpess+AP75v2u4VTD+gnPLFf
	I7FSX9ySx66DrhZ7pqR96mX3bAwxhN+aJctTMyoMhD9jIuJV6aIDYm1cBv1pzwoLE0x7E5lcGWQ
	Tvs5FOFe4rlCT0WPNq87Ce4hJadmO1fY0khyZE6TJpVOALU/7JIj/Kb7Bh4aZpEZnE0LzQAs9nd
	Rf
X-Gm-Gg: AZFdTZcnw5+2ae1X5Rixmp2LePuu17DGCWVCXEC6Fh5mu82uRT/y3u3Mj8XgVoq3EgU
	t0NfGqKmBfNNGjQTduw8JdwA5+nLbU1GzCIFD/L0KtHTrK3CCcPbeCzDIV1GUpHXBjeRPXsDhz/
	l98ihGqpEXSxzgOie3/4Be/pkRrXrIJDPRbFaPTzJPTfKYSwo01/JhH173aucFc8ZoXZeid4hXX
	o+PFgi3Fo2v01mza4d9sYM4PN/+3/0zbmnF6/50zTMsfoJSQrcY1aSMEvKchcKQJkOcletamuG9
	Hyckm+L5HnvxUUIKRoCBQImx1qvnaHCFPmBnBD8o620fkJtPvzbqZP7uUTB2Sm9omw3e3VBFRY3
	Z9UtdfV1xhaJt01Euk7BdgI5eeBfTMhWK9YS0I1lMFUmGFAL++FMjT36xt4KmYO4=
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459109a91.36.1796911378277;
        Thu, 10 Dec 2026 06:02:58 -0800 (PST)
X-Received: by 2002:a17:90b:2d8d:b0:3b3:adea:4b04 with SMTP id 98e67ed59e1d1-3b86f393c47mr6459071a91.36.1796911377715;
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm4212060a91.13.2026.12.10.06.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:02:57 -0800 (PST)
Date: Thu, 10 Dec 2026 19:32:51 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 3/5] phy: qcom: sgmii-eth: select init functions
 through match data
Message-ID: <axqxCzW3F01IUn26@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
 <20261210-nord_ethernet_serdes-v3-3-ea7a25e2b89a@oss.qualcomm.com>
 <axqv_0fQC5YgAszJ@lore-desk>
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
In-Reply-To: <axqv_0fQC5YgAszJ@lore-desk>
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ab113 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=aHmkatGouPaHYk3_CM0A:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 5Ow3PyVlzb7mPkhWheNZf3QRy9oGD_Ej
X-Proofpoint-ORIG-GUID: 5Ow3PyVlzb7mPkhWheNZf3QRy9oGD_Ej
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX6CpEg9XZ3+9T
 /fb2IUrv41xUlQT4szvmd9jjErltHKGP734UCAhvRa1PcGSa4B9gUyfcdfaZ4WsYwAYjbr5oeOA
 +Ps6mi5io6vwMi8RpYEmErnBxC1pIF5MApmiX3lf5GrIjTWhiBSKI1Kuz0ePAkqV/2n/ZnIDs6H
 GSWqVx3CjOcjd//DH8uh2AcfJtDc2EpHKCEnVbIo4nNOQR+3Os+OW6cftvu9Sg3UdYGfhJ3bZG0
 K+dMiMikm4RjVzL6H8AAax4pgXthwQam+d0MQhb6dyESE/stN22X0S7uFOYwBeKzEgZLteBMUuC
 lJhC9ctvn9djC6ZDhz27FF6EBV07H97kwLIRiY3n8W+BvPt96ZNzI8be3DvFrrhEO3xaGQjhztd
 Uh0mz41uAdVPBkOlibG3QFHcRSyWYTbvCGnOqu8EbJbCa302CGqbCdIKsx/tVzEpT3jyHC1zu81
 Aub6lu+x/5KAPCeCwSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX+L2j4EbRfuKb
 0dUgj0LmvO1RRJ66hYiFCbvzn4nkfwBIBExqlTpfBiGnEbEhvfMRoV2By6hBZ1XnxMuj9AJoyeS
 wgHjsdA8jCxdfE3bC3YR3gdbI+OeUAQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On Thu, Dec 10, 2026 at 02:58:23PM +0100, Lorenzo Bianconi wrote:
> Hi Mohd,
> 
> just a nit inline. Addressing it:
> 
> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> 
> > +static int qcom_dwmac_sgmii_phy_init(struct qcom_dwmac_sgmii_phy_data *data)
> > +{
> > +	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
> > +	void (*init)(struct regmap *regmap);
> > +
> > +	switch (data->interface) {
> > +	case PHY_INTERFACE_MODE_SGMII:
> > +	case PHY_INTERFACE_MODE_1000BASEX:
> > +		/* 1.25 Gbaud */
> > +		init = match_data->init_1g;
> 
> nit: I guess is more readable to just do:
> 
> 		if (!match_data->init_1g)
> 			return -EINVAL;
> 
> 		match_data->init_1g(data->regmap);
> 
> > +		break;

I had done this initially but I didn't like having an if statement below
a switch-case. But I don't really have a strong preference here, I will
update the patch to match what you have recommended.

Thank you for the review.

	Ayaan
