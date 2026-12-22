Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942912;
	b=whCp0gWmFMuBCtOIwHyM/Gr83tiudoT3x8jozwOtjZ1vbxNVLxHRNknrGwp/doPZ0V9n
	 rFAHjeLq66k5qfXkUDxlbNXNJmJb/yT5nChosfVRCqlWc2fW0IMrRPPEog3/HvrgZ7pyf
	 xe3L03+MNBpRSN/n9bELuoqU+i/0I6BsGFabYF9n0IclwCNZ/24x3WVDLwqT/rt4lpuwX
	 a1lUBI1ndW5Xqm92d1aWB++OdZY61V0b0iCxOJjHfS4ea3oEl1idY79qxPfoB7yTlfsqp
	 uOOCHsGUfNppzLtFdTIcBI3niOq82aH4elb0qMdddKe/9XHKZZME/WdOzgmsDBaMyHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
	b=HSt51Uwp3gIXKddtQJClQTYJshEBtjMzmlki/XdC+ymvL9MTVyHsOitfG+xi4ISznkGo
	 ZhHgJXIgtZyeO90mE+V0L5+kfyjXjcxeGjxGeJ16eNhTSAMC/MM4eo8Z8xBPy/K+S7uoq
	 jKw8k1zA4C6G+H9dCNp3HtLqqFsIq6+VbxMiX3J6BPXTTyW1IJrXJeaReHVscfKSi8EcA
	 oANM+lSI6wbuWg42MxvJiSGj+zaXI9h5PU4QT1he5pDfpeSwlGrzecnP2O9yVIDM2D3Qq
	 Wr402YyfiFqgBMNR8YcVSfBpEMlhlGx3DtxG+HdIMCh6Evicm35IRhjzKhRL3P1sJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6916D606A334
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6916D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R5p13o46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbFOA6pQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ngNj3412180
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=PlPoQK3/zZZqUZwDtuS/i10A
	Z8dIgTWa6HRLuCU+Cn8=; b=R5p13o46B4vna9JWvbs6z4HxvT8Py7fDr7a16AXR
	eBtOKLGovj3HTJjWfnDgnHHmf634vuzSel5K8IyMamncPJht+IVd6jGRVOnUNPhQ
	5T8lsK1ZZWBWjQvlJwE1RpMJSXz/7OUx7f8T435lsAWyVZwSHNnA5+xyF496AhJz
	rj1jEVSRX7tCCge40AN2zMiXEQkHI3mCEI2GRvMTLLU+IZIk6z02KcBpaDvT6h08
	jTYSAkm6YesubSoNomu5aMKnCYYmAyf9lVJxB465jTnYABXux662zCGg97GAWUAE
	hMA1GQVWmWbYUkVLrHm/Exhy0mZSOeyGiXFkLWeoLGTZAw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww0gst-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:35:06 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa9241cf0so451571eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797942906; x=1798547706; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=dbFOA6pQYQs7EkUkLzyNRy99419G1p832WTnWA29R2PHBv3SATlNjpqUjJh2c80WZi
         suSFgm2VcEgX8c2mOojbZGHthQb8Qvv/+Pe0Gm+R/AFSRe6FWVDtoPQqzMtxN5ytLV+l
         g19V6Lkl1t04zB0WS90r64JWUpMtSNwSMTu0V1pJm7RHbl6A2yoQNOoXYRIIWKTNj6H+
         HcQSqzWEKmhokuAirIdYn4u0avdymYVm/o9lHVkmqY26BCK9zPG2RAJ1Jyww48Eoh3zl
         Vss4V9qDMhPIy8mRN5OZgsFRuPVHj3NUlgxoKdbdoUVbHx4ELQr7gXNgmz/BFN3kPjzQ
         Y0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942906; x=1798547706;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlPoQK3/zZZqUZwDtuS/i10AZ8dIgTWa6HRLuCU+Cn8=;
        b=reYZ+74z8Elw2k3NnnAfhbTaQtRlElb5KLn92CVFmmReejqJP8mYB2xN5NixrsJZu1
         WtJQDapVCLM/+yzIzJXEaqtQA9mOFr/Fg+GE6OQQDmHmpjlOtLsjHTAaxGcCr5was8+a
         /LA07zYNyJLsTzJ8mZ0+LCoiNylIfL6HrwoC0K0OdhdzMmcRqzxjJOGcGU/eg1z2HjnZ
         D4EcWzwBb5v0TVtTQB3pSrDfkaoAxrn5zTzZ1It1qyGFzM2kd89p+HxnAbIMX1zAET8H
         FYj7GSHb7ZTchYIkgRc6e7rB42g02s3jZv6sb1zKjSfXK//T135p3n1veTO4ZRCZ8ocm
         KHCA==
X-Forwarded-Encrypted: i=1; AL+hErE11FMfBeFp1Ot8olX+E3vfKi6fJCz0vVXz1APENT//u75segabW2Gh7BDG204wFHzOad3HIyscl5fDUVAm@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Bav3LbMsPmwaaxUJAJI/GYRPNmhHUXKQQ3zkebZEVSoblanv
	Agiwn62jOjycCPEAd5tM1rOsKqQG32s4UaQwawu9MExTUk7ejbxoOozAhqKZV9E2hvENvKO8+PP
	SqchsH4w5rIvRiKwNSN2n/M0W5vs1Ol+D9FnYIE64K9aLokWGdLHgbB1E+Tjngz/RzWpf
