Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125187;
	b=bAk3k8j0PHVTMwtQDzBSCkdGW2YPXz/iw+WxGvfS+YoC/3ImFsQtej+4PHaMpeFOaQWN
	 DnduPyAIPvVvXBZz/Ja5JZxB76TIbfB6obuiIMaZVuVhU1/LVu7D3nBNcp4bAs4w+LDMT
	 HoViBUUfc3LXuyCRk59S+Kd8S3j4jg43NPkfKsyabgSI6hHXFZ5c0FdERzMQwkFl7hUxP
	 zG2xQn1bDyW3S22sYTIFkyH4oqzgue8hG5dHKaBJArOoemdbuhWn6a1hF9Xxy33Tfczzk
	 SZVC6DvzMMXXlvkN9OGEOz6nJGAikkfDRarMVLsZBj9L1Tz9N53AXHTOFTkYKmFHPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
	b=gwsZL9OZz+yhUeBuggDhy4xBFHAS/zds3GzIZzLbfySk3E4gI1/k/0rwFSoV5nSB14Y5
	 vYLQHAWxb7om2A9e+eeYA+76dx8AnK42nG7R+Gwsz9MjG7i9J6Duxmj7z1w7IpvBI7CZs
	 m0kqyg6ylSsxkqaHeQRNrhUE1EX6u1XuImxTUKo+/bCwq0NN/rClObdQeztIB5fphZ8vQ
	 F7zo+R+nSo8uVd8E6XUWcYexy0REhXCYuAzKfqm0wL9gxzc7Gu/dMDwAr4bX/ROSOMC18
	 b/ZzB6wasBGMU94oj/Vxxj9/btvn1rkcHLu9auM/ea8Z1j3K0klTvIAj3E8ZTtzdBdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB300606A695
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB300606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ryfu+Yoa;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ns2GR7Fm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Z6M673029
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eoYXtBzb6ZspSSHu9TvBAVUG
	QQ70AAJ9ut2lwV1Gako=; b=Ryfu+YoaxlBSuA2haooaUemO1pDRLTwZoCQaY1z5
	v9e9GATqsqgNCb/2O07K/uTFn/8Eo5QTsCvdPxC/8GhMoGAbjJIQtoszMN3JsvC+
	hF/TBszot1BVGLEHnECk0fN87ORuGnEnc3uYOMdm/IMx+iwSPln5rvYlvwBOI8M6
	ykfEXE4kp/51w7qOdA7j4Xe+z1/82F6TmzP1Lu+ewLZC+epQoIkH2MG0l8ZsC+Eg
	gQsyM/RkgocDeO7sYNH8JfDGhufLtHQcByek+v++k7tzRPVJ7fBGe6KrUlfenasO
	DAwAMuJZMmZEdLRFfPCn09aDJe9FD6w/xCKqQtGes2oY2Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2k55f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:13:05 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso5258439eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798125184; x=1798729984; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=Ns2GR7FmBOMXzlTIHAJUOyBjHinbAj9l00pQr37Yqctrw0O9QTbggDn3hAaP9f3rwV
         42CodgHa2LWK/1wDjOXpnOD7c4nFjvsr4cYMTwmE7Qn8+ICNJEkASvU845NFwdnNe3R/
         RCbEhN6b9R/8ph4DcV8LD7q69LfixlCkRM1D/hrrc8zaYga1NiKCRxDetndsiN9Zo3uD
         Xa6Dl0IdgjqttGJtbHHjSdydIPx4NoEDdUWd3SvFlonDtpbi8ViaTf/NduAjT4D8HdzF
         7xIKUbwGp/Ea69EigVIMF1KLZWB/+9Hz96fSIZrA2ZMXca0f9CZw9P/tw+8ZB/GyWPMV
         ibYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125184; x=1798729984;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eoYXtBzb6ZspSSHu9TvBAVUGQQ70AAJ9ut2lwV1Gako=;
        b=k3caUXc8/dcgW/JJZaevj/OVEX97LiKbV1fiYRsZP45ULr7QWr0VT5qnxI/+FdAmo4
         GKynl4mDmIdplz8qsgSffSCmwGQJ6mSrntPUBjobI6jmxAF7FOqJlroKnZx4pPdtu7Ld
         AFQSgT6h1HnmLFNrBjoDg7V8NZrfEmHgiOJKEofGnSdBxuRWBzCsWHTO1a+iBE3NUUcT
         BPz/uzfspFrlygFZzucSdaq9WNCi5PaMGCCl4qPJwirInWwcFl8pfkiGKSY/2R2YxzCL
         3jYrxmUSN7tV5wm+wfUGt8h1f6dwqQMVKeVhbJwRp7QAYkAKTYb+6lExaXsiIP5JZRpH
         eesg==
X-Forwarded-Encrypted: i=1; AL+hErEKWVFrv9iPfdKeON+wR94smYh3L7Rwamgsd6sfgvsWxMqlqBw0hH1iPEmnjq6lHnvl+n+/8OG8Mne9pVCZ@vger.kernel.org
X-Gm-Message-State: AB4q+uH/n6jgANlmf4UOt6h/ov+uJwihj/GQ2trY3HqizjVnN40owVyF
	iMHudEnz/DnoG011T6dSz6QSgsWVrXtrALHq4F6gSukwmfJDxJ2TtMh+vj+nwjWofDv3tz2BCxB
	47Rv08mUBdu55/3mIfKVnJiChmgi/qDZjS1GyqlI0mmJ6m0aQGu8W3mwOCdKLz1mxVOQa
