Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489749;
	b=d4vuy6W0mMicVp0SM3uoBojfUOmQYEzSkOMryFcU+Uj6+yyh875YnmTw/cfQK9DQfLal
	 fQM4qPzVi/PrbUS+BGqvv7PSbBxeCBmbZ78Ex/MY84CZLGVS60ASi5H9BlnzMHSbTKTLK
	 Q1GmEcHPA3GxZx5T3GPrb8ha9ESROwhVSfS3OKy5DVKgCCWFotmSAL7+JfWfGX43Qx6qw
	 tGrbEWo8UEW8FbO6rnnSke4q8Umu5SrbOUWibvlzTerpKhHtvpP7aR5HNlhrOa0IVz4I2
	 iEWF7VldsTpwnaLvM33UG7FXE1wqUWROIiCDrU7krNzPoTXtsDEk0yXkD1XbPbPkHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
	b=UGCVGHA5FypxsUJV3n34YIw8lixnT/WqApMYQ81b8U9w+/az2+9aGj1Le3Q1dZkNej6Z
	 LlFYQ2+kXKY6Eh0bei1k2nFpBeV82W6HsD41q28ZrwCBlUb/VTiL3rpv2uTXBhoOijWu2
	 dpwfoOQP09bPGgeDm7u163DAKJInjYD7ZGVygY+Fa0WUQFF1nCz6o9Vj+56/WnPmVWvwX
	 4LuxbKiKd5uPnwp/qMaPAvpv3IcBgyKvrNH6aQAWHlZa2ACy/UCJ3TW/FNWBjTNtDurGP
	 HzVUWE2ZS3eiB1hqs2k7IdYj42zbXFbwfNrjcuxOo49i4j7ylqpq+XoLTv+NW3FHiBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fBIgs/si";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDF6606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDF6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AAbOci2R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fBIgs/si
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bNCL2230300
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9q7oc+1RkrLFopK155+sMwig
	WSAN8lZTwWxRyGMh24c=; b=AAbOci2R1027bxU72PXvB4QsRcsR+Mb6zhZxXz/A
	VTiVzLqpdmxjqWDARsCSA8lN5u+CsYFoeSa3by8R1IP4i+pHkBZKcZ/jnwhV2D03
	LohRBLDxRDSsQNyXACC4EztowteShcCGO3XiBiO7UzrHc3h3xulxRWcGJggBjnTA
	p6rC95uK14TWXAFjCKdDwGJSq9DNFsqsDJ6wlV8V6AcQz26woPs3V4JVWjMPK7L4
	IQZP1YUjjlPZCg2adFJ3RUDD41i1hW0g2eo9zh+vWaV7pzhD3uJWe0Qgbr/OQ6tr
	KWuS9NRVeIHnka3TIlCp5Mjd/US1AF+PSfqA8VrZrRNb9Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2j2d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:42:28 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso422015a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489747; x=1798094547; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=fBIgs/sisbrfuPPvG0ob4CGCUznKvI9xQF2I3exVgQJmiyATchhBL0Q/84eMBIFffk
         h1ZB+czqgsVSA42DHyxbmjbfvUJCvz9gaYlLb3an9rX8SzaUCJTw9lcK2I6hwP0M6t8s
         cN+J6zZJbwhbudRCwCVxOo11Ty/Ia31jxuECMkTnhYQ29uv8r/FxuIl+t7VmrEg6AVZq
         KmpSxhKJ29Lf0tcccXSi/OyxhBgKKph++4hdM8RtD0VUqljxRtkycP84dvWn9+REsw3m
         Txbd/QgcvHqdp3iPazI68QmsRUn1qlx/dpfJZGmHio+I0MLJxWCmZcVHfgXwQksDl9IA
         El4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489747; x=1798094547;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9q7oc+1RkrLFopK155+sMwigWSAN8lZTwWxRyGMh24c=;
        b=zOzhpNmH6HW+roImgqNVattu9d3fRdjecl/hF6nCSQmVmsfiaR5wdJCTCBPACrPHrS
         BcRDUzHUS2MNP1N4CBpA4eVdi4cbqaMJFgpy+Am9ChSmcWJ4KbAbSbCB/JkzSVmOFhAM
         5FZzal7lNKh2Hu2zobo2ucjvtHYLDZCAutxczroKwYjEggiHqgjGGqHN6GFL0wRVm7WY
         Jho+jB4kD/1d1VzcCEcPv0d57Qc0NhAobSgH6U1oFHhbmLC40MNBX1g8L35TdSJdYA6Y
         uDUJ2UFD28Mzg1IOpIcaEcoz6NgcAYUj+YyCmwC20tkDqaZ0oE9mtZi8JPBJwJo7WToB
         DDmw==
X-Forwarded-Encrypted: i=1; AL+hErF5nOI32uJjjbsgNZsRkV5H245wCJAML/xqHv1z1UvCay84Toh2gw0iHjjIR2yA7BWKhhlE/1ILvabVX68Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGe0a/WOY4fukfhwHB3PVj0plok62q6TkfMBVcmHuJ7rU0/a3Kl
	y2dWuW7AibeuFjO74dyuNEvtkwy5OUYK3I37LYb0KAi5kEAY5jrLPFhO/9bEim6Iz404bbR9+oA
	F+skExENMCHISF1qzYzJF/fd0HM5U/Ii3zLngEn9qZzNXYSivCM3hFOmC25dmlFDRnZJE