X-Gm-Gg: AZFdTZejlQ1XX6c6MunUiXkq8fHRMdRAk7V7xEG5GW0OI5hy2JBkKuT4gx21TxJ0V7y
	vM7j1yqTmWOxUl6YOfec49E1AtMnL6MT6gEap+tYIdF7sb0O900Ny7zDjKOkcL8Xyr+CDiuzrTr
	bxAQ3VbLpRF0BY1MAjts8mykPI4H7Y7InOvwjO6uC5v5t5qDv8g6nmhzTFMEN5eR6EwHmgIhlpN
	tjOWqddoXW9HWvorooDOsiQ2RQ0JDTH+uXXhW1Khz4yprfsWMg4vt0RIga/LfACF9wF/JupF/H3
	BE0SMfsqpBYf6/aiaN6BSy2FnQwyywdEjoalPR8laj6YKcHm53V9dYkwQNIBBNrI98U4CQtvU9u
	Jg2aYQPkBaWfX9ppL9/VERnT5kpx6HRvSydZ/466CzaeeGyzzVGEO7oEkLKwNdGVunBFEjTidmG
	ThQRmTnO2zW7D6Nx3nkr3wCgJS9g==
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580213eec.2.1797942905533;
        Tue, 22 Dec 2026 04:35:05 -0800 (PST)
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr3580155eec.2.1797942904910;
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm33149700eec.14.2026.12.22.04.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:35:04 -0800 (PST)
Date: Tue, 22 Dec 2026 20:34:54 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>
Subject: Re: [PATCH RFC net-next 9/9] net: stmmac: qcom-ethqos: add Qualcomm
 Nord support
Message-ID: <aypubs34IxORgQzC@QCOM-aGQu4IUr3Y>
References: <20260923-qcom_xpcs_nord_emac-v1-0-4b1c682af70f@oss.qualcomm.com>
 <20260923-qcom_xpcs_nord_emac-v1-9-4b1c682af70f@oss.qualcomm.com>
 <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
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
In-Reply-To: <aypgwxAGLE6RmffH@QCOM-aGQu4IUr3Y>
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a6e7a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Bd-a4zKhCxC42M69MgAA:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 52UqIa-2Tpe6B0nLmTMoO62_LbK5ycU1
X-Proofpoint-ORIG-GUID: 52UqIa-2Tpe6B0nLmTMoO62_LbK5ycU1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfXzF1FKQ/votaY
 AevxLQsxI1MPXLudsmZYrrSS3bqhBmnt741mR8Yb0thEv+OnYLsKVxzYy/JKUsf/VKTtchyX0U9
 fdn5IVeKyVovgnwzQFHt2HkvkQ8p25A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMyBTYWx0ZWRfX9j6Z7L0nFDpT
 UPe7gSYCUj2khd5CvibqjTpc2KP4XryoI+egHL1UUU6sDw1Nx/KGS1OebQqWEEXP7u900Uza7PV
 FTlm3l3uWPg6OSW/dICozOFR+zMXZgMzeTGF5xUpsZBYpVE/A6qAaTqkUovODaSJobFH2GDAlkS
 aSayjlVXxFgbCSx0M4sNaVFlTAm8P2U/nNO5xMtMYGPD/WhxOVcEEt9NCiHRhLlM0LhR8xGs2Hs
 tGLcaWPYfgwM/Je1DuUQU2ipZ98w9q0r5F/i/8CHyLvaf3F5IHtV65r24XVl9gnRkY1L1o/SjnI
 Ka/ItpH88Nd3RkDyroT/gyNPLvNR9ub4OwyGTXoXFIqNGXih149R2+F2ibMZTAGYYwoFqQSzSp0
 xZPj9G3up2yl0Ou0hFbQp+3XMl67hYxN9aH0YzXBsPIvkX4Ike3noTPfcXCNxDvZp+KqFHxBgBC
 UX0dwkGuwG2IzMNHJdA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220033

On Tue, Dec 22, 2026 at 07:36:35PM +0800, Shawn Guo wrote:
> On Wed, Sep 23, 2026 at 06:37:35AM +0530, Mohd Ayaan Anwar wrote:
> > Qualcomm Nord provides two ETHQOS controllers based on the Synopsys
> > DesignWare 25GMAC IP.
> > 
> > The Nord integration uses platform-specific MTL queue, DMA channel and
> > timestamp register addresses. It also requires wrapper programming for
> > USXGMII operation and an EEE clock vote for PCS link-up.
> > 
> > Add the Nord platform data, select the DW25GMAC core, describe its
> > register layout and configure the ETHQOS wrapper for USXGMII. Also add
> > the platform-specific loopback control needed while the MAC is being
> > initialized.
> > 
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> 
> Hi Ayaan,
> 
> I've been testing this series on nord-rrd, where eth is an AQR113C
> connected over USXGMII with in-band (Clause 37) signalling. That
> exercises EEE, and I'm seeing a problem there.
> 
> Once the AQR113C negotiates EEE with a 1000BASE-T link partner, the
> XPCS receive path breaks:

Before 184ee52965c3 ("net: phy: aquantia: add get_features() for
AQR113C"), the AQR113C reported no EEE abilities at all, so EEE was
never negotiated on nord-rrd. That commit makes it work, which is what
exposes the problem.

Shawn