X-Gm-Gg: AZFdTZcIQAzwPTGnvlNlIYNDnqLBCh/5AxFAlNYHxmvqRBESNjzHfUdxbkuJgcebYpF
	1+KS3EhuEZzyB7mWjk+9Msmo3ZeUSqwAaKhBghyeSAF5bYYWszd2u0C/hQHm1Qns5vtcJM6wd5j
	ocEitvXYuOthV+GGzXE1wx5zKNUTMFBihLUjme2bSnHOWyqLLUxDxDt+qmz7Tj+C16xpHMO4ES4
	gccB6eK8ag12ONuzhfabvRL5ImVpMu/ApnizxO8+gVJFPykTg0RTcFHh5k/1ZW+zHnjSmG5Royb
	wgh6zfn0ZeFS5Q/I31we/aDgac3qvGkEN1lIQ8Umdonf4kfOSpem06UgXCXsuomL3PzkD6VVaet
	mcm1cD3U/ibsGXL+wwsX4ohHKtva3TuxB0JGCHl/dwUa7t4qhKNEEAet3YPvv3/3X0zz9R/htFL
	RID3crTnvz70KrDk57SioCQQGlNg==
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065753c88.0.1798125184198;
        Thu, 24 Dec 2026 07:13:04 -0800 (PST)
X-Received: by 2002:a05:7022:281:10b0:1b6:3987:ec5d with SMTP id a92af1059eb24-1c9adab8d9emr8065730c88.0.1798125183505;
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm54040301c88.10.2026.12.24.07.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:13:03 -0800 (PST)
Date: Thu, 24 Dec 2026 23:12:57 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Message-ID: <ay02eYwrnjBnZimV@QCOM-aGQu4IUr3Y>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com>
 <ayzdlbga0knRXqH-@QCOM-aGQu4IUr3Y>
 <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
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
In-Reply-To: <666cacb2-f834-4ede-8063-51c895292bde@lunn.ch>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfXxyeSW5IFngeH
 /mquTAEo1T71BUcK6sWAmicIweGqHw3EwpksZIAk8MKZ23gOGTdcio/xj8q4cmNPjo6Viripobd
 YXCt98SkayBhCrf5p6sBJ9wNW+t+d2DbckOlPsKm7MM1jGP3ilee/wdCoOX56TPGzWRGmz8StS3
 BDtpmdiAcbnHwXBKdGZblGkjdL5qx2v82zzB1C4jeQo0h4WajgXmzOZgc7T+ar+fTgr6NMXYrag
 Tqev57XX7gZabmAuuArDOco/fBWokB0CZ1wIS4yN1B5HA7cWMWetbmcxMC28W5JykLObD1svP5B
 KoJEPBfDaDFlmYDRaQSMyF/zgkOzzA4jNihhxF1uZaaPFrlG2sn0FYq0h5STtRhifB+31DoUlIR
 /f+p8DV375b5j2ulNALaJnUtkww4+Y7UsK/NibUgj9J68JCR81ocDi2h5kXEoVp1hI6hwf4Wu3h
 Awe810wz+h3GJUdrKGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA2MCBTYWx0ZWRfX14aWT3Tusqjr
 prNPBwDFbaXj/8O/7a/zG8E4hl95/vQRb3tqZ5VZc64NrTFFEs9562dQq/IntIMW4SxLeAgz219
 tOSlujszKxwbK0zRbgyzCFqcqdbunkA=
X-Proofpoint-GUID: jtyKL80agD-KbkfXbI8r6C4H1Af1tnOG
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2d3681 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Fh8UKyDMarCClESZkbwA:9 a=CjuIK1q_8ugA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: jtyKL80agD-KbkfXbI8r6C4H1Af1tnOG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240060

On Thu, Dec 24, 2026 at 11:40:43AM +0100, Andrew Lunn wrote:
> > The benefit is that the link modes come from what the PHY reports,
> > rather than from a list in the driver. The fixed list advertises
> > 1000baseT_Half, which the PHY doesn't report.
> 
> That is not good. It needs to be fixed one way or another.

I need to correct myself here. The fixed list puts 1000baseT_Half in
phydev->supported, but on Nord it is never advertised. stmmac doesn't
support half duplex, so phylink drops all half duplex modes, and
7.C400 reads 0x9c54 with bit 14 (1000BASE-T half duplex) clear.

"which the PHY doesn't report" also overstates it. 1.11 bit 5 only
says 1000BASE-T, without duplex, and genphy_c45_pma_read_ext_abilities()
maps it to 1000baseT_Full only, while it maps 10BASE-T and 100BASE-TX
to both duplexes. ESTATUS over Clause 22 reads 0x0000, so the PHY
makes no 1000BASE-T claim there either. I don't have anything that says
whether the firmware supports 1000BASE-T half duplex.

So the difference is that aqr115c_get_features(), and through it
aqr111_get_features(), take phy_gbit_features, which includes
1000baseT_Half, whereas the PMA read used by the other Aquantia PHYs
never sets it. Behind a MAC that supports half duplex,
aqr_config_aneg() would set 7.C400 bit 14 for AQCS109, AQR111,
AQR111B0, AQR114C, AQR115 and AQR115C.

Do you want that changed? If so, I can add a patch clearing
1000baseT_Half in aqr115c_get_features() to v2.

Shawn
