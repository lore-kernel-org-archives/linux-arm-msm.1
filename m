Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609867;
	b=MlEtlzUnzK6ieJP/JdWIG9gxrbklNSMLvtQGmzBuzyiqbbdD43seegeP/yw48DfToinN
	 UAlXU816KXtTWFLS+Z1xMEeiw1fikZnwDB7gj659gTIr9bi7YoTvG8It10v964gWY7pk5
	 JYuV2Cal/HOiakXRHJ2xOK5fPnGO+yGIbZlFxEQZ8j9Icg6Imfs/qnCdfTbUXnGXYAlS6
	 gMCMC0FUEQbfM25LX0uxtall238wOser0oyyvUjqcyjH/eKzG0q5I9P3+lwv3qvw2Qtdp
	 XAXz5X8uq72QBARjxv1EScK9y4UENDQwNXCwFSpez0d5N8wGajX3zgQF85JpJcOuxNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
	b=jjkwidZ2Cp6cMhFMpy8nDhb5tMng1Epnz4cGinkfP63kzka2JosavpvJhhrJgpcH+T+z
	 h38gClOJ1fcF3vL0awsuPRxxYDQVvV+iTBsabilyBRiL1UikM0FmD8JQGVylz8cD03xvM
	 h2/0RD0bsUntVjiR/McyrmGiWapyn5Za2lyIsbmu4zNiJOnNI3wQzxEorwJQMQRL8Zj1G
	 +eX8IdEbzxrvhec0b1UWZXUfozLn0n+63YJP46mPDid9UNlEU3bmicC7LVHlrontf8epT
	 tyIBZ3290GdnG8HSB2ftTGot7CdGJ/K+oh2GQSIJac7wXsUa++9cJcBdr5LRY4SJ01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="laikPO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7760F606A683
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7760F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laikPO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DcEQxR5V
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtwlT3034855
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OS3RaUChrOUs/v5hdmNPmaPC
	amWJjcVqzaDE0SfgK2A=; b=laikPO/CYr939XTt931PzGfwzGBKmRzF8j0qcxIY
	/6zJ7x0S3bi0G4il4FxTi1IzdsX8B9Vej56CzcIcSvvKbq62Q31scLZQoWVIghbS
	KSl/NkxhDAIUobWSMxgB28Ah5DN+bZjSmMv/Atcqw5dDZ5i6Bnl5YU2d7ncRjSIi
	DNBEbCGibpgIutKZQxOz++PYGfbM5Q+UBr26BDP4qfOaxBkpwH8zdEMUDm43SY4a
	QJet0yeepttN8Xtaw0o8h+nGOgMXOeEYxYhCJdhT9QGSSw/D4/fBt/pL/qtqJc2U
	8B/Ikk06S5suaRM36pWRnbU2nMWOfJ8hV9YNR4iTPdmljg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp2byh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:04:23 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so10872295ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609862; x=1798214662; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=DcEQxR5VPlLSxiUzLcA5n62v5CrCkY2rf7aC4UH3UoG12sgT8YS0/dCEftnk6YHPeN
         fJt4Nu5UDbWWpadV+vbHOvMGH2tGG4ebvIwpb1UpmTagVoCE31qoQPeuLrnM1QWqHmz0
         CPA8W1UFNcgGfuCouTTURGXVGSvuqYObYeej2J5n3bMs4VG8SAUHsxURFfcwSZzZnLCj
         WLym36DZG5m3Y9LOpqyMhbFrfjuIMA85lpC5VRy+KmK9GM7Vv/3825aMmPl5Cvm3GZBe
         NsBeI2R151pZJ8TBHeHvBiIP6Z5Zb76Y1QcuomH6eXjp1Cxt+cvUP6eMEMbBa8IFihIb
         GPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609862; x=1798214662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OS3RaUChrOUs/v5hdmNPmaPCamWJjcVqzaDE0SfgK2A=;
        b=kBOSGmYb/4q38CXVGwCSYAySsYdgPFHl0knwFr2OKeSZRwVFYhV2onmRTTthFDnupp
         rBpXZ0q4tYQPwqIl5CMYTZ7umCB0CwlwqnjpXJDctrAExDZ8VIohPOJZkpAjTGH+AFiy
         AcEHpsnK8/pRw1tmeKrgM/kmDGSCcoyeFCDP2eNVSIC8L78YZqdE2IcqnRH75mgl0+w/
         LAUVUErs5y9KQjlW6WB1WOSlYtIX7pH5eDDAwn4NF86U7FAfaSzckZCGeGSVM039yJDF
         IXcxIu7RBMOhgE+AQKaxIEKeqez+eRpHlNXyXvUj2FDm6kpnfZcvb6Ss5vlfhIB/qkqN
         lcmA==
X-Forwarded-Encrypted: i=1; AL+hErHxS8WpPwEby+tDAXohWCgP+a3TfyFKT81Y3FTguygO5rsC5+VRr4Wgvtjco75+RoUBt3RhJy0vs+dCeVWJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGJxIsz1I/o3scB20RjCUQMBeUnmR3+lD/3CFJocxMZmz6h+YxS
	/zHHpCHQT1EslqQx6fI1Hm7VfHfK9ROTcmd5Lrt3eVgnBDr9BuTCbm2CrOmKOJoXOb3r8+4nDW+
	LUtLz5tT2GnCTFn8B6g+n+bSVcAWtARniWqR770CbaTxRguL4WF1FRJNVcKr8wx2w1BG9
