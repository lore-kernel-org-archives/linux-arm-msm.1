Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420876;
	b=vZFTHu1/flM6XEcoZKoPJDR1RokaDydaC4/Rtye3XiiEzYlQqC9RU9avIU8V2yXh+OAq
	 O2IYBSEFP3HN0NCsDFmeaWV40XbmNSdHwBXPvJn+IeJCJ7MBID0yYZ3oE/IPXSglhTsyM
	 8lCryoj3DMzP9+5jC1Rg2oFAwupxLz2cAW4BjSCr7aTDuRKmtZb+loZ6n55Dx7BCxvo9d
	 rg2GfrXCBkhNnFHaoxXORwZg8nv00VGqQR2oJBNyVYpm+CK27YSoBDsYLtpVAvzBzCA2P
	 BlFw7gaxHhZ05UMPtM37uP43Cg3VXfFt0wxP/XZRJBNFknRlnCYhMcm7CU7vq93BDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
	b=x7FwHB2ByroiNHhbo/VMHP29Z/uBT00XtRpudLIuMkxMkhOEYIcQspB7LlVicEdWX4Xd
	 yR3ZuCW5SN4ht9ZrzjVHO7kUM019EWUgOPL8CvMaJqmoObv79K+Epukbx0ebtmnNI0+kz
	 MyKHG33c22LMnRJqAGCJzL83q6mW9Uy74lDkjMIbI3civu9erS/m9Mx2nVhmjGM1c2Bf6
	 lEVuNU8Lip835uNBNgEO4mTJCpZ64pfULnsEtktv2BsSGRFAYwmUBtSwux22a+lxPdonU
	 FyuGKbrl1ZJoqtz5thvkyqpy/4RwT1udGr8LUXvNvOr24tvEQ7CQUCeEcY517ZXszlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3195E606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3195E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiJvUZ0t
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7UR1859996
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rhZJTQk5uPz6hD+ml4xvZHd+
	5QMT5lyrZ9MZQ8vLiRI=; b=BdKy329LsKYTuvLmbku+TbGWXRbPDeuovkz2ezIs
	1cTcbvYJSibmjXdSX7T8YIKsM4OEC079SjQqoAaOqlObidgDhPWv/OHARZYgM2Yk
	cgqRNP11Eie/PSkl04FitH24CRHnavTRTOxCUBLc1uZn1pXoJ4E7EFFzjoFHvNOt
	NIaj/RJlQCzwQFkYVsN6NTEPFG6sp5KqifsD+ks6956jPCbnmthTedUiaeQa0/em
	Ev0XLtK9cL5y6lFZZpXEGYmDooaxRDun+G9j0CFOk+JtsdxWUdqkR5X0ssIRwcPi
	jTb9tELeGJIcZ+IHXAB0aU268tKfsRRPbA8tp7/kbWm49Q==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53jb5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dbf67a45dso22793201cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420873; x=1798025673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=kiJvUZ0tJpoS/WeFEewPDi+uzdcuDgoMZfZDVbb66regOHl3zPUifvO6JOSadvkYvV
         cNQQODYVIyQj+Cp7vkbzMozb/y+D+ymh9c4jkaqmjL/UCN+5MHNpShNbpl++p8uCEpxZ
         ycTSATxyTapNoNJXYhseWQHKnSFM9ar8N7bPBU1TIBCUXcLRbRVy74G+LbhpO0XAo2UE
         iCN4wLqQSitk78EipHoF6OcnPNntLFa5nXY8dBvHKZJx+Juv+Fd4CXJfsqsdSbZrXSsy
         TVKukA77rf5yDcu6aD00EPIawIJxrZ1/s9rBAQYZUzzgvu3GmsZ4LQupGalLAHJ2q/xi
         yEjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420873; x=1798025673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
        b=VjoxlPp4O/WWPpiwjaXSC7of6MycGaO3TtX0xtfLDuDF9bPgmJb1Vk1aNiZf+HYzuI
         bO8sjKnoz9wPNTRf87I5w0C6DQBqGO84QoLqN3FAt/ZBX7+J5M7uUlMYFchBiXt16M+h
         SROX2SukgamEg/KH8GifCCevYZkMbumtWX02FPzHHgMGnZkaxYhx6mQJ2+S9yG9Y0WsS
         bwhd14JsnzQrM562Vw7ZBB7R/etIxXHs+pndjahYwNj/AmVLW/axgybx72/GCWZOakD4
         ZOlG3EIFgsk2idMRN3mUrA0EDzjeP+AKKzwdiIoAof2HUaiWgoosISlKeNtLr+ZupUxW
         zflQ==