X-Gm-Gg: AZFdTZfSqJSGrNU475UczNk7QL3lO/ztfzIdngU07vyOMm0Rr6WqEBn30ApgLG/bBuo
	VDITCNu18mrA3SAGNWinqIUjSg6hpplXZSHr32rr0SDaty3zgd0Rfz1zp54crJ7ESvRTgV0/jup
	WEPqYreJvqSk1trHwFb0gWvlgs9CNuuzzUuTPaC+DxuZKAE0n/00bYpmZVzOfqbuaOiq1eYNUQ7
	PXONYDhwSxOF3AlPLUqXtn41OWeqkGHDKxAREi9BDDDQxq7AeoY7jG6/yiXcCaigzVVcoY08UkD
	fdS8oika14hi0RaED4mm3Ng5WYozNHLWtKz+zhz1WIrdwhKS8drDpsTkpJSx0ChSFE0ey6SrOEZ
	PjIpfqYZpt5TiEXkSTsIA2by1aO3hclQSIP7A8zcyvAO+SgAFYDc25CJivsFFMER8Ds27DbSXgg
	==
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636307a91.6.1797489747146;
        Wed, 16 Dec 2026 22:42:27 -0800 (PST)
X-Received: by 2002:a17:90b:540c:b0:3b9:47d5:4c41 with SMTP id 98e67ed59e1d1-3b96f55a249mr636266a91.6.1797489746583;
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm14555464a91.15.2026.12.16.22.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:42:26 -0800 (PST)
Date: Thu, 17 Dec 2026 12:12:16 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayOESFhBoDzuULDw@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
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
In-Reply-To: <3f400afe-e157-480c-a08f-e77e979d590a@lunn.ch>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b238454 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=2_h2fYecv1F4Ojg9QoMA:9 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: sxYHphtonZLxwzBBCSQnbuO2uw8c3aGA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX97DemRki0U8K
 sdgxR96ONs/VNCwbh2fo9HMIgMqxRQQOU+G6ig4ZEKSzgVHsMdVTMSzKq/9yeJubzebyHXUhdK5
 UuZFRGGZP+mVZZ81ARuJzjk4Qdez7iw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwiaJbv7lFtjj
 WtoA2EdgAD0G0GNKVQWwqYAsyLclUTeFU4OWiFQsiIFeGtKFUSTxRq6WBNnXkA4NPQU32HSouvl
 g88rx24ks8KtPoul16Q9VbjF72XhzIezTRHt4kEpgKd5iHB804pW2XnDJzJBBLQSOx4zIZbeDQr
 EeORe4YojstJOPSEg7VQztR/0pBdfAebfk+XVMWLvORtSudL3JyhkS42cbc1CFo81td4KyI2yTy
 tJKXi3rXj2eJ01QSfCuKuBsilMeEoPLeJAbmhFyeEBgE86Wh75MiFEdCp7I5aend6HI8mxBmNvw
 7ytOdMyJZhEJRoYFGabbQddHC3dpFL9PSmGeNuyAJzUwAsNVgilQrA6jDo3p5s8GYY3+cDo15xR
 vt4x3LynrufvzVCg3rdEHB3RCDXSIql9++br6pUlg2EDO/ZDOlU+RrdOGLXQVgyReDyGGFtt3kK
 /PChQ1SSzuUmrAFZzBg==
X-Proofpoint-ORIG-GUID: sxYHphtonZLxwzBBCSQnbuO2uw8c3aGA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

On Wed, Dec 16, 2026 at 09:18:06PM +0100, Andrew Lunn wrote:
> On Mon, Dec 14, 2026 at 08:23:12PM +0530, Mohd Ayaan Anwar wrote:
> > When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
> > the MAC must not add its own. The driver currently falls through to the
> > generic DLL initialisation path which programs it to add a delay.
> 
> This is only part of the story.
> 
> "rgmii-rx" and "rgmii-tx" mean the PCB provides some of the delays,
> and the MAC/PHY combination needs to provide the other deal. "rgmii"
> means the PCB provides both delays, and so the MAC/PHY should not
> provide any delays.
> 
> > +	if (!ethqos->data->phy_managed_delays ||
> > +	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
> 
> So this is not fully correct. The value of ethqos->phy_mode should not
> matter. Just don't do delays at all if phy_managed_delays is true,
> pass ethqos->phy_mode as is to the PHY and it should do the correct
> thing.
> 

My bad, I got too tunnel-visioned on ensuring that all boards use
rgmii-id with PHY-managed delays going forward. I will do what you
suggested and just check phy_managed_delays to determine if the MAC
should be in no-MAC-delay mode.

This also means that I will probably remove the following warning (based
on a Sashiko suggestion) in the next version:

+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with
PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+

	Ayaan