X-Gm-Gg: AZFdTZe7V/Jb0XCmCGgv0LRbbw3GTS8HR/mI3bqUXi8xAYWnTQMBP4UFcJgGM1wUCaI
	qJtq+VYTOesB97lrVhLqIS0k+Nx8Z8nE41989j2q19Z8dNvvompDlUId1yVQg+nzT0Ac8s/Oqqj
	jHq8B+XS7ALt9PYzMuwehdyQv0EgKOL1CPdEaf2pZ8W52dNybtKdBslzHHRIRZBTx5CdqMIDokK
	jHbvn4iL7hOd8S62CraIvNxUlVgP/OTYzL3z+90RZYfkXR3S10MjQUnDMpOykm2hUD6MkwIhtQ8
	L4pvva0Tq5mg29DhNNl7GecWkABJWGPfKe9qYlB4Kj/yt2n7zfejocNXfT69wJ3ufXtGZ7F5Tvb
	9vV/6zRnrAG74Yj5ZL/r/EWYSVTvtXORhdBGkg13hzk8hdW01P85fPIFvOCgousa7pSaPqnyA
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048905ad.24.1797609862196;
        Fri, 18 Dec 2026 08:04:22 -0800 (PST)
X-Received: by 2002:a17:902:e014:b0:2f5:3937:e5b1 with SMTP id d9443c01a7336-2f58079f21fmr2048545ad.24.1797609861646;
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e389csm103835045ad.6.2026.12.18.08.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:04:21 -0800 (PST)
Date: Fri, 18 Dec 2026 21:34:14 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Message-ID: <ayVZfgkJGkwC8Cg+@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
 <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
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
In-Reply-To: <a1894d6f-d310-42cf-9860-703ddbd60133@oss.qualcomm.com>
X-Proofpoint-GUID: CA8TleziH0R_k3Ce4zpBKBbyjLrs2Nv9
X-Proofpoint-ORIG-GUID: CA8TleziH0R_k3Ce4zpBKBbyjLrs2Nv9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX3Ypkl1yGWZpS
 L+gNwnwK87iLEOFP4KnWeJt7c38wbH1pz0W98hJjOYaMbGWn3iqjG2PPZUiM62COhtR3fL8GmSm
 84HT2ISAxrc3Doin+DSmCaTgfE6+9dPvMaF0MgJ8ZK61zJtwyGdfP6OWAZy/bD1KBylaHFKWfwF
 BneBNR3jcjKANcwFXWIRVOexJpynQLwG7FWWCrCH+ElqkQ1OsZ01v8tkTLbKiszoniokTFMoSCw
 sZVRIkhzMAr678X4EXHxMNuINLA/PZMHdrkOXL1hBNmrWhClgIrE9SBZds68QDcCHxjp1YqT64e
 VWXmLUUxqurPSczdJ3/TYvxs9aC0Vt+2va2w/WK+grWyo1cIMvfW7ThVXp4dBMueqi39NjJZ5qO
 4/+7qMCkD+LSaqEmQQB47qE7zDdJUBw2LJ6Vsnf2lpmiZ5rhCI1JxAjbAD3JHOFiAiHcvfCOSPr
 oWqA4/lbYukqA8CeZtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX7YK82xSZ3uj6
 sd86TeKX4W6XDqfQ/r27vurEaafFTKsiPqkz+mIpvseQW0GewflCu85fhObhTAuvnOoKzTscVq/
 YEr/4PO7qUmvE7eDR7+4bX2HEufqYg4=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b255987 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=fivwWKC0vpiR4hN2evgA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180063

On Tue, Dec 15, 2026 at 11:57:34AM +0100, Konrad Dybcio wrote:
> On 12/15/26 7:23 AM, Mohd Ayaan Anwar wrote:
> > From: Yijie Yang <quic_yijiyang@quicinc.com>
> > 
> > Enable the Ethernet node on the QCS615 Ride board.
> > Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> > pins.
> > 
> > Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> > Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> > ---
> > Changes since v4:
> >  - Use level-low PHY interrupt rather than edge-falling.
> >  - Removed MTL config and pinctrl states already defined by talos.dtsi.
> > ---
> >  arch/arm64/boot/dts/qcom/qcs615-ride.dts | 48 ++++++++++++++++++++++++++++++++
> >  1 file changed, 48 insertions(+)
> > 
> > diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > index 142dafb04324..56a226906b6d 100644
> > --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> > @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
> >  	};
> >  };
> >  
> > +&ethernet {
> > +	pinctrl-0 = <&ethernet_default>, <&ethernet_phy_intr>,
> > +		    <&ethernet_phy_reset>, <&ethernet_pps>;
> 
> Wouldn't it make more sense to bind the PHY pin states to the
> PHY node below?

I agree. For v6, I will move these to the PHY node, and also use the
ethernet-phy-id compatible in it (Sashiko suggested and its something we
already do on other QCOM boards).

	Ayaan