X-Forwarded-Encrypted: i=1; AL+hErGJtWWT01OmI6WwiIf7Uq7+nYcRPo6qyl/f5mKN7sSFjtZBcLzQIAyxWeiTs6nrouK+nEx6AMSmlj0hPtD8@vger.kernel.org
X-Gm-Message-State: AB4q+uEV5VnM2RNAqNN6uEp1zoSVi4QQ7/EeUgN3d/2eoaEgR8eySKr+
	1KgeTDBRlVCQRrDLMQbhDrfIr5+sb44wBIjPbF0u/kdEZJtrolMhdcuM75qWrrkHZQx8cS2VhTH
	0QzJnYpt1hRkA87day0GF4gWQiRyNqnRa8mOQWqV8lsp2kF71ueInyng588IpKJnrC/gr
X-Gm-Gg: AZFdTZcnQwB2KZQ+SPkkYLSi0iuQ8x+mBH35S1QB7HwieFrdrwNxNr00+lIrm/l16gX
	qFXehBOXs6vLyndTmMgfWZ2GckY946pf6KKswrdoATiV6v4/oqsQzZB/sRt/bZjYEVmaYr929y6
	UHvUM5ueeNxHgKKtVUQtFGeBHsXnk4myK2GLojrZqIDZuYT5STcrusiHvdQ75I11bPJGf3QSHuE
	R4fJ4oU8iON3LIohyE1L25KhimwNoeSKOWCuRRZW3W/BUYPcl40UtSakFCYZqyt9Nw+JnmMv0aH
	mLcsxEik8U/22aL7iY3Wsc1Cas3ZiZQX6AMwaYsumWuU+8qZf0RiNUc/kyErJ1CH23XSfkcFFSe
	qgGYjRZpYboxnJkXWyWwzm6iVRLUNiOWXOl0yyelO9zLA74CTyBXEn6i8AoDuOBKrBtq4X0zkwz
	s=
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209801cf.29.1797420873073;
        Wed, 16 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id d75a77b69052e-5603fe44ec4mr27209021cf.29.1797420872321;
        Wed, 16 Dec 2026 03:34:32 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm115733105e9.3.2026.12.16.03.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:34:31 -0800 (PST)
Date: Wed, 16 Dec 2026 13:34:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <hc5lq2u7d3neekqstmbnqazblzfvlilelbckelaaebg3lwagvl@pv3gm5aawppp>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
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
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Proofpoint-GUID: MrRujF12Ccr-H4D0UpaVlEL4AQTJVJ_Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX35/VmZWF3jsN
 fb3LA6ouTeKK19CZv2fosBZIkGXJbTYo4ka3D55qVcZOF6Nc4/3h8jfLYVOUlsAsILi2SvgCYJO
 JDlEOnxRMMdpWSOtRv9rKSAhHlVtW2s=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22774a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RinT45Mr5fC8sfKEf8IA:9 a=CjuIK1q_8ugA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX603t2gg6WQ+D
 0hEZV1Y2f6a1ukFjRE3Ca4BAJfwfkSctEh0lrYcicLnVGYjt2HVuzoXr9S426foabXNHRteZVZg
 PNr+vORIKg/C420WSYu3gECNlysDH161SuAjzH5tMTSFAMv0j1yGOb5sn6zsVg39GpzBnzqG7sc
 ImYxTGDO+4zN8bcgPSRsndz1YmIZABBasalz8rb/SEN411yXRB7YP1duu7DBIfdSO2OZzljEIGC
 3YRQZvmtenwaIQoduGAmU0hNIV3sC2Y7JOy0s5+uGzyK9pze8CYDW2M3FoNmHDa4OFutHzQkf2h
 23ZDOQTTKIRAxwz8lJ/oozjTxrfU1GLfgwimrfJ1TgCoYwEzU6t/8vlFZu6I8keNoboXvrkXzUr
 VrzFE2qcdhlJElt1KdyKBXm2zvxU0R7P/gbZts3cYFCD5PNTHj5z+jzHm5iEg+9OKqpBa1WKLvm
 AFYY2hmvtFBA7WJtEdA==
X-Proofpoint-ORIG-GUID: MrRujF12Ccr-H4D0UpaVlEL4AQTJVJ_Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 26-12-16 10:07:39, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> > On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > > 
> > > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > > Kaanapali fallback compatible so the node is bound only by the
> > > Hawi-specific driver descriptor.
> > > 
> > > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> > 
> > Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > 
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.

Really, register layout difference doesn't warant this fix then?

Or do you want a better explanation than just "register layout
difference" ?
